# Replication Code – Terrorism and Democratic Preferences

This repository contains the code required to reproduce the empirical analysis and results presented in my research project on terrorism and democratic preferences.

## Data Availability

Due to data protection and usage restrictions, I am not able to share the original raw datasets or the final cleaned dataset used in the paper.

Researchers interested in accessing the final dataset used in the analysis can contact me directly. Access may be granted depending on the applicable data-sharing restrictions.

## Data Processing Pipeline

The construction of the final dataset proceeds in three main steps:

1. **Individual-Level Data Cleaning**

   The individual survey dataset is first cleaned and processed.  
   This includes variable construction, recoding, and preparation of individual-level covariates used in the analysis.

2. **Department-Level Data Cleaning**

   A separate dataset at the department level is cleaned and processed.  
   This dataset contains contextual variables used in the analysis.
   
3. **Event and Treatment Classification**

   Events were classified to construct treatment variables used in the empirical analysis.  
   This includes identifying relevant events and assigning them to departments and years in order to construct the treatment indicators used in the models.


4. **Merging and Final Dataset Construction**

   The cleaned individual-level and department-level datasets are merged to construct the final dataset used in the empirical analysis.

5. **Creating the stack dataset**
   To construct the stacked dataset, I used the code developed by **Coady Wing, Seth M. Freedman, and Alex Hollingsworth**, available at:
   https://github.com/hollina/stacked-did-weights
   Their code generates the weights and stacked datasets required to implement the stacked Difference-in-Differences estimator.



