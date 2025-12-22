// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teller_withdraw_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TellerWithdrawState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TellerWithdrawState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TellerWithdrawState()';
}


}

/// @nodoc
class $TellerWithdrawStateCopyWith<$Res>  {
$TellerWithdrawStateCopyWith(TellerWithdrawState _, $Res Function(TellerWithdrawState) __);
}


/// Adds pattern-matching-related methods to [TellerWithdrawState].
extension TellerWithdrawStatePatterns on TellerWithdrawState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Ready value)?  ready,TResult Function( _Submitting value)?  submitting,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that);case _Submitting() when submitting != null:
return submitting(_that);case _Success() when success != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Ready value)  ready,required TResult Function( _Submitting value)  submitting,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Ready():
return ready(_that);case _Submitting():
return submitting(_that);case _Success():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Ready value)?  ready,TResult? Function( _Submitting value)?  submitting,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that);case _Submitting() when submitting != null:
return submitting(_that);case _Success() when success != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String accountNumber,  String amountText,  bool customerIdVerified,  String description,  bool canSubmit)?  ready,TResult Function( String accountNumber,  String amountText,  bool customerIdVerified,  String description)?  submitting,TResult Function( WithdrawalTransactionModel data)?  success,TResult Function( String message,  String accountNumber,  String amountText,  bool customerIdVerified,  String description,  bool canSubmit)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description,_that.canSubmit);case _Submitting() when submitting != null:
return submitting(_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description);case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message,_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description,_that.canSubmit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String accountNumber,  String amountText,  bool customerIdVerified,  String description,  bool canSubmit)  ready,required TResult Function( String accountNumber,  String amountText,  bool customerIdVerified,  String description)  submitting,required TResult Function( WithdrawalTransactionModel data)  success,required TResult Function( String message,  String accountNumber,  String amountText,  bool customerIdVerified,  String description,  bool canSubmit)  error,}) {final _that = this;
switch (_that) {
case _Ready():
return ready(_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description,_that.canSubmit);case _Submitting():
return submitting(_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description);case _Success():
return success(_that.data);case _Error():
return error(_that.message,_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description,_that.canSubmit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String accountNumber,  String amountText,  bool customerIdVerified,  String description,  bool canSubmit)?  ready,TResult? Function( String accountNumber,  String amountText,  bool customerIdVerified,  String description)?  submitting,TResult? Function( WithdrawalTransactionModel data)?  success,TResult? Function( String message,  String accountNumber,  String amountText,  bool customerIdVerified,  String description,  bool canSubmit)?  error,}) {final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description,_that.canSubmit);case _Submitting() when submitting != null:
return submitting(_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description);case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message,_that.accountNumber,_that.amountText,_that.customerIdVerified,_that.description,_that.canSubmit);case _:
  return null;

}
}

}

/// @nodoc


class _Ready implements TellerWithdrawState {
  const _Ready({required this.accountNumber, required this.amountText, required this.customerIdVerified, required this.description, required this.canSubmit});
  

 final  String accountNumber;
 final  String amountText;
 final  bool customerIdVerified;
 final  String description;
 final  bool canSubmit;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.customerIdVerified, customerIdVerified) || other.customerIdVerified == customerIdVerified)&&(identical(other.description, description) || other.description == description)&&(identical(other.canSubmit, canSubmit) || other.canSubmit == canSubmit));
}


@override
int get hashCode => Object.hash(runtimeType,accountNumber,amountText,customerIdVerified,description,canSubmit);

@override
String toString() {
  return 'TellerWithdrawState.ready(accountNumber: $accountNumber, amountText: $amountText, customerIdVerified: $customerIdVerified, description: $description, canSubmit: $canSubmit)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $TellerWithdrawStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 String accountNumber, String amountText, bool customerIdVerified, String description, bool canSubmit
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountNumber = null,Object? amountText = null,Object? customerIdVerified = null,Object? description = null,Object? canSubmit = null,}) {
  return _then(_Ready(
accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,customerIdVerified: null == customerIdVerified ? _self.customerIdVerified : customerIdVerified // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Submitting implements TellerWithdrawState {
  const _Submitting({required this.accountNumber, required this.amountText, required this.customerIdVerified, required this.description});
  

 final  String accountNumber;
 final  String amountText;
 final  bool customerIdVerified;
 final  String description;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmittingCopyWith<_Submitting> get copyWith => __$SubmittingCopyWithImpl<_Submitting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitting&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.customerIdVerified, customerIdVerified) || other.customerIdVerified == customerIdVerified)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,accountNumber,amountText,customerIdVerified,description);

@override
String toString() {
  return 'TellerWithdrawState.submitting(accountNumber: $accountNumber, amountText: $amountText, customerIdVerified: $customerIdVerified, description: $description)';
}


}

/// @nodoc
abstract mixin class _$SubmittingCopyWith<$Res> implements $TellerWithdrawStateCopyWith<$Res> {
  factory _$SubmittingCopyWith(_Submitting value, $Res Function(_Submitting) _then) = __$SubmittingCopyWithImpl;
@useResult
$Res call({
 String accountNumber, String amountText, bool customerIdVerified, String description
});




}
/// @nodoc
class __$SubmittingCopyWithImpl<$Res>
    implements _$SubmittingCopyWith<$Res> {
  __$SubmittingCopyWithImpl(this._self, this._then);

  final _Submitting _self;
  final $Res Function(_Submitting) _then;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountNumber = null,Object? amountText = null,Object? customerIdVerified = null,Object? description = null,}) {
  return _then(_Submitting(
accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,customerIdVerified: null == customerIdVerified ? _self.customerIdVerified : customerIdVerified // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Success implements TellerWithdrawState {
  const _Success({required this.data});
  

 final  WithdrawalTransactionModel data;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'TellerWithdrawState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $TellerWithdrawStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 WithdrawalTransactionModel data
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Success(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as WithdrawalTransactionModel,
  ));
}


}

/// @nodoc


class _Error implements TellerWithdrawState {
  const _Error({required this.message, required this.accountNumber, required this.amountText, required this.customerIdVerified, required this.description, required this.canSubmit});
  

 final  String message;
 final  String accountNumber;
 final  String amountText;
 final  bool customerIdVerified;
 final  String description;
 final  bool canSubmit;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.customerIdVerified, customerIdVerified) || other.customerIdVerified == customerIdVerified)&&(identical(other.description, description) || other.description == description)&&(identical(other.canSubmit, canSubmit) || other.canSubmit == canSubmit));
}


@override
int get hashCode => Object.hash(runtimeType,message,accountNumber,amountText,customerIdVerified,description,canSubmit);

@override
String toString() {
  return 'TellerWithdrawState.error(message: $message, accountNumber: $accountNumber, amountText: $amountText, customerIdVerified: $customerIdVerified, description: $description, canSubmit: $canSubmit)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TellerWithdrawStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message, String accountNumber, String amountText, bool customerIdVerified, String description, bool canSubmit
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of TellerWithdrawState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? accountNumber = null,Object? amountText = null,Object? customerIdVerified = null,Object? description = null,Object? canSubmit = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,customerIdVerified: null == customerIdVerified ? _self.customerIdVerified : customerIdVerified // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
