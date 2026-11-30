# Text Similarity API - Dart/Flutter Client

Text Similarity compares two text strings and calculates their percentage match score. It returns case-insensitive and case-sensitive similarity scores plus the count and proportion of differing words.

[![pub package](https://img.shields.io/pub/v/apiverve_textsimilarity.svg)](https://pub.dev/packages/apiverve_textsimilarity)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Text Similarity API](https://apiverve.com/marketplace/textsimilarity?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_textsimilarity: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_textsimilarity/apiverve_textsimilarity.dart';

void main() async {
  final client = TextsimilarityClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'text1': 'I\'m so excited that tomorrow is going to be sunny! Can\'t wait!',
      'text2': 'We\'re pretty excited about the weather tomorrow. It\'s going to be sunny!'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "similarity": 45.83,
    "similarityCaseSensitive": 47.22,
    "semanticSimilarity": 88.33,
    "difference": {
      "count": 7,
      "percentage": 58.33
    }
  }
}
```

## API Reference

- **API Home:** [Text Similarity API](https://apiverve.com/marketplace/textsimilarity?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/textsimilarity](https://docs.apiverve.com/ref/textsimilarity?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
