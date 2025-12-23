// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_approve_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionApproveState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionApproveState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionApproveState()';
}


}

/// @nodoc
class $TransactionApproveStateCopyWith<$Res>  {
$TransactionApproveStateCopyWith(TransactionApproveState _, $Res Function(TransactionApproveState) __);
}


/// Adds pattern-matching-related methods to [TransactionApproveState].
extension TransactionApproveStatePatterns on TransactionApproveState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String transactionIdText,  bool canSubmit)?  ready,TResult Function( String transactionIdText)?  submitting,TResult Function( ApprovedTransactionModel data)?  success,TResult Function( String message,  String transactionIdText)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that.transactionIdText,_that.canSubmit);case _Submitting() when submitting != null:
return submitting(_that.transactionIdText);case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message,_that.transactionIdText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String transactionIdText,  bool canSubmit)  ready,required TResult Function( String transactionIdText)  submitting,required TResult Function( ApprovedTransactionModel data)  success,required TResult Function( String message,  String transactionIdText)  error,}) {final _that = this;
switch (_that) {
case _Ready():
return ready(_that.transactionIdText,_that.canSubmit);case _Submitting():
return submitting(_that.transactionIdText);case _Success():
return success(_that.data);case _Error():
return error(_that.message,_that.transactionIdText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String transactionIdText,  bool canSubmit)?  ready,TResult? Function( String transactionIdText)?  submitting,TResult? Function( ApprovedTransactionModel data)?  success,TResult? Function( String message,  String transactionIdText)?  error,}) {final _that = this;
switch (_that) {
case _Ready() when ready != null:
return ready(_that.transactionIdText,_that.canSubmit);case _Submitting() when submitting != null:
return submitting(_that.transactionIdText);case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message,_that.transactionIdText);case _:
  return null;

}
}

}

/// @nodoc


class _Ready implements TransactionApproveState {
  const _Ready({required this.transactionIdText, required this.canSubmit});
  

 final  String transactionIdText;
 final  bool canSubmit;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.transactionIdText, transactionIdText) || other.transactionIdText == transactionIdText)&&(identical(other.canSubmit, canSubmit) || other.canSubmit == canSubmit));
}


@override
int get hashCode => Object.hash(runtimeType,transactionIdText,canSubmit);

@override
String toString() {
  return 'TransactionApproveState.ready(transactionIdText: $transactionIdText, canSubmit: $canSubmit)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $TransactionApproveStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 String transactionIdText, bool canSubmit
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactionIdText = null,Object? canSubmit = null,}) {
  return _then(_Ready(
transactionIdText: null == transactionIdText ? _self.transactionIdText : transactionIdText // ignore: cast_nullable_to_non_nullable
as String,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Submitting implements TransactionApproveState {
  const _Submitting({required this.transactionIdText});
  

 final  String transactionIdText;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmittingCopyWith<_Submitting> get copyWith => __$SubmittingCopyWithImpl<_Submitting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitting&&(identical(other.transactionIdText, transactionIdText) || other.transactionIdText == transactionIdText));
}


@override
int get hashCode => Object.hash(runtimeType,transactionIdText);

@override
String toString() {
  return 'TransactionApproveState.submitting(transactionIdText: $transactionIdText)';
}


}

/// @nodoc
abstract mixin class _$SubmittingCopyWith<$Res> implements $TransactionApproveStateCopyWith<$Res> {
  factory _$SubmittingCopyWith(_Submitting value, $Res Function(_Submitting) _then) = __$SubmittingCopyWithImpl;
@useResult
$Res call({
 String transactionIdText
});




}
/// @nodoc
class __$SubmittingCopyWithImpl<$Res>
    implements _$SubmittingCopyWith<$Res> {
  __$SubmittingCopyWithImpl(this._self, this._then);

  final _Submitting _self;
  final $Res Function(_Submitting) _then;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactionIdText = null,}) {
  return _then(_Submitting(
transactionIdText: null == transactionIdText ? _self.transactionIdText : transactionIdText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Success implements TransactionApproveState {
  const _Success({required this.data});
  

 final  ApprovedTransactionModel data;

/// Create a copy of TransactionApproveState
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
  return 'TransactionApproveState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $TransactionApproveStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 ApprovedTransactionModel data
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Success(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ApprovedTransactionModel,
  ));
}


}

/// @nodoc


class _Error implements TransactionApproveState {
  const _Error({required this.message, required this.transactionIdText});
  

 final  String message;
 final  String transactionIdText;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionIdText, transactionIdText) || other.transactionIdText == transactionIdText));
}


@override
int get hashCode => Object.hash(runtimeType,message,transactionIdText);

@override
String toString() {
  return 'TransactionApproveState.error(message: $message, transactionIdText: $transactionIdText)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TransactionApproveStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message, String transactionIdText
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of TransactionApproveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? transactionIdText = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactionIdText: null == transactionIdText ? _self.transactionIdText : transactionIdText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
