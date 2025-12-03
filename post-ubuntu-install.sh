#!/bin/bash

# Liste der zu überprüfenden Pakete
PACKAGES=("git" "vim" "wget")

# Funktion zur Überprüfung und Installation von Paketen
install_packages() {
    echo "Überprüfe und installiere benötigte Pakete..."

    # Aktualisiere die Paketliste (optional, aber empfohlen)
    sudo apt-get update -qq

    # Überprüfe jedes Paket und installiere es, falls nicht vorhanden
    for pkg in "${PACKAGES[@]}"; do
        if ! dpkg -s "$pkg" >/dev/null 2>&1; then
            echo "Paket $pkg ist nicht installiert. Installiere..."
            sudo apt-get install -y "$pkg"
        else
            echo "Paket $pkg ist bereits installiert."
        fi
    done
}

install_snap() {
	echo "Installiere snap packages..."
	sudo snap install "$1"
}

install_mcreator() {
	echo "Downloading mcreator"
	wget https://github.com/MCreator/MCreator/releases/download/2025.3.45720/MCreator.2025.3.Linux.64bit.tar.gz
	echo "Extracting mcreator"
	tar xf MCreator.2025.3.Linux.64bit.tar.gz
	rm MCreator.2025.3.Linux.64bit.tar.gz
	mkdir -p ~/apps
	mv MCreator20253 ~/apps
}

# Funktion zum Herunterladen und Installieren einer .deb-Datei
install_deb_package() {
    local url="$1"
    local deb_file=$(basename "$url")

    echo "Lade .deb-Paket von $url herunter..."
    wget -q "$url" -O "$deb_file"

    if [ -f "$deb_file" ]; then
        echo "Installiere $deb_file..."
        sudo dpkg -i "$deb_file"

        # Behebe Abhängigkeiten (falls nötig)
        sudo apt-get install -f -y
    else
        echo "Fehler: Die Datei $deb_file konnte nicht heruntergeladen werden."
        exit 1
    fi
}

# Hauptskript
main() {
    # Installiere benötigte Pakete
    install_packages

		# Installiere snap packages
		install_snap scratux

    # Beispiel-URL für eine .deb-Datei (ersetze dies mit deiner gewünschten URL)
    # DEB_URL="https://example.com/path/to/package.deb"

    # Installiere das .deb-Paket
    # install_deb_package "$DEB_URL"

		# install mcreator
		install_mcreator

    echo "Skript abgeschlossen."
}

# Starte das Hauptskript
main
