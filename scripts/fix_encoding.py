import os

files = ['chenil_v1', 'chenil_v2', 'chenil_v3', 'chenil_v4']

for f in files:
    input_path = f'db/dumps/{f}.sql'
    output_path = f'db/dumps/{f}_fixed.sql'
    
    # Lire en latin-1 (encodage original)
    with open(input_path, 'r', encoding='latin-1') as file:
        content = file.read()
    
    # Réécrire en UTF-8
    with open(output_path, 'w', encoding='utf-8') as file:
        file.write(content)
    
    print(f'{f}_fixed.sql créé avec succès !')