import pytest
import requests

from responses import matchers


@pytest.mark.parametrize("value", [0, 0.0, False, ""])
def test_json_params_matcher_falsy_scalar(value):
    request = requests.Request("POST", "http://example.com", json=value).prepare()

    valid, _ = matchers.json_params_matcher(value)(request)

    assert valid is True


def test_json_params_matcher_falsy_scalar_mismatch():
    request = requests.Request("POST", "http://example.com", json=1).prepare()

    valid, _ = matchers.json_params_matcher(0)(request)

    assert valid is False
