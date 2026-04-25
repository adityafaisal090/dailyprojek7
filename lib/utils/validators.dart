int? tryParseInt(String? value) {
  if (value == null) return null;
  final trimmed = value.trim();
  if (trimmed.isEmpty) return null;
  return int.tryParse(trimmed);
}

String? requiredTextValidator(String? value, {String message = 'Wajib diisi'}) {
  if (value == null || value.trim().isEmpty) return message;
  return null;
}

String? requiredIntValidator(String? value,
    {String emptyMessage = 'Wajib diisi', String invalidMessage = 'Harus angka'}) {
  if (value == null || value.trim().isEmpty) return emptyMessage;
  if (int.tryParse(value.trim()) == null) return invalidMessage;
  return null;
}
