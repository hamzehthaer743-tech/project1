import 'package:flutter/material.dart';
import 'package:flutter_one/model/items_model.dart';

class ItemsScreen extends StatefulWidget {
  const ItemsScreen({super.key});

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  List<ItemsModel> items = [
    ItemsModel(
      name: "t-shirt",
      description: "beautiful t-shirt",
      image:
      "https://colorfulstandard.com/cdn/shop/files/CS2056_Male_OversizedOrganicT-Shirt-DeepBlack_2_2adc696d-0930-4a7f-86b1-61ad0c6dc3e9.jpg?v=1745834597&width=3000",
      price: "20",
    ),
    ItemsModel(
      name: "jakcet",
      description: "beautiful jakcet",
      image:
          "https://www.schoffelcountry.com/cdn/shop/files/schoffel-mens-hallaton-down-jacket-blue-cutout-front-01.png?v=1719485379&width=2000",
      price: "20",
    ),
    ItemsModel(
      name: "shirt",
      description: "beautiful shirt",
      image:
          "https://i.pinimg.com/236x/d8/ed/a0/d8eda0e3e89770a4eb29f4323f2d6f42.jpg",

      price: "20",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Container(
            height: 220,
            width: 300,
            decoration: BoxDecoration(
              color: Colors.white60,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(),
            ),
            child: Row(

              children: [
                CircleAvatar(child: Image.network(items[index].image?? "",
                  width: 80,
                  height: 140,
                  fit: BoxFit.fill,
                )


                ),
                SizedBox(width: 25),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("name:"),
                        Text(items[index].name??"-"),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        Text("description:"),
            Text(items[index].description??"-"),
                        ],
                    ),
                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("price:"),
                        Text(items[index].price ?? "-"),
                      ],
                    ),
                    SizedBox(width: 20),
                    ElevatedButton(onPressed: (){}, child: Text("add to cart"))

                  ],
                )
              ],
            ),
          );

      },
        separatorBuilder: (BuildContext context, int index)
        {
          return SizedBox(height: 10);
        },

      ),



    );
  }
}
