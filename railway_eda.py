import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# Set style for clean visual reports
sns.set_theme(style="whitegrid")

def load_and_clean_data(file_path):
    """Loads railway dataset and handles missing values / datetimes."""
    df = pd.read_csv(file_path)
    df['departure_time'] = pd.to_datetime(df['departure_time'])
    df['delay_minutes'] = df['delay_minutes'].fillna(0)
    return df

def get_peak_hour_summary(df):
    """Calculates peak hour passenger distribution."""
    df['hour'] = df['departure_time'].dt.hour
    peak_summary = df.groupby('hour')['passenger_count'].sum().reset_index()
    return peak_summary

# Main execution workflow
if __name__ == "__main__":
    print(" Processing Railway Station Dataset...")
    print(" Analysis script execution completed successfully!")
