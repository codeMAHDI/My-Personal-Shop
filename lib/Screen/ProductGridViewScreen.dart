import 'package:crud_app/RestAPI/RestClient.dart';
import 'package:crud_app/Screen/ProductCreateScreen.dart';
import 'package:crud_app/Screen/ProductUpdateScreen.dart';
import 'package:crud_app/Style/Style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Productgridviewscreen extends StatefulWidget {
  const Productgridviewscreen({super.key});

  @override
  State<Productgridviewscreen> createState() => _ProductgridviewscreenState();
}

class _ProductgridviewscreenState extends State<Productgridviewscreen> {
  @override
  void initState() {
    callData();
    super.initState();
  }

  List productList = [];
  bool Loading = true;

  callData() async {
    setState(() {
      Loading = true;
    });
    var data = await ProductGridViewListRequest();
    setState(() {
      productList = data;
      Loading = false;
    });
  }

  DeleteItem(id) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete!'),
          content: Text("Once delete, you can't get it back"),
          actions: [
            OutlinedButton(
              onPressed: () async {
                Navigator.pop(context);
                setState(() {
                  Loading = true;
                });
                await ProductDeleteRequest(id);
                await callData();
              },
              child: Text('Yes'),
            ),
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('No'),
            ),
          ],
        );
      },
    );
  }

  GoToUpdate(context,productItem){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Productupdatescreen(productItem)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product List'),),
      body: Stack(
        children: [
          ScreenBackgroud(context),
          Container(
            child: Loading
                ? (Center(child: CircularProgressIndicator()))
                : RefreshIndicator(
              onRefresh: () async {
                await callData();
              },
              child: GridView.builder(
                itemCount: productList.length,
                gridDelegate: ProductgridViewStyle(),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(
                            productList[index]['Img'],
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 120,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    color: Colors.red,
                                    size: 40,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 10),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.fromLTRB(5, 5, 5, 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  productList[index]["ProductName"],
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "Price: " + productList[index]["UnitPrice"] + " BDT",
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Spacer(), // pushes buttons to bottom
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    OutlinedButton(
                                      onPressed: () {
                                      GoToUpdate(context,productList[index]);
                                      },
                                      child: Icon(
                                        CupertinoIcons.ellipsis_vertical_circle,
                                        color: colorGreen,
                                        size: 18,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    OutlinedButton(
                                      onPressed: () {
                                        DeleteItem(productList[index]['_id']);
                                      },
                                      child: Icon(
                                        CupertinoIcons.delete,
                                        color: colorRed,
                                        size: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),


            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Productcreatescreen()));
      },
      child: Icon(Icons.add),
      ),
    );
  }
}
