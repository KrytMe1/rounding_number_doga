from behave import given, when, then
from src.number_rounding import round_number




@given('the number is "{number}"')
def step_given_number(context, number):
    context.number = float(number)
    
@given('the decimal is "{decimals}"')
def step_given_decimal(context, decimals):
    context.decimals = int(decimals)


@when('I check the number')
def step_when_check_number(context):
    context.result = round_number(context.number, context.decimals)

@then('I should be told "{expected}"')
def step_then_result(context, expected):
    assert context.result == expected, \
    f"Expected '{expected}', but got '{context.result}'"

