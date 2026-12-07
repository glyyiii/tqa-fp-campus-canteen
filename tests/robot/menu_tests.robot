*** Settings ***
Library    SeleniumLibrary
Resource   resources/common_keywords.robot
Suite Setup    Login As Student
Suite Teardown    Close Browser

*** Test Cases ***
Menu Displays Items
    Wait Until Page Contains    Pancit Canton    timeout=5s
    Wait Until Page Contains    Fried Chicken    timeout=5s

Place An Order
    Click Button    xpath=//button[contains(@class, 'bg-brand')][1]
    Wait Until Page Contains    Cart    timeout=5s
    Sleep    1s
