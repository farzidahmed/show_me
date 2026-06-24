import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:intl/intl.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/socket_service.dart';
import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/group_chat/model/chat_retrive_api.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GroupChatScreen extends StatefulWidget {
  final int tripId;
  // final String myEmail;

  const GroupChatScreen({
    super.key,
    required this.tripId,
    //required this.myEmail,
  });

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  final userId = appData.read(KKeyUserId);
  List<Datum> messages = [];
  bool isLoading = true;
  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initChat();
  }

  void _initChat() {
    // WebSocket connect
    SocketService.connect(widget.tripId, (data) {
      _handleIncomingMessage(data);
    });

    // Fetch initial chat messages
    _fetchMessages();
  }

  void _handleIncomingMessage(dynamic data) {
    try {
      final jsonData = data is String ? json.decode(data) : data;

      if (jsonData is Map) {
        if (jsonData['type'] == 'history' && jsonData['messages'] != null) {
          final list =
              (jsonData['messages'] as List)
                  .map((e) => Datum.fromJson(e))
                  .toList();
          setState(() {
            messages = list;
            isLoading = false;
          });
          _scrollToBottom();
        } else if (jsonData['type'] == 'chat_message' &&
            jsonData['message'] != null) {
          final msg = Datum.fromJson(jsonData['message']);

          /// if (msg.sender == userId) return;

          setState(() {
            messages.add(msg);
          });
          _scrollToBottom();
        }
      }
    } catch (e) {
      log('❌ Failed to parse message: $e');
    }
  }

  Future<void> _fetchMessages() async {
    try {
      setState(() => isLoading = true);
      await getChatRetriveRx.getChatRetrive(id: widget.tripId);

      final data = getChatRetriveRx.getFatchPersonStream.valueOrNull;
      if (data != null && data is List) {
        setState(() {
          messages = List<Datum>.from(data);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      log('Fetch messages error: $e');
      setState(() => isLoading = false);
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    final msg = {
      "type": "chat_message",
      "message": text,
      "trip_id": widget.tripId,
    };
    SocketService.sendMessage(msg);

    // ❌ এখানে locally add করবেন না
    // শুধু server থেকে আসা message show করুন

    textController.clear();
    _scrollToBottom();
  }

  @override
  void dispose() {
    SocketService.disconnect();
    textController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  String _formatTime(DateTime? dateTime) {
    final dt = dateTime ?? DateTime.now();
    return DateFormat.jm().format(dt.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    log("user id>>>>>>>>>$userId");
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
            Text("Group Chat", style: TextFontStyle.headline20w600c1A1A1AsfPro),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Messages list
            Expanded(
              child:
                  isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : messages.isEmpty
                      ? Center(
                        child: Text(
                          'No messages yet',
                          style: TextFontStyle.headline14w400c3D4040sfPro,
                        ),
                      )
                      : ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.all(16.w),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[index];
                          final bool isSent = msg.sender == userId;
                          log(
                            'Message sender: ${msg.sender} (${msg.sender.runtimeType})',
                          );
                          log('My userId: $userId (${userId.runtimeType})');
                          log('isSent: $isSent');
                          return Row(
                            mainAxisAlignment:
                                isSent
                                    ? MainAxisAlignment.end
                                    : MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment:
                                    isSent
                                        ? CrossAxisAlignment.end
                                        : CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(bottom: 4.h),
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    padding: EdgeInsets.all(16.sp),
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.of(context).size.width *
                                          0.7,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          isSent
                                              ? AppColor.c2C3E50
                                              : AppColor.cE6E6E6,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.r),
                                      ),
                                    ),
                                    child: Text(
                                      msg.content ?? "",
                                      style:
                                          isSent
                                              ? TextFontStyle
                                                  .headline14w400c3D4040sfPro
                                                  .copyWith(
                                                    color: AppColor.cFFFFFF,
                                                  )
                                              : TextFontStyle
                                                  .headline14w400c3D4040sfPro
                                                  .copyWith(
                                                    color: AppColor.c6C757D,
                                                  ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: isSent ? 0 : 12.w,
                                      right: isSent ? 12.w : 0,
                                      bottom: 8.h,
                                    ),
                                    child: Text(
                                      _formatTime(msg.timestamp),
                                      style: TextFontStyle
                                          .headline12w400c6C757DsfPro
                                          .copyWith(fontSize: 10.sp),
                                    ),
                                  ),
                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                  UIHelper.verticalSpaceSmall,
                                ],
                              ),
                            ],
                          );
                        },
                      ),
            ),

            // Input field
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: CustomFormField(
                borderRadius: 40.r,
                controller: textController,
                hintText: 'Message',
                fillColor: AppColor.cFFFFFF,
                suffixIcon: GestureDetector(
                  onTap: _sendMessage,
                  child: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: SvgPicture.asset(
                      Assets.icons.sendIcons,
                      width: 30.w,
                    ),
                  ),
                ),
              ),
            ),
            UIHelper.horizontalSpaceSmall,
          ],
        ),
      ),
    );
  }
}
