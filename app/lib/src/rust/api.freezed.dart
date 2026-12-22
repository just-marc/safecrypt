// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SafeCryptError {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SafeCryptError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SafeCryptError()';
}


}

/// @nodoc
class $SafeCryptErrorCopyWith<$Res>  {
$SafeCryptErrorCopyWith(SafeCryptError _, $Res Function(SafeCryptError) __);
}


/// Adds pattern-matching-related methods to [SafeCryptError].
extension SafeCryptErrorPatterns on SafeCryptError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SafeCryptError_BadPassphrase value)?  badPassphrase,TResult Function( SafeCryptError_Io value)?  io,TResult Function( SafeCryptError_Age value)?  age,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SafeCryptError_BadPassphrase() when badPassphrase != null:
return badPassphrase(_that);case SafeCryptError_Io() when io != null:
return io(_that);case SafeCryptError_Age() when age != null:
return age(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SafeCryptError_BadPassphrase value)  badPassphrase,required TResult Function( SafeCryptError_Io value)  io,required TResult Function( SafeCryptError_Age value)  age,}){
final _that = this;
switch (_that) {
case SafeCryptError_BadPassphrase():
return badPassphrase(_that);case SafeCryptError_Io():
return io(_that);case SafeCryptError_Age():
return age(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SafeCryptError_BadPassphrase value)?  badPassphrase,TResult? Function( SafeCryptError_Io value)?  io,TResult? Function( SafeCryptError_Age value)?  age,}){
final _that = this;
switch (_that) {
case SafeCryptError_BadPassphrase() when badPassphrase != null:
return badPassphrase(_that);case SafeCryptError_Io() when io != null:
return io(_that);case SafeCryptError_Age() when age != null:
return age(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  badPassphrase,TResult Function( String field0)?  io,TResult Function( String field0)?  age,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SafeCryptError_BadPassphrase() when badPassphrase != null:
return badPassphrase();case SafeCryptError_Io() when io != null:
return io(_that.field0);case SafeCryptError_Age() when age != null:
return age(_that.field0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  badPassphrase,required TResult Function( String field0)  io,required TResult Function( String field0)  age,}) {final _that = this;
switch (_that) {
case SafeCryptError_BadPassphrase():
return badPassphrase();case SafeCryptError_Io():
return io(_that.field0);case SafeCryptError_Age():
return age(_that.field0);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  badPassphrase,TResult? Function( String field0)?  io,TResult? Function( String field0)?  age,}) {final _that = this;
switch (_that) {
case SafeCryptError_BadPassphrase() when badPassphrase != null:
return badPassphrase();case SafeCryptError_Io() when io != null:
return io(_that.field0);case SafeCryptError_Age() when age != null:
return age(_that.field0);case _:
  return null;

}
}

}

/// @nodoc


class SafeCryptError_BadPassphrase extends SafeCryptError {
  const SafeCryptError_BadPassphrase(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SafeCryptError_BadPassphrase);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SafeCryptError.badPassphrase()';
}


}




/// @nodoc


class SafeCryptError_Io extends SafeCryptError {
  const SafeCryptError_Io(this.field0): super._();
  

 final  String field0;

/// Create a copy of SafeCryptError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SafeCryptError_IoCopyWith<SafeCryptError_Io> get copyWith => _$SafeCryptError_IoCopyWithImpl<SafeCryptError_Io>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SafeCryptError_Io&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field0);
}

@override
String toString() {
    return 'SafeCryptError.io(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $SafeCryptError_IoCopyWith<$Res> implements $SafeCryptErrorCopyWith<$Res> {
  factory $SafeCryptError_IoCopyWith(SafeCryptError_Io value, $Res Function(SafeCryptError_Io) _then) = _$SafeCryptError_IoCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$SafeCryptError_IoCopyWithImpl<$Res>
    implements $SafeCryptError_IoCopyWith<$Res> {
  _$SafeCryptError_IoCopyWithImpl(this._self, this._then);

  final SafeCryptError_Io _self;
  final $Res Function(SafeCryptError_Io) _then;

/// Create a copy of SafeCryptError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(SafeCryptError_Io(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SafeCryptError_Age extends SafeCryptError {
  const SafeCryptError_Age(this.field0): super._();
  

 final  String field0;

/// Create a copy of SafeCryptError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SafeCryptError_AgeCopyWith<SafeCryptError_Age> get copyWith => _$SafeCryptError_AgeCopyWithImpl<SafeCryptError_Age>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SafeCryptError_Age&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field0);
}

@override
String toString() {
    return 'SafeCryptError.age(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $SafeCryptError_AgeCopyWith<$Res> implements $SafeCryptErrorCopyWith<$Res> {
  factory $SafeCryptError_AgeCopyWith(SafeCryptError_Age value, $Res Function(SafeCryptError_Age) _then) = _$SafeCryptError_AgeCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$SafeCryptError_AgeCopyWithImpl<$Res>
    implements $SafeCryptError_AgeCopyWith<$Res> {
  _$SafeCryptError_AgeCopyWithImpl(this._self, this._then);

  final SafeCryptError_Age _self;
  final $Res Function(SafeCryptError_Age) _then;

/// Create a copy of SafeCryptError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(SafeCryptError_Age(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
