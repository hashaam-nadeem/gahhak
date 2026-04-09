import 'package:flutter/material.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:story_view/controller/story_controller.dart';
import 'package:story_view/widgets/story_view.dart';
class storyview extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _storyview();
  }
  
}
class _storyview extends State<storyview>
{
  String story=User.userData.storyImage;
   final StoryController controller = StoryController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child:  StoryView(
          
                controller: controller,
                storyItems:[
                  // StoryItem.inlineImage(
                  // //   url:
                  // //       "https://image.ibb.co/cU4WGx/Omotuo-Groundnut-Soup-braperucci-com-1.jpg",
                  // //   controller: controller,
                  // //   caption: Text(
                  // //     "Omotuo & Nkatekwan; You will love this meal if taken as supper.",
                  // //     style: TextStyle(
                  // //       color: Colors.white,
                  // //       backgroundColor: Colors.black54,
                  // //       fontSize: 17,
                  // //     ),
                  // //   ),
                  //  ),
                  StoryItem.inlineImage(
                    
                    url:
                        "$story",
                        imageFit: BoxFit.contain,
                    controller: controller,
                    
                    caption: Text(
                      "",
                      style: TextStyle(
                        color: Colors.white,
                        backgroundColor: Colors.black54,
                        fontSize: 17,
                      ),
                    ),
                  )
                ],
                 onStoryShow: (s) {
                  print("Showing a story");
           //  Navigator.of(context).pop();
                },
                onComplete: () {
                  Navigator.of(context).pop();
                  print("Completed a cycle");
                },
                progressPosition: ProgressPosition.bottom,
                
                repeat: false,
                inline: false,
              ),
      ),
    );
  }

}