"""
ML classification: GC vs healthy using taxonomic profiles
Uses Random Forest with basic cross-validation
"""

import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import StratifiedKFold, cross_val_score
from sklearn.metrics import classification_report, roc_auc_score
import warnings
warnings.filterwarnings("ignore")

# ---- load data ----
tax = pd.read_csv("../results/merged/merged_taxonomy.tsv",
                   sep="\t", comment="#", index_col=0)
meta = pd.read_csv("../config/metadata.csv", index_col=0)

# species level
sp = tax[tax.index.str.contains("s__")].T
common = sp.index.intersection(meta.index)
X = sp.loc[common].values
y = meta.loc[common, "group"].values  # e.g. "GC" vs "healthy"

print(f"Samples: {len(y)}  Features: {X.shape[1]}")
print(f"Classes: {np.unique(y, return_counts=True)}")

# ---- train ----
clf = RandomForestClassifier(n_estimators=500, random_state=42)
cv = StratifiedKFold(n_splits=5, shuffle=True, random_state=42)

scores = cross_val_score(clf, X, y, cv=cv, scoring="roc_auc")
print(f"\n5-fold AUC: {scores.mean():.3f} +/- {scores.std():.3f}")

# fit on all data to get feature importances
clf.fit(X, y)
feat_imp = pd.Series(clf.feature_importances_,
                      index=sp.columns).sort_values(ascending=False)

print("\nTop 15 important species:")
print(feat_imp.head(15).to_string())

# save
feat_imp.to_csv("../results/feature_importances.csv")
print("\nSaved feature importances to ../results/feature_importances.csv")
