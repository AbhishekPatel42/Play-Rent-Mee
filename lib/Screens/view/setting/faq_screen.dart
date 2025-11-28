import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/faq_controller.dart';
import 'about_us_screen.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final faqController = Get.put(FAQController());

  final _titleStyle =
      const TextStyle(fontSize: 36, fontWeight: FontWeight.w500);
  final _questionStyle =
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
  final _answerStyle = const TextStyle(
      fontSize: 14, color: Colors.grey, fontStyle: FontStyle.italic);

  @override
  Widget build(BuildContext context) {
    return HungerContainer(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text("FQA"),centerTitle: true,),
        body: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  Text("Frequently", style: _titleStyle),
                  Text("Asked Questions", style: _titleStyle),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Divider(
              color: Colors.grey,
              thickness: 0.5,
            ),
            Expanded(child: _faqList),
          ],
        ),
      ),
    );
  }

  Widget get _faqList => Obx(() {
        if (faqController.faqList.value.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.separated(
          separatorBuilder: (_, __) => const Divider(
            color: Colors.grey,
            thickness: 0.5,
          ),
          padding: const EdgeInsets.all(10),
          itemCount: faqController.faqList.value.length,
          itemBuilder: (_, index) {
            final item = faqController.faqList.value[index];

            return Card(
              color: Colors.transparent,
              elevation: 0,
              child: ExpansionTile(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero),
                tilePadding: EdgeInsets.zero,
                onExpansionChanged: (isOpen) =>
                    faqController.toggleExpand(index, isOpen),
                title: Text(item.question, style: _questionStyle),
                trailing: Obx(() => Icon(
                    size: 25,
                    faqController.isExpanded[index].value
                        ? Icons.close
                        : Icons.add,
                    color: Colors.teal)),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(item.answer, style: _answerStyle),
                  ),
                ],
              ),
            );
          },
        );
      });
}
