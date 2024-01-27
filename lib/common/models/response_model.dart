class ResponseModel {
  final bool _isSuccess;
  final String? _message;
  final bool? isPhoneVerified;
  ResponseModel(this._isSuccess, this._message, {this.isPhoneVerified = false});

  String? get message => _message;
  bool get isSuccess => _isSuccess;
}