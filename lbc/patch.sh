#!/usr/bin/env bash
# Marque Le Bon Contact appliquée sur les sources de RustDesk (licence AGPL-3.0) avant compilation.
# Exécuté à la racine du dépôt : bash lbc/patch.sh
set -euo pipefail
APP="LBC-Remote"   # sans espace : les commandes d'installation Windows (sc, reg, taskkill) ne mettent pas le nom entre guillemets
COMP="Le Bon Contact"
SERVER="erp.le-bon.contact"
KEY="3qM8Ge9UOXI6lq74Gj8WgexvaCWcg9iE6R0173XNtNM="
API="https://rd.le-bon.contact"
URL="https://le-bon.contact"

# nom de l'application (valeur par défaut de APP_NAME : fenêtres, service, dossiers)
sed -i -e "s|RwLock::new(\"RustDesk\".to_owned())|RwLock::new(\"${APP}\".to_owned())|" libs/hbb_common/src/config.rs
grep -n "APP_NAME: RwLock" libs/hbb_common/src/config.rs

# métadonnées de l'exécutable
for f in Cargo.toml libs/portable/Cargo.toml; do
  sed -i -e "s|description = \"RustDesk Remote Desktop\"|description = \"${APP}\"|" \
         -e "s|ProductName = \"RustDesk\"|ProductName = \"${APP}\"|" \
         -e "s|FileDescription = \"RustDesk Remote Desktop\"|FileDescription = \"${APP}\"|" \
         -e "s|Purslane Tech Pte. Ltd.|${COMP}|" -e "s|Purslane Ltd|${COMP}|" "$f"
done
sed -i -e "s|const APP_PREFIX: \&str = \"rustdesk\";|const APP_PREFIX: \&str = \"${APP}\";|" libs/portable/src/main.rs
sed -i -e "s|\"RustDesk Remote Desktop\"|\"${APP}\"|" -e "s|\"RustDesk\"|\"${APP}\"|" \
       -e "s|Purslane Tech Pte. Ltd.|${COMP}|" -e "s|Purslane Ltd|${COMP}|" flutter/windows/runner/Runner.rc
sed -i -e "s|Purslane Tech Pte. Ltd.|${COMP}|" -e "s|Purslane Ltd|${COMP}|" src/main.rs flutter/lib/desktop/pages/desktop_setting_page.dart

# textes visibles : toutes les langues et le titre des onglets
find ./src/lang -name "*.rs" -exec sed -i -e "s|RustDesk|${APP}|g" {} \;
sed -i -e "s|\"RustDesk\",|\"${APP}\",|" flutter/lib/desktop/widgets/tabbar_widget.dart

# le nom contient une espace : les commandes de registre doivent être entre guillemets
sed -i -e 's|reg add {}|reg add \\\"{}\\\"|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\.{ext} /f|reg add \\\"HKEY_CLASSES_ROOT\\\\.{ext}\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\.{ext}\\\\DefaultIcon /f|reg add \\\"HKEY_CLASSES_ROOT\\\\.{ext}\\\\DefaultIcon\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\.{ext}\\\\shell /f|reg add \\\"HKEY_CLASSES_ROOT\\\\.{ext}\\\\shell\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\.{ext}\\\\shell\\\\open /f|reg add \\\"HKEY_CLASSES_ROOT\\\\.{ext}\\\\shell\\\\open\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\.{ext}\\\\shell\\\\open\\\\command|reg add \\\"HKEY_CLASSES_ROOT\\\\.{ext}\\\\shell\\\\open\\\\command\\\"|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\{ext} /f|reg add \\\"HKEY_CLASSES_ROOT\\\\{ext}\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\{ext}\\\\shell /f|reg add \\\"HKEY_CLASSES_ROOT\\\\{ext}\\\\shell\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\{ext}\\\\shell\\\\open /f|reg add \\\"HKEY_CLASSES_ROOT\\\\{ext}\\\\shell\\\\open\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg add HKEY_CLASSES_ROOT\\\\{ext}\\\\shell\\\\open\\\\command /f|reg add \\\"HKEY_CLASSES_ROOT\\\\{ext}\\\\shell\\\\open\\\\command\\\" /f|' src/platform/windows.rs
sed -i -e 's|{subkey}|\\\"{subkey}\\\"|' src/platform/windows.rs
sed -i -e 's|reg delete HKEY_CLASSES_ROOT\\\\.{ext} /f|reg delete \\\"HKEY_CLASSES_ROOT\\\\.{ext}\\\" /f|' src/platform/windows.rs
sed -i -e 's|reg delete HKEY_CLASSES_ROOT\\\\{ext} /f|reg delete \\\"HKEY_CLASSES_ROOT\\\\{ext}\\\" /f|' src/platform/windows.rs

# liens
sed -i -e "s|launchUrl(Uri.parse('https://rustdesk.com'));|launchUrl(Uri.parse('${URL}'));|" flutter/lib/common.dart
sed -i -e "s|launchUrlString('https://rustdesk.com');|launchUrlString('${URL}');|" flutter/lib/desktop/pages/desktop_setting_page.dart
sed -i -e "s|https://rustdesk.com/download|${URL}|" flutter/lib/desktop/pages/desktop_home_page.dart src/ui/index.tis
# aucune mise à jour proposée depuis les serveurs RustDesk
sed -i -e 's|updateUrl.isNotEmpty|false|' flutter/lib/desktop/pages/desktop_home_page.dart

# serveur Le Bon Contact par défaut (identifiants, relais, clé publique, API)
sed -i -e "s|rs-ny.rustdesk.com|${SERVER}|" libs/hbb_common/src/config.rs
sed -i -e "s|OeVuKk5nlHiXp+APNn0Y3pC1Iwpwn44JGqrQCsWqmBw=|${KEY}|" libs/hbb_common/src/config.rs
sed -i -e "s|https://admin.rustdesk.com|${API}|" src/common.rs
grep -n "RENDEZVOUS_SERVERS\|RS_PUB_KEY" libs/hbb_common/src/config.rs | head -3

# couleurs Le Bon Contact (or / bleu marine) : thème, en-tête du gestionnaire de connexion
sed -i -e "s|Color(0xFF0071FF)|Color(0xFFB98F1F)|" -e "s|Color(0x770071FF)|Color(0x77B98F1F)|" -e "s|Color(0xAA0071FF)|Color(0xAAB98F1F)|" \
       -e "s|Color(0xFF2C8CFF)|Color(0xFF1A3158)|" -e "s|Color(0xFF00B6F0)|Color(0xFFC9A227)|" flutter/lib/common.dart
sed -i -e "s|Color(0xff00bfe1)|Color(0xff1A3158)|" -e "s|Color(0xff0071ff)|Color(0xff10213F)|" flutter/lib/desktop/pages/server_page.dart
grep -n "B98F1F" flutter/lib/common.dart | head -3
grep -n "10213F" flutter/lib/desktop/pages/server_page.dart | head -2

# icônes et logo
python3 -m pip install --quiet pillow
python3 lbc/icons.py
echo "marque LBC appliquée"
