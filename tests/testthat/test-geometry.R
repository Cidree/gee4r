describe("gee_geometry() from sf", {
  skip_if_not_installed("sf")

  it("converts lon/lat geometries without crs", {
    p <- sf::st_sfc(sf::st_point(c(-3.7, 40.4)), crs = 4326)
    g <- gee_geometry(p)
    expect_equal(g@node$fn, "GeometryConstructors.Point")
    expect_null(g@node$args$crs)
    expect_equal(g@node$args$coordinates@node$value, list(-3.7, 40.4))
  })

  it("keeps projected CRS with planar edges", {
    poly <- sf::st_sfc(sf::st_polygon(list(rbind(c(0, 0), c(10, 0), c(10, 10), c(0, 0)))), crs = 25830)
    g <- gee_geometry(poly)
    expect_equal(g@node$fn, "GeometryConstructors.Polygon")
    expect_equal(g@node$args$crs@node$args$crs, "EPSG:25830")
    expect_false(g@node$args$geodesic)
  })

  it("combines several geometries", {
    pts <- sf::st_sfc(sf::st_point(c(1, 2)), sf::st_point(c(3, 4)), crs = 4326)
    expect_equal(gee_geometry(pts)@node$fn, "GeometryConstructors.MultiPoint")
    sfobj <- sf::st_sf(a = 1, geometry = sf::st_sfc(sf::st_linestring(rbind(c(0, 0), c(1, 1))), crs = 4326))
    expect_equal(gee_geometry(sfobj)@node$fn, "GeometryConstructors.LineString")
  })

  it("supports all geometry types", {
    gc <- sf::st_geometrycollection(list(sf::st_point(c(1, 2)), sf::st_linestring(rbind(c(0, 0), c(1, 1)))))
    expect_equal(gee_geometry(gc)@node$fn, "GeometryConstructors.MultiGeometry")
    mp <- sf::st_multipolygon(list(list(rbind(c(0, 0), c(1, 0), c(1, 1), c(0, 0)))))
    expect_equal(gee_geometry(mp)@node$fn, "GeometryConstructors.MultiPolygon")
    ml <- sf::st_multilinestring(list(rbind(c(0, 0), c(1, 1))))
    expect_equal(gee_geometry(ml)@node$fn, "GeometryConstructors.MultiLineString")
  })

  it("rejects empty geometries", {
    expect_error(gee_geometry(sf::st_sfc(crs = 4326)), "empty")
    expect_error(gee_geometry(sf::st_sfc(sf::st_point(), crs = 4326)), "empty")
  })

  it("converts bounding boxes to planar rectangles", {
    bb <- sf::st_bbox(c(xmin = 0, ymin = 0, xmax = 10, ymax = 10), crs = 25830)
    g <- gee_geometry(bb)
    expect_equal(g@node$args$crs@node$args$crs, "EPSG:25830")
    expect_false(g@node$args$geodesic)
    g2 <- gee_geometry(sf::st_bbox(c(xmin = -4, ymin = 40, xmax = -3, ymax = 41), crs = 4326))
    expect_null(g2@node$args$crs)
  })
})

describe("gee_geometry() from other inputs", {
  it("accepts numeric boxes, SpatExtent and GeoJSON", {
    g <- gee_geometry(c(-4, 40, -3, 41))
    expect_equal(g@node$args$coordinates@node$value[[1]][[1]], c(-4, 41))
    expect_error(gee_geometry(c(1, 1, 0, 0)), "Invalid bounding box")
    skip_if_not_installed("terra")
    e <- terra::ext(-4, -3, 40, 41)
    expect_equal(gee_serialize(gee_geometry(e)), gee_serialize(g))
    json <- '{"type": "Point", "coordinates": [1, 2]}'
    expect_equal(gee_geometry(json)@node$fn, "GeometryConstructors.Point")
  })

  it("validates input", {
    expect_error(gee_geometry(list(type = "Circle")), "Invalid GeoJSON")
    expect_error(gee_geometry(TRUE), "Cannot convert")
    expect_error(gee_geometry(gee_image("X"), geodesic = TRUE), "not supported")
    expect_equal(gee_type(gee_geometry(gee_cast(gee_image("X"), "ComputedObject"))), "Geometry")
  })
})

describe("geometry constructors", {
  it("build server constructors when options are given", {
    g <- gee_geometry_line_string(c(0, 0, 1, 1), geodesic = FALSE)
    expect_equal(g@node$fn, "GeometryConstructors.LineString")
    expect_false(g@node$args$geodesic)
    expect_equal(gee_geometry_multi_point(rbind(c(0, 0), c(1, 1)))@node$fn, "GeometryConstructors.MultiPoint")
    expect_equal(gee_geometry_linear_ring(c(0, 0, 1, 0, 1, 1, 0, 0))@node$fn, "GeometryConstructors.LinearRing")
    expect_equal(gee_geometry_multi_line_string(list(rbind(c(0, 0), c(1, 1))))@node$fn, "GeometryConstructors.MultiLineString")
    mp <- gee_geometry_multi_polygon(list(list(rbind(c(0, 0), c(1, 0), c(1, 1), c(0, 0)))))
    expect_true(mp@node$args$evenOdd)
  })

  it("validates coordinates", {
    expect_error(gee_geometry_point(c(1, 2, 3)), "two coordinates")
    expect_error(gee_geometry_line_string(c(1, 2, 3)), "pairs")
    expect_error(gee_geometry_rectangle(c(0, 0, 1, 1, 2, 2)), "two corners")
    expect_error(gee_geometry_point(list(list(list(1, 2)))), "Invalid coordinates")
  })

  it("normalizes bbox longitudes", {
    g <- gee_geometry_bbox(170, -10, -170, 10)
    expect_equal(g@node$args$coordinates@node$value[[1]][[3]], c(190, -10))
    world <- gee_geometry_bbox(-200, -100, 200, 100)
    expect_equal(world@node$args$coordinates@node$value[[1]][[1]], c(-180, 90))
  })
})
