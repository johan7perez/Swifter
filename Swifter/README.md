# SwiftUI Advanced Navigation Mastery

Este repositorio es un proyecto autodidacta diseñado para explorar, implementar y dominar **todas las arquitecturas y mejores prácticas de navegación en SwiftUI** (iOS 16+). 

Para darle un contexto real, la aplicación simula el esqueleto de una plataforma tipo "Uber Eats" que maneja dos roles principales dentro de la misma app: **Consumidores** y **Locales/Restaurantes**. Esto obliga al proyecto a implementar diferentes paradigmas de navegación de forma modular y escalable.

## Objetivo del Proyecto
Dejar atrás el obsoleto `NavigationView` y el enrutamiento acoplado a las vistas, implementando en su lugar una **navegación basada en datos** (Data-Driven Navigation) separando la lógica de enrutamiento (Routers/Coordinators) de la Interfaz de Usuario.

## Arquitectura y Navegación Implementada

El proyecto utiliza un enfoque **Feature-Based** (Basado en Funcionalidades) e implementa los siguientes tipos de navegación de SwiftUI:

* **Enrutamiento Raíz (App State):** Intercambio dinámico de vistas base (Root Views) basado en el estado de la sesión y el rol del usuario (Auth -> Selección de Rol -> App Principal).
* **`NavigationStack` + `NavigationPath`:** Utilizado en el **Flujo de Autenticación**. Ideal para flujos lineales y profundos (Login -> Registro -> Recuperación), permitiendo volver a la raíz (pop-to-root) programáticamente.
* **Transiciones Modales (`.fullScreenCover`):** Utilizado para el **Flujo de Selección de Rol**, forzando al usuario a tomar una decisión antes de entrar al contenido principal.
* **`TabView` con Stacks Independientes:** Utilizado en el **Flujo del Consumidor**. Estándar de la industria para apps de consumo, permite navegar profundamente en una pestaña sin perder el estado de las demás.
* **`NavigationSplitView`:** Utilizado en el **Flujo del Local/Restaurante**. Perfecto para crear interfaces tipo "Dashboard" de administración que se adaptan a pantallas grandes (iPad/Mac Catalyst) con barras laterales.
* **Navegación Secundaria:** Uso estratégico de `.sheet`, `.alert` y `.confirmationDialog` para flujos efímeros y validaciones.

## Estructura del Proyecto

```text
├── App/                # Punto de entrada y Coordinador de Estado global
├── Core/               # Protocolos de navegación y modelos base
│   ├── Navigation/
│   └── Models/
├── Features/           # Módulos independientes por funcionalidad
│   ├── Authentication/
│   ├── RoleSelection/
│   ├── Consumer/       # Navegación TabView
│   └── Restaurant/     # Navegación SplitView
└── Shared/             # Componentes UI reutilizables

```

## 🛠 Requisitos

* iOS 16.0+ / iPadOS 16.0+
* Xcode 15.0+
* Swift 5.9+

## Próximos Pasos (Roadmap)

* [ ] Configurar el punto de entrada (`AppEntry`) y el Gestor de Estado (`AppCoordinator`).
* [ ] Implementar el Router base para el `NavigationPath`.
* [ ] Construir el flujo de Autenticación simulado.
* [ ] Construir el TabView del Consumidor.
* [ ] Construir el SplitView del Restaurante.

---

*Proyecto creado con fines de aprendizaje y dominio de las APIs modernas de SwiftUI.*
