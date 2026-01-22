# Table Pagination

A Flutter package that provides a table pagination widget for easy navigation between pages. It helps to implement pagination in tables where you need to load data according to the offset, showing the desired amount of data in a page.

## Features

- Easy navigation between pages.
- Customizable primary color.
- Simple integration with any table or list.

## Installation

Add the following to your `pubspec.yaml` file:

```yaml
dependencies:
  table_pagination: ^1.0.0
```

Then run `flutter pub get`.

## Usage

```dart
TablePagination(
  handleIndexChange: (int pageIndex) {
    // Handle index change logic here
  },
  pageIndex: 1, // Current page index
  totalRows: 100, // Total number of rows
  limit: 10, // Number of rows per page
  kcPrimaryColor: Colors.blue, // Customize the primary color
)
```

## Contribution

Contributions are welcome! If you find a bug or want to add a new feature, please open an issue or submit a pull request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
