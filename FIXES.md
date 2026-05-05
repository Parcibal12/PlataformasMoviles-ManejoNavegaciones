# FIXES
### 1. Desacoplamiento del main
Se extrajo toda la configuración de `MaterialApp` y el mapa de rutas desde `main.dart` hacia un nuevo archivo `app.dart`. Esto asegura que el `main.dart` tenga una única responsabilidad: arrancar la aplicación, cumpliendo con el principio de responsabilidad única.
* **Enlace del Commit:** [enlace del commit](https://github.com/Parcibal12/PlataformasMoviles-ManejoNavegaciones/commit/163b54e1a30d08bf4b26b3b98a187d5a3ab8466f)

### 2. Migración a arquitectura modular
Se eliminó la estructura monolítica y se dividió la aplicación en módulos funcionales independientes (`comando`, `criptografia`, `decodificador`, `inspector`).
* **Enlace del Commit:** [enlace del commit](https://github.com/Parcibal12/PlataformasMoviles-ManejoNavegaciones/commit/4a7ed25abc81a830e11d243e267318b0e530c450)

### 3. Implementación del core y bases para mvvm
Se creó un módulo compartido (`core`) para centralizar las rutas en `app_routes.dart`, eliminando los hardcoded strings en la navegación. Además, dentro de cada módulo, se separó la capa de interfaz (`presentation/pages`) de la capa lógica preparando los viewmodels (`presentation/viewmodels`), apuntando a un patrón mvvm.
* **Enlace del Commit:** [enlace del commit](https://github.com/Parcibal12/PlataformasMoviles-ManejoNavegaciones/commit/1ef48710e29771d51a66ba38652e5e4bbdf4418c)

### 4. Code style y correcciones del linter
Se aplicaron comandos nativos de SDK (`dart format` y `dart fix --apply`) para normalizar la indentación, ordenar las importaciones separando librerías externas de paquetes locales.
* **Enlace del Commit:** [enlace del commit](https://github.com/Parcibal12/PlataformasMoviles-ManejoNavegaciones/commit/8c64c4415fb7f011d4553e2839eac26eb777c751)