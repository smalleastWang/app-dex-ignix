class ModelUtils {
  ModelUtils._();

  static T getOrDefault<T>(T? value, T defaultInstance) {
    return value ?? defaultInstance;
  }
}
