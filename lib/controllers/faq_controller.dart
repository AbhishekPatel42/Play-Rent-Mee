import 'package:get/get.dart';

import '../model/faq_model.dart';


class FAQController extends GetxController {
  var faqList = Rx<List<FAQModel>>([]);
  final isExpanded = <RxBool>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadList();
  }

  void loadList() {
    final data = [
      FAQModel(
        question: "What is Rent Me",
        answer:
            "Rent Me is a room rental platform where users can search rooms near their location and owners can list their rooms for rent easily.",
      ),
      FAQModel(
          question: "How do I add my room for rent?",
          answer:
              "Go to “Add Room” option, fill in the details like room title, description, rent price, location, and upload photos, then submit. Your room will be visible to users searching nearby."),
      FAQModel(
          question: "How can I search for rooms? ",
          answer:
              "Rent Me uses your current location to show available rooms near you.You can also apply filters like price range, distance, and room type to find the best match. "),
      FAQModel(
          question: "Is my data safe on Rent Me?",
          answer:
              "Yes, all your data is stored securely using Firebase and is never shared with third parties without your permission."),
      FAQModel(
          question: "Is Rent Me free to use?",
          answer:
              "Yes, Rent Me is completely free for users searching for rooms."),
      FAQModel(
          question: "How do I edit or remove my room listing?",
          answer:
              "Go to “My Rooms” in the bottom navigation, select the room you want to edit/delete, and update it anytime.")  ,
      FAQModel(
          question: "How can I contact Rent Me support?",
          answer:
              "Go to Settings → Contact Us and send your query. Our support team will help you as soon as possible.")
    ];
    faqList.value = data;
    isExpanded.value = List.generate(
      data.length,
      (index) => false.obs,
    );
  }

  void toggleExpand(int index, bool isOpen) {
    isExpanded[index].value = isOpen;
  }
}
