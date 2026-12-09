import 'package:api_app/src/controllers/photo_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final PhotoController controller = Get.put(PhotoController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal, title: Text('Home Page')),

      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }
        return ListView.builder(
          shrinkWrap: true,

          itemCount: controller.photos.length,

          itemBuilder: (context, index) {
            final photo = controller.photos[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                height: 320,
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(),
                  color: Colors.greenAccent,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(15),
                        child: Image.network(
                          photo.url,
                          height: 150,
                          width: Get.width,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(15),
                            child: Image.network(
                              photo.url,
                              height: 50,
                              width: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 5),
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(15),
                            child: Image.network(
                              photo.url,
                              height: 50,
                              width: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 5),
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(),
                            ),
                            child: IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.image),
                            ),
                          ),
                        ],
                      ),
                      ListTile(
                        title: Text(
                          photo.title,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(photo.thumbnailUrl),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
