import 'package:flutter/material.dart';

class Facebook extends StatefulWidget {
  const Facebook({super.key});

  @override
  State<Facebook> createState() => _FacebookState();
}

class _FacebookState extends State<Facebook> {

  /// Names
  List name=[
    'Usman', 'Azam', 'Umer', 'Abubaker', 'Wahid', 'Mohaimin', 'Hassan',
    'Hamza', 'Ammar', 'Suleman', 'Yahya', 'Usman', 'Zebi', 'Tanveer', 'Ali',
  ];

  // subname
  List subname=[
    'Just now', '1:00', 'Interesting', 'Good', '11:00', '3 Second',
    'Just now', '1:00', 'Interesting', 'Good', '11:00', '3 Second',
    'Just now', '1:00', 'Interesting',
  ];

  //// Images
  List userdp=[
    'assets/usman.jpg',
    'assets/img1.jpg',
    'assets/img2.jpg',
    'assets/img3.jpg',
    'assets/img4.jpg',
    'assets/img5.jpg',
    'assets/img6.jpg',
    'assets/img7.jpg',
    'assets/img8.jpg',
    'assets/img9.jpg',
    'assets/img10.jpg',
    'assets/img11.jpg',
    'assets/img12.jpg',
    'assets/img13.jpg',
    'assets/img14.jpg',
    'assets/img15.jpg',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Icon(Icons.menu_outlined,color: Colors.white,),
        title: Text('Facebook',style: TextStyle(color: Colors.white),),
        actions: [
          Icon(Icons.search_outlined,color: Colors.white,),
          Icon(Icons.message_outlined,color: Colors.white,),
        ],
      ),
      body:
        SingleChildScrollView(
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              Icon(Icons.home_outlined,color: Colors.white,),
              Icon(Icons.tv,color: Colors.white,),
              Icon(Icons.person_outlined,color: Colors.white,),
              Icon(Icons.notifications_outlined,color: Colors.white,),
              Icon(Icons.more_vert_outlined,color: Colors.white,),
            ],),
            Divider(),
            
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage('assets/usman.jpg'),
                ),
                SizedBox(width: 10,),
                Container(
                  height: 20,
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white),
                  ),
                  child:
                  Center(child: Text('Whats on your mind ?',style: TextStyle(color: Colors.white),)),
                ),
                Spacer(),
                Icon(Icons.photo_outlined,color: Colors.green,)
              ],),
            ),
          
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: 15,
                  itemBuilder: (context,index){
                    return Row(
                      children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        height: 250,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(userdp[index]),),
                        ),
                        child:
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              SizedBox(height: 30,),
                              CircleAvatar(
                                  radius: 20,
                                backgroundImage: AssetImage(userdp[index]),
                              ),
                              SizedBox(height: 10,),
                              Text(name[index]),
                            ],
                          ),
                        ),
                      ),
                    ],);
                  }
                  ),
            ),
            Divider(),
          
            SizedBox(
              height: 300,
              child: ListView.builder(
                  itemCount: 15,
                  itemBuilder: (context, index){
                    return
                      Column(
                        children: [
                          ListTile(
                          leading: CircleAvatar(backgroundImage: AssetImage(userdp[index]),),
                          title: Text(name[index]),
                          subtitle: Text(subname[index]),
                            trailing: Icon(Icons.more_vert_outlined,color: Colors.white,),
                          ),
                          Container(
                            height: 500,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: AssetImage(userdp[index])),
                            ),
                          ),
                          Row(children: [
                            Icon(Icons.favorite, color: Colors.red,),
                            Icon(Icons.thumb_up, color: Colors.blue,),
                            Icon(Icons.comment_outlined, color: Colors.white,),
                          ],),
                          Divider(),

                        ],
                      );
                  }
              ),
            )
          
          
          ],),
        )
    );
  }
}
