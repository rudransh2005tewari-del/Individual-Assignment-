import sqlite3
import pandas as pd
import matplotlib.pyplot as plt

# Upload Hotel_Bookings.sqlite to Colab first.
conn = sqlite3.connect("/content/Hotel_Bookings.sqlite")
query = """SELECT h.hotel, ROUND(AVG(b.adr), 2) AS avg_rate
FROM bookings b INNER JOIN hotels h ON b.hotel_id = h.hotel_id
GROUP BY h.hotel"""
result = pd.read_sql_query(query, conn)
conn.close()
print(result)
plt.bar(result["hotel"], result["avg_rate"])
plt.title("Average Room Rate by Hotel Type")
plt.ylabel("Average Daily Rate")
plt.show()
