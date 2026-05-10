*** Settings ***
Library     Collections
Library     String


*** Variables ***
@{fruits}       pomme    banane    cerise
&{personne}     nom=Dupont    prenom=Jean    age=30
@{nombres}      1    2    3    4    5    6    7    8    9    10
@{paires}       Alice    30    Bob    25    Charlie    40
&{scores}       Alice=85    Bob=72    Charlie=90
${age}          20
${note}         75
@{mots}         chat    chien    STOP    oiseau    poisson
&{prix}         pain=2    lait=1    fromage=8    vin=15
&{etudiants}    Alice=85    Bob=42    Charlie=67    David=91    Eve=55


*** Test Cases ***
Exercice 5
    [Documentation]    ...
    Log    ${personne}[nom]
    Log    ${personne['age']}
    Log    ${personne.age}

Exercice 6
    [Documentation]    ...
    Afficher Personne    &{personne}

Exercice 7
    [Documentation]    ...
    FOR    ${nombre}    IN    @{nombres}
        Log    ${nombre}
    END

Exercice 8
    [Documentation]    ...
    FOR    ${index}    IN RANGE    1    11    2
        LOG    ${index}
    END

Exercice 9
    [Documentation]    ...
    FOR    ${prenom}    ${age}    IN    @{paires}
        Log    ${prenom} a ${age} ans
    END

Exercice 10
    [Documentation]    ...
    FOR    ${score}    IN    &{scores}
        Log    ${score[0]}
    END

Exercice 11
    [Documentation]    ...
    FOR    ${prenom}    ${nom}    IN    &{scores}
        Log    ${prenom} : ${nom}
    END

Exercice 12
    [Documentation]    ...
    ${sum} =    Set Variable    ${0}
    @{values} =    Get Dictionary Values    ${scores}
    FOR    ${score}    IN    @{values}
        ${sum} =    Evaluate    ${sum} + ${score}
    END
    Log    Total: ${sum}

Exercice 13
    [Documentation]    ...
    IF    ${age} >= 18    Log    Majeur    ELSE    Log    Mineur

Exercice 14
    [Documentation]    ...
    IF    ${note} >= 90
        Log    Excellent
    ELSE IF    ${note} >= 70
        Log    Bien
    ELSE IF    ${note} >= 50
        Log    Passable
    ELSE
        Log    Échec
    END

Exercice 15
    [Documentation]    ...
    ${current_age} =    Set Variable    ${25}
    ${permis} =    Set Variable    ${True}
    IF    ${age} >= 18 and ${permis}
        ${peut_conduire} =    Set Variable    Oui
    ELSE
        ${peut_conduire} =    Set Variable    Non
    END

Exercice 16
    [Documentation]    ...
    FOR    ${nombre}    IN    @{nombres}
        IF    ${nombre} % 2 != 0    CONTINUE
        Log    ${nombre}
    END

Exercice 17
    [Documentation]    ...
    FOR    ${item}    IN    @{mots}
        IF    '${item}' == 'STOP'    BREAK
        Log    ${item}
    END

Exercice 18
    [Documentation]    ...
    ${nombres_18} =    Create List    5    12    3    18    7    25    9    30
    @{grands} =    Create List
    FOR    ${nombre}    IN    @{nombres_18}
        IF    ${nombre} > 10    Append To List    ${grands}    ${nombre}
    END
    Log    ${grands}

Exercice 19
    [Documentation]    ...
    FOR    ${article}    ${value}    IN    &{prix}
        IF    ${value} < 5    CONTINUE
        ${nouveau_prix} =    Evaluate    ${value} * 0.9
        Set To Dictionary    ${prix}    ${article}=${nouveau_prix}
    END
    Log    ${prix}

Exercice 20
    [Documentation]    ...
    ${admis} =    Create List
    ${recales} =    Create List
    ${meilleur_nom} =    Set Variable    ${EMPTY}
    ${meilleur_note} =    Set Variable    ${0}

    ${sum} =    Set Variable    ${0}
    FOR    ${nom}    ${note}    IN    &{etudiants}
        IF    ${note} >= 60
            Append To List    ${admis}    ${nom}
        ELSE
            Append To List    ${recales}    ${nom}
        END

        ${sum} =    Evaluate    ${sum} + ${note}

        IF    ${meilleur_note} < ${note}
            ${meilleur_note} =    Set Variable    ${note}
            ${meilleur_nom} =    Set Variable    ${nom}
        END
    END
    ${nb_admis} =    Get Length    ${admis}
    ${liste_admis} =    Evaluate    ", ".join(${admis})

    ${nb_recales} =    Get Length    ${recales}
    ${liste_recales} =    Evaluate    ", ".join(${recales})
    ${nb_etudiants} =    Evaluate    ${nb_recales} + ${nb_admis}
    ${moyenne} =    Evaluate    ${sum} / ${nb_etudiants}
    
    Log    Admis : ${nb_admis} (${liste_admis})
    Log    Recalés : ${nb_recales} (${liste_recales})
    Log    Moyenne : ${moyenne}
    Log    Major : ${meilleur_nom} (${meilleur_note})


*** Keywords ***
Afficher Personne
    [Arguments]    ${nom}
    ...    ${prenom}
    ...    ${age}
    Log    ${prenom} ${nom}, ${age} ans
