"""Import the earthengine-api source offline with stubbed network deps."""
import sys, json, types
from unittest import mock

EE_SRC = sys.argv[1] if len(sys.argv) > 1 else None

for name in ["requests", "requests.adapters", "httplib2", "google_auth_httplib2",
             "google", "google.auth", "google.auth.transport", "google.auth.transport.requests",
             "google.oauth2", "google.oauth2.credentials", "google.oauth2.service_account",
             "googleapiclient", "googleapiclient.discovery", "googleapiclient.http",
             "googleapiclient.errors", "googleapiclient.model", "google.api_core",
             "google.cloud", "google.cloud.storage"]:
    sys.modules[name] = mock.MagicMock()

class _Dummy:  # usable in isinstance()/subclassing
    def __init__(self, *a, **k):
        pass

for _name in list(sys.modules):
    if "." in _name and isinstance(sys.modules[_name], mock.MagicMock):
        _parent, _child = _name.rsplit(".", 1)
        if _parent in sys.modules:
            setattr(sys.modules[_parent], _child, sys.modules[_name])

sys.modules["google.oauth2.service_account"].Credentials = _Dummy
sys.modules["google.oauth2.credentials"].Credentials = _Dummy
sys.modules["google.auth"].credentials = mock.MagicMock()
sys.modules["google.auth"].credentials.Credentials = _Dummy

def init(ee_src):
    sys.path.insert(0, ee_src)
    import ee
    from ee import _cloud_api_utils
    with open(ee_src + "/ee/tests/algorithms.json") as f:
        algs = json.load(f)
    ee.Reset()
    ee.data._install_cloud_api_resource = lambda: None
    ee.data.getAlgorithms = lambda: _cloud_api_utils.convert_algorithms(algs)
    ee.Initialize(None, '', project='my-project')
    return ee
