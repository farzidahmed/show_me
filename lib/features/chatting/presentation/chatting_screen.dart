import 'dart:async';
import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/help_center/model/get_message_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChattingScreen extends StatefulWidget {
  const ChattingScreen({super.key});

  @override
  State<ChattingScreen> createState() => _ChattingScreenState();
}

class _ChattingScreenState extends State<ChattingScreen> {
  final TextEditingController messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _pollingTimer;

  @override
  void initState() {
    super.initState();
    _startPolling();
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _startPolling() {
    // Initial fetch
    getMessageRx.getMessage();
    // Start periodic polling every 5 seconds
    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      getMessageRx.getMessage();
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    log("chat id ${chatCreateRx.chatId}");
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => NavigationService.goBack,
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceMedium,
            Text(
              "Chat on Messenger",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// Messages list
            Expanded(
              child: StreamBuilder(
                stream: getMessageRx.getMessageStream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting &&
                      !snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError || snapshot.data == null) {
                    return Center(
                      child: Text(
                        "Error loading messages",
                        style: TextFontStyle.headline14w400c3D4040sfPro,
                      ),
                    );
                  }

                  // Access the current chat ID
                  final activeChatId = chatCreateRx.chatId;

                  // Find the matching datum in the list
                  final datum = snapshot.data?.data?.firstWhere(
                    (d) => d.id == activeChatId,
                    orElse: () => Datum(),
                  );

                  final List<Message> chatMessages = datum?.messages ?? [];

                  if (chatMessages.isEmpty) {
                    return Center(
                      child: Text(
                        "No messages yet.",
                        style: TextFontStyle.headline14w400c3D4040sfPro,
                      ),
                    );
                  }

                  final userId = appData.read(KKeyUserId);
                  WidgetsBinding.instance.addPostFrameCallback(
                    (_) => _scrollToBottom(),
                  );

                  return ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.all(16.w),
                    itemCount: chatMessages.length,
                    itemBuilder: (context, index) {
                      final msg = chatMessages[index];
                      // Use typed field: sender
                      // Identification logic:
                      // 1. Matches the stored userId (email)
                      // 2. Or explicitly says "user" (common role name)
                      final bool isSent =
                          msg.sender?.toString().toLowerCase() ==
                              userId?.toString().toLowerCase() ||
                          msg.sender?.toString().toLowerCase() == "user";

                      return Row(
                        mainAxisAlignment:
                            isSent
                                ? MainAxisAlignment.end
                                : MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment:
                                isSent
                                    ? CrossAxisAlignment.end
                                    : CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.only(bottom: 8.h),
                                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                padding: EdgeInsets.all(16.sp),
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 0.7,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      isSent
                                          ? AppColor.c2C3E50
                                          : AppColor.cE6E6E6,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10.r),
                                    topRight: Radius.circular(10.r),
                                    bottomLeft:
                                        isSent
                                            ? Radius.circular(10.r)
                                            : Radius.circular(0),
                                    bottomRight:
                                        isSent
                                            ? Radius.circular(0)
                                            : Radius.circular(10.r),
                                  ),
                                ),
                                child: Text(
                                  msg.message ?? "",
                                  style:
                                      isSent
                                          ? TextFontStyle
                                              .headline14w400c3D4040sfPro
                                              .copyWith(color: AppColor.cFFFFFF)
                                          : TextFontStyle
                                              .headline14w400c3D4040sfPro
                                              .copyWith(
                                                color: AppColor.c6C757D,
                                              ),
                                ),
                              ),
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              UIHelper.verticalSpaceSmall,
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),

            /// Input field (moves above keyboard automatically)
            Padding(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: CustomFormField(
                controller: messageController,
                hintText: 'Ask a question...',
                fillColor: AppColor.cFFFFFF,
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () {
                      final message = messageController.text.trim();
                      final chatId = chatCreateRx.chatId?.toString();

                      if (message.isNotEmpty && chatId != null) {
                        sendMessageRx
                            .sendMessage(chatId: chatId, message: message)
                            .then((success) {
                              if (success) {
                                messageController.clear();
                                getMessageRx
                                    .getMessage(); // Refresh immediately
                              }
                            });
                      }
                    },
                    child: SvgPicture.asset(
                      Assets.icons.sendIcons,
                      width: 40.w,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
