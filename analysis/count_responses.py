"""Count responses in a local CSV file."""

import csv
from collections import Counter

# Enter the path to your local CSV file.
file_path = input("CSV file path: ").strip()

# Enter the exact name of the column you want to summarize.
column_name = input("Column name: ").strip()

try:
    with open(file_path, encoding="utf-8-sig", newline="") as file:
        reader = csv.DictReader(file)

        if not reader.fieldnames or column_name not in reader.fieldnames:
            print("Column not found. Check the column name and try again.")
        else:
            answers = Counter(
                row[column_name].strip()
                for row in reader
                if row.get(column_name, "").strip()
            )

            print(f"\nResponses for: {column_name}")
            print(f"Total non-empty responses: {sum(answers.values())}")

            for answer, count in answers.most_common():
                print(f"{answer}: {count}")

except OSError as error:
    print(f"Could not open the file: {error}")
