
% ==========================================
% MALARIA AND TYPHOID DIAGNOSIS SYSTEM
% Knowledge Representation and Reasoning
% ==========================================

% ------------------------------------------
% PART 1: FACTS
% Symptoms associated with each disease
% Each symptom has a certainty factor (CF)
% ------------------------------------------

% Malaria symptoms
symptom_cf(malaria, fever, 0.9).
symptom_cf(malaria, headache, 0.8).
symptom_cf(malaria, chills, 0.9).
symptom_cf(malaria, sweating, 0.7).
symptom_cf(malaria, vomiting, 0.6).
symptom_cf(malaria, nausea, 0.5).
symptom_cf(malaria, body_aches, 0.7).
symptom_cf(malaria, weakness, 0.5).

% Typhoid symptoms
symptom_cf(typhoid, fever, 0.9).
symptom_cf(typhoid, headache, 0.8).
symptom_cf(typhoid, abdominal_pain, 0.9).
symptom_cf(typhoid, diarrhea, 0.7).
symptom_cf(typhoid, constipation, 0.7).
symptom_cf(typhoid, weakness, 0.6).
symptom_cf(typhoid, nausea, 0.6).
symptom_cf(typhoid, loss_of_appetite, 0.7).
symptom_cf(typhoid, rash, 0.4).
symptom_cf(typhoid, vomiting, 0.5).


% ------------------------------------------
% PART 2: REQUIRED SYMPTOMS
% Approach 1: All symptoms must be present
% ------------------------------------------

required_symptoms(malaria,
                  [fever, chills, headache]).

required_symptoms(typhoid,
                  [fever, headache, abdominal_pain]).


% ------------------------------------------
% PART 3: RECURSIVE RULE
% Check whether all required symptoms
% appear in the patient's symptom list
% ------------------------------------------

all_present([], _).

all_present([H|T], PatientSymptoms) :-
    member(H, PatientSymptoms),
    all_present(T, PatientSymptoms).


% Diagnosis using ALL symptoms
diagnosis_all(PatientSymptoms, Disease) :-
    required_symptoms(Disease, Required),
    all_present(Required, PatientSymptoms).


% ------------------------------------------
% PART 4: RECURSIVE CERTAINTY CALCULATION
% Approach 2: Enough symptoms and CF score
% ------------------------------------------

% Calculate the total CF of all symptoms
total_cf(Disease, Total) :-
    findall(CF,
            symptom_cf(Disease, _, CF),
            Values),
    sum_list(Values, Total).


% Recursively calculate matched CF
matched_cf([], _, 0).

matched_cf([H|T], Disease, Total) :-
    symptom_cf(Disease, H, CF),
    matched_cf(T, Disease, Rest),
    Total is CF + Rest.

% Handle symptoms not associated with disease
matched_cf([H|T], Disease, Total) :-
    \+ symptom_cf(Disease, H, _),
    matched_cf(T, Disease, Total).


% Recursively count matched symptoms
count_matched([], _, 0).

count_matched([H|T], Disease, Count) :-
    symptom_cf(Disease, H, _),
    count_matched(T, Disease, Rest),
    Count is Rest + 1.

count_matched([H|T], Disease, Count) :-
    \+ symptom_cf(Disease, H, _),
    count_matched(T, Disease, Count).


% Calculate confidence percentage
confidence(Disease, PatientSymptoms, Percentage) :-
    matched_cf(PatientSymptoms, Disease, Matched),
    total_cf(Disease, Total),
    Total > 0,
    Percentage is (Matched / Total) * 100.


% Diagnosis using certainty factor
diagnosis_cf(PatientSymptoms, Disease, Percentage) :-
    count_matched(PatientSymptoms, Disease, Count),
    Count >= 2,
    confidence(Disease, PatientSymptoms, Percentage),
    Percentage >= 40.


% ------------------------------------------
% PART 5: EXPLANATION FACILITY
% Show symptoms responsible for diagnosis
% ------------------------------------------

explain(Disease, PatientSymptoms) :-
    write('Explanation for '),
    write(Disease),
    write(' diagnosis:'), nl,
    write('Matching symptoms:'), nl,
    explain_symptoms(PatientSymptoms, Disease).


explain_symptoms([], _).

explain_symptoms([H|T], Disease) :-
    symptom_cf(Disease, H, CF),
    write('- '),
    write(H),
    write(' (CF = '),
    write(CF),
    write(')'), nl,
    explain_symptoms(T, Disease).

explain_symptoms([H|T], Disease) :-
    \+ symptom_cf(Disease, H, _),
    explain_symptoms(T, Disease).


% ------------------------------------------
% PART 6: INTERACTIVE SYSTEM
% Ask the patient about symptoms using read/1
% ------------------------------------------

ask_symptom(Symptom) :-
    write('Do you have '),
    write(Symptom),
    write('? (yes/no): '),
    read(Answer),
    Answer = yes.


% Recursively ask about every symptom
collect_symptoms([], []).

collect_symptoms([H|T], PatientSymptoms) :-
    write('Do you have '),
    write(H),
    write('? (yes/no): '),
    read(Answer),
    ( Answer = yes ->
        PatientSymptoms = [H|Rest]
    ;
        PatientSymptoms = Rest
    ),
    collect_symptoms(T, Rest).


% List of all symptoms to ask the patient
all_symptoms([
    fever,
    headache,
    chills,
    sweating,
    vomiting,
    nausea,
    body_aches,
    weakness,
    abdominal_pain,
    diarrhea,
    constipation,
    loss_of_appetite,
    rash
]).


% ------------------------------------------
% PART 7: DISPLAY ALL-SYMPTOMS DIAGNOSIS
% ------------------------------------------

show_all_diagnosis(Symptoms) :-
    write('\n--- ALL-SYMPTOMS APPROACH ---'), nl,
    ( diagnosis_all(Symptoms, Disease) ->
        write('Possible diagnosis: '),
        write(Disease), nl
    ;
        write('No disease diagnosed using all-symptoms approach.'), nl
    ).


% ------------------------------------------
% PART 8: DISPLAY CERTAINTY DIAGNOSIS
% ------------------------------------------

show_cf_diagnosis(Symptoms) :-
    write('\n--- CERTAINTY FACTOR APPROACH ---'), nl,
    ( diagnosis_cf(Symptoms, Disease, Score) ->
        format('Possible diagnosis: ~w~n', [Disease]),
        format('Confidence score: ~2f%~n', [Score]),
        explain(Disease, Symptoms)
    ;
        write('No disease meets the certainty threshold.'), nl
    ).


% ------------------------------------------
% PART 9: MAIN PROGRAM
% ------------------------------------------

start :-
    write('==================================='), nl,
    write(' MALARIA AND TYPHOID DIAGNOSIS'), nl,
    write('==================================='), nl,
    write('Answer each question using yes. or no.'), nl,
    nl,

    all_symptoms(List),
    collect_symptoms(List, PatientSymptoms),

    write('\nYour reported symptoms: '),
    write(PatientSymptoms), nl,

    show_all_diagnosis(PatientSymptoms),
    show_cf_diagnosis(PatientSymptoms),

    write('\nPlease visit a healthcare facility'),
    write(' for proper medical testing.'), nl.
