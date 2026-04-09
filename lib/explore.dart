import 'package:flutter/material.dart';
import 'package:gahak/utils/Colors.dart';
class Explore extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Explore();
  }
  
}
class _Explore extends State<Explore>
{
  bool products=true;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: white,
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
        //  height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height*.07,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.only(left:12),
                    width: MediaQuery.of(context).size.width*.75,
          height: MediaQuery.of(context).size.height*.06,
          decoration: BoxDecoration(
            border: Border.all(color:grey),
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: white
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search",
              suffixIcon: Icon(Icons.search),
              border: InputBorder.none
            ),
          ),
                  ),
                ],
              ),
           
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Container(
                 margin: EdgeInsets.only(top:10),
                // padding: EdgeInsets.only(left:12),
                    width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height*.75,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            boxShadow: [
              BoxShadow(
                color: grey,
                spreadRadius: 0.2
              )
            ],
            color: white
          ),
          child: Column(
            children: [
              SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width*.15,
                  ),
                  GestureDetector(
                    onTap: ()
                    {
                      setState(() {
                        products=true;
                      });
                    },
                    child: Column(
                      children: [
                        Text("PRODUCTS",style: TextStyle(
                          color: darkgrey,
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                        Container(
                          width: MediaQuery.of(context).size.width*.25,
                          height: 2,
                          color: products==false?white:darkgrey,
                        ),
                      ],
                    ),
                  ),
               SizedBox(
                    width: MediaQuery.of(context).size.width*.03,
                  ),
                         GestureDetector(
                    onTap: ()
                    {
                      setState(() {
                        products=false;
                      });
                    },
                    child: Column(
                      children: [
                        Text("SELLERS",style: TextStyle(
                          color: darkgrey,
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                        Container(
                          width: MediaQuery.of(context).size.width*.25,
                          height: 2,
                          color: products==true?white:darkgrey,
                        ),
                      ],
                    ),
                  ),
           
                ],
              ),
            SizedBox(
                height: 15,
              ),
              products==true?
              ProductsItems()
              :SellerItems()
            ],
          ),
               ),
             ],
           ),
            ],
          ),
        ),
      ),
    );
  }
  Widget SellerItems()
  {
    return Expanded(
      child:  ListView.builder(
                    itemBuilder: (context, int index) {
                      return productsList(index);
                    },
                   // scrollDirection: Axis.horizontal,
                    itemCount: 10,
                  ),
    );
  }
  Widget ProductsItems()
  {
    return       
      Container(
                margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height*.62,
                child: GridView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: 15,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.9),
                  // Generate 100 widgets that display their index in the List.
                  itemBuilder: (BuildContext context, int index) {
                    return Items(index);
                  },
                )
            );
  
  }
  Widget productsList(int index) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.all(5),
        //padding: EdgeInsets.all(5),
        width: MediaQuery.of(context).size.width*.8,
        height: MediaQuery.of(context).size.height * .45,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
          boxShadow: [BoxShadow(color: grey, spreadRadius: 0.3)],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: ExactAssetImage("images/profile.png"),
                              fit: BoxFit.cover)),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 5),
                      width: MediaQuery.of(context).size.width * .45,
                    //  height: MediaQuery.of(context).size.height * .05,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "Siddiqi salma",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(color: black, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 2,
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "Lahore, Pakistan | Featured",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style:
                                      TextStyle(color: darkgrey, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {},
                  child: Icon(
                    Icons.more_vert,
                    color: black,
                  ),
                ),
              ],
            ),
         Row(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Container(
               width: MediaQuery.of(context).size.width*.95,
               height:MediaQuery.of(context).size.height*.33,
               child: Column(
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Image.asset("images/mainpic.jpg",
                       width: MediaQuery.of(context).size.width*.95,
               height:MediaQuery.of(context).size.height*.2,
               fit: BoxFit.cover,
                       ),
                     ],
                   ),
                   SizedBox(
                     height: 5,
                   ),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                     children: [
                       Image.asset("images/1.jpg",
                       width: MediaQuery.of(context).size.width*.3,
               height:MediaQuery.of(context).size.height*.12,
               fit: BoxFit.cover,
                       ),
                       Image.asset("images/2.jpg",
                       width: MediaQuery.of(context).size.width*.3,
               height:MediaQuery.of(context).size.height*.12,
               fit: BoxFit.cover,
                       ),
                       Image.asset("images/3.jpg",
                       width: MediaQuery.of(context).size.width*.3,
               height:MediaQuery.of(context).size.height*.12,
               fit: BoxFit.cover,
                       ),
                     ],
                   ),
                 ],
               ),
             ),
           ],
         ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: ()
              {

              },
              child: Container(
                margin: EdgeInsets.only(top:5),
                width: MediaQuery.of(context).size.width*.65,
                height: MediaQuery.of(context).size.height*.05,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  color: pink
                ),
                child: Center(
                  child: Text("Follow",style: TextStyle(
                    color: white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),),
                ),
              ),
            ),
          ],
        ),
          ],
        ),
      ),
    );
  }

  Widget Items(int index)
  {
    return GestureDetector(
      onTap: ()
      {

      },
      child: Container(
        margin: EdgeInsets.only(top:8),
        width: MediaQuery.of(context).size.width*.3,
        height: MediaQuery.of(context).size.height*.12,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: ExactAssetImage(
              index.isEven?
              "images/1.jpg"
              :"images/TRUE-STORY-Elite-orienteering-shirt-Men-Deep-BLUE-800x800.jpg"
              ),
            fit: BoxFit.cover
          )
        ),
      ),
    );
  }

}