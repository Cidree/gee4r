# print.gee_info() / prints image metadata as a tree

    Code
      print(image_info(), width = 80)
    Output
      Image USGS/SRTMGL1_003 (1 band)
      +-type: "Image"
      +-bands: List (1 element)
      | \-[1]: "elevation", int in [-32768, 32767], EPSG:4326, 1296001x417601 px
      |   +-id: "elevation"
      |   +-data_type: int in [-32768, 32767]
      |   +-dimensions: [1296001, 417601]
      |   +-crs: "EPSG:4326"
      |   \-crs_transform: [0.000277, 0, -180.0001, 0, -0.000277, 60.0001]
      +-version: 1641990767055141
      +-id: "USGS/SRTMGL1_003"
      \-properties: Object (6 properties)
        +-keywords: List (7 elements): ["dem", "elevation", "geophysical", "n...
        +-system:time_start: 950227200000
        +-system:footprint: LinearRing (4 vertices)
        | +-type: "LinearRing"
        | \-coordinates: Matrix (4 x 2)
        +-ratio: 0.1234568
        +-flag: true
        \-missing: null

# print.gee_info() / truncates by depth and number of items

    Code
      print(info, max_depth = 1, width = 80)
    Output
      Image USGS/SRTMGL1_003 (1 band)
      +-type: "Image"
      +-bands: List (1 element)
      +-version: 1641990767055141
      +-id: "USGS/SRTMGL1_003"
      \-properties: Object (6 properties)

---

    Code
      print(coll, max_depth = 2, max_items = 3, width = 80)
    Output
      ImageCollection A/B (12 elements)
      +-type: "ImageCollection"
      +-id: "A/B"
      \-features: List (12 elements)
        +-[1]: Image USGS/SRTMGL1_003 (1 band)
        +-[2]: Image USGS/SRTMGL1_003 (1 band)
        +-[3]: Image USGS/SRTMGL1_003 (1 band)
        \-... 9 more

# print.gee_info() / prints unnamed lists and features

    Code
      print(new_gee_info(list(1, "a", list(x = 1))))
    Output
      List (3 elements)
      +-[1]: 1
      +-[2]: "a"
      \-[3]: Object (1 property)
        \-x: 1
    Code
      print(new_gee_info(list(type = "Feature", geometry = list(type = "Point",
        coordinates = c(1, 2)), properties = list(a = 1, b = 2))))
    Output
      Feature (Point, 2 properties)
      +-type: "Feature"
      +-geometry: Point (1 vertex)
      | +-type: "Point"
      | \-coordinates: [1, 2]
      \-properties: Object (2 properties)
        +-a: 1
        \-b: 2

