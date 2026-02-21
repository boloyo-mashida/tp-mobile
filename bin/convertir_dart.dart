import 'dart:io';

void main() {
  print("1. Arabe vers Romain");
  print("2. Romain vers Arabe");
  stdout.write("Votre choix : ");
  int choix = int.parse(stdin.readLineSync()!);

  if (choix == 1) {
    stdout.write("Entrez un nombre arabe : ");
    int nombre = int.parse(stdin.readLineSync()!);
    String romain = arabeRomain(nombre);
    print("Nombre romain : $romain");
  } else if (choix == 2) {
    stdout.write("Entrez un nombre romain : ");
    String romain = stdin.readLineSync()!;
    int nombre = romainArabe(romain);
    print("Nombre arabe : $nombre");
  } else {
    print("Choix invalide.");
  }
}

// Fonction qui convertit un nombre arabe en nombre romain
String arabeRomain(int nombre) {
  List<int> valeurs = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

  List<String> symboles = [
    "M",
    "CM",
    "D",
    "CD",
    "C",
    "XC",
    "L",
    "XL",
    "X",
    "IX",
    "V",
    "IV",
    "I",
  ];

  String resultat = "";

  for (int i = 0; i < valeurs.length; i++) {
    while (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    }
  }

  return resultat;
}

// Fonction qui donne la valeur d’un symbole romain
int valeurRomaine(String symbole) {
  switch (symbole) {
    case 'I':
      return 1;
    case 'V':
      return 5;
    case 'X':
      return 10;
    case 'L':
      return 50;
    case 'C':
      return 100;
    case 'D':
      return 500;
    case 'M':
      return 1000;
    default:
      return 0;
  }
}

// Fonction qui convertit un nombre romain en nombre arabe
int romainArabe(String romain) {
  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeur1 = valeurRomaine(romain[i]);

    if (i + 1 < romain.length) {
      int valeur2 = valeurRomaine(romain[i + 1]);

      if (valeur1 < valeur2) {
        total += (valeur2 - valeur1);
        i++; // on saute le prochain caractère
      } else {
        total += valeur1;
      }
    } else {
      total += valeur1;
    }
  }

  return total;
}
