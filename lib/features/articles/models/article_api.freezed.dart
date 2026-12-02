// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArticleDto {

 String get id; String get title; String get summary; String get body; String get category;@JsonKey(name: 'cover_url') String get coverUrl;@JsonKey(name: 'author_name') String get authorName;@JsonKey(name: 'read_minutes') int get readMinutes;@JsonKey(name: 'published_at') DateTime get publishedAt;
/// Create a copy of ArticleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleDtoCopyWith<ArticleDto> get copyWith => _$ArticleDtoCopyWithImpl<ArticleDto>(this as ArticleDto, _$identity);

  /// Serializes this ArticleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArticleDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.readMinutes, _this.readMinutes) || other.readMinutes == _this.readMinutes)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArticleDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.summary,_this.body,_this.category,_this.coverUrl,_this.authorName,_this.readMinutes,_this.publishedAt);
}

@override
String toString() {
  final _this = this as ArticleDto;
  return 'ArticleDto(id: ${_this.id}, title: ${_this.title}, summary: ${_this.summary}, body: ${_this.body}, category: ${_this.category}, coverUrl: ${_this.coverUrl}, authorName: ${_this.authorName}, readMinutes: ${_this.readMinutes}, publishedAt: ${_this.publishedAt})';
}


}

/// @nodoc
abstract mixin class $ArticleDtoCopyWith<$Res>  {
  factory $ArticleDtoCopyWith(ArticleDto value, $Res Function(ArticleDto) _then) = _$ArticleDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String summary, String body, String category,@JsonKey(name: 'cover_url') String coverUrl,@JsonKey(name: 'author_name') String authorName,@JsonKey(name: 'read_minutes') int readMinutes,@JsonKey(name: 'published_at') DateTime publishedAt
});




}
/// @nodoc
class _$ArticleDtoCopyWithImpl<$Res>
    implements $ArticleDtoCopyWith<$Res> {
  _$ArticleDtoCopyWithImpl(this._self, this._then);

  final ArticleDto _self;
  final $Res Function(ArticleDto) _then;

/// Create a copy of ArticleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? body = null,Object? category = null,Object? coverUrl = null,Object? authorName = null,Object? readMinutes = null,Object? publishedAt = null,}) {
  return _then(ArticleDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,readMinutes: null == readMinutes ? _self.readMinutes : readMinutes // ignore: cast_nullable_to_non_nullable
as int,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleDto].
extension ArticleDtoPatterns on ArticleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleDto value)  $default,){
final _that = this;
switch (_that) {
case _ArticleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleDto value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String body,  String category, @JsonKey(name: 'cover_url')  String coverUrl, @JsonKey(name: 'author_name')  String authorName, @JsonKey(name: 'read_minutes')  int readMinutes, @JsonKey(name: 'published_at')  DateTime publishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.body,_that.category,_that.coverUrl,_that.authorName,_that.readMinutes,_that.publishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String body,  String category, @JsonKey(name: 'cover_url')  String coverUrl, @JsonKey(name: 'author_name')  String authorName, @JsonKey(name: 'read_minutes')  int readMinutes, @JsonKey(name: 'published_at')  DateTime publishedAt)  $default,) {final _that = this;
switch (_that) {
case _ArticleDto():
return $default(_that.id,_that.title,_that.summary,_that.body,_that.category,_that.coverUrl,_that.authorName,_that.readMinutes,_that.publishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String summary,  String body,  String category, @JsonKey(name: 'cover_url')  String coverUrl, @JsonKey(name: 'author_name')  String authorName, @JsonKey(name: 'read_minutes')  int readMinutes, @JsonKey(name: 'published_at')  DateTime publishedAt)?  $default,) {final _that = this;
switch (_that) {
case _ArticleDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.body,_that.category,_that.coverUrl,_that.authorName,_that.readMinutes,_that.publishedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleDto implements ArticleDto {
  const _ArticleDto({required this.id, required this.title, this.summary = '', this.body = '', this.category = '', @JsonKey(name: 'cover_url') this.coverUrl = '', @JsonKey(name: 'author_name') this.authorName = '', @JsonKey(name: 'read_minutes') this.readMinutes = 1, @JsonKey(name: 'published_at') required this.publishedAt});
  factory _ArticleDto.fromJson(Map<String, dynamic> json) => _$ArticleDtoFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  String summary;
@override@JsonKey() final  String body;
@override@JsonKey() final  String category;
@override@JsonKey(name: 'cover_url') final  String coverUrl;
@override@JsonKey(name: 'author_name') final  String authorName;
@override@JsonKey(name: 'read_minutes') final  int readMinutes;
@override@JsonKey(name: 'published_at') final  DateTime publishedAt;

/// Create a copy of ArticleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleDtoCopyWith<_ArticleDto> get copyWith => __$ArticleDtoCopyWithImpl<_ArticleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.body, body) || other.body == body)&&(identical(other.category, category) || other.category == category)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.readMinutes, readMinutes) || other.readMinutes == readMinutes)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,summary,body,category,coverUrl,authorName,readMinutes,publishedAt);
}

@override
String toString() {
    return 'ArticleDto(id: $id, title: $title, summary: $summary, body: $body, category: $category, coverUrl: $coverUrl, authorName: $authorName, readMinutes: $readMinutes, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class _$ArticleDtoCopyWith<$Res> implements $ArticleDtoCopyWith<$Res> {
  factory _$ArticleDtoCopyWith(_ArticleDto value, $Res Function(_ArticleDto) _then) = __$ArticleDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String summary, String body, String category,@JsonKey(name: 'cover_url') String coverUrl,@JsonKey(name: 'author_name') String authorName,@JsonKey(name: 'read_minutes') int readMinutes,@JsonKey(name: 'published_at') DateTime publishedAt
});




}
/// @nodoc
class __$ArticleDtoCopyWithImpl<$Res>
    implements _$ArticleDtoCopyWith<$Res> {
  __$ArticleDtoCopyWithImpl(this._self, this._then);

  final _ArticleDto _self;
  final $Res Function(_ArticleDto) _then;

/// Create a copy of ArticleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? body = null,Object? category = null,Object? coverUrl = null,Object? authorName = null,Object? readMinutes = null,Object? publishedAt = null,}) {
  return _then(_ArticleDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,readMinutes: null == readMinutes ? _self.readMinutes : readMinutes // ignore: cast_nullable_to_non_nullable
as int,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ArticleRequest {

 String get title; String get summary; String get body; String get category;
/// Create a copy of ArticleRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleRequestCopyWith<ArticleRequest> get copyWith => _$ArticleRequestCopyWithImpl<ArticleRequest>(this as ArticleRequest, _$identity);

  /// Serializes this ArticleRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArticleRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.category, _this.category) || other.category == _this.category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArticleRequest;
  return Object.hash(runtimeType,_this.title,_this.summary,_this.body,_this.category);
}

@override
String toString() {
  final _this = this as ArticleRequest;
  return 'ArticleRequest(title: ${_this.title}, summary: ${_this.summary}, body: ${_this.body}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $ArticleRequestCopyWith<$Res>  {
  factory $ArticleRequestCopyWith(ArticleRequest value, $Res Function(ArticleRequest) _then) = _$ArticleRequestCopyWithImpl;
@useResult
$Res call({
 String title, String summary, String body, String category
});




}
/// @nodoc
class _$ArticleRequestCopyWithImpl<$Res>
    implements $ArticleRequestCopyWith<$Res> {
  _$ArticleRequestCopyWithImpl(this._self, this._then);

  final ArticleRequest _self;
  final $Res Function(ArticleRequest) _then;

/// Create a copy of ArticleRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? summary = null,Object? body = null,Object? category = null,}) {
  return _then(ArticleRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleRequest].
extension ArticleRequestPatterns on ArticleRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleRequest value)  $default,){
final _that = this;
switch (_that) {
case _ArticleRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String summary,  String body,  String category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleRequest() when $default != null:
return $default(_that.title,_that.summary,_that.body,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String summary,  String body,  String category)  $default,) {final _that = this;
switch (_that) {
case _ArticleRequest():
return $default(_that.title,_that.summary,_that.body,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String summary,  String body,  String category)?  $default,) {final _that = this;
switch (_that) {
case _ArticleRequest() when $default != null:
return $default(_that.title,_that.summary,_that.body,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleRequest implements ArticleRequest {
  const _ArticleRequest({required this.title, required this.summary, required this.body, required this.category});
  factory _ArticleRequest.fromJson(Map<String, dynamic> json) => _$ArticleRequestFromJson(json);

@override final  String title;
@override final  String summary;
@override final  String body;
@override final  String category;

/// Create a copy of ArticleRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleRequestCopyWith<_ArticleRequest> get copyWith => __$ArticleRequestCopyWithImpl<_ArticleRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleRequest&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.body, body) || other.body == body)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,summary,body,category);
}

@override
String toString() {
    return 'ArticleRequest(title: $title, summary: $summary, body: $body, category: $category)';
}


}

/// @nodoc
abstract mixin class _$ArticleRequestCopyWith<$Res> implements $ArticleRequestCopyWith<$Res> {
  factory _$ArticleRequestCopyWith(_ArticleRequest value, $Res Function(_ArticleRequest) _then) = __$ArticleRequestCopyWithImpl;
@override @useResult
$Res call({
 String title, String summary, String body, String category
});




}
/// @nodoc
class __$ArticleRequestCopyWithImpl<$Res>
    implements _$ArticleRequestCopyWith<$Res> {
  __$ArticleRequestCopyWithImpl(this._self, this._then);

  final _ArticleRequest _self;
  final $Res Function(_ArticleRequest) _then;

/// Create a copy of ArticleRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? summary = null,Object? body = null,Object? category = null,}) {
  return _then(_ArticleRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
