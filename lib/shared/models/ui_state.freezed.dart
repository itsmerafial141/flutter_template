// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UIState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UIState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UIState<$T>()';
}


}

/// @nodoc
class $UIStateCopyWith<T,$Res>  {
$UIStateCopyWith(UIState<T> _, $Res Function(UIState<T>) __);
}


/// Adds pattern-matching-related methods to [UIState].
extension UIStatePatterns<T> on UIState<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UIStateSuccess<T> value)?  success,TResult Function( UIStateEmpty<T> value)?  empty,TResult Function( UIStateLoading<T> value)?  loading,TResult Function( UIStateError<T> value)?  error,TResult Function( UIStateIdle<T> value)?  idle,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UIStateSuccess() when success != null:
return success(_that);case UIStateEmpty() when empty != null:
return empty(_that);case UIStateLoading() when loading != null:
return loading(_that);case UIStateError() when error != null:
return error(_that);case UIStateIdle() when idle != null:
return idle(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UIStateSuccess<T> value)  success,required TResult Function( UIStateEmpty<T> value)  empty,required TResult Function( UIStateLoading<T> value)  loading,required TResult Function( UIStateError<T> value)  error,required TResult Function( UIStateIdle<T> value)  idle,}){
final _that = this;
switch (_that) {
case UIStateSuccess():
return success(_that);case UIStateEmpty():
return empty(_that);case UIStateLoading():
return loading(_that);case UIStateError():
return error(_that);case UIStateIdle():
return idle(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UIStateSuccess<T> value)?  success,TResult? Function( UIStateEmpty<T> value)?  empty,TResult? Function( UIStateLoading<T> value)?  loading,TResult? Function( UIStateError<T> value)?  error,TResult? Function( UIStateIdle<T> value)?  idle,}){
final _that = this;
switch (_that) {
case UIStateSuccess() when success != null:
return success(_that);case UIStateEmpty() when empty != null:
return empty(_that);case UIStateLoading() when loading != null:
return loading(_that);case UIStateError() when error != null:
return error(_that);case UIStateIdle() when idle != null:
return idle(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T data)?  success,TResult Function( String message)?  empty,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function()?  idle,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UIStateSuccess() when success != null:
return success(_that.data);case UIStateEmpty() when empty != null:
return empty(_that.message);case UIStateLoading() when loading != null:
return loading();case UIStateError() when error != null:
return error(_that.message);case UIStateIdle() when idle != null:
return idle();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T data)  success,required TResult Function( String message)  empty,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function()  idle,}) {final _that = this;
switch (_that) {
case UIStateSuccess():
return success(_that.data);case UIStateEmpty():
return empty(_that.message);case UIStateLoading():
return loading();case UIStateError():
return error(_that.message);case UIStateIdle():
return idle();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T data)?  success,TResult? Function( String message)?  empty,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function()?  idle,}) {final _that = this;
switch (_that) {
case UIStateSuccess() when success != null:
return success(_that.data);case UIStateEmpty() when empty != null:
return empty(_that.message);case UIStateLoading() when loading != null:
return loading();case UIStateError() when error != null:
return error(_that.message);case UIStateIdle() when idle != null:
return idle();case _:
  return null;

}
}

}

/// @nodoc


class UIStateSuccess<T> extends UIState<T> {
  const UIStateSuccess({required this.data}): super._();
  

 final  T data;

/// Create a copy of UIState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UIStateSuccessCopyWith<T, UIStateSuccess<T>> get copyWith => _$UIStateSuccessCopyWithImpl<T, UIStateSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UIStateSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'UIState<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $UIStateSuccessCopyWith<T,$Res> implements $UIStateCopyWith<T, $Res> {
  factory $UIStateSuccessCopyWith(UIStateSuccess<T> value, $Res Function(UIStateSuccess<T>) _then) = _$UIStateSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$UIStateSuccessCopyWithImpl<T,$Res>
    implements $UIStateSuccessCopyWith<T, $Res> {
  _$UIStateSuccessCopyWithImpl(this._self, this._then);

  final UIStateSuccess<T> _self;
  final $Res Function(UIStateSuccess<T>) _then;

/// Create a copy of UIState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(UIStateSuccess<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class UIStateEmpty<T> extends UIState<T> {
  const UIStateEmpty({this.message = 'Maaf, data masih kosong'}): super._();
  

@JsonKey() final  String message;

/// Create a copy of UIState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UIStateEmptyCopyWith<T, UIStateEmpty<T>> get copyWith => _$UIStateEmptyCopyWithImpl<T, UIStateEmpty<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UIStateEmpty<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UIState<$T>.empty(message: $message)';
}


}

/// @nodoc
abstract mixin class $UIStateEmptyCopyWith<T,$Res> implements $UIStateCopyWith<T, $Res> {
  factory $UIStateEmptyCopyWith(UIStateEmpty<T> value, $Res Function(UIStateEmpty<T>) _then) = _$UIStateEmptyCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$UIStateEmptyCopyWithImpl<T,$Res>
    implements $UIStateEmptyCopyWith<T, $Res> {
  _$UIStateEmptyCopyWithImpl(this._self, this._then);

  final UIStateEmpty<T> _self;
  final $Res Function(UIStateEmpty<T>) _then;

/// Create a copy of UIState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(UIStateEmpty<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UIStateLoading<T> extends UIState<T> {
  const UIStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UIStateLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UIState<$T>.loading()';
}


}




/// @nodoc


class UIStateError<T> extends UIState<T> {
  const UIStateError({this.message = 'Upps ada masalah, silahkan tunggu beberapa saat lagi'}): super._();
  

@JsonKey() final  String message;

/// Create a copy of UIState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UIStateErrorCopyWith<T, UIStateError<T>> get copyWith => _$UIStateErrorCopyWithImpl<T, UIStateError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UIStateError<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UIState<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $UIStateErrorCopyWith<T,$Res> implements $UIStateCopyWith<T, $Res> {
  factory $UIStateErrorCopyWith(UIStateError<T> value, $Res Function(UIStateError<T>) _then) = _$UIStateErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$UIStateErrorCopyWithImpl<T,$Res>
    implements $UIStateErrorCopyWith<T, $Res> {
  _$UIStateErrorCopyWithImpl(this._self, this._then);

  final UIStateError<T> _self;
  final $Res Function(UIStateError<T>) _then;

/// Create a copy of UIState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(UIStateError<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UIStateIdle<T> extends UIState<T> {
  const UIStateIdle(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UIStateIdle<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UIState<$T>.idle()';
}


}




// dart format on
