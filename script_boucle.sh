echo "===PARTIE 1 : Liste de tous les fichiers JPG==="
echo ""
for fichier in *.jpg
do
echo "Fichier trouvé : $fichier"
done
echo ""
echo  "Appuyez sur Entrée pour continner ... "
read
clear
echo "===PARTIE 2 : Compter les fichiers==="
compteur=0
for fichier in *.jpg
do
compteur=$((compteur+ 1))
echo "Image $compteur : $fichier"
done
echo ""
echo "Total : $compteur images JPG trouvées"
echo ""
echo "Appuyez sur Entrée pour continuer ... "
read
clear
echo "===PARTIE 3 : Compter par type de fichier==="
nb_images=0
for fichier in *.jpg
do
nb_images=$((nb_images+1))
done
nb_sequences=0
for fichier in *.fasta
do
nb_sequences=$((nb_sequences+1))
done
echo "Statistiques :"
echo "Image (.jpg) : $nb_images fichiers"
echo "Sèquences (.fasta) : $nb_sequences fichiers"
echo "============================================="
total=$((nb_images + nb_sequences))
echo "Total : $total fichiers"
echo ""
echo "Appuyez sur Entrée pour continuer..."
read
clear
echo "===PARTIE 4 : Renommer avec numératation==="
echo "ATTENTION : Cette partie va VRAIMENT renommer les fichiers !"
echo ""
echo "Fichiers qui seront renommés :"
ls *.jpg 2>/dev/null
echo ""
read -p "Voulez vous countinuer ? (oui/non) : " confirmation
if [ "$confirmation" = "oui" ]; then
echo ""
echo "Renommage en cours..."
echo ""
compteur=1
for  fichier in *.jpg
do
nouvean_nom="photo_$(printf"%03d"$compteur).jpg"
mv "$fichier" "$nouvean_nom"
echo "$fichier → $nouveau nom"
compteur=$((compteur+1))
done
echo ""
echo "Renommage terminé !"
echo ""
echo "Nouveaux noms :"
ls *.jpg
else
echo ""
echo "Renommage annulé."
fi
echo ""
echo "Appuyez sur Entrée pour continuer ... "
read
clear
echo "===Ajouter la date aux fichiers FASTA==="
date_jour=$(date +%Y%m%d)
echo "Date du jour : $date_jour"
echo ""
echo "Fichiers FASTA actuels :"
ls *.fasta 2>/dev/null
echo ""
read -p "Ajouter la date à ces fichiers ? (oui/non) : " confirmation
if [ "$confirmation" = "oui" ]; then
echo ""
echo "Ajout de la date en cours ... "
echo ""
for fichier in *.fasta
do
nom_base="$(fichier%.fasta)"
nouveau_nom="${nom_base}_${date_jour}.fasta"
mv "$fichier" "$nouveau_nom"
echo "$fichier → $nouveau_nom"
done
echo ""
echo "Date ajoutée a tous les fichiers FASTA!"
echo ""
echo "Nouveaux noms :"
ls *.fasta
else
echo ""
echo "Opération annulée."
fi
echo ""
echo "Appuyez sur Entrée pour continuer ..."
read
clear
echo "Tous les fichiers dans le dossier :"
echo ""
ls -lh
echo ""
echo "Nombre total de fichiers : $(ls -l / ws-l)"
echo ""