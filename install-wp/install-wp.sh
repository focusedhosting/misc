#!/usr/bin/env bash
# ==========================================
# Instalador automatizado de WordPress (borrador base)
# Fases 1 y 2: Dependencias + Instalación completa de WP
# ==========================================

set -e  # detener ejecución en errores
set -u  # error en variables no definidas

### ==============================
### CONFIGURACIÓN PREDETERMINADA
### ==============================
DB_NAME="wp_database"
DB_USER="wp_user"
DB_PASS="123456"
WP_PATH="/var/www/html"
SITE_URL="http://localhost"
SITE_TITLE="Mi Sitio WordPress"
ADMIN_USER="admin"
ADMIN_PASS="admin123"
ADMIN_EMAIL="admin@example.com"

### ==============================
### FUNCIONES AUXILIARES
### ==============================

check_root() {
    if [ "$EUID" -ne 0 ]; then
        echo "❌ Este script debe ejecutarse como root o con sudo."
        exit 1
    fi
}

detect_os() {
    if [ -f /etc/debian_version ]; then
        OS="debian"
        PKG_MANAGER="apt"
    elif [ -f /etc/redhat-release ]; then
        OS="redhat"
        PKG_MANAGER="dnf"
    else
        echo "❌ Sistema operativo no soportado."
        exit 1
    fi
    echo "🔍 Sistema detectado: $OS"
}

install_dependencies() {
    echo ""
    echo "=== Instalando dependencias base ==="
    if [ "$PKG_MANAGER" == "apt" ]; then
        apt update -y
        apt install -y apache2 mysql-server wget unzip curl \
                       php php-mysql php-xml php-gd php-curl php-zip php-mbstring php-intl
    else
        dnf install -y httpd mariadb-server wget unzip curl \
                       php php-mysqlnd php-xml php-gd php-curl php-zip php-mbstring php-intl
    fi

    systemctl enable apache2 2>/dev/null || systemctl enable httpd
    systemctl enable mysql || systemctl enable mariadb

    systemctl start apache2 2>/dev/null || systemctl start httpd
    systemctl start mysql || systemctl start mariadb

    echo "✔️ Dependencias instaladas y servicios iniciados"
}

create_database() {
    echo ""
    echo "=== Creando base de datos y usuario ==="
    mysql <<EOF
CREATE DATABASE IF NOT EXISTS ${DB_NAME};
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
EOF
    echo "✔️ Base de datos configurada"
}

download_wordpress() {
    echo ""
    echo "=== Descargando WordPress ==="
    mkdir -p "$WP_PATH"
    cd "$WP_PATH" || exit 1

    wget -q https://wordpress.org/latest.tar.gz
    tar -xzf latest.tar.gz --strip-components=1
    rm latest.tar.gz

    chown -R www-data:www-data "$WP_PATH"
    echo "✔️ WordPress descargado en $WP_PATH"
}

configure_wp_config() {
    echo ""
    echo "=== Configurando wp-config.php ==="
    cp wp-config-sample.php wp-config.php

    sed -i "s/database_name_here/${DB_NAME}/" wp-config.php
    sed -i "s/username_here/${DB_USER}/" wp-config.php
    sed -i "s/password_here/${DB_PASS}/" wp-config.php

    # Añadir salts de seguridad dinámicamente
    echo "🔑 Añadiendo claves de seguridad..."
    curl -s https://api.wordpress.org/secret-key/1.1/salt/ > salts.txt
    sed -i '/AUTH_KEY/d;/SECURE_AUTH_KEY/d;/LOGGED_IN_KEY/d;/NONCE_KEY/d;/AUTH_SALT/d;/SECURE_AUTH_SALT/d;/LOGGED_IN_SALT/d;/NONCE_SALT/d' wp-config.php
    sed -i '/#@-/r salts.txt' wp-config.php
    rm salts.txt
    echo "✔️ wp-config.php configurado"
}

install_wp_cli() {
    echo ""
    echo "=== Instalando WP-CLI ==="
    if ! command -v wp &>/dev/null; then
        curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
        chmod +x wp-cli.phar
        mv wp-cli.phar /usr/local/bin/wp
        echo "✔️ WP-CLI instalado"
    else
        echo "WP-CLI ya está instalado"
    fi
}

install_wordpress() {
    echo ""
    echo "=== Instalando WordPress (WP-CLI) ==="
    cd "$WP_PATH" || exit 1
    sudo -u www-data wp core install \
        --url="$SITE_URL" \
        --title="$SITE_TITLE" \
        --admin_user="$ADMIN_USER" \
        --admin_password="$ADMIN_PASS" \
        --admin_email="$ADMIN_EMAIL"
    echo "✔️ Instalación de WordPress completada"
}

show_summary() {
    echo ""
    echo "====================================="
    echo "✅ WordPress instalado correctamente"
    echo "📁 Ruta: $WP_PATH"
    echo "🌐 URL: $SITE_URL"
    echo "👤 Admin: $ADMIN_USER"
    echo "🔑 Contraseña: $ADMIN_PASS"
    echo "====================================="
}

### ==============================
### EJECUCIÓN PRINCIPAL
### ==============================
main() {
    check_root
    detect_os
    install_dependencies
    create_database
    download_wordpress
    configure_wp_config
    install_wp_cli
    install_wordpress
    show_summary
}

main "$@"
