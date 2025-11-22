import 'package:flutter/material.dart';

import 'model/items_model.dart';

class GridViewScreen extends StatefulWidget {
  const GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {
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
      body: GridView.builder(
        itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            mainAxisExtent: 200,
            mainAxisSpacing: 150,
            crossAxisSpacing: 40,


          ),

          itemBuilder: (context, index) {
            return Padding(padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Image.network(items[index].image??"", width: double.infinity,height: 190 ,fit: BoxFit.fill,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(items[index].name??""),
                      Text(items[index].price??"")
                    ],
                  ),
                  Text(items[index].description??""),
                  ElevatedButton(onPressed: (){}, child: Text("Add to cart"),)

                ],
              ),
            ),
            );
          },)




    );
  }
}
