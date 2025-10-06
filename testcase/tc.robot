*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary         
Resource    ../keywords/api_keyword.robot

*** Test Cases ***
Create User From External JSON File
    [Tags]    CREATE_USER

    Create Session    reqres    https://dummyjson.com    verify=False
    ${json_body}=    Load JSON From File    resources/json_request/login.json
    ${response}=     POST On Session
    ...    reqres
    ...    /auth/login
    ...    json=${json_body}    
    Should Be Equal As Strings    ${response.status_code}    200
    # ${name_from_response}=    Get Value From Json    ${response.json()}    $.name
    # Should Be Equal    ${name_from_response}[0]    Budi Santoso

Get Poduct
    [Tags]    CREATE_USER
    &{params_dict}=     Create Dictionary    limit=${1}
    ${response}=     GET On Session    reqres    /products    params=${params_dict}    
    Get Single Value From Json And Save To Suite Variable    ${response.json()}    $.products[0].id    product_id
    Should Be Equal As Strings    ${response.status_code}    200

Add to chart
    [Tags]    CREATE_USER
    ${json_body}=    Load JSON From File    resources/json_request/add_to_chart.json
    Log To Console    message:${product_id}
    ${updated}=    Update Value To Json    ${json_body}    $.products[0].id    ${product_id}
    Log To Console    ${updated}
    ${response}=     POST On Session    reqres    /carts/add    json=${updated}
    Log To Console    Response: ${response.content}
    Should Be Equal As Strings    ${response.status_code}    201