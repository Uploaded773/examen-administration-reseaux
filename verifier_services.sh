for nom in frontend database; do
    etat=$(docker inspect --format '{{.State.Status}}' "$nom") || etat="inconnu"

	if [ "$etat" = "running" ]; then
	     echo "[OK] Le conteneur $nom fonctionne normalement."
	else
	     echo "$(date -Is) [ALERTE] Conteneur $nom : etat $etat." >> /var/log/examen_alertes.log
	fi
done
