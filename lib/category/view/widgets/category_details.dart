import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:second_project/sources/view/widgets/source_tab.dart';
import 'package:second_project/sources/view_model/source_view_model.dart';
import 'package:second_project/shared/widgets/error_indicator.dart';
import 'package:second_project/shared/widgets/loding_indicator.dart';

class CategoryDetails extends StatefulWidget {
  final String categoryId;

  const CategoryDetails({super.key, required this.categoryId});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  final viewModel = SourceViewModel();
  final source = List.generate(10, (index) => 'source$index');
  void initState(){
    super.initState();
    viewModel.getSource(widget.categoryId);
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => viewModel,
    child: Consumer<SourceViewModel>(
      builder: (_,viewModel,__){
        if(viewModel.isloding){
          return const LodingIndicator();
        }else if(viewModel.errorMassage != null){
          return ErrorIndicator(viewModel.errorMassage!);
        }else{
          return SourceTab(viewModel.source);
        }
      }
    ),

     );

   /*  FutureBuilder(
      future: ApiService.getSources(widget.categoryId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LodingIndicator();
        } else {
          if (snapshot.hasError || snapshot.data?.status != 'ok') {
            return ErrorIndicator();
          } else {
            final sources = snapshot.data?.sources ?? [];
            return SourceTab(sources);
          }
        }
      },
    );
*/  }
}
