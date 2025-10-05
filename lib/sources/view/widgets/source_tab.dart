import 'package:flutter/material.dart';
import 'package:second_project/sources/data/models/news_respones/source.dart';
import 'package:second_project/news/view/widgets/news_list.dart';
import 'package:second_project/sources/view/widgets/tab_bar.dart';

class SourceTab extends StatefulWidget {
  const SourceTab(this.sources, {super.key});

  final List<Source> sources;
  @override
  State<SourceTab> createState() => _SourceTabState();
}

class _SourceTabState extends State<SourceTab> {
  int slectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: widget.sources.length,
          child: TabBar(
            tabAlignment: TabAlignment.center,
            isScrollable: true,
            indicatorColor: Colors.transparent,
            dividerColor: Colors.transparent,
            onTap: (index) => setState(() => slectedIndex = index),
            tabs: widget.sources
                .map(
                  (source) => TabItem(
                    isSelected: widget.sources.indexOf(source) == slectedIndex,
                    source: source.name ?? '',
                  ),
                )
                .toList(),
          ),
        ),
        Expanded(
          child:  NewsList(widget.sources[slectedIndex].id ?? ''),
        ),
      ],
    );
  }
}
