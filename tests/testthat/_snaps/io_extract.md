# gee_extract() / serializes the collection extraction

    Code
      cat(gee_serialize(expr, pretty = TRUE))
    Output
      {
        "result": "0",
        "values": {
          "2": {
            "functionInvocationValue": {
              "functionName": "Feature.select",
              "arguments": {
                "input": {
                  "functionInvocationValue": {
                    "functionName": "Element.set",
                    "arguments": {
                      "key": {
                        "constantValue": "date"
                      },
                      "object": {
                        "functionInvocationValue": {
                          "functionName": "Element.set",
                          "arguments": {
                            "key": {
                              "constantValue": "image_id"
                            },
                            "object": {
                              "argumentReference": "_MAPPING_VAR_0_0"
                            },
                            "value": {
                              "functionInvocationValue": {
                                "functionName": "Element.get",
                                "arguments": {
                                  "object": {
                                    "argumentReference": "_MAPPING_VAR_1_0"
                                  },
                                  "property": {
                                    "constantValue": "system:index"
                                  }
                                }
                              }
                            }
                          }
                        }
                      },
                      "value": {
                        "functionInvocationValue": {
                          "functionName": "Element.get",
                          "arguments": {
                            "object": {
                              "argumentReference": "_MAPPING_VAR_1_0"
                            },
                            "property": {
                              "constantValue": "system:time_start"
                            }
                          }
                        }
                      }
                    }
                  }
                },
                "propertySelectors": {
                  "constantValue": [
                    ".*"
                  ]
                },
                "retainGeometry": {
                  "constantValue": false
                }
              }
            }
          },
          "1": {
            "functionInvocationValue": {
              "functionName": "Collection.map",
              "arguments": {
                "baseAlgorithm": {
                  "functionDefinitionValue": {
                    "argumentNames": [
                      "_MAPPING_VAR_0_0"
                    ],
                    "body": "2"
                  }
                },
                "collection": {
                  "functionInvocationValue": {
                    "functionName": "Image.reduceRegions",
                    "arguments": {
                      "collection": {
                        "functionInvocationValue": {
                          "functionName": "Collection",
                          "arguments": {
                            "features": {
                              "arrayValue": {
                                "values": [
                                  {
                                    "functionInvocationValue": {
                                      "functionName": "Feature",
                                      "arguments": {
                                        "geometry": {
                                          "functionInvocationValue": {
                                            "functionName": "GeometryConstructors.Point",
                                            "arguments": {
                                              "coordinates": {
                                                "constantValue": [
                                                  1,
                                                  2
                                                ]
                                              }
                                            }
                                          }
                                        },
                                        "metadata": {
                                          "constantValue": {
                                            "gee4r_row": 1
                                          }
                                        }
                                      }
                                    }
                                  }
                                ]
                              }
                            }
                          }
                        }
                      },
                      "image": {
                        "argumentReference": "_MAPPING_VAR_1_0"
                      },
                      "reducer": {
                        "functionInvocationValue": {
                          "functionName": "Reducer.mean",
                          "arguments": {}
                        }
                      },
                      "scale": {
                        "constantValue": 30
                      }
                    }
                  }
                }
              }
            }
          },
          "0": {
            "functionInvocationValue": {
              "functionName": "Collection.flatten",
              "arguments": {
                "collection": {
                  "functionInvocationValue": {
                    "functionName": "Collection.map",
                    "arguments": {
                      "baseAlgorithm": {
                        "functionDefinitionValue": {
                          "argumentNames": [
                            "_MAPPING_VAR_1_0"
                          ],
                          "body": "1"
                        }
                      },
                      "collection": {
                        "functionInvocationValue": {
                          "functionName": "ImageCollection.load",
                          "arguments": {
                            "id": {
                              "constantValue": "C"
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }

# gee_extract() / asks for a scale when the image has none

    Code
      gee_extract(gee_image("I"), local_points(1))
    Condition
      Error in `gee_extract()`:
      ! `x` has no usable native scale (nominal scale 111319 m).
      i Images computed on the server, such as composites, default to a 1 degree projection.
      i Set `scale` (in meters).

# gee_extract() / checks its arguments

    Code
      gee_extract(gee_feature_collection("T"), pts)
    Condition
      Error in `gee_extract()`:
      ! `x` must be an Earth Engine <Image/ImageCollection>, not <FeatureCollection>.
    Code
      gee_extract(gee_image("I"), "a")
    Condition
      Error in `gee_extract()`:
      ! `y` must be an sf object or an Earth Engine feature collection, not a string.
    Code
      gee_extract(gee_image("I"), gee_number(1))
    Condition
      Error in `gee_extract()`:
      ! `y` must be an Earth Engine <FeatureCollection>, <Feature> or <Geometry>, not <Number>.
    Code
      gee_extract(gee_image("I"), pts, fun = "meen")
    Condition
      Error in `gee_extract()`:
      ! "meen" is not an Earth Engine reducer.
      i Did you mean "mean" or "min"?
    Code
      gee_extract(gee_image("I"), pts, fun = "percentile")
    Condition
      Error in `gee_extract()`:
      ! Reducer "percentile" needs arguments (`percentiles`).
      i Pass a <Reducer> instead, e.g. `gee$Reducer$percentile(...)`.
    Code
      gee_extract(gee_image("I"), pts, fun = 1)
    Condition
      Error in `gee_extract()`:
      ! `fun` must be reducer names or Earth Engine <Reducer>s, not a number.
    Code
      gee_extract(gee_image("I"), pts, fun = character())
    Condition
      Error in `gee_extract()`:
      ! `fun` must be reducer names or Earth Engine <Reducer>s, not an empty character vector.
    Code
      gee_extract(gee_image("I"), pts, fun = c("mean", NA))
    Condition
      Error in `gee_extract()`:
      ! Each element of `fun` must be a reducer name or an Earth Engine <Reducer>, not a character `NA`.
    Code
      gee_extract(gee_image("I"), pts, fun = c("mean", "meen"))
    Condition
      Error in `gee_extract()`:
      ! "meen" is not an Earth Engine reducer.
      i Did you mean "mean" or "min"?
    Code
      gee_extract(gee_image("I"), pts, fun = c("mean", "mean"))
    Condition
      Error in `gee_extract()`:
      ! `fun` has duplicated reducers: "mean".
    Code
      gee_extract(gee_image("I"), pts, fun = list("mean", 1))
    Condition
      Error in `gee_extract()`:
      ! Each element of `fun` must be a reducer name or an Earth Engine <Reducer>, not a number.
    Code
      gee_extract(gee_image("I"), pts, scale = -1)
    Condition
      Error in `gee_extract()`:
      ! `scale` must be a single positive number.
    Code
      gee_extract(gee_image("I"), pts, batch_size = 0)
    Condition
      Error in `gee_extract()`:
      ! `batch_size` must be a single positive number.
    Code
      gee_extract(gee_image("I"), pts, geometry = NA)
    Condition
      Error in `gee_extract()`:
      ! `geometry` must be `TRUE` or `FALSE`.
    Code
      gee_extract(gee_image("I"), sf::st_set_crs(pts, NA))
    Condition
      Error in `gee_extract()`:
      ! `y` has no CRS; set one with `sf::st_set_crs()`.

