import 'dart:async';
import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/socket_service.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GroupChatScreen extends StatefulWidget {
  final int tripId;
  const GroupChatScreen({super.key, required this.tripId});

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  List<Map<String, dynamic>> messages = [];
  StreamSubscription? _messagesSubscription;
  bool isLoading = true;

  void _initChat() {
    // Connect socket
    try {
      SocketService.connect(widget.tripId);
    } catch (e) {
      log('Socket connect error: $e');
    }

    // Listen to chat messages stream
    _messagesSubscription = getChatRetriveRx.getFatchPersonStream.listen((
      data,
    ) {
      if (data == null) return;
      _updateMessages(data);
    }, onError: (err) => log('Stream error: $err'));

    // Fetch messages initially
    _fetchMessages();
  }

  void _updateMessages(dynamic data) {
    setState(() {
      // Assuming data structure - adjust according to your actual API response
      if (data is Map && data.containsKey('messages')) {
        messages = List<Map<String, dynamic>>.from(data['messages']);
      } else if (data is List) {
        messages = List<Map<String, dynamic>>.from(data);
      }
      isLoading = false;
    });
    log('Messages updated: ${messages.length} messages');
  }

  Future<void> _fetchMessages() async {
    try {
      setState(() => isLoading = true);
      await getChatRetriveRx.getChatRetrive(id: widget.tripId);

      // Get the data from the stream after fetching
      final data = getChatRetriveRx.getFatchPersonStream.valueOrNull;
      if (data != null) {
        _updateMessages(data);
      }
    } catch (e) {
      log("Fetch messages error: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _initChat();
  }

  @override
  void dispose() {
    _messagesSubscription?.cancel();
    SocketService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log("Trip id>>>>>>>>>>${widget.tripId}");
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => NavigationService.goBack,
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            SizedBox(width: 12.w),
            Text("Group Chat", style: TextFontStyle.headline20w600c1A1A1AsfPro),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// Messages list
            Expanded(
              child:
                  isLoading
                      ? Center(child: CircularProgressIndicator())
                      : messages.isEmpty
                      ? Center(
                        child: Text(
                          'No messages yet',
                          style: TextFontStyle.headline14w400c3D4040sfPro,
                        ),
                      )
                      : ListView.builder(
                        padding: EdgeInsets.all(16.w),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[index];
                          final bool isSent = msg["isSent"] ?? false;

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
                                    margin: EdgeInsets.only(bottom: 8.h),
                                    padding: EdgeInsets.all(12.sp),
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
                                      msg["text"] ?? "",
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
                                  UIHelper.verticalSpace(10.h),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
            ),

            /// Input field (moves above keyboard automatically)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: CustomFormField(
                hintText: 'Ask a question...',
                fillColor: AppColor.cFFFFFF,
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(Assets.icons.sendIcons, width: 40.w),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
