import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/app_icon_button.dart';
import 'package:foodies/core/commonwidgets/custom_app_bar.dart';
import 'package:foodies/core/commonwidgets/custom_inkwell.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_text_field.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/chat/controller/chat_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChatController>();

    return Scaffold(
      backgroundColor: Scolors.background,
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        elevation: false,

        titleWidget: Row(
          children: [
            Stack(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: Scolors.orange,
                  child: Icon(
                    Icons.support_agent,
                    color: Scolors.white,
                    size: 20,
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Scolors.white, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    "Foodies Assistant",
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Scolors.black,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  CustomText(
                    "Online",
                    fontSize: 11,
                    color: Colors.green.shade600,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          AppIconButton(
            icon: Icons.call_outlined,
            color: Scolors.black.withOpacity(0.6),
            size: 22,
            onPressed: () {},
          ),
          AppIconButton(
            icon: Icons.info_outline,
            color: Scolors.black.withOpacity(0.6),
            size: 22,
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF9F5), // Soft peach cream
              Color(0xFFE5DEDD), // Soft beige (lighter Scolors.background)
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Scolors.orange.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Scolors.orange.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: Scolors.orange,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: CustomText(
                          "Select a quick question below or type your message for instant support replies.",
                          fontSize: 12,
                          color: Scolors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: Obx(() {
                  final msgs = controller.messages;

                  if (msgs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 48,
                            color: Scolors.black.withOpacity(0.4),
                          ),
                          const SizedBox(height: 12),
                          CustomText(
                            "No messages yet. Say hello!",
                            fontSize: 14,
                            color: Scolors.black.withOpacity(0.6),
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    itemCount: msgs.length,
                    itemBuilder: (context, index) {
                      final message = msgs[msgs.length - 1 - index];
                      final isUser = message.senderId == 'user';
                      final timeStr = DateFormat(
                        'hh:mm a',
                      ).format(message.createdAt);

                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.75,
                          ),
                          decoration: BoxDecoration(
                            gradient: isUser
                                ? const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [Scolors.orange, Scolors.activeDot],
                                  )
                                : null,
                            color: isUser ? null : const Color(0xFFFFFDFB),
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(16),
                              topRight: const Radius.circular(16),
                              bottomLeft: isUser
                                  ? const Radius.circular(16)
                                  : Radius.zero,
                              bottomRight: isUser
                                  ? Radius.zero
                                  : const Radius.circular(16),
                            ),
                            border: isUser
                                ? null
                                : Border.all(
                                    color: Scolors.orange.withOpacity(0.2),
                                    width: 1,
                                  ),
                            boxShadow: [
                              BoxShadow(
                                color: Scolors.black.withOpacity(0.06),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                message.message,
                                color: isUser ? Scolors.white : Scolors.black,
                                fontSize: 14.5,
                                height: 1.3,
                                fontWeight: FontWeight.w500,
                              ),
                              const SizedBox(height: 4),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: CustomText(
                                  timeStr,
                                  fontSize: 10,
                                  color: isUser
                                      ? Scolors.white.withOpacity(0.7)
                                      : Scolors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                color: Colors.transparent,
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: controller.supportPrompts.length,
                  itemBuilder: (context, index) {
                    final prompt = controller.supportPrompts[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ActionChip(
                        onPressed: () {
                          controller.sendMessage(prompt["value"]!);
                        },
                        label: CustomText(
                          prompt["label"]!,
                          color: Scolors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        backgroundColor: const Color(0xFFFFF9F5),
                        side: BorderSide(
                          color: Scolors.orange.withOpacity(0.3),
                          width: 1,
                        ),
                        shadowColor: Scolors.orange.withOpacity(0.1),
                        elevation: 2,
                      ),
                    );
                  },
                ),
              ),

              Container(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 8,
                  bottom: 20,
                ),
                decoration: const BoxDecoration(color: Colors.transparent),
                child: CustomTextField(
                  controller: controller.messageController,
                  hintText: 'Type a message...',
                  fillColor: Scolors.white,
                  onFieldSubmitted: (val) {
                    controller.sendMessage(val);
                  },
                  suffixIcon: Container(
                    margin: const EdgeInsets.only(right: 8, top: 6, bottom: 6),
                    child: CustomInkWell(
                      onTap: () {
                        controller.sendMessage(
                          controller.messageController.text,
                        );
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Scolors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.send,
                          size: 16,
                          color: Scolors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
