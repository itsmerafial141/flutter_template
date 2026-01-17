import "package:envied/envied.dart";

part "env_dev.g.dart";

// Default gunakan .env (development)
@Envied(name: "EnvDev", path: ".env.dev", obfuscate: true)
abstract class EnvDev {
  @EnviedField(varName: "PUBLIC_KEY")
  static String publicKey = _EnvDev.publicKey;

  @EnviedField(varName: "PRIVATE_KEY")
  static String privateKey = _EnvDev.privateKey;
}
