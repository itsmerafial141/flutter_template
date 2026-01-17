// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env_production.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .env.production
final class _EnvProduction {
  static const List<int> _enviedkeypublicKey = <int>[
    45257543,
    762046027,
    25374232,
    489176978,
  ];

  static const List<int> _envieddatapublicKey = <int>[
    45257491,
    762045966,
    25374283,
    489177030,
  ];

  static final String publicKey = String.fromCharCodes(
    List<int>.generate(
      _envieddatapublicKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatapublicKey[i] ^ _enviedkeypublicKey[i]),
  );

  static const List<int> _enviedkeyprivateKey = <int>[
    3523680742,
    2730068197,
    1108527889,
    677966091,
  ];

  static const List<int> _envieddataprivateKey = <int>[
    3523680690,
    2730068128,
    1108527938,
    677966175,
  ];

  static final String privateKey = String.fromCharCodes(
    List<int>.generate(
      _envieddataprivateKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddataprivateKey[i] ^ _enviedkeyprivateKey[i]),
  );
}
