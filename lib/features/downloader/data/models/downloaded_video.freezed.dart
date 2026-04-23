// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'downloaded_video.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadedVideo {

 String get sourceUrl; String get filePath; DateTime get downloadedAt; VideoMetadata get metadata; bool get convertedToAudio;
/// Create a copy of DownloadedVideo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadedVideoCopyWith<DownloadedVideo> get copyWith => _$DownloadedVideoCopyWithImpl<DownloadedVideo>(this as DownloadedVideo, _$identity);

  /// Serializes this DownloadedVideo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadedVideo&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.downloadedAt, downloadedAt) || other.downloadedAt == downloadedAt)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.convertedToAudio, convertedToAudio) || other.convertedToAudio == convertedToAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sourceUrl,filePath,downloadedAt,metadata,convertedToAudio);

@override
String toString() {
  return 'DownloadedVideo(sourceUrl: $sourceUrl, filePath: $filePath, downloadedAt: $downloadedAt, metadata: $metadata, convertedToAudio: $convertedToAudio)';
}


}

/// @nodoc
abstract mixin class $DownloadedVideoCopyWith<$Res>  {
  factory $DownloadedVideoCopyWith(DownloadedVideo value, $Res Function(DownloadedVideo) _then) = _$DownloadedVideoCopyWithImpl;
@useResult
$Res call({
 String sourceUrl, String filePath, DateTime downloadedAt, VideoMetadata metadata, bool convertedToAudio
});


$VideoMetadataCopyWith<$Res> get metadata;

}
/// @nodoc
class _$DownloadedVideoCopyWithImpl<$Res>
    implements $DownloadedVideoCopyWith<$Res> {
  _$DownloadedVideoCopyWithImpl(this._self, this._then);

  final DownloadedVideo _self;
  final $Res Function(DownloadedVideo) _then;

/// Create a copy of DownloadedVideo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceUrl = null,Object? filePath = null,Object? downloadedAt = null,Object? metadata = null,Object? convertedToAudio = null,}) {
  return _then(_self.copyWith(
sourceUrl: null == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,downloadedAt: null == downloadedAt ? _self.downloadedAt : downloadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as VideoMetadata,convertedToAudio: null == convertedToAudio ? _self.convertedToAudio : convertedToAudio // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DownloadedVideo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoMetadataCopyWith<$Res> get metadata {
  
  return $VideoMetadataCopyWith<$Res>(_self.metadata, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloadedVideo].
extension DownloadedVideoPatterns on DownloadedVideo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadedVideo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadedVideo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadedVideo value)  $default,){
final _that = this;
switch (_that) {
case _DownloadedVideo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadedVideo value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadedVideo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceUrl,  String filePath,  DateTime downloadedAt,  VideoMetadata metadata,  bool convertedToAudio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadedVideo() when $default != null:
return $default(_that.sourceUrl,_that.filePath,_that.downloadedAt,_that.metadata,_that.convertedToAudio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceUrl,  String filePath,  DateTime downloadedAt,  VideoMetadata metadata,  bool convertedToAudio)  $default,) {final _that = this;
switch (_that) {
case _DownloadedVideo():
return $default(_that.sourceUrl,_that.filePath,_that.downloadedAt,_that.metadata,_that.convertedToAudio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceUrl,  String filePath,  DateTime downloadedAt,  VideoMetadata metadata,  bool convertedToAudio)?  $default,) {final _that = this;
switch (_that) {
case _DownloadedVideo() when $default != null:
return $default(_that.sourceUrl,_that.filePath,_that.downloadedAt,_that.metadata,_that.convertedToAudio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadedVideo implements DownloadedVideo {
  const _DownloadedVideo({required this.sourceUrl, required this.filePath, required this.downloadedAt, required this.metadata, this.convertedToAudio = false});
  factory _DownloadedVideo.fromJson(Map<String, dynamic> json) => _$DownloadedVideoFromJson(json);

@override final  String sourceUrl;
@override final  String filePath;
@override final  DateTime downloadedAt;
@override final  VideoMetadata metadata;
@override@JsonKey() final  bool convertedToAudio;

/// Create a copy of DownloadedVideo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadedVideoCopyWith<_DownloadedVideo> get copyWith => __$DownloadedVideoCopyWithImpl<_DownloadedVideo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadedVideoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadedVideo&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.downloadedAt, downloadedAt) || other.downloadedAt == downloadedAt)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.convertedToAudio, convertedToAudio) || other.convertedToAudio == convertedToAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sourceUrl,filePath,downloadedAt,metadata,convertedToAudio);

@override
String toString() {
  return 'DownloadedVideo(sourceUrl: $sourceUrl, filePath: $filePath, downloadedAt: $downloadedAt, metadata: $metadata, convertedToAudio: $convertedToAudio)';
}


}

/// @nodoc
abstract mixin class _$DownloadedVideoCopyWith<$Res> implements $DownloadedVideoCopyWith<$Res> {
  factory _$DownloadedVideoCopyWith(_DownloadedVideo value, $Res Function(_DownloadedVideo) _then) = __$DownloadedVideoCopyWithImpl;
@override @useResult
$Res call({
 String sourceUrl, String filePath, DateTime downloadedAt, VideoMetadata metadata, bool convertedToAudio
});


@override $VideoMetadataCopyWith<$Res> get metadata;

}
/// @nodoc
class __$DownloadedVideoCopyWithImpl<$Res>
    implements _$DownloadedVideoCopyWith<$Res> {
  __$DownloadedVideoCopyWithImpl(this._self, this._then);

  final _DownloadedVideo _self;
  final $Res Function(_DownloadedVideo) _then;

/// Create a copy of DownloadedVideo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceUrl = null,Object? filePath = null,Object? downloadedAt = null,Object? metadata = null,Object? convertedToAudio = null,}) {
  return _then(_DownloadedVideo(
sourceUrl: null == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,downloadedAt: null == downloadedAt ? _self.downloadedAt : downloadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as VideoMetadata,convertedToAudio: null == convertedToAudio ? _self.convertedToAudio : convertedToAudio // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DownloadedVideo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoMetadataCopyWith<$Res> get metadata {
  
  return $VideoMetadataCopyWith<$Res>(_self.metadata, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}

// dart format on
