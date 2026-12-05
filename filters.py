"""Browse-page filters: turns URL options like ?budget=5000&pets=Yes into one safe SQL query."""
from decimal import Decimal, InvalidOperation

FILTER_LOOKUPS = {
    "dormer_types": "SELECT dormer_type_id AS id, dormer_type AS name FROM dormer_type ORDER BY dormer_type_id",
    "curfews": "SELECT curfew_id AS id, curfew_type AS name FROM curfew_policy ORDER BY curfew_id",
    "room_types": "SELECT roomtype_id AS id, roomtype_name AS name FROM room_types ORDER BY roomtype_id",
    "amenities": "SELECT amenity_id AS id, amenity_name AS name FROM amenities ORDER BY amenity_id",
}

BASE_SQL = """
    SELECT d.dorm_id, d.dorm_name, d.dorm_min_rate, d.dorm_max_rate,
           rct.rate_charge_type_name,
           l.sitio, l.barangay,
           dp.pets_allowed, cp.curfew_type, dt.dormer_type
    FROM Dorm d
    JOIN rate_charge_type rct  ON rct.rate_charge_type_id = d.rate_charge_type_id
    JOIN dormlocation l        ON l.dormlocation_id = d.dormlocation_id
    LEFT JOIN dorm_policies dp ON dp.dorm_id = d.dorm_id
    LEFT JOIN curfew_policy cp ON cp.curfew_id = dp.curfew_id
    LEFT JOIN dormer_type dt   ON dt.dormer_type_id = dp.dormer_type_id
"""


def load_filter_options(cur):
    """Read the choices for the filter dropdowns/checkboxes from the database."""
    options = {}
    for key, sql in FILTER_LOOKUPS.items():
        cur.execute(sql)
        options[key] = cur.fetchall()
    return options


def _one_id(value, valid):
    """'3' -> 3 if 3 is a real option, else None."""
    if value and value.isdigit() and int(value) in valid:
        return int(value)
    return None


def _many_ids(values, valid):
    """['1', '4', 'junk'] -> [1, 4] (only real options)."""
    return sorted({int(v) for v in values if v.isdigit()} & valid)


def read_filters(args, options):
    """Read and clean the filter values from the URL. Bad values are ignored."""
    valid = {key: {row["id"] for row in rows} for key, rows in options.items()}

    try:
        budget = Decimal(args.get("budget") or "")
        budget = budget if budget.is_finite() and budget >= 0 else None
    except InvalidOperation:
        budget = None

    pets = args.get("pets")
    return {
        "q": (args.get("q") or "").strip(),
        "budget": budget,
        "dormer_type": _one_id(args.get("dormer_type"), valid["dormer_types"]),
        "curfew": _one_id(args.get("curfew"), valid["curfews"]),
        "pets": pets if pets in ("Yes", "No") else None,
        "room_types": _many_ids(args.getlist("room_type"), valid["room_types"]),
        "amenities": _many_ids(args.getlist("amenity"), valid["amenities"]),
        "sort": "price_desc" if args.get("sort") == "price_desc" else "price_asc",
    }


def build_query(f):
    """Add one WHERE condition per active filter. Values always go in params (%s)."""
    where, params = [], []

    if f["q"]:
        # Escape % and _ so they're searched literally, not as wildcards
        escaped = f["q"].replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
        where.append("d.dorm_name LIKE %s")
        params.append(f"%{escaped}%")

    if f["budget"] is not None:
        where.append("d.dorm_min_rate <= %s")
        params.append(f["budget"])

    if f["dormer_type"] is not None:
        where.append("dp.dormer_type_id = %s")
        params.append(f["dormer_type"])

    if f["curfew"] is not None:
        where.append("dp.curfew_id = %s")
        params.append(f["curfew"])

    if f["pets"]:
        where.append("dp.pets_allowed = %s")
        params.append(f["pets"])

    if f["room_types"]:
        # ANY of the chosen room types
        marks = ", ".join(["%s"] * len(f["room_types"]))
        where.append(
            "EXISTS (SELECT 1 FROM dorm_room_types x "
            f"WHERE x.dorm_id = d.dorm_id AND x.roomtype_id IN ({marks}))"
        )
        params.extend(f["room_types"])

    if f["amenities"]:
        # ALL of the chosen amenities
        marks = ", ".join(["%s"] * len(f["amenities"]))
        where.append(
            "d.dorm_id IN (SELECT dorm_id FROM dorm_amenities "
            f"WHERE amenity_id IN ({marks}) "
            "GROUP BY dorm_id HAVING COUNT(DISTINCT amenity_id) = %s)"
        )
        params.extend(f["amenities"])
        params.append(len(f["amenities"]))

    sql = BASE_SQL
    if where:
        sql += " WHERE " + " AND ".join(where)
    if f["sort"] == "price_desc":
        sql += " ORDER BY d.dorm_min_rate DESC, d.dorm_name"
    else:
        sql += " ORDER BY d.dorm_min_rate, d.dorm_name"
    return sql, params