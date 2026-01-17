import "package:envied/envied.dart";

part "env_staging.g.dart";

// Default gunakan .env (staging)
@Envied(name: "EnvStaging", path: ".env.staging", obfuscate: true)
abstract class EnvStaging {
  @EnviedField(varName: "PUBLIC_KEY")
  static String publicKey = _EnvStaging.publicKey;

  @EnviedField(varName: "PRIVATE_KEY")
  static String privateKey = _EnvStaging.privateKey;
}
