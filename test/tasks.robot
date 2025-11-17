*** Settings ***
Documentation        Suite de testes do cadastro de tarefas

Resource             ../resources/base.resource   
Test Setup            Start session
Test Teardown         Finish session


*** Test Cases ***
Deve poder cadastrar uma tarefa 

    ${task}        Set Variable        Estudar Python
    # Remove task from database          ${task} 
    Do login
    Creating a new task         ${task}        
    Shoud have task             ${task}                 

Deve poder remover uma tarefa
    [Tags]    remove

    ${task}        Set Variable            Comprar refrigerante 
    # Remove task from database              ${task} 

    Do login
    Creating a new task                  ${task}        
    Shoud have task                          ${task} 

    Remove task by task_name                 ${task} 
    Wait Until Page Does Not Contain         ${task}

Deve poder concluir uma tarefa
    [Tags]    done

    ${task}        Set Variable               Estudar Xpath
    
    Do login
    Creating a new task                      ${task}        
    Shoud have task                          ${task} 

    Finish task                              ${task}  
    Task should be done                      ${task}  

     



    



