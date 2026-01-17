// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env_staging.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .env.staging
final class _EnvStaging {
  static const List<int> _enviedkeypublicKey = <int>[
    2729701341,
    1043360502,
    1618102176,
    192271794,
  ];

  static const List<int> _envieddatapublicKey = <int>[
    2729701257,
    1043360435,
    1618102259,
    192271846,
  ];

  static final String publicKey = String.fromCharCodes(
    List<int>.generate(
      _envieddatapublicKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatapublicKey[i] ^ _enviedkeypublicKey[i]),
  );

  static const List<int> _enviedkeyprivateKey = <int>[
    1991912192,
    4161622903,
    1158269922,
    2993650781,
  ];

  static const List<int> _envieddataprivateKey = <int>[
    1991912276,
    4161622834,
    1158269873,
    2993650697,
  ];

  static final String privateKey = String.fromCharCodes(
    List<int>.generate(
      _envieddataprivateKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddataprivateKey[i] ^ _enviedkeyprivateKey[i]),
  );
}
