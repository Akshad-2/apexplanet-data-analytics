from pathlib import Path
import pandas as pd
from sqlalchemy import create_engine, text

# Locate the project and database
PROJECT_DIR = Path(__file__).resolve().parents[1]
DB_PATH = PROJECT_DIR / "data" / "superstore.db"

# Create a reusable database engine
def get_engine():
    if not DB_PATH.exists():
        raise FileNotFoundError(
            f"Database not found: {DB_PATH}"
        )

    return create_engine(
        f"sqlite:///{DB_PATH.as_posix()}"
    )

# Execute an SQL query and return a Pandas DataFrame
def run_query(query):
    engine = get_engine()

    try:
        with engine.connect() as connection:
            result = pd.read_sql_query(
                text(query),
                connection
            )
        return result
    finally:
        engine.dispose()

# Get the total number of Superstore records
def get_superstore_record_count():
    result = run_query(
        "SELECT COUNT(*) AS total_records FROM superstore"
    )
    return int(result.iloc[0]["total_records"])


# Test the utility when this file is run directly
if __name__ == "__main__":
    print("Database utility is working!")
    print(
        "Total Superstore records:",
        get_superstore_record_count()
    )
