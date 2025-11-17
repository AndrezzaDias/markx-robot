*** Settings ***
Documentation        Elementos e ações na tela de Login
Library              AppiumLibrary

*** Variables ***
${new_task_input}     xpath=//*[@resource-id="newTask"] 
${create_button}      xpath=//*[@resource-id="createTask"]



*** Keywords ***
Creating a new task
    [Arguments]        ${task_name}

    Wait Until Element Is Visible    ${new_task_input}    5   

    Input Text        ${new_task_input}         ${task_name}
    Click Element     ${create_button}  

Shoud have task
    [Arguments]        ${task_name}

    Wait Until Element Is Visible    xpath=//*[@resource-id="taskText"][@text="${task_name}"]    5

Remove task by task_name
    [Arguments]        ${task_name}

    Click Element                    xpath=//*[@text="${task_name}"]/../..//*[@resource-id="removeTask"]

    ${button_yes}       Set Variable        xpath=//android.widget.Button[@text="SIM"]
    Wait Until Element Is Visible           ${button_yes}  
    Click Element                           ${button_yes}  
    
Finish task
    [Arguments]            ${task_name}

    Click Element          xpath=//*[@text="${task_name}"]/..
    
Task should be done
    [Arguments]        ${task_name}

    Wait Until Element Is Visible    xpath=//*[@text="${task_name}"]/..//android.widget.ImageView
