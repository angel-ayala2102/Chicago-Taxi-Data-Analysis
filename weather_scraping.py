"""Extract the historical Chicago weather table from the source HTML page."""
import pandas as pd
import requests
from bs4 import BeautifulSoup

url = 'https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html'
req = requests.get(url, timeout=30)
req.raise_for_status()
soup = BeautifulSoup(req.text, 'lxml')
table = soup.find('table', attrs={'id': 'weather_records'})
if table is None:
    raise ValueError('Weather table not found in the source HTML.')

heading_table = []
for row in table.find_all('th'):
    heading_table.append(row.text)

content = []
for row in table.find_all('tr'):
    if not row.find_all('th'):
        content.append([element.text for element in row.find_all('td')])

weather_records = pd.DataFrame(content, columns=heading_table)
print(weather_records)
