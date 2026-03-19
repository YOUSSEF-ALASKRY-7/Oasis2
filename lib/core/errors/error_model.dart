
/// موديل استقبال الجيسون لما يحصل خطا
class ErrorModel {

  final int status;
  final String errormassege;

  ErrorModel(this.status, this.errormassege);
  factory ErrorModel.fromJson(Map<String,dynamic> jsonData){

    return ErrorModel(jsonData['status'], jsonData['error message']);

  }
}