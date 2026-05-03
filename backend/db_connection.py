from cassandra.cluster import Cluster

cluster = Cluster(["127.0.0.1"])
session = cluster.connect("hotel_app")

rows = session.execute("SELECT * FROM hotel")

for row in rows:
    print(row.name, row.city)