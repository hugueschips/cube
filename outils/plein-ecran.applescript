-- Met la fenêtre de devant de Brave en plein écran (sans effet si elle l'est déjà).
-- Attend jusqu'à 10 secondes que Brave ait ouvert une fenêtre.
tell application "System Events"
	repeat 20 times
		if exists (window 1 of process "Brave Browser") then exit repeat
		delay 0.5
	end repeat
	delay 0.5
	set value of attribute "AXFullScreen" of window 1 of process "Brave Browser" to true
end tell
