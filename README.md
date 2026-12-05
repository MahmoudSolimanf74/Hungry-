# Hungry · Food ordering app

A food ordering app built with clean architecture: browse the menu, search, filter, and manage a cart.

## Features

- Menu list with categories and search
- Product detail page with quantity selection
- Cart with running totals
- API layer with typed models, error handling and validators
- Responsive layout built from reusable widgets

## Built with

| Area | Choice |
| :--- | :--- |
| Networking | `dio`, REST API |
| State and storage | `shared_preferences` |
| UI | `google_fonts`, `gap`, `skeletonizer` loading states |
| Images | `image_picker` |

## Project layout

```
lib/
├── core/
│   ├── constants/     # api_endpoints, colors, strings
│   ├── network/       # api_service, exceptions
│   └── utils/         # helpers, validators
├── features/
│   ├── food/          # data, view, widgets
│   └── cart/
├── shared/
├── root.dart
└── main.dart
```

## Status

In progress. Checkout and order tracking are not built yet.

## Contact

Mahmoud Soliman · MahmoudSolimanf74@gmail.com
