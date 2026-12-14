 Smart Expense Tracker Application

## 📝 Project Description
The **Smart Expense Tracker** is a Python-based command-line interface (CLI) application designed to help users track, manage, summarize, and visualize their daily financial expenses. The application stores transaction data in a local CSV file, allowing data to persist across different runs.

### 🚀 Key Features
- **Add Expense**: Dynamically records transactions with strict validation of inputs (dates, numerical positive amounts, and predefined categories).
- **Get Summary**: Calculates the average spending, total expenditure, and breaks down expenses by category and dates.
- **Filter Expense**: Displays detailed history filtered dynamically by specific categories (Food, Transport, Utilities, Entertainment).
- **Data Visualizations**: Uses `matplotlib` and `pandas` to generate rich statistical insights such as:
  - Bar Chart (Category-wise Spending)
  - Line Graph (Daily Spending Trend over Time)
  - Pie Chart (Percentage Contribution per Category)
  - Histogram (Distribution of Transaction Amounts)

---

## ⚙️ Setup & Installation Instructions

### 1. Prerequisites
Ensure you have Python 3.x installed along with the following required libraries:
- `pandas`
- `numpy`
- `matplotlib`
- `seaborn`

You can install them in your local environment using pip:
```bash
pip install pandas numpy matplotlib seaborn
```

### 2. Dataset Setup
The application reads from and writes to `/content/expenses.csv`. Ensure you have an `expenses.csv` file inside your workspace directory with the following column headers:
```csv
Date,Amount,Category,Description
```

---

## 💻 How to Use
1. Run the `ExpenseTracker` class cell to load and initialize the class.
2. Execute the interactive menu cell.
3. Type numbers `1` through `5` in the prompt to interactively add records, view statistics, run filters, or render visual charts.
4. Type `5` to exit safely without losing your updated data.