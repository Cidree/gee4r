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



# Export requests: the task config is the REST request body (ExportImageRequest
# / ExportTableRequest) before `requestId` and `workloadTag` are added.
def export_case(name, task):
  config = dict(task.config)
  config["expression"] = json.loads(config["expression"].serialize())
  cases["export_" + name] = config


dem = ee.Image("USGS/SRTMGL1_003")
region = ee.Geometry.Rectangle([-4, 40, -3.5, 40.5], None, False)
export_case("image_drive", ee.batch.Export.image.toDrive(
    dem, description="dem", folder="gee4r", region=region, scale=90))
export_case("image_drive_defaults", ee.batch.Export.image.toDrive(dem))
export_case("image_drive_region_only", ee.batch.Export.image.toDrive(
    dem, region=region, fileNamePrefix="out"))
export_case("image_drive_tiff_options", ee.batch.Export.image.toDrive(
    dem, description="d", dimensions="100x200", maxPixels=1e13,
    fileFormat="GeoTIFF",
    formatOptions={"cloudOptimized": True, "noData": -9999},
    fileDimensions=1024, skipEmptyTiles=True, shardSize=256, priority=200))
export_case("image_gcs", ee.batch.Export.image.toCloudStorage(
    dem, description="dem", bucket="my-bucket", fileNamePrefix="exports/dem",
    region=region, scale=30, crs="EPSG:32630", dimensions=512))
export_case("image_gcs_crs_transform", ee.batch.Export.image.toCloudStorage(
    dem, bucket="b", crs="EPSG:32630",
    crsTransform=[30, 0, 400000, 0, -30, 4500000], dimensions=[100, 50]))
export_case("image_gcs_tfrecord", ee.batch.Export.image.toCloudStorage(
    dem, bucket="b", fileFormat="TFRecord", region=region, scale=30))
export_case("image_asset", ee.batch.Export.image.toAsset(
    dem, description="dem", assetId="projects/my-project/assets/dem",
    pyramidingPolicy={".default": "mean", "elevation": "max"},
    region=region, scale=90, maxPixels=1e9, overwrite=True))
export_case("image_asset_legacy", ee.batch.Export.image.toAsset(
    dem, assetId="users/me/dem", shardSize=512))
lsib = ee.FeatureCollection("USDOS/LSIB_SIMPLE/2017")
export_case("table_drive", ee.batch.Export.table.toDrive(
    lsib, description="countries", folder="gee4r", fileFormat="GeoJSON",
    selectors=["country_na", "wld_rgn"], maxVertices=1000))
export_case("table_drive_defaults", ee.batch.Export.table.toDrive(lsib))
export_case("table_gcs", ee.batch.Export.table.toCloudStorage(
    lsib, description="countries", bucket="my-bucket",
    fileFormat="SHP", selectors="country_na,wld_rgn", priority=10))
export_case("table_asset", ee.batch.Export.table.toAsset(
    lsib, description="countries",
    assetId="projects/my-project/assets/countries", maxVertices=500))

# Thumbnail and download requests: the body sent to projects.thumbnails,
# videoThumbnails, filmstripThumbnails and tables (`create`). The cloud call
# is stubbed to record the body and return a resource name.
class _Recorder:
  def __init__(self, kind):
    self.kind = kind

  def create(self, parent, fields, body, **kwargs):
    return {"kind": self.kind, "body": body}


class _Projects:
  def __getattr__(self, kind):
    return lambda: _Recorder(kind)


_calls = []


def _execute(call, *args, **kwargs):
  _calls.append(call)
  return {"name": "projects/my-project/%s/abc" % call["kind"]}


ee.data._get_cloud_projects = lambda: _Projects()
ee.data._execute_cloud_call = _execute


def thumb_case(name, url):
  call = _calls.pop()
  body = dict(call["body"])
  cases["thumb_" + name] = {"endpoint": call["kind"], "body": body, "url": url}


dem_vis = {"min": 0, "max": 3000, "palette": ["000000", "ffffff"]}
thumb_case("image", dem.getThumbURL(dict(
    dem_vis, region=[-4, 40, -3.5, 40.5], dimensions=256, format="png")))
thumb_case("image_defaults", dem.getThumbURL())
thumb_case("image_crs_transform", dem.getThumbURL({
    "crs": "EPSG:32630", "crs_transform": [30, 0, 400000, 0, -30, 4500000],
    "dimensions": "100x50", "format": "jpg", "bands": ["elevation"],
    "min": 0, "max": 2000}))
thumb_case("image_scale_geometry", dem.getThumbURL(
    {"region": region, "scale": 500, "crs": "EPSG:3857"}))
thumb_case("download_defaults", dem.getDownloadURL())
thumb_case("download_zip", dem.getDownloadURL({
    "name": "dem", "region": [-4, 40, -3.5, 40.5], "scale": 90,
    "filePerBand": False}))
s2 = ee.Image("COPERNICUS/S2_SR_HARMONIZED/20230101T000000_20230101T000000_T30TVK")
thumb_case("download_per_band", s2.getDownloadURL({
    "bands": ["B4", "B8"], "region": [-4, 40, -3.5, 40.5], "scale": 20,
    "crs": "EPSG:32630", "format": "ZIPPED_GEO_TIFF_PER_BAND"}))
thumb_case("download_geotiff", dem.getDownloadURL({
    "bands": ["elevation"], "dimensions": [100, 100], "scale": 30,
    "format": "GEO_TIFF"}))
thumb_case("download_npy", dem.getDownloadURL({
    "region": [-4, 40, -3.5, 40.5], "dimensions": 64, "format": "NPY"}))
s2_ic = ee.ImageCollection("COPERNICUS/S2_SR_HARMONIZED").limit(5)
thumb_case("video", s2_ic.getVideoThumbURL({
    "bands": ["B4", "B3", "B2"], "min": 0, "max": 3000,
    "region": [-4, 40, -3.5, 40.5], "dimensions": 300, "crs": "EPSG:3857",
    "framesPerSecond": 2}))
thumb_case("video_defaults", s2_ic.getVideoThumbURL({}))
thumb_case("filmstrip", s2_ic.getFilmstripThumbURL({
    "bands": ["B4", "B3", "B2"], "min": 0, "max": 3000,
    "region": [-4, 40, -3.5, 40.5], "dimensions": 128, "format": "jpg"}))
thumb_case("table", lsib.getDownloadURL(
    "geojson", ["country_na", "wld_rgn"], "countries"))
thumb_case("table_defaults", lsib.getDownloadURL())

with open(sys.argv[3], "w") as f:
  json.dump(cases, f, indent=1, sort_keys=False)
print(f"Wrote {len(cases)} cases to {sys.argv[3]}")
