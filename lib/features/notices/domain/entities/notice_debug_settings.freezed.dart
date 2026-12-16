// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_debug_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeDebugSettings {

 int get fetchDelayMs; bool get failNextLoadOnce; bool get failNextSaveOnce; bool get simulateEmptyResponse;
/// Create a copy of NoticeDebugSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeDebugSettingsCopyWith<NoticeDebugSettings> get copyWith => _$NoticeDebugSettingsCopyWithImpl<NoticeDebugSettings>(this as NoticeDebugSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeDebugSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeDebugSettings&&(identical(other.fetchDelayMs, _this.fetchDelayMs) || other.fetchDelayMs == _this.fetchDelayMs)&&(identical(other.failNextLoadOnce, _this.failNextLoadOnce) || other.failNextLoadOnce == _this.failNextLoadOnce)&&(identical(other.failNextSaveOnce, _this.failNextSaveOnce) || other.failNextSaveOnce == _this.failNextSaveOnce)&&(identical(other.simulateEmptyResponse, _this.simulateEmptyResponse) || other.simulateEmptyResponse == _this.simulateEmptyResponse));
}


@override
int get hashCode {
  final _this = this as NoticeDebugSettings;
  return Object.hash(runtimeType,_this.fetchDelayMs,_this.failNextLoadOnce,_this.failNextSaveOnce,_this.simulateEmptyResponse);
}

@override
String toString() {
  final _this = this as NoticeDebugSettings;
  return 'NoticeDebugSettings(fetchDelayMs: ${_this.fetchDelayMs}, failNextLoadOnce: ${_this.failNextLoadOnce}, failNextSaveOnce: ${_this.failNextSaveOnce}, simulateEmptyResponse: ${_this.simulateEmptyResponse})';
}


}

/// @nodoc
abstract mixin class $NoticeDebugSettingsCopyWith<$Res>  {
  factory $NoticeDebugSettingsCopyWith(NoticeDebugSettings value, $Res Function(NoticeDebugSettings) _then) = _$NoticeDebugSettingsCopyWithImpl;
@useResult
$Res call({
 int fetchDelayMs, bool failNextLoadOnce, bool failNextSaveOnce, bool simulateEmptyResponse
});




}
/// @nodoc
class _$NoticeDebugSettingsCopyWithImpl<$Res>
    implements $NoticeDebugSettingsCopyWith<$Res> {
  _$NoticeDebugSettingsCopyWithImpl(this._self, this._then);

  final NoticeDebugSettings _self;
  final $Res Function(NoticeDebugSettings) _then;

/// Create a copy of NoticeDebugSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fetchDelayMs = null,Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? simulateEmptyResponse = null,}) {
  return _then(NoticeDebugSettings(
fetchDelayMs: null == fetchDelayMs ? _self.fetchDelayMs : fetchDelayMs // ignore: cast_nullable_to_non_nullable
as int,failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,simulateEmptyResponse: null == simulateEmptyResponse ? _self.simulateEmptyResponse : simulateEmptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeDebugSettings].
extension NoticeDebugSettingsPatterns on NoticeDebugSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeDebugSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeDebugSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeDebugSettings value)  $default,){
final _that = this;
switch (_that) {
case _NoticeDebugSettings():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeDebugSettings value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeDebugSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int fetchDelayMs,  bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmptyResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeDebugSettings() when $default != null:
return $default(_that.fetchDelayMs,_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmptyResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int fetchDelayMs,  bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmptyResponse)  $default,) {final _that = this;
switch (_that) {
case _NoticeDebugSettings():
return $default(_that.fetchDelayMs,_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmptyResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int fetchDelayMs,  bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmptyResponse)?  $default,) {final _that = this;
switch (_that) {
case _NoticeDebugSettings() when $default != null:
return $default(_that.fetchDelayMs,_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmptyResponse);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeDebugSettings extends NoticeDebugSettings {
  const _NoticeDebugSettings({this.fetchDelayMs = 5000, this.failNextLoadOnce = false, this.failNextSaveOnce = false, this.simulateEmptyResponse = false}): super._();
  

@override@JsonKey() final  int fetchDelayMs;
@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;
@override@JsonKey() final  bool simulateEmptyResponse;

/// Create a copy of NoticeDebugSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeDebugSettingsCopyWith<_NoticeDebugSettings> get copyWith => __$NoticeDebugSettingsCopyWithImpl<_NoticeDebugSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeDebugSettings&&(identical(other.fetchDelayMs, fetchDelayMs) || other.fetchDelayMs == fetchDelayMs)&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.simulateEmptyResponse, simulateEmptyResponse) || other.simulateEmptyResponse == simulateEmptyResponse));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fetchDelayMs,failNextLoadOnce,failNextSaveOnce,simulateEmptyResponse);
}

@override
String toString() {
    return 'NoticeDebugSettings(fetchDelayMs: $fetchDelayMs, failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, simulateEmptyResponse: $simulateEmptyResponse)';
}


}

/// @nodoc
abstract mixin class _$NoticeDebugSettingsCopyWith<$Res> implements $NoticeDebugSettingsCopyWith<$Res> {
  factory _$NoticeDebugSettingsCopyWith(_NoticeDebugSettings value, $Res Function(_NoticeDebugSettings) _then) = __$NoticeDebugSettingsCopyWithImpl;
@override @useResult
$Res call({
 int fetchDelayMs, bool failNextLoadOnce, bool failNextSaveOnce, bool simulateEmptyResponse
});




}
/// @nodoc
class __$NoticeDebugSettingsCopyWithImpl<$Res>
    implements _$NoticeDebugSettingsCopyWith<$Res> {
  __$NoticeDebugSettingsCopyWithImpl(this._self, this._then);

  final _NoticeDebugSettings _self;
  final $Res Function(_NoticeDebugSettings) _then;

/// Create a copy of NoticeDebugSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fetchDelayMs = null,Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? simulateEmptyResponse = null,}) {
  return _then(_NoticeDebugSettings(
fetchDelayMs: null == fetchDelayMs ? _self.fetchDelayMs : fetchDelayMs // ignore: cast_nullable_to_non_nullable
as int,failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,simulateEmptyResponse: null == simulateEmptyResponse ? _self.simulateEmptyResponse : simulateEmptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
