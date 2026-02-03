from behave import given, when, then
import requests
import json

@given('the API base url is "{base_url}"')
def step_base_url(context, base_url):
    context.base_url = base_url

@given("I have a JSON body")
def step_json_body(context):
    context.payload = json.loads(context.text)

@when('I send a GET request to "{endpoint}"')
def step_get(context, endpoint):
    context.response = requests.get(context.base_url + endpoint)

@when('I send a POST request to "{endpoint}"')
def step_post(context, endpoint):
    context.response = requests.post(
        context.base_url + endpoint,
        json=context.payload
    )

@when('I send a PUT request to "{endpoint}"')
def step_put(context, endpoint):
    context.response = requests.put(
        context.base_url + endpoint,
        json=context.payload
    )

@then('the response status code should be {status:d}')
def step_status_code(context, status):
    assert context.response.status_code == status

@then('the response should contain fields "{fields}"')
def step_contains_fields(context, fields):
    response_json = context.response.json()
    for field in fields.split(","):
        assert field in response_json

@then("the response should be a list")
def step_is_list(context):
    assert isinstance(context.response.json(), list)

@then('the response should have field "{field}" with value "{value}"')
def step_field_value(context, field, value):
    assert str(context.response.json()[field]) == value
