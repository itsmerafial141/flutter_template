// ignore_for_file: constant_identifier_names

enum HeaderType {
  DEFAULT(
    id: "DEFAULT",
    name: "Default",
    data: {"Content-Type": "application/json", "Accept": "application/json"},
  ),
  FORM_DATA(
    id: "FORM_DATA",
    name: "Form Data",
    data: {"Content-Type": "multipart/form-data", "Accept": "application/json"},
  ),
  URL_ENCODED(
    id: "URL_ENCODED",
    name: "Url Encoded",
    data: {"Content-Type": "application/x-www-form-urlencoded", "Accept": "application/json"},
  ),
  CUSTOM(id: "CUSTOM", name: "Custom", data: {});

  final String id;
  final String name;
  final Map<String, String> data;

  const HeaderType({required this.id, required this.name, required this.data});

  bool get isDefault => this == HeaderType.DEFAULT;
  bool get isFormData => this == HeaderType.FORM_DATA;
  bool get isUrlEncoded => this == HeaderType.URL_ENCODED;
  bool get isCustom => this == HeaderType.CUSTOM;
}
