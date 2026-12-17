# flutterflow-services-kit
Modular Dart Custom Actions and Widgets for service marketplace apps built with FlutterFlow.
# FlutterFlow Services Kit

[![License: MIT](https://shields.io)](https://opensource.org)
[![FlutterFlow](https://shields.io)](https://flutterflow.io)
[![Dart](https://shields.io)](https://dart.dev)

An open-source collection of reusable **Custom Actions** and **Custom Widgets** written in Dart, designed to accelerate the development of multi-category service marketplace applications in FlutterFlow.

## Features
- **Multi-Criteria Service Filtering:** Filter service listings dynamically by category, subcategory, and city/location.
- **Scheduling & Availability Helpers:** Clean date and time validation utilities for booking independent providers.
- **Modular Architecture:** Zero proprietary dependencies; drop directly into any FlutterFlow project.

## Folder Structure
```text
├── lib/
│   ├── custom_actions/    # Business logic, filtering, and data validation
│   └── custom_widgets/    # Reusable UI components
├── LICENSE                # MIT License
└── README.md
```

## Installation in FlutterFlow
1. Open your project in **FlutterFlow** and go to **Custom Code** > **Custom Actions** (or **Custom Widgets**).
2. Create a new action and match the parameter names and return types defined at the top of each `.dart` file in this repository.
3. Copy and paste the Dart code, click **Save**, and compile to verify dependencies.

## Contributing
Contributions, bug reports, and new utility actions for the FlutterFlow community are welcome. Feel free to open an issue or submit a pull request.

## License
Distributed under the **MIT License**. See `LICENSE` for more information.
