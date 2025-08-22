import 'package:crud_app/RestAPI/RestClient.dart';
import 'package:crud_app/Screen/ProductGridViewScreen.dart';
import 'package:crud_app/Style/Style.dart';
import 'package:flutter/material.dart';
class Productupdatescreen extends StatefulWidget {
  final Map productItem;
  const Productupdatescreen(this.productItem);

  @override
  State<Productupdatescreen> createState() => _ProductupdatescreenState();
}

class _ProductupdatescreenState extends State<Productupdatescreen> {
  Map<String, String> FormValues = {
    "Img": "",
    "ProductCode": "",
    "ProductName": "",
    "Qty": "",
    "TotalPrice": "",
    "UnitPrice": "",
  };
  bool Loading= false;

  @override
  void initState() {
    setState(() {
      FormValues.update("Img", (value) => widget.productItem["Img"]);
      FormValues.update("ProductCode", (value) => widget.productItem["ProductCode"]);
      FormValues.update("ProductName", (value) => widget.productItem["ProductName"]);
      FormValues.update("Qty", (value) => widget.productItem["Qty"]);
      FormValues.update("TotalPrice", (value) => widget.productItem["TotalPrice"]);
      FormValues.update("UnitPrice", (value) => widget.productItem["UnitPrice"]);
    });
  }


  MyInputOnChange(MapKey, TextValue) {
    setState(() {
      FormValues.update(MapKey, (value) => TextValue);
    });
  }

  FormOnSubmit()async {
    if (FormValues['Img']!.length == 0) {
      ErrorToast('Image Link Required!');
    } else if (FormValues['ProductCode']!.length == 0) {
      ErrorToast('Product Code Required!');
    } else if (FormValues['ProductName']!.length == 0) {
      ErrorToast('Product Name Required!');
    } else if (FormValues['Qty']!.length == 0) {
      ErrorToast('Product Qty Required!');
    } else if (FormValues['TotalPrice']!.length == 0) {
      ErrorToast('Total Price Required!');
    } else if (FormValues['UnitPrice']!.length == 0) {
      ErrorToast('Unit Price Required!');
    }else{
      //Data Rest API.... post
      setState(() {
        Loading= true;
      });
      await ProductUpdateRequest(FormValues,widget.productItem["_id"]);//Product Update
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context)=>Productgridviewscreen()),
          (Route route)=>false

      );

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
      body: Stack(
        children: [
          //Background
          ScreenBackgroud(context),
          Container(
            child:
            Loading?Center(child: CircularProgressIndicator(),)
                :SingleChildScrollView(
              padding: EdgeInsets.all(25),
              child: Column(
                children: [
                  TextFormField(
                    initialValue: FormValues['ProductName'],
                    onChanged: (TextValue) {
                      MyInputOnChange("ProductName", TextValue);
                    },
                    decoration: AppInputDecoration('Product Name'),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    initialValue: FormValues['ProductCode'],
                    onChanged: (TextValue) {
                      MyInputOnChange("ProductCode", TextValue);
                    },
                    decoration: AppInputDecoration('Product Code'),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    initialValue: FormValues['Img'],
                    onChanged: (TextValue) {
                      MyInputOnChange("Img", TextValue);
                    },
                    decoration: AppInputDecoration('Product Image'),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    initialValue: FormValues['UnitPrice'],
                    onChanged: (TextValue) {
                      MyInputOnChange("UnitPrice", TextValue);
                    },
                    decoration: AppInputDecoration('Unit Price'),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    initialValue: FormValues['TotalPrice'],
                    onChanged: (TextValue) {
                      MyInputOnChange("TotalPrice", TextValue);
                    },
                    decoration: AppInputDecoration('Total Price'),
                  ),
                  SizedBox(height: 20),
                  AppDropDownStyle(
                    DropdownButton(
                      isExpanded: true,
                      underline: Container(),
                      value: FormValues["Qty"],
                      items: [
                        DropdownMenuItem(child: Text('Select Qt'), value: ''),
                        DropdownMenuItem(child: Text('1 pcs'), value: '1 pcs'),
                        DropdownMenuItem(child: Text('2 pcs'), value: '2 pcs'),
                        DropdownMenuItem(child: Text('3 pcs'), value: '3 pcs'),
                        DropdownMenuItem(child: Text('4 pcs'), value: '4 pcs'),
                        DropdownMenuItem(child: Text('5 pcs'), value: '5 pcs'),
                        DropdownMenuItem(child: Text('6 pcs'), value: '6 pcs'),
                      ],
                      onChanged: (TextValue) {
                        MyInputOnChange("Qty", TextValue);
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    child: ElevatedButton(
                      style: AppButtonStyle(),
                      onPressed: () {
                        FormOnSubmit();
                      },
                      child: SuccessButtonChild('Submit'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

