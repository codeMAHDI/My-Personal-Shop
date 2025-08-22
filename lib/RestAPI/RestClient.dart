import 'package:crud_app/Style/Style.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<bool> ProductcreateRequest(FormValues) async {
  var URl = Uri.parse('https://crud.teamrabbil.com/api/v1/CreateProduct');
  var PostBody = json.encode(FormValues);
  var Posthead = {"Content-Type": "application/json"};

  var response = await http.post(URl, headers: Posthead, body: PostBody);
  var ResultCode = response.statusCode;
  var ResultBody = json.decode(response.body);

  if (ResultCode == 200 && ResultBody['status'] == 'success') {
    SuccessToast('Request Success');
    return true;
  } else {
    ErrorToast("Request fail ! try again");
    return false;
  }
}

Future<List>ProductGridViewListRequest() async {
  var URL = Uri.parse('https://crud.teamrabbil.com/api/v1/ReadProduct');
  var Posthead = {"Content-Type": "application/json"};

  var response = await http.get(URL, headers: Posthead);
  var ResultCode = response.statusCode;
  var ResultBody = json.decode(response.body);

  if (ResultCode == 200 && ResultBody['status'] == 'success') {
    SuccessToast('Request Success');
    return ResultBody['data'];
  } else {
    ErrorToast("Request fail ! try again");
    return [];
  }
}

Future<bool> ProductDeleteRequest(id)async{
  var URL= Uri.parse('https://crud.teamrabbil.com/api/v1/DeleteProduct/'+id);
  var PostHeader={"Content-Type":"application/json"};
  var response= await http.get(URL, headers: PostHeader);
  var ResultCode=response.statusCode;
  var ResultBody=json.decode(response.body);
  if(ResultCode==200 && ResultBody["status"]=="success"){
    SuccessToast("Request Success");
    return true;
  }else{
    ErrorToast("Request fail ! try again");
    return false;
  }
}

Future<bool> ProductUpdateRequest(FormValues,id) async{
  var URL=Uri.parse("https://crud.teamrabbil.com/api/v1/UpdateProduct/"+id);
  var PostBody=json.encode(FormValues);
  var PostHeader={"Content-Type":"application/json"};
  var response= await  http.post(URL,headers:PostHeader,body: PostBody);
  var ResultCode=response.statusCode;
  var ResultBody=json.decode(response.body);

  if(ResultCode==200 && ResultBody['status']=="success"){
    SuccessToast("Update Success");
    return true;
  }
  else{
    ErrorToast("Update fail ! try again");
    return false;
  }
}

