import "package:freezed_annotation/freezed_annotation.dart";

part "ui_state.freezed.dart";

@freezed
class UIState<T> with _$UIState<T> {
  const UIState._();
  const factory UIState.success({required T data}) = UIStateSuccess<T>;
  const factory UIState.empty({@Default("Maaf, data masih kosong") String message}) =
      UIStateEmpty<T>;
  const factory UIState.loading() = UIStateLoading<T>;
  const factory UIState.error({
    @Default("Upps ada masalah, silahkan tunggu beberapa saat lagi") String message,
  }) = UIStateError<T>;
  const factory UIState.idle() = UIStateIdle<T>;

  bool isLoading() {
    return this is UIStateLoading<T>;
  }

  bool isSuccess() {
    return this is UIStateSuccess<T>;
  }

  bool isEmpty() {
    return this is UIStateEmpty<T>;
  }

  bool isError() {
    return this is UIStateError<T>;
  }

  bool isIdle() {
    return this is UIStateIdle<T>;
  }

  T? dataSuccess() {
    if (this is UIStateSuccess<T>) {
      return (this as UIStateSuccess<T>).data;
    }
    return null;
  }

  UIStateEnum getUIStateEnum() {
    if (this is UIStateSuccess<T>) {
      return UIStateEnum.success;
    } else if (this is UIStateEmpty<T>) {
      return UIStateEnum.empty;
    } else if (this is UIStateLoading<T>) {
      return UIStateEnum.loading;
    } else if (this is UIStateError<T>) {
      return UIStateEnum.error;
    } else {
      return UIStateEnum.idle;
    }
  }
}

enum UIStateEnum { success, empty, loading, error, idle }
