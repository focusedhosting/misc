# 🚀 Instalador Automatizado de WordPress

Script en **Bash** para desplegar una instalación funcional de **WordPress** en cuestión de minutos.  
Automatiza la instalación de dependencias, configuración de base de datos, descarga de WordPress y creación del archivo `wp-config.php`, completando además la instalación mediante **WP-CLI** sin intervención manual.

---

## 🧩 Características

- Instalación automática de **Apache**, **MySQL/MariaDB**, **PHP** y extensiones necesarias.
- Creación de base de datos y usuario con permisos adecuados.
- Descarga y configuración de WordPress de forma desatendida.
- Generación automática de claves y salts de seguridad.
- Instalación completa con **WP-CLI** (sin navegador).
- Compatible con **Debian/Ubuntu** y **CentOS/RHEL**.

---

## ⚙️ Requisitos

- Sistema operativo Linux (Debian/Ubuntu o CentOS/RHEL).
- Acceso con privilegios **root** o **sudo**.
- Conexión a Internet para descargar dependencias y WordPress.

---

## 🚧 Uso básico

```bash
sudo bash install-wp.sh
```

Por defecto, el script instalará WordPress en `/var/www/html` con los siguientes valores`:

|Variable|Valor por defecto|
|--------|--------------|
|DB_NAME |	wp_database|
|DB_USER |	wp_user|
|DB_PASS |	123456|
|SITE_URL|	http://localhost|
|ADMIN_USER|	admin|
|ADMIN_PASS|	admin123 |
|ADMIN_EMAIL|	admin@example.com |

Antes de correr el script, puedes modificar estos datos desde el fichero de configuración.

---

## 🧱 Próximas fases del roadmap

1. Configuración del Virtual Host y .htaccess.
1. Activación de módulos de Apache y optimizaciones PHP.
1. Implementación de SSL (Let's Encrypt).
1. Sistema de backups automáticos y desinstalador.
1. Interfaz interactiva (whiptail/dialog) y soporte multi-sitio.

---

## 📜 Licencia

Este proyecto se distribuye bajo la licencia MIT.
Eres libre de usarlo, modificarlo y compartirlo con fines personales o comerciales.

Felipe M. <philbone@focused.cl>
Versión: v0.2-beta
