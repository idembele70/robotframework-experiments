*** Keywords ***
Delete User If Exists
    [Documentation]    Question 1
    [Arguments]    ${username}
    TRY
        Delete User    ${username}
    EXCEPT    User not found: ${username}    type=GLOB
        No Operation
    END

DELETE User If Exists Q2
    [Documentation]    Question 2
    [Arguments]    ${username}
    TRY
        Delete User    ${username}
    EXCEPT    User not found*    type=GLOB
        Log    Utilisateur ${username} déjà absent
    END

Ensure User Exists
    [Documentation]    Question 3
    [Arguments]    ${username}
    TRY
        Create User    ${username}
    EXCEPT    User already exists*    type=GLOB
        Log    Utilisateur ${username} déjà présent
    END

Reset User
    [Documentation]    Question 4
    [Arguments]    ${username}
    TRY
        Delete User If Exists    ${username}
    EXCEPT
        No Operation
    FINALLY
        Create User ${username}
        Log    Utilisateur ${username} créé
    END

Delete User If Exists Q5
    [Documentation]    Question 5
    [Arguments]    ${username}
    TRY
        Delete User    ${username}
    EXCEPT    User not found*    type=GLOB
        Log    Utilisateur ${username} déjà absent
    EXCEPT    message    AS    ${error}
        Log    error: ${error}
    END

Safe Delete User
    [Documentation]    Question 6
    [Arguments]    ${username}
    TRY
        Delete User    ${username}
    EXCEPT    User not found*    type=GLOB
        Log    Utilisateur ${username} déjà absent
    EXCEPT    *timeout*    type=GLOB
        Log    Erreur reseau, on retry    level=WARN
        Delete User    ${username}
    END

Process User Data
    [Documentation]    Question 7
    TRY
        Open DB Connection
        Process Data    ${user}
    FINALLY
        Close DB Connection
    END

Try Create User
    [Documentation]    Question 8
    [Arguments]    ${username}
    TRY
        Create User ${username}
    EXCEPT    User not found*    type=GLOB
        Log    Utilisateur déjà créé
    ELSE
        Log    Utilisateur créé
    END

Full Create Flow
    [Documentation]    Question 9
    [Arguments]    ${username}
        Open DB Connection
    TRY
        Process Data    ${username}
    EXCEPT    message    AS    ${error}
        Log    échec: ${error}    ERROR
    ELSE
        Log    Process Terminé
    FINALLY
        Close DB Connection
    END
    
Bulk Delete Users
    [Documentation]    Question 10
    [Arguments]    ${users}
    FOR    ${username}    IN    @{users}
        TRY
            Delete User    ${username}
            Log    Utilisateur ${username} créé
        EXCEPT    AS    ${error}
            Log    échec lors de la suppression de ${username} : ${error}    ERROR
        END
    END
    
