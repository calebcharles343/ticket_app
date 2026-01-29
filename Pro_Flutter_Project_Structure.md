#############################
mkdir -p lib/{app,core/{constants,utils,services},data/{models,repositories,datasources},presentation/{screens,widgets/{buttons,cards,shared},state}}
#############################

ticket_app/
├── lib/
│ ├── main.dart # Entry point only
│ ├── app/ # App initialization
│ │ ├── app.dart # Main App widget
│ │ ├── routes.dart # Route definitions
│ │ └── theme.dart # App theme
│ ├── core/ # Core functionalities
│ │ ├── constants/ # App constants
│ │ │ ├── app_constants.dart
│ │ │ └── route_names.dart
│ │ ├── utils/ # Utilities
│ │ │ ├── validators.dart
│ │ │ └── extensions.dart
│ │ └── services/ # External services
│ │ ├── api_service.dart
│ │ └── storage_service.dart
│ ├── data/ # Data layer
│ │ ├── models/ # Data models
│ │ │ ├── ticket.dart
│ │ │ ├── user.dart
│ │ │ └── api_response.dart
│ │ ├── repositories/ # Data repositories
│ │ │ ├── ticket_repository.dart
│ │ │ └── auth_repository.dart
│ │ └── datasources/ # Data sources
│ │ ├── local/
│ │ └── remote/
│ ├── domain/ # Business logic (optional for clean architecture)
│ │ ├── entities/ # Business entities
│ │ ├── usecases/ # Business use cases
│ │ └── repositories/ # Interface definitions
│ └── presentation/ # UI Layer
│ ├── screens/ # Full screens/pages
│ │ ├── home_screen.dart
│ │ ├── ticket_list_screen.dart
│ │ ├── ticket_detail_screen.dart
│ │ └── profile_screen.dart
│ ├── widgets/ # Reusable widgets
│ │ ├── buttons/
│ │ │ ├── primary_button.dart
│ │ │ └── icon_button.dart
│ │ ├── cards/
│ │ │ ├── ticket_card.dart
│ │ │ └── user_card.dart
│ │ └── shared/
│ │ ├── app_bar.dart
│ │ ├── drawer.dart
│ │ └── loading_indicator.dart
│ └── state/ # State management
│ ├── providers/ # Riverpod/Provider
│ ├── blocs/ # BLoC pattern
│ └── viewmodels/ # MVVM
├── test/ # Unit tests
│ ├── widget_test.dart
│ ├── repositories/
│ └── viewmodels/
└── integration_test/ # Integration tests
