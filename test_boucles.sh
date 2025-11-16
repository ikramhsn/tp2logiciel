echo "===PARTIE 1 : Liste de tous les fichiers JPG="
echo ""
for fichier in *.jpg
do
echo "Fichier trouvé : $fichier"
done
echo ""
echo "Appuyez sur Entrée pour continuer..."
read
clear
echo "== PARTIE 2 : Compter les fichiers=="
compteur=0
for fichier in *.jpg
do
compteur=$((compteur + 1))
echo "Image $compteur : $fichier"
done
echo ""
echo "Total : $compteur image JPG trouvées"
echo ""
echo "Appuyez sur Entrée pour conttinuer..."
read 
clear
echo "===PARTIE 3 : Compter par type de fichier==="
nb_images=0
for fichier in *.jpg
do
nb_images=$((nb_images + 1))
done
nb_sequence=0
for fichier in *.fasta
do
nb_sequence=$((nb_sequence + 1))
done
echo "statistique :"
echo " images (.jpg) : $nb_images fichiers"
echo " -Séquence (.fasta) : $nb_sequences fichiers"
echo "==============================================="
total-$((nb_images +nb_sequences))
echo "Total : $total fichiers"
echo ""
echo "Appuyez sur Entrée pour conttinuer..."
read
clear
echo "===PARTIE 4 : Renommer avec numérotation==="
echo "Attention : cette partie va vraiment renommer les fichiers!"
echo ""
echo "fichiers qui seront renommés :"
ls *.jpg 2>/dev/null
echo ""
read -p "voulez-vous continuer ? (oui/non) :" confirmation
if ["$confirmation" - "oui"]; then
echo ""
echo "renommage en cour..."
echo ""
compteur=1
for fichier in *.jpg
do
nouveau_nom="photo_$(printf"%03d"$compteur).jpg"
mv "$fichier" "$nouveau_nom"
compteur-$((compteur + 1))
done
echo ""
echo "renommage terminé !"
echo ""
echo "nouveaux noms ;"
ls *.jpg
else 
echo ""
echo "renommage annulé."
fi 
echo ""
echo "Appuyez sur Entrée pour continuer..."
read
clear
echo "===PARTIE 5 : Ajouter la date aux fichiers FASTA==="
date_jour-$(date +%Y%m%d)
echo "Date du jour :$date_jour"
echo ""
echo "Fichiers FASTA actuels :"
ls *.fasta 2>/dev/null
echo ""
read -p "Ajouter la date à ces fichiers ? (oui/non) ;"confirmation
if ["$confirmation" - "oui"]; then
echo ""
echo "ajout de la date en cour..."
echo ""
date_jour=$(date +%F)
for fichier in *.fasta
do
nom_base="${fichier%.fasta}"
nouveau_nom="${nom_base}_${date_jour}.fasta"
mv "$fichier" "$nouveau_nom"
echo "$fichier → $nouveau_nom"
done
echo ""
echo "date ajoutée à tous les fichiers FASTA !"
echo ""
echo "Nouveaux noms ;"
ls *.fasta
else
echo ""
echo "opération annulée"
fi
echo ""
echo "Appuyez sur Entrée pour continuer..."
read
clear
ls
echo ""

