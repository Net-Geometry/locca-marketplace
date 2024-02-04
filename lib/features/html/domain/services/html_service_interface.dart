import 'package:sixam_mart/util/html_type.dart';

abstract class HtmlServiceInterface{
  Future<dynamic> getHtmlText(HtmlType htmlType);
}