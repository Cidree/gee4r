# gee4r: Native R Client for the 'Google Earth Engine' REST API

A native R client for 'Google Earth Engine'
(<https://earthengine.google.com>) that talks directly to its REST API,
without 'Python'. Earth Engine objects are lazy expression graphs built
from functions generated from the list of algorithms in the API, and are
only evaluated on the server when data is requested. Results can be
downloaded as 'terra' rasters, 'sf' or 'duckspatial' vector data, or
displayed as interactive 'mapgl' maps. Not affiliated with or endorsed
by Google.

## See also

Useful links:

- <https://cidree.github.io/gee4r/>

- <https://github.com/Cidree/gee4r>

- Report bugs at <https://github.com/Cidree/gee4r/issues>

## Author

**Maintainer**: Adrián Cidre González <adrian.cidre@gmail.com>
([ORCID](https://orcid.org/0000-0002-3310-3052))

Authors:

- Adrián Cidre González <adrian.cidre@gmail.com>
  ([ORCID](https://orcid.org/0000-0002-3310-3052))

Other contributors:

- Google LLC (Earth Engine Python client code ported to R; see
  inst/COPYRIGHTS) \[copyright holder\]
