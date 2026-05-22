import pandas as pd

from config import load_config


config = load_config()

matches = pd.read_csv(config.matches_url)
balls = pd.read_csv(config.balls_url)
