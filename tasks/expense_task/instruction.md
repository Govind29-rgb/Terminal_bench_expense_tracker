# Task: Clean and Summarize Monthly Expenses

Process the raw transaction log in `env/expenses.json` by writing a Python script named `process_expenses.py` that implements these rules:

1. **Auto-Categorize:** If a transaction's `category` is empty (`""`), fill it based on its description:
   - Contains "Uber", "Lyft", or "gas" $\rightarrow$ `"Transport"`
   - Contains "Netflix", "Spotify", or "subscription" $\rightarrow$ `"Entertainment"`

2. **Flag High Spenders:** Add a boolean key `"is_high_expense"` to each item: `true` if the amount is greater than $50.00, otherwise `false`.

3. **Export Summary:** Save the final results to `summary.json` containing:
   - `total_spent`: Total sum of all transactions (rounded to 2 decimal places).
   - `category_breakdown`: A map of each category to its total sum.
   - `high_expense_count`: Total count of flagged high-expense items.