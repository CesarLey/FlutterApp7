# Mayor de 3 Números 🔢

Una aplicación Flutter que encuentra el mayor de tres números ingresados por el usuario, desarrollada siguiendo los principios de **Clean Architecture** y **SOLID**.

## 📱 Características

- ✅ Interfaz intuitiva con Material Design 3
- ✅ Validación en tiempo real de entrada numérica
- ✅ Indicadores de progreso visual
- ✅ Gestión de estado con Cubit (BLoC pattern)
- ✅ Arquitectura limpia y modular
- ✅ Soporte para números decimales y negativos
- ✅ Animaciones y transiciones suaves
- ✅ Manejo elegante de errores

## 🏗️ Arquitectura

El proyecto sigue **Clean Architecture** con separación clara de responsabilidades:

```
lib/
├── core/                    # Elementos compartidos
│   ├── theme/              # Temas y estilos
│   └── ...
├── features/               # Funcionalidades específicas
│   └── max_numbers/       # Feature principal
│       ├── domain/        # Lógica de negocio
│       ├── data/          # Acceso a datos
│       └── presentation/  # UI y gestión de estado
│           ├── cubit/     # Estado con Cubit
│           ├── pages/     # Pantallas
│           └── widgets/   # Componentes UI
```

### Principios SOLID Aplicados

- **SRP**: Cada clase tiene una sola responsabilidad
- **OCP**: Abierto para extensión, cerrado para modificación
- **LSP**: Sustitución de interfaces sin romper funcionalidad
- **ISP**: Interfaces específicas y cohesivas
- **DIP**: Dependencias hacia abstracciones, no implementaciones

## 🚀 Tecnologías Utilizadas

- **Flutter 3.35+** - Framework de desarrollo
- **Dart 3.9+** - Lenguaje de programación
- **flutter_bloc** - Gestión de estado
- **equatable** - Comparación de objetos
- **Material Design 3** - Sistema de diseño

## 📦 Instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/tu-usuario/max_numbers_app.git
   cd max_numbers_app
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## 🎯 Uso

1. **Ingresa tres números** en los campos de texto
2. **Observa el progreso** visual mientras completas los campos
3. **Presiona "Calcular Mayor"** para obtener el resultado
4. **Ve el resultado** destacado visualmente
5. **Usa "Limpiar"** para reiniciar los campos

## 🧪 Testing

```bash
# Ejecutar tests
flutter test

# Análisis de código
flutter analyze

# Verificar formato
dart format --set-exit-if-changed .
```

## 📁 Estructura del Proyecto

### Core Layer
- **Theme**: Colores, tipografía y estilos de componentes
- **Constants**: Valores constantes de la aplicación
- **Utils**: Utilidades compartidas

### Feature Layer (max_numbers)
- **Domain**: Entities, repositories (interfaces), use cases
- **Data**: Implementaciones de repositorios, modelos, data sources
- **Presentation**: Cubit, estados, páginas y widgets

## 🎨 Diseño

- **Color primario**: `#340A6B` (Púrpura profundo)
- **Material Design 3** con componentes modernos
- **Tipografía**: Roboto con jerarquía clara
- **Animaciones**: Transiciones suaves entre estados
- **Responsive**: Adaptable a diferentes tamaños de pantalla

## 🔧 Configuración de Desarrollo

### Dependencias Principales
```yaml
dependencies:
  flutter:
    sdk: flutter
  bloc: ^9.0.1
  flutter_bloc: ^9.1.1
  equatable: ^2.0.7
```

### Comandos Útiles
```bash
# Generar build
flutter build apk

# Limpiar proyecto
flutter clean

# Actualizar dependencias
flutter pub upgrade
```

## 📝 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para más detalles.

## 👨‍💻 Autor

Desarrollado siguiendo las mejores prácticas de Flutter y Clean Architecture.

---

**¿Te gustó el proyecto?** ⭐ ¡Dale una estrella en GitHub!