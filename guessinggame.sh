#!/bin/bash
# guessinggame.sh : devinez le nombre de fichiers du répertoire actuel

count_files() {
  ls -1 | wc -l
}

nb_files=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while [[ $guess -ne $nb_files ]]
do
  read -p "Entrez votre réponse : " guess

  if ! [[ $guess =~ ^[0-9]+$ ]]
  then
    echo "Veuillez entrer un nombre entier positif."
    guess=-1
  elif [[ $guess -lt $nb_files ]]
  then
    echo "Trop bas ! Essayez encore."
  elif [[ $guess -gt $nb_files ]]
  then
    echo "Trop haut ! Essayez encore."
  else
    echo "Bravo ! Vous avez deviné : il y a $nb_files fichiers."
  fi
done

echo "Fin du jeu. Merci d'avoir joué !"
