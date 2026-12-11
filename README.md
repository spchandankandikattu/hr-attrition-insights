# HR Attrition Insights

Why are employees leaving, and which differences are real rather than noise? An analysis of the IBM HR Analytics
dataset (1,470 employees) with statistical tests, a cost estimate and simple rules HR can act on.

**Tools:** Python (pandas, SciPy, scikit-learn), SQL, matplotlib/seaborn

## Approach
- Attrition rate by department, role, overtime, income band, tenure, age, travel and marital status.
- **Statistical testing** instead of eyeballing charts: chi-square + Cramer's V for categorical features,
  Mann-Whitney U for skewed numeric ones. Results table ranks every factor by p-value and effect size.
- Interaction check: overtime x income band.
- **Cost of attrition:** replacement cost estimated at 50% of annual salary (assumption stated and easy to change), split by department.
- A depth-3 decision tree to turn the findings into readable rules (e.g. "overtime + job level 1 + no stock options").
- SQL versions of the main cuts, including each employee's pay vs their role average with window functions.

## Data
IBM HR Analytics Employee Attrition & Performance (Kaggle):
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset
Save `WA_Fn-UseC_-HR-Employee-Attrition.csv` in `data/raw/`.
Note: the dataset was created by IBM data scientists for teaching - it's realistic but not a real company.

## Results
<!-- paste the main tables / charts from your run here (reports/figures has the saved charts) -->

## Recommendations
<!-- 3-4 actions from your results, each linked to a number -->

## Repo
```
notebooks/hr_attrition_analysis.ipynb
sql/hr_queries.sql
reports/figures/
```

## Run
```python
!git clone https://github.com/spchandankandikattu/hr-attrition-insights.git
%cd hr-attrition-insights
!pip install -q -r requirements.txt
```

## Author

**S P Chandan Kandikattu** - [LinkedIn](https://www.linkedin.com/in/<your-profile>)
