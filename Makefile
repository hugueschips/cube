.PHONY: run

# Ouvre le jeu dans Brave, puis met la fenêtre en plein écran
run:
	open -a "Brave Browser" index.html
	@osascript outils/plein-ecran.applescript >/dev/null || echo "Plein écran impossible : autorise ton Terminal dans Réglages Système > Confidentialité et sécurité > Accessibilité, puis relance make run."
