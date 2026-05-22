import csv

with open('personnes.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['Nom', 'Age', 'Ville'])
    writer.writerow(['Jean', '25', 'Paris'])
    writer.writerow(['Marie', '30', 'Lyon'])
    writer.writerow(['Pierre', '22', 'Marseille'])
    writer.writerow(['Sophie', '35', 'Toulouse'])

print("Fichier CSV créé !")
