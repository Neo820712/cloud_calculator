from aws_calculator import _collect_services, classify_processor


def _ec2(instance_type, count, tenancy=None):
    comps = {
        "workload": {"value": {"workloadType": "consistent", "data": str(count)}},
        "instanceType": {"value": instance_type},
    }
    if tenancy:
        comps["tenancy"] = {"value": tenancy}
    return {"serviceCode": "ec2Enhancement", "calculationComponents": comps}


def _collect(*services):
    acc = {}
    _collect_services({"services": {str(i): s for i, s in enumerate(services)}}, acc)
    return acc


def test_dedicated_host_maps_to_full_host_size():
    acc = _collect(*[_ec2("c8i", 4, tenancy="host")] * 3)
    assert acc == {"c8i.96xlarge": 12}
    assert classify_processor("c8i.96xlarge") == "Intel"


def test_dedicated_host_unknown_family_keeps_family():
    assert _collect(_ec2("x9z", 2, tenancy="host")) == {"x9z": 2}


def test_shared_tenancy_keeps_instance_name():
    assert _collect(_ec2("c8i.large", 3, tenancy="shared")) == {"c8i.large": 3}
