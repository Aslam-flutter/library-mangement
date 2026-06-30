import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/core/services/cloud_services.dart';
import 'package:library_management/model/add_book_model.dart';
import 'package:library_management/view_model/drop_down_provider.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:provider/provider.dart';

class AddBookPage extends StatelessWidget {
  AddBookPage({super.key});
  final nameCtr = TextEditingController();
  final authorCtr = TextEditingController();
  final urlCtr = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DropDownProvider>(context);
    final imageProvider = Provider.of<LibararyProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: customText(
          text: 'Add books',
          fs: 20,
          fw: FontWeight.bold,
          color: Colors.white,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.save, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Center(child: CircleAvatar(radius: 80)),
              sh(30),
              customText(text: 'Book Name', fs: 18, fw: FontWeight.bold),
              sh(4),
              TextField(
                controller: nameCtr,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Icons.book_outlined, color: Colors.black45),
                  hint: customText(
                    text: 'Enter book name',
                    color: Colors.black45,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                ),
              ),
              sh(20),
              customText(text: 'Author', fs: 18, fw: FontWeight.bold),
              sh(4),
              TextField(
                controller: authorCtr,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Icons.person_outline, color: Colors.black45),
                  hint: customText(
                    text: 'Enter author name',
                    color: Colors.black45,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                ),
              ),
              sh(20),
              customText(text: 'Image URL', fs: 18, fw: FontWeight.bold),
              sh(4),
              TextField(
                controller: urlCtr,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Icons.image_outlined, color: Colors.black45),
                  hint: customText(
                    text: 'Enter book image url',
                    color: Colors.black45,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                ),
              ),
              sh(20),
              customText(text: 'Category', fs: 18, fw: FontWeight.bold),
              sh(4),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setDialogState) {
                          return Dialog(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 16,
                                    top: 16,
                                    bottom: 6,
                                  ),
                                  child: customText(
                                    text: 'Select category',
                                    fs: 20,
                                    fw: FontWeight.bold,
                                  ),
                                ),
                                Divider(thickness: 2),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: provider.categories.length,
                                  itemBuilder: (context, index) {
                                    return Column(
                                      children: [
                                        RadioListTile<String>(
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          title: customText(
                                            text: provider.categories[index],
                                          ),
                                          groupValue:
                                              provider.selectedCatergory,
                                          value: provider.categories[index],
                                          onChanged: (value) {
                                            setDialogState(() {
                                              provider.selectedCatergory =
                                                  value!;
                                            });
                                          },
                                        ),
                                        // ListTile(
                                        //   onTap: () {
                                        //     provider.selectedCatergory =
                                        //         provider.categories[index];
                                        //     provider.selectCategory(
                                        //       provider.selectedCatergory,
                                        //     );
                                        //   },
                                        //   title: customText(
                                        //     text: provider.categories[index],
                                        //     fs: 16,
                                        //   ),
                                        //   trailing: Icon(
                                        //     Icons.radio_button_off_outlined,
                                        //   ),
                                        // ),
                                        // index < provider.categories.length - 1
                                        //     ? Divider()
                                        //     : SizedBox(),
                                      ],
                                    );
                                  },
                                ),
                                MaterialButton(
                                  height: 50,
                                  minWidth: double.infinity,
                                  color: AppColors.primaryDark,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: customText(
                                    text: 'Select',
                                    color: Colors.white,
                                    fs: 16,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.list_outlined, color: Colors.black45),
                    title: customText(
                      text: provider.selectedCatergory,
                      // 'Select category',
                      color: Colors.black45,
                    ),
                    trailing: Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ),
              sh(100),
              MaterialButton(
                height: 56,
                minWidth: double.infinity,
                color: AppColors.primaryDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onPressed: () async {
                  imageProvider.setLoading(true);
                  AddBookModel model = AddBookModel(
                    bookName: nameCtr.text.trim(),
                    bookAuthor: authorCtr.text.trim(),
                    category: provider.selectedCatergory,
                    imageUrl: urlCtr.text.trim(),
                  );

                  await CloudServices().addBookDetails(model);

                  Navigator.pop(context);
                  imageProvider.setLoading(false);
                  //   final bookDoc = await FirebaseFirestore.instance
                  //       .collection("books")
                  //       .get();
                  //   String totalBooks = bookDoc.docs.length.toString();
                  //   await FirebaseFirestore.instance
                  //       .collection("adminHomeDetails")
                  //       .doc('hZI70BvejUk8sQlwbvrs')
                  //       .update({"totalBooks": totalBooks});
                },
                child: imageProvider.isLoading
                    ? SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : customText(
                        text: 'Save Book',
                        fs: 16,
                        color: Colors.white,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
