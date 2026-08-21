#!/bin/bash
# solution.sh - The reference implementation that solves the task

# Move into the directory where this script lives
cd "$(dirname "$0")"

# Create and run the Python processing script
cat << 'EOF' > process_expenses.py
import json

# 1. Read the raw expenses from the env folder
with open("env/expenses.json", "r") as f:
    expenses = json.load(f)

category_breakdown = {}
total_spent = 0.0
high_expense_count = 0

# 2. Process each transaction
for item in expenses:
    # Auto-categorize if empty
    if not item["category"]:
        desc = item["description"].lower()
        if any(k in desc for k in ["uber", "lyft", "gas"]):
            item["category"] = "Transport"
        elif any(k in desc for k in ["netflix", "spotify", "subscription"]):
            item["category"] = "Entertainment"
        else:
            item["category"] = "Other"

    # Flag high spenders (> $50.00)
    if item["amount"] > 50.0:
        item["is_high_expense"] = True
        high_expense_count += 1
    else:
        item["is_high_expense"] = False

    # Accumulate totals
    amt = item["amount"]
    total_spent += amt
    cat = item["category"]
    category_breakdown[cat] = category_breakdown.get(cat, 0.0) + amt

# 3. Build the final summary structure
summary = {
    "total_spent": round(total_spent, 2),
    "category_breakdown": {k: round(v, 2) for k, v in category_breakdown.items()},
    "high_expense_count": high_expense_count
}

# 4. Save the output summary file
with open("summary.json", "w") as f:
    json.dump(summary, f, indent=2)

print("Expenses processed successfully!")
EOF

# Run the Python script we just generated
python3 process_expenses.py