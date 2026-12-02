"""Reference serializations from the Earth Engine Python client.

Produces tests/testthat/fixtures/golden.json, used by
tests/testthat/test-serialize.R to check that gee4r encodes expressions
exactly as the Python client does.

Usage (no credentials or network needed; the client is initialized offline
from its own test algorithm list):

  python3 -I data-raw/python_golden.py <earthengine-api>/python <shim_dir> \
      tests/testthat/fixtures/golden.json

where <shim_dir> contains ee_offline.py (stubs for the client's network
dependencies; see data-raw/ee_offline.py).
"""
import datetime
import json
import sys

sys.path.insert(0, sys.argv[2])
import ee_offline  # noqa: E402

ee = ee_offline.init(sys.argv[1])

cases = {}


def case(name, obj):
  cases[name] = json.loads(obj.serialize())


case("number", ee.Number(5))
case("string", ee.String("abc"))
case("image_load", ee.Image("USGS/SRTMGL1_003"))
case("image_constant", ee.Image(1))
case("image_list", ee.Image([1, 2]))
case("image_empty", ee.Image())
case("select_rename", ee.Image("USGS/SRTMGL1_003").select(["elevation"]).rename("dem"))
case("select_varargs", ee.Image("X").select("B4", "B3", "B2"))
case("select_new_names", ee.Image("X").select(["B4", "B3"], ["red", "green"]))
img = ee.Image("A")
case("dedupe_add", img.add(img))
a = ee.Image("A").select(["B1"])
case("shared_subexpression", a.add(a.multiply(2)))
case("dict_repeated_string", ee.Dictionary({"b": "x", "a": "x"}))
case("dict_constants", ee.Dictionary({"b": 2, "a": [1, 2], "c": None}))
case("list_mixed", ee.List([1, ee.Number(2).add(3), "s"]))
case("list_repeated_string", ee.List(["B4", "B4"]))
case("date_string", ee.Date("2024-01-01"))
case("date_datetime", ee.Date(datetime.datetime(2024, 1, 1)))
case("date_tz", ee.Date("2024-01-01", "Europe/Madrid"))
case("point", ee.Geometry.Point([-3.7, 40.4]))
case("polygon", ee.Geometry.Polygon([[[0, 0], [1, 0], [1, 1], [0, 0]]]))
case("polygon_proj", ee.Geometry.Polygon([[[0, 0], [1, 0], [1, 1], [0, 0]]], "EPSG:3857"))
case("rectangle", ee.Geometry.Rectangle([0, 0, 1, 1]))
case("bbox", ee.Geometry.BBox(-4, 40, -3, 41))
case("geojson_multipolygon", ee.Geometry({
    "type": "MultiPolygon",
    "coordinates": [[[[0, 0], [1, 0], [1, 1], [0, 0]]],
                    [[[2, 2], [3, 2], [3, 3], [2, 2]]]],
}))
case("geojson_collection", ee.Geometry({
    "type": "GeometryCollection",
    "geometries": [{"type": "Point", "coordinates": [1, 2]},
                   {"type": "LineString", "coordinates": [[0, 0], [1, 1]]}],
}))
case("feature", ee.Feature(ee.Geometry.Point([1, 2]), {"name": "a", "v": 1}))
case("feature_collection_list", ee.FeatureCollection([
    ee.Feature(ee.Geometry.Point([1, 2]), {"a": 1}),
    ee.Feature(ee.Geometry.Point([3, 4]), {"a": 2}),
]))
ic = ee.ImageCollection("COPERNICUS/S2_SR_HARMONIZED")
case("filter_date", ic.filterDate("2024-06-01", "2024-07-01"))
case("filter_bounds", ic.filterBounds(ee.Geometry.Point([1, 2])))
case("map_closure", ic.map(lambda i: i.normalizedDifference(["B8", "B4"])))
case("map_drop_nulls", ic.map(lambda i: i.select(["B1"]), True))
fc = ee.FeatureCollection("USDOS/LSIB_SIMPLE/2017")
case("filter_eq", fc.filter(ee.Filter.eq("country_na", "Spain")))
case("filter_lte", ee.Filter.lte("x", 5))
case("filter_neq", ee.Filter.neq("x", "a"))
case("filter_and", ee.Filter.And(ee.Filter.gt("a", 1), ee.Filter.lt("a", 5)))
case("nested_map", fc.map(
    lambda f: f.set("n", ee.List([1, 2]).map(lambda x: ee.Number(x).add(1)))))
case("iterate", ic.iterate(
    lambda i, prev: ee.List(prev).add(i.date()), ee.List([])))
case("reduce_region", ee.Image("A").reduceRegion(
    reducer=ee.Reducer.mean(), geometry=ee.Geometry.Point([1, 2]), scale=30))
case("first", ic.first())
x = ee.Number(1)
for i in range(30):
  x = x.add(i)
case("deep_chain", x)
case("visualize", ee.Image("A").visualize(
    bands=["B4", "B3", "B2"], min=0, max=3000, gamma=1.2))
case("palette", ee.Image("A").visualize(min=0, max=1, palette=["ffffff", "00ff00"]))
case("expression", ee.Image("A").expression(
    "(b('B8') - RED) / K", {"RED": ee.Image("A").select(["B4"]), "K": 3}))
case("expression_no_map", ee.Image("A").expression("b(0) * 2"))
case("sort", ic.sort("CLOUDY_PIXEL_PERCENTAGE"))
case("sort_descending", ic.sort("CLOUDY_PIXEL_PERCENTAGE", False))
case("fc_select", fc.select(["country_na", "wld_rgn"]))
case("fc_select_varargs", fc.select("country_na", "wld_rgn"))
case("fc_select_new_names", fc.select(["country_na"], ["name"], False))

with open(sys.argv[3], "w") as f:
  json.dump(cases, f, indent=1, sort_keys=False)
print(f"Wrote {len(cases)} cases to {sys.argv[3]}")
