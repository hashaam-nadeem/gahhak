import 'package:flutter/material.dart';
import 'package:gahak/utils/Colors.dart';

import 'package:photo_view/photo_view.dart';
class PictureDialog extends StatefulWidget
{
  String image;
  PictureDialog(String imageUrl)
  {
    image=imageUrl;
  }
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _PictureDialog();
  }
  
}
class _PictureDialog extends State<PictureDialog>
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: PhotoView(
          initialScale: PhotoViewComputedScale.contained,
           customSize: MediaQuery.of(context).size,
          backgroundDecoration: BoxDecoration(
            color: Colors.transparent
          ),
      imageProvider: NetworkImage("${widget.image}",
      ),
    ) 
      ),
    //   Container(
    //   // margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width*.04,),
    //   height: 400,
    //   decoration: BoxDecoration(
    //       color: Colors.transparent, borderRadius: BorderRadius.circular(15)),
    //   child: ZoomableWidget(
    //       minScale: 0.3,
    //       maxScale: 2.0,
    //       // default factor is 1.0, use 0.0 to disable boundary
    //       panLimit: 0.8,
    //       child: ClipRRect(
    //         borderRadius: BorderRadius.circular(15),
    //         child: TransitionToImage(
    //           image: AdvancedNetworkImage(
    //           "${widget.image}",
    //             useDiskCache: true,
    //             cacheRule: CacheRule(maxAge: const Duration(days: 7)),
    //           ),
    //           // loadingWidgetBuilder: (, double progress, _) {
    //           //   return LoadingFlipping.circle(
    //           //     backgroundColor: gradient1,
    //           //     borderColor: gradient1,
    //           //   );
    //           // },
    //           fit: BoxFit.cover,
    //           placeholder: const Icon(Icons.refresh),
    //           enableRefresh: true,
    //         ),
    //       )),
    // ),
  
    );
  }
  
}