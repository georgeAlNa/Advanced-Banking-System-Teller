// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teller_auth_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TellerAuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TellerAuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TellerAuthState()';
}


}

/// @nodoc
class $TellerAuthStateCopyWith<$Res>  {
$TellerAuthStateCopyWith(TellerAuthState _, $Res Function(TellerAuthState) __);
}


/// Adds pattern-matching-related methods to [TellerAuthState].
extension TellerAuthStatePatterns on TellerAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Ready value)?  ready,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Ready value)  ready,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Ready():
return ready(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Ready value)?  ready,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AuthMethod method,  String username,  String password,  String phoneOrEmail,  String otp,  String ssoProvider,  String ssoToken)?  ready,TResult Function()?  loading,TResult Function( AuthSessionModel session)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that.method,_that.username,_that.password,_that.phoneOrEmail,_that.otp,_that.ssoProvider,_that.ssoToken);case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.session);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AuthMethod method,  String username,  String password,  String phoneOrEmail,  String otp,  String ssoProvider,  String ssoToken)  ready,required TResult Function()  loading,required TResult Function( AuthSessionModel session)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Ready():
return ready(_that.method,_that.username,_that.password,_that.phoneOrEmail,_that.otp,_that.ssoProvider,_that.ssoToken);case _Loading():
return loading();case _Success():
return success(_that.session);case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AuthMethod method,  String username,  String password,  String phoneOrEmail,  String otp,  String ssoProvider,  String ssoToken)?  ready,TResult? Function()?  loading,TResult? Function( AuthSessionModel session)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that.method,_that.username,_that.password,_that.phoneOrEmail,_that.otp,_that.ssoProvider,_that.ssoToken);case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.session);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Ready implements TellerAuthState {
  const _Ready({required this.method, required this.username, required this.password, required this.phoneOrEmail, required this.otp, required this.ssoProvider, required this.ssoToken});
  

 final  AuthMethod method;
 final  String username;
 final  String password;
 final  String phoneOrEmail;
 final  String otp;
 final  String ssoProvider;
 final  String ssoToken;

/// Create a copy of TellerAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.method, method) || other.method == method)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password)&&(identical(other.phoneOrEmail, phoneOrEmail) || other.phoneOrEmail == phoneOrEmail)&&(identical(other.otp, otp) || other.otp == otp)&&(identical(other.ssoProvider, ssoProvider) || other.ssoProvider == ssoProvider)&&(identical(other.ssoToken, ssoToken) || other.ssoToken == ssoToken));
}


@override
int get hashCode => Object.hash(runtimeType,method,username,password,phoneOrEmail,otp,ssoProvider,ssoToken);

@override
String toString() {
  return 'TellerAuthState.ready(method: $method, username: $username, password: $password, phoneOrEmail: $phoneOrEmail, otp: $otp, ssoProvider: $ssoProvider, ssoToken: $ssoToken)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $TellerAuthStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 AuthMethod method, String username, String password, String phoneOrEmail, String otp, String ssoProvider, String ssoToken
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of TellerAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? method = null,Object? username = null,Object? password = null,Object? phoneOrEmail = null,Object? otp = null,Object? ssoProvider = null,Object? ssoToken = null,}) {
  return _then(_Ready(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as AuthMethod,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,phoneOrEmail: null == phoneOrEmail ? _self.phoneOrEmail : phoneOrEmail // ignore: cast_nullable_to_non_nullable
as String,otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as String,ssoProvider: null == ssoProvider ? _self.ssoProvider : ssoProvider // ignore: cast_nullable_to_non_nullable
as String,ssoToken: null == ssoToken ? _self.ssoToken : ssoToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Loading implements TellerAuthState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TellerAuthState.loading()';
}


}




/// @nodoc


class _Success implements TellerAuthState {
  const _Success({required this.session});
  

 final  AuthSessionModel session;

/// Create a copy of TellerAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,session);

@override
String toString() {
  return 'TellerAuthState.success(session: $session)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $TellerAuthStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 AuthSessionModel session
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of TellerAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(_Success(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as AuthSessionModel,
  ));
}


}

/// @nodoc


class _Error implements TellerAuthState {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of TellerAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TellerAuthState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TellerAuthStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of TellerAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
