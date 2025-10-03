*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary

*** Keywords ***

Get Single Value From Json And Save To Suite Variable
    [Documentation]    Keyword ini mengambil 1 data dari JSON dan menyimpannya ke Suite Variable.
    [Arguments]    ${json_object}    ${json_path}    ${suite_variable_name}

    ${value_list}=    Get Value From Json    ${json_object}    ${json_path}

    # --> PENAMBAHAN: Cek apakah hasil pencarian kosong atau tidak.
    # Jika kosong, tes akan gagal dengan pesan error yang kita buat sendiri.
    Should Not Be Empty
    ...    ${value_list}
    ...    msg=Keyword Gagal: JSONPath '${json_path}' tidak ditemukan di dalam JSON.

    ${single_value}=    Set Variable    ${value_list}[0]
    Set Suite Variable    ${${suite_variable_name}}    ${single_value}
    Log To Console    Nilai '${single_value}' disimpan ke Suite Variable '${suite_variable_name}'.
    [Return]    ${single_value}