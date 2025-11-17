*** Settings ***
Documentation        Elementos e ações na tela de Login
Library              AppiumLibrary

*** Variables ***
${API_IP}            192.168.1.3



*** Keywords ***
Do login
    Input Text                  class=android.widget.EditText        ${API_IP}   
    Click Element               xpath=//android.view.ViewGroup[@resource-id="signInButton"]
    