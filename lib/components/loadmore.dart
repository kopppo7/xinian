import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef FutureVoidCallback = Future<void> Function();

class Loadmore extends StatefulWidget {
  const Loadmore({
    super.key,
    required this.hasMore,
    required this.itemBuilder,
    required this.itemCount,
    required this.refreshData,
    required this.loadData,
  });
  final int itemCount;
  final bool hasMore;
  final IndexedWidgetBuilder itemBuilder;
  final RefreshCallback refreshData;
  final FutureVoidCallback loadData;
  @override
  State<Loadmore> createState() => _LoadmoreState();
}

class _LoadmoreState extends State<Loadmore> {
  final ScrollController _scrollController = ScrollController();
  final TextStyle _textStyle = TextStyle(fontSize: 14.sp, color: ColorUtil.fromHex('#FF7D8592'));

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      var maxScroll = _scrollController.position.maxScrollExtent;
      var pixel = _scrollController.position.pixels;
      if (maxScroll == pixel && widget.hasMore) {
        widget.loadData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: widget.refreshData,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        controller: _scrollController,
        itemCount: widget.itemCount + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == widget.itemCount) {
            if (widget.hasMore) {
              return _renderLoadMore();
            } else {
              return _renderNoMore();
            }
          } else {
            return widget.itemBuilder(context, index);
          }
        },
      ),
    );
  }

  Widget _renderLoadMore() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: 30.r,
              width: 30.r,
              child: const CircularProgressIndicator(
                strokeWidth: 1.0,
              ),
            ),
            SizedBox(
              width: 20.w,
            ),
            Text(
              '加载中...',
              style: _textStyle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _renderNoMore() {
    if (widget.itemCount == 0) {
      return Container(
        height: 0.8.sh,
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '没有更多数据',
              style: _textStyle,
            ),
          ],
        ),
      );
    } else {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '没有更多数据',
                style: _textStyle,
              ),
            ],
          ),
        ),
      );
    }
  }
}
