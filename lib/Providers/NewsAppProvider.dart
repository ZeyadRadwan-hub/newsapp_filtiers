import 'package:flutter/material.dart';
import 'package:newsapp_filtiers/Model/NewsModel.dart';
import 'package:newsapp_filtiers/Services/NewsAppService.dart';

class Newsappprovider extends ChangeNotifier {
  Newsmodel? newsmodel;

  Future fetchdata({required String category}) async {
    newsmodel = await Newsappservice.getData(category: category);
  }
}