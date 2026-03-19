abstract class api_consumer{


  Future<dynamic>get(String path,{Object ?data,Map<String,dynamic>? QueryParametars});
  Future<dynamic>post(String path,{Object ?data,Map<String,dynamic>? QueryParametars});
  Future<dynamic>patch (String path,{Object ?data,Map<String,dynamic>? QueryParametars});
  Future<dynamic>delete(String path,{Object ?data,Map<String,dynamic>? QueryParametars});



}