# Malaria and Typhoid Diagnosis System

## 1. Project Description
This project is a Prolog-based disease diagnosis system that identifies possible malaria or typhoid infections based on symptoms provided by a patient.

## 2. Diseases Modelled
The system models:
- **Malaria:** Fever, chills, headache, sweating and vomiting.
- **Typhoid:** Fever, headache, abdominal pain, diarrhoea and constipation.

These diseases were selected because they share symptoms such as fever, headache and weakness, making it useful to demonstrate disease differentiation.

## 3. How the System Works
The system uses two diagnosis approaches:

- **All-Symptoms Approach:** Checks whether the patient has all the required symptoms for a disease.
- **Certainty-Factor Approach:** Calculates a confidence score based on the symptoms reported by the patient.

The system uses recursion to check symptoms and `read/1` to ask patients questions interactively.

## 4. Explanation Facility
The `explain/2` predicate displays the symptoms that contributed to a diagnosis and their certainty factors.

## 5. Limitation and Improvement
One limitation is that malaria and typhoid share several symptoms, making them difficult to distinguish using symptoms alone. This can be improved by including laboratory test results and more medically validated information.

## 6. Conclusion
The project demonstrates how Prolog uses facts, rules, recursion and certainty factors to develop a simple interactive disease diagnosis expert system.