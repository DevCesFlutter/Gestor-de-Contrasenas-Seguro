# Access Pass 🔑

Aplicación de gestión de accesos desarrollada en **Flutter**.  
Permite guardar claves y credenciales de forma **segura** usando:

- **Hive** para almacenamiento local persistente
- **AES Encryption** para cifrado de datos sensibles
- **Patrón de desbloqueo** como capa adicional de seguridad

## Características principales

- 📂 Guardado de credenciales en almacenamiento local.
- 🔒 Cifrado AES integrado para proteger datos sensibles.
- 🔑 Desbloqueo mediante patrón de seguridad.
- 📋 Lista interactiva para visualizar y gestionar claves guardadas.

## Flujo de uso

1. El usuario abre la aplicación.
2. Se solicita el **patrón de desbloqueo**.
3. Una vez validado, se muestra la lista de claves almacenadas.
4. El usuario puede:
   - Añadir nuevas credenciales.
   - Ver las guardadas.
   - Editarlas o eliminarlas.
