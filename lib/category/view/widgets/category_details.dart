import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:second_project/sources/view/widgets/source_tab.dart';
import 'package:second_project/sources/view_model/source_state.dart';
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
  void  initState(){
    super.initState();
    viewModel.getSources(widget.categoryId);
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => viewModel,
    child: BlocBuilder<SourceViewModel,SourceState>(
      builder: (context,state){
        if(state is GetSourcesLoading){
          return const LodingIndicator();
        }else if(state is GetSourcesError){
          return ErrorIndicator(state.massage);
        }else if(state is GetSourcesSuccess){
          return SourceTab(state.sources);
        }else{
        return const SizedBox();
        //return const SizedBox.shrink();
      }
      },
    ) ,
     );
  }
}
