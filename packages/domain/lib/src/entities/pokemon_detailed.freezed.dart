// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_detailed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonDetailed {

 String get name; String get id; int get height; List<String> get imagesUrls; int get weight; List<PokemonType> get types;
/// Create a copy of PokemonDetailed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonDetailedCopyWith<PokemonDetailed> get copyWith => _$PokemonDetailedCopyWithImpl<PokemonDetailed>(this as PokemonDetailed, _$identity);

  /// Serializes this PokemonDetailed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailed&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.height, height) || other.height == height)&&const DeepCollectionEquality().equals(other.imagesUrls, imagesUrls)&&(identical(other.weight, weight) || other.weight == weight)&&const DeepCollectionEquality().equals(other.types, types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,id,height,const DeepCollectionEquality().hash(imagesUrls),weight,const DeepCollectionEquality().hash(types));

@override
String toString() {
  return 'PokemonDetailed(name: $name, id: $id, height: $height, imagesUrls: $imagesUrls, weight: $weight, types: $types)';
}


}

/// @nodoc
abstract mixin class $PokemonDetailedCopyWith<$Res>  {
  factory $PokemonDetailedCopyWith(PokemonDetailed value, $Res Function(PokemonDetailed) _then) = _$PokemonDetailedCopyWithImpl;
@useResult
$Res call({
 String name, String id, int height, List<String> imagesUrls, int weight, List<PokemonType> types
});




}
/// @nodoc
class _$PokemonDetailedCopyWithImpl<$Res>
    implements $PokemonDetailedCopyWith<$Res> {
  _$PokemonDetailedCopyWithImpl(this._self, this._then);

  final PokemonDetailed _self;
  final $Res Function(PokemonDetailed) _then;

/// Create a copy of PokemonDetailed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = null,Object? height = null,Object? imagesUrls = null,Object? weight = null,Object? types = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,imagesUrls: null == imagesUrls ? _self.imagesUrls : imagesUrls // ignore: cast_nullable_to_non_nullable
as List<String>,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonType>,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonDetailed].
extension PokemonDetailedPatterns on PokemonDetailed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonDetailed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonDetailed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonDetailed value)  $default,){
final _that = this;
switch (_that) {
case _PokemonDetailed():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonDetailed value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonDetailed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String id,  int height,  List<String> imagesUrls,  int weight,  List<PokemonType> types)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonDetailed() when $default != null:
return $default(_that.name,_that.id,_that.height,_that.imagesUrls,_that.weight,_that.types);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String id,  int height,  List<String> imagesUrls,  int weight,  List<PokemonType> types)  $default,) {final _that = this;
switch (_that) {
case _PokemonDetailed():
return $default(_that.name,_that.id,_that.height,_that.imagesUrls,_that.weight,_that.types);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String id,  int height,  List<String> imagesUrls,  int weight,  List<PokemonType> types)?  $default,) {final _that = this;
switch (_that) {
case _PokemonDetailed() when $default != null:
return $default(_that.name,_that.id,_that.height,_that.imagesUrls,_that.weight,_that.types);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonDetailed implements PokemonDetailed {
  const _PokemonDetailed({required this.name, required this.id, required this.height, required final  List<String> imagesUrls, required this.weight, required final  List<PokemonType> types}): _imagesUrls = imagesUrls,_types = types;
  factory _PokemonDetailed.fromJson(Map<String, dynamic> json) => _$PokemonDetailedFromJson(json);

@override final  String name;
@override final  String id;
@override final  int height;
 final  List<String> _imagesUrls;
@override List<String> get imagesUrls {
  if (_imagesUrls is EqualUnmodifiableListView) return _imagesUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imagesUrls);
}

@override final  int weight;
 final  List<PokemonType> _types;
@override List<PokemonType> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}


/// Create a copy of PokemonDetailed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonDetailedCopyWith<_PokemonDetailed> get copyWith => __$PokemonDetailedCopyWithImpl<_PokemonDetailed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonDetailedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonDetailed&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.height, height) || other.height == height)&&const DeepCollectionEquality().equals(other._imagesUrls, _imagesUrls)&&(identical(other.weight, weight) || other.weight == weight)&&const DeepCollectionEquality().equals(other._types, _types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,id,height,const DeepCollectionEquality().hash(_imagesUrls),weight,const DeepCollectionEquality().hash(_types));

@override
String toString() {
  return 'PokemonDetailed(name: $name, id: $id, height: $height, imagesUrls: $imagesUrls, weight: $weight, types: $types)';
}


}

/// @nodoc
abstract mixin class _$PokemonDetailedCopyWith<$Res> implements $PokemonDetailedCopyWith<$Res> {
  factory _$PokemonDetailedCopyWith(_PokemonDetailed value, $Res Function(_PokemonDetailed) _then) = __$PokemonDetailedCopyWithImpl;
@override @useResult
$Res call({
 String name, String id, int height, List<String> imagesUrls, int weight, List<PokemonType> types
});




}
/// @nodoc
class __$PokemonDetailedCopyWithImpl<$Res>
    implements _$PokemonDetailedCopyWith<$Res> {
  __$PokemonDetailedCopyWithImpl(this._self, this._then);

  final _PokemonDetailed _self;
  final $Res Function(_PokemonDetailed) _then;

/// Create a copy of PokemonDetailed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = null,Object? height = null,Object? imagesUrls = null,Object? weight = null,Object? types = null,}) {
  return _then(_PokemonDetailed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,imagesUrls: null == imagesUrls ? _self._imagesUrls : imagesUrls // ignore: cast_nullable_to_non_nullable
as List<String>,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonType>,
  ));
}


}

// dart format on
