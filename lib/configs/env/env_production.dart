import "package:envied/envied.dart";

part "env_production.g.dart";

@Envied(name: "EnvProduction", path: ".env.production", obfuscate: true)
abstract class EnvProduction {
  @EnviedField(varName: "PUBLIC_KEY")
  static String publicKey = _EnvProduction.publicKey;

  @EnviedField(varName: "PRIVATE_KEY")
  static String privateKey = _EnvProduction.privateKey;
}
