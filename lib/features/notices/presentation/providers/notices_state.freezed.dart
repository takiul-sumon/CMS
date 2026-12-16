// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesViewState {

 List<Notice> get notices; NoticeReadFilter get readFilter; NoticeCategory? get selectedCategory; String? get expandedNoticeId; Set<String> get inFlightIds; bool get isMarkingAllRead;
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesViewStateCopyWith<NoticesViewState> get copyWith => _$NoticesViewStateCopyWithImpl<NoticesViewState>(this as NoticesViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesViewState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.readFilter, _this.readFilter) || other.readFilter == _this.readFilter)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&(identical(other.expandedNoticeId, _this.expandedNoticeId) || other.expandedNoticeId == _this.expandedNoticeId)&&const DeepCollectionEquality().equals(other.inFlightIds, _this.inFlightIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead));
}


@override
int get hashCode {
  final _this = this as NoticesViewState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.readFilter,_this.selectedCategory,_this.expandedNoticeId,const DeepCollectionEquality().hash(_this.inFlightIds),_this.isMarkingAllRead);
}

@override
String toString() {
  final _this = this as NoticesViewState;
  return 'NoticesViewState(notices: ${_this.notices}, readFilter: ${_this.readFilter}, selectedCategory: ${_this.selectedCategory}, expandedNoticeId: ${_this.expandedNoticeId}, inFlightIds: ${_this.inFlightIds}, isMarkingAllRead: ${_this.isMarkingAllRead})';
}


}

/// @nodoc
abstract mixin class $NoticesViewStateCopyWith<$Res>  {
  factory $NoticesViewStateCopyWith(NoticesViewState value, $Res Function(NoticesViewState) _then) = _$NoticesViewStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeReadFilter readFilter, NoticeCategory? selectedCategory, String? expandedNoticeId, Set<String> inFlightIds, bool isMarkingAllRead
});




}
/// @nodoc
class _$NoticesViewStateCopyWithImpl<$Res>
    implements $NoticesViewStateCopyWith<$Res> {
  _$NoticesViewStateCopyWithImpl(this._self, this._then);

  final NoticesViewState _self;
  final $Res Function(NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? readFilter = null,Object? selectedCategory = freezed,Object? expandedNoticeId = freezed,Object? inFlightIds = null,Object? isMarkingAllRead = null,}) {
  return _then(NoticesViewState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,inFlightIds: null == inFlightIds ? _self.inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesViewState].
extension NoticesViewStatePatterns on NoticesViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesViewState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesViewState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> inFlightIds,  bool isMarkingAllRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeId,_that.inFlightIds,_that.isMarkingAllRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> inFlightIds,  bool isMarkingAllRead)  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState():
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeId,_that.inFlightIds,_that.isMarkingAllRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> inFlightIds,  bool isMarkingAllRead)?  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeId,_that.inFlightIds,_that.isMarkingAllRead);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesViewState extends NoticesViewState {
  const _NoticesViewState({required  List<Notice> notices, this.readFilter = NoticeReadFilter.all, this.selectedCategory, this.expandedNoticeId,  Set<String> inFlightIds = const <String>{}, this.isMarkingAllRead = false}): _notices = notices,_inFlightIds = inFlightIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeReadFilter readFilter;
@override final  NoticeCategory? selectedCategory;
@override final  String? expandedNoticeId;
 final  Set<String> _inFlightIds;
@override@JsonKey() Set<String> get inFlightIds {
  if (_inFlightIds is EqualUnmodifiableSetView) return _inFlightIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightIds);
}

@override@JsonKey() final  bool isMarkingAllRead;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesViewStateCopyWith<_NoticesViewState> get copyWith => __$NoticesViewStateCopyWithImpl<_NoticesViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesViewState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.readFilter, readFilter) || other.readFilter == readFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.inFlightIds, _inFlightIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),readFilter,selectedCategory,expandedNoticeId,const DeepCollectionEquality().hash(_inFlightIds),isMarkingAllRead);
}

@override
String toString() {
    return 'NoticesViewState(notices: $notices, readFilter: $readFilter, selectedCategory: $selectedCategory, expandedNoticeId: $expandedNoticeId, inFlightIds: $inFlightIds, isMarkingAllRead: $isMarkingAllRead)';
}


}

/// @nodoc
abstract mixin class _$NoticesViewStateCopyWith<$Res> implements $NoticesViewStateCopyWith<$Res> {
  factory _$NoticesViewStateCopyWith(_NoticesViewState value, $Res Function(_NoticesViewState) _then) = __$NoticesViewStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeReadFilter readFilter, NoticeCategory? selectedCategory, String? expandedNoticeId, Set<String> inFlightIds, bool isMarkingAllRead
});




}
/// @nodoc
class __$NoticesViewStateCopyWithImpl<$Res>
    implements _$NoticesViewStateCopyWith<$Res> {
  __$NoticesViewStateCopyWithImpl(this._self, this._then);

  final _NoticesViewState _self;
  final $Res Function(_NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? readFilter = null,Object? selectedCategory = freezed,Object? expandedNoticeId = freezed,Object? inFlightIds = null,Object? isMarkingAllRead = null,}) {
  return _then(_NoticesViewState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,inFlightIds: null == inFlightIds ? _self._inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
