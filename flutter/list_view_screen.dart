import 'package:flutter/material.dart';
import 'package:flutter_one/model/chats_model.dart';
import 'package:flutter_one/model/persons_model.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  List<chatsModel> chats = [
    chatsModel(name: "ramiz", image:"https://www.mnp.ca/-/media/foundation/integrations/personnel/2020/12/16/13/57/personnel-image-4483.jpg?h=800&iar=0&w=600&hash=833D605FDB6AC3C2D2915F6BF8B4ADA4",
        lastText: "hi, how are you", date:"21/11/2025"),
    chatsModel(name: "mask", image: "https://media-cldnry.s-nbcnews.com/image/upload/t_fit-560w,f_auto,q_auto:best/rockcms/2024-11/20241126-elon-musk-sj-144p-c75407.jpg",
        lastText: "hello my friend", date:"20/11/2025"),

    chatsModel(name: "rania", image:"https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww",
        lastText: "hello rania, i was busy", date:"19/11/2025"),

    chatsModel(name: "morad", image:"https://www.shutterstock.com/image-vector/person-icon-jpg-260nw-396004804.jpg",
        lastText: "hello morad, i was busy", date:"19/11/2025"),
    chatsModel(name: "samar", image:"https://images.twinkl.co.uk/tw1n/image/private/t_630/u/ux/third-person-wiki_ver_1.png",
        lastText: "hello samar,how are u", date:"16/11/2025"),
    chatsModel(name: "samer", image:"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIzg9A5gpzykDBpzJ_gdLTD2TTyWKAnNQsqG9hKKvy_aLospIEuOrUaInujdERXvTG9Wg&usqp=CAU",
        lastText: "hello samer", date:"16/11/2025"),
    chatsModel(name: "ra'ed", image:"https://www.politics.ox.ac.uk/sites/default/files/styles/square_feature_box_420_/public/2023-11/230815_ben_ansell-21-resized.jpg?itok=CUllLGSO",
        lastText: "yes of course", date:"12/11/2025"),
    chatsModel(name: "samir", image:"https://imageio.forbes.com/specials-images/imageserve/5f469ea85cc82fc8d6083f05/Amazon-Founder-and-CEO-Jeff-Bezos/0x0.jpg?format=jpg&width=480",
        lastText: "yes, i will com to u...", date:"10/11/2025"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView.separated(


            itemCount: chats.length,
            itemBuilder: (context, index) {
              return Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 1,horizontal: 6),
               child: Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.white60,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(),
                ),
                child: Row(
                  children: [
                    Image.network(chats[index].image ??"-",
                      width: 80,
                      height: 140,
                      fit: BoxFit.fill,),
                    SizedBox (width: 6,),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(chats[index].name??""),
                            SizedBox (width: 90,),

                            Text(chats[index].date??""),
                            Icon(Icons.calendar_month_rounded)

                          ],
                        ),
                        //SizedBox(width: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.mark_chat_read),
                            Text(chats[index].lastText??""),
                          ],
                        ),
                        SizedBox(width: 10,),


                      ],
                    )
                  ],

                ),

              ),
              );
            },


          separatorBuilder: (BuildContext context, int index)
          {
            return SizedBox(height: 10);
          },
        ),
              ),
    );
  }
}
