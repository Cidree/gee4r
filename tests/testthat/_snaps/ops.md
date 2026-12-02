# arithmetic, comparison and logical operators / rejects other types with an informative error

    Code
      dem + gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
    Condition
      Error:
      ! Can't use `+` with an Earth Engine <ImageCollection>.
      i Map a function over the collection with `gee_collection_map()`.
    Code
      gee_string("a") == "a"
    Condition
      Error:
      ! Can't use `==` with an Earth Engine <String>.
      i Operators and math functions work on <Image> and <Number> objects.
    Code
      dem + c(1, 2)
    Condition
      Error:
      ! Can't use `+` with a double vector.
      i Combine Earth Engine objects with single numbers; build multi-band constants with `gee_image()`.
    Code
      dem + "a"
    Condition
      Error:
      ! Can't use `+` with a string.
      i Combine Earth Engine objects with single numbers; build multi-band constants with `gee_image()`.

# math functions / rejects unsupported functions and arguments

    Code
      round(dem, 2)
    Condition
      Error:
      ! Earth Engine only rounds to whole numbers.
      i Use `round(x * 10^digits) / 10^digits` instead of `round(x, digits)`.
    Code
      trunc(dem)
    Condition
      Error:
      ! `trunc()` is not supported for Earth Engine objects.
    Code
      cumsum(dem)
    Condition
      Error:
      ! `cumsum()` is not supported for Earth Engine objects.
    Code
      sqrt(gee_list(list(1, 2)))
    Condition
      Error:
      ! Can't use `sqrt()` with an Earth Engine <List>.
      i Operators and math functions work on <Image> and <Number> objects.

