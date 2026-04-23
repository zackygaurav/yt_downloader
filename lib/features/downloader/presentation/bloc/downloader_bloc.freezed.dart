// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'downloader_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DownloaderEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloaderEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DownloaderEvent()';
}


}

/// @nodoc
class $DownloaderEventCopyWith<$Res>  {
$DownloaderEventCopyWith(DownloaderEvent _, $Res Function(DownloaderEvent) __);
}


/// Adds pattern-matching-related methods to [DownloaderEvent].
extension DownloaderEventPatterns on DownloaderEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UrlChanged value)?  urlChanged,TResult Function( _ConvertToAudioChanged value)?  convertToAudioChanged,TResult Function( _DownloadRequested value)?  downloadRequested,TResult Function( _ResetRequested value)?  resetRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UrlChanged() when urlChanged != null:
return urlChanged(_that);case _ConvertToAudioChanged() when convertToAudioChanged != null:
return convertToAudioChanged(_that);case _DownloadRequested() when downloadRequested != null:
return downloadRequested(_that);case _ResetRequested() when resetRequested != null:
return resetRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UrlChanged value)  urlChanged,required TResult Function( _ConvertToAudioChanged value)  convertToAudioChanged,required TResult Function( _DownloadRequested value)  downloadRequested,required TResult Function( _ResetRequested value)  resetRequested,}){
final _that = this;
switch (_that) {
case _UrlChanged():
return urlChanged(_that);case _ConvertToAudioChanged():
return convertToAudioChanged(_that);case _DownloadRequested():
return downloadRequested(_that);case _ResetRequested():
return resetRequested(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UrlChanged value)?  urlChanged,TResult? Function( _ConvertToAudioChanged value)?  convertToAudioChanged,TResult? Function( _DownloadRequested value)?  downloadRequested,TResult? Function( _ResetRequested value)?  resetRequested,}){
final _that = this;
switch (_that) {
case _UrlChanged() when urlChanged != null:
return urlChanged(_that);case _ConvertToAudioChanged() when convertToAudioChanged != null:
return convertToAudioChanged(_that);case _DownloadRequested() when downloadRequested != null:
return downloadRequested(_that);case _ResetRequested() when resetRequested != null:
return resetRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String url)?  urlChanged,TResult Function( bool value)?  convertToAudioChanged,TResult Function()?  downloadRequested,TResult Function()?  resetRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UrlChanged() when urlChanged != null:
return urlChanged(_that.url);case _ConvertToAudioChanged() when convertToAudioChanged != null:
return convertToAudioChanged(_that.value);case _DownloadRequested() when downloadRequested != null:
return downloadRequested();case _ResetRequested() when resetRequested != null:
return resetRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String url)  urlChanged,required TResult Function( bool value)  convertToAudioChanged,required TResult Function()  downloadRequested,required TResult Function()  resetRequested,}) {final _that = this;
switch (_that) {
case _UrlChanged():
return urlChanged(_that.url);case _ConvertToAudioChanged():
return convertToAudioChanged(_that.value);case _DownloadRequested():
return downloadRequested();case _ResetRequested():
return resetRequested();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String url)?  urlChanged,TResult? Function( bool value)?  convertToAudioChanged,TResult? Function()?  downloadRequested,TResult? Function()?  resetRequested,}) {final _that = this;
switch (_that) {
case _UrlChanged() when urlChanged != null:
return urlChanged(_that.url);case _ConvertToAudioChanged() when convertToAudioChanged != null:
return convertToAudioChanged(_that.value);case _DownloadRequested() when downloadRequested != null:
return downloadRequested();case _ResetRequested() when resetRequested != null:
return resetRequested();case _:
  return null;

}
}

}

/// @nodoc


class _UrlChanged implements DownloaderEvent {
  const _UrlChanged(this.url);
  

 final  String url;

/// Create a copy of DownloaderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UrlChangedCopyWith<_UrlChanged> get copyWith => __$UrlChangedCopyWithImpl<_UrlChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UrlChanged&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,url);

@override
String toString() {
  return 'DownloaderEvent.urlChanged(url: $url)';
}


}

/// @nodoc
abstract mixin class _$UrlChangedCopyWith<$Res> implements $DownloaderEventCopyWith<$Res> {
  factory _$UrlChangedCopyWith(_UrlChanged value, $Res Function(_UrlChanged) _then) = __$UrlChangedCopyWithImpl;
@useResult
$Res call({
 String url
});




}
/// @nodoc
class __$UrlChangedCopyWithImpl<$Res>
    implements _$UrlChangedCopyWith<$Res> {
  __$UrlChangedCopyWithImpl(this._self, this._then);

  final _UrlChanged _self;
  final $Res Function(_UrlChanged) _then;

/// Create a copy of DownloaderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(_UrlChanged(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ConvertToAudioChanged implements DownloaderEvent {
  const _ConvertToAudioChanged(this.value);
  

 final  bool value;

/// Create a copy of DownloaderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConvertToAudioChangedCopyWith<_ConvertToAudioChanged> get copyWith => __$ConvertToAudioChangedCopyWithImpl<_ConvertToAudioChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConvertToAudioChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'DownloaderEvent.convertToAudioChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$ConvertToAudioChangedCopyWith<$Res> implements $DownloaderEventCopyWith<$Res> {
  factory _$ConvertToAudioChangedCopyWith(_ConvertToAudioChanged value, $Res Function(_ConvertToAudioChanged) _then) = __$ConvertToAudioChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$ConvertToAudioChangedCopyWithImpl<$Res>
    implements _$ConvertToAudioChangedCopyWith<$Res> {
  __$ConvertToAudioChangedCopyWithImpl(this._self, this._then);

  final _ConvertToAudioChanged _self;
  final $Res Function(_ConvertToAudioChanged) _then;

/// Create a copy of DownloaderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_ConvertToAudioChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _DownloadRequested implements DownloaderEvent {
  const _DownloadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DownloaderEvent.downloadRequested()';
}


}




/// @nodoc


class _ResetRequested implements DownloaderEvent {
  const _ResetRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DownloaderEvent.resetRequested()';
}


}




/// @nodoc
mixin _$DownloaderState {

 String get inputUrl; bool get convertToAudio; DownloadStatus get status; double get progress; DownloadedVideo? get downloadedVideo; bool get isPermissionPermanentlyDenied; String? get errorMessage;
/// Create a copy of DownloaderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloaderStateCopyWith<DownloaderState> get copyWith => _$DownloaderStateCopyWithImpl<DownloaderState>(this as DownloaderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloaderState&&(identical(other.inputUrl, inputUrl) || other.inputUrl == inputUrl)&&(identical(other.convertToAudio, convertToAudio) || other.convertToAudio == convertToAudio)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.downloadedVideo, downloadedVideo) || other.downloadedVideo == downloadedVideo)&&(identical(other.isPermissionPermanentlyDenied, isPermissionPermanentlyDenied) || other.isPermissionPermanentlyDenied == isPermissionPermanentlyDenied)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,inputUrl,convertToAudio,status,progress,downloadedVideo,isPermissionPermanentlyDenied,errorMessage);

@override
String toString() {
  return 'DownloaderState(inputUrl: $inputUrl, convertToAudio: $convertToAudio, status: $status, progress: $progress, downloadedVideo: $downloadedVideo, isPermissionPermanentlyDenied: $isPermissionPermanentlyDenied, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $DownloaderStateCopyWith<$Res>  {
  factory $DownloaderStateCopyWith(DownloaderState value, $Res Function(DownloaderState) _then) = _$DownloaderStateCopyWithImpl;
@useResult
$Res call({
 String inputUrl, bool convertToAudio, DownloadStatus status, double progress, DownloadedVideo? downloadedVideo, bool isPermissionPermanentlyDenied, String? errorMessage
});


$DownloadedVideoCopyWith<$Res>? get downloadedVideo;

}
/// @nodoc
class _$DownloaderStateCopyWithImpl<$Res>
    implements $DownloaderStateCopyWith<$Res> {
  _$DownloaderStateCopyWithImpl(this._self, this._then);

  final DownloaderState _self;
  final $Res Function(DownloaderState) _then;

/// Create a copy of DownloaderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inputUrl = null,Object? convertToAudio = null,Object? status = null,Object? progress = null,Object? downloadedVideo = freezed,Object? isPermissionPermanentlyDenied = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
inputUrl: null == inputUrl ? _self.inputUrl : inputUrl // ignore: cast_nullable_to_non_nullable
as String,convertToAudio: null == convertToAudio ? _self.convertToAudio : convertToAudio // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DownloadStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,downloadedVideo: freezed == downloadedVideo ? _self.downloadedVideo : downloadedVideo // ignore: cast_nullable_to_non_nullable
as DownloadedVideo?,isPermissionPermanentlyDenied: null == isPermissionPermanentlyDenied ? _self.isPermissionPermanentlyDenied : isPermissionPermanentlyDenied // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DownloaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadedVideoCopyWith<$Res>? get downloadedVideo {
    if (_self.downloadedVideo == null) {
    return null;
  }

  return $DownloadedVideoCopyWith<$Res>(_self.downloadedVideo!, (value) {
    return _then(_self.copyWith(downloadedVideo: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloaderState].
extension DownloaderStatePatterns on DownloaderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloaderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloaderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloaderState value)  $default,){
final _that = this;
switch (_that) {
case _DownloaderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloaderState value)?  $default,){
final _that = this;
switch (_that) {
case _DownloaderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inputUrl,  bool convertToAudio,  DownloadStatus status,  double progress,  DownloadedVideo? downloadedVideo,  bool isPermissionPermanentlyDenied,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloaderState() when $default != null:
return $default(_that.inputUrl,_that.convertToAudio,_that.status,_that.progress,_that.downloadedVideo,_that.isPermissionPermanentlyDenied,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inputUrl,  bool convertToAudio,  DownloadStatus status,  double progress,  DownloadedVideo? downloadedVideo,  bool isPermissionPermanentlyDenied,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _DownloaderState():
return $default(_that.inputUrl,_that.convertToAudio,_that.status,_that.progress,_that.downloadedVideo,_that.isPermissionPermanentlyDenied,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inputUrl,  bool convertToAudio,  DownloadStatus status,  double progress,  DownloadedVideo? downloadedVideo,  bool isPermissionPermanentlyDenied,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _DownloaderState() when $default != null:
return $default(_that.inputUrl,_that.convertToAudio,_that.status,_that.progress,_that.downloadedVideo,_that.isPermissionPermanentlyDenied,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _DownloaderState implements DownloaderState {
  const _DownloaderState({this.inputUrl = '', this.convertToAudio = false, this.status = DownloadStatus.idle, this.progress = 0, this.downloadedVideo, this.isPermissionPermanentlyDenied = false, this.errorMessage});
  

@override@JsonKey() final  String inputUrl;
@override@JsonKey() final  bool convertToAudio;
@override@JsonKey() final  DownloadStatus status;
@override@JsonKey() final  double progress;
@override final  DownloadedVideo? downloadedVideo;
@override@JsonKey() final  bool isPermissionPermanentlyDenied;
@override final  String? errorMessage;

/// Create a copy of DownloaderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloaderStateCopyWith<_DownloaderState> get copyWith => __$DownloaderStateCopyWithImpl<_DownloaderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloaderState&&(identical(other.inputUrl, inputUrl) || other.inputUrl == inputUrl)&&(identical(other.convertToAudio, convertToAudio) || other.convertToAudio == convertToAudio)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.downloadedVideo, downloadedVideo) || other.downloadedVideo == downloadedVideo)&&(identical(other.isPermissionPermanentlyDenied, isPermissionPermanentlyDenied) || other.isPermissionPermanentlyDenied == isPermissionPermanentlyDenied)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,inputUrl,convertToAudio,status,progress,downloadedVideo,isPermissionPermanentlyDenied,errorMessage);

@override
String toString() {
  return 'DownloaderState(inputUrl: $inputUrl, convertToAudio: $convertToAudio, status: $status, progress: $progress, downloadedVideo: $downloadedVideo, isPermissionPermanentlyDenied: $isPermissionPermanentlyDenied, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$DownloaderStateCopyWith<$Res> implements $DownloaderStateCopyWith<$Res> {
  factory _$DownloaderStateCopyWith(_DownloaderState value, $Res Function(_DownloaderState) _then) = __$DownloaderStateCopyWithImpl;
@override @useResult
$Res call({
 String inputUrl, bool convertToAudio, DownloadStatus status, double progress, DownloadedVideo? downloadedVideo, bool isPermissionPermanentlyDenied, String? errorMessage
});


@override $DownloadedVideoCopyWith<$Res>? get downloadedVideo;

}
/// @nodoc
class __$DownloaderStateCopyWithImpl<$Res>
    implements _$DownloaderStateCopyWith<$Res> {
  __$DownloaderStateCopyWithImpl(this._self, this._then);

  final _DownloaderState _self;
  final $Res Function(_DownloaderState) _then;

/// Create a copy of DownloaderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inputUrl = null,Object? convertToAudio = null,Object? status = null,Object? progress = null,Object? downloadedVideo = freezed,Object? isPermissionPermanentlyDenied = null,Object? errorMessage = freezed,}) {
  return _then(_DownloaderState(
inputUrl: null == inputUrl ? _self.inputUrl : inputUrl // ignore: cast_nullable_to_non_nullable
as String,convertToAudio: null == convertToAudio ? _self.convertToAudio : convertToAudio // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DownloadStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,downloadedVideo: freezed == downloadedVideo ? _self.downloadedVideo : downloadedVideo // ignore: cast_nullable_to_non_nullable
as DownloadedVideo?,isPermissionPermanentlyDenied: null == isPermissionPermanentlyDenied ? _self.isPermissionPermanentlyDenied : isPermissionPermanentlyDenied // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DownloaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadedVideoCopyWith<$Res>? get downloadedVideo {
    if (_self.downloadedVideo == null) {
    return null;
  }

  return $DownloadedVideoCopyWith<$Res>(_self.downloadedVideo!, (value) {
    return _then(_self.copyWith(downloadedVideo: value));
  });
}
}

// dart format on
