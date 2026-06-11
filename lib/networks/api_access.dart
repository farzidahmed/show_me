import 'package:claradonaldson_app/features/add_to_do_list/data/rx_add_to_do/rx.dart';
import 'package:claradonaldson_app/features/add_to_do_list/data/rx_delete_trip/rx.dart';
import 'package:claradonaldson_app/features/add_to_do_list/data/rx_edit_todo/rx.dart';
import 'package:claradonaldson_app/features/add_to_do_list/data/rx_fatch_person/rx.dart';
import 'package:claradonaldson_app/features/add_to_do_list/data/rx_get_to_do/rx.dart';
import 'package:claradonaldson_app/features/add_to_do_list/data/rx_toggle_to_do/rx.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/person_reponse.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/to_dos_response.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/toggle_to_do_response.dart';
import 'package:claradonaldson_app/features/auth/data/rx_forget_password/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_google_login/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_login/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_notification_token/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_resend_otp/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_reset_password/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_sign_up/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_verify_otp/rx.dart';
import 'package:claradonaldson_app/features/auth/data/user_verify/rx_user_verify/rx.dart';
import 'package:claradonaldson_app/features/auth/model/login_respones.dart';
import 'package:claradonaldson_app/features/booking_details/data/rx_booking_add_document/rx.dart';
import 'package:claradonaldson_app/features/booking_details/data/rx_edit_booking/rx.dart';
import 'package:claradonaldson_app/features/calender/data/rx_get_trip/rx.dart';
import 'package:claradonaldson_app/features/calender/model/calender_response.dart';
import 'package:claradonaldson_app/features/change_password/data/rx_change_password/rx.dart';
import 'package:claradonaldson_app/features/edit_profile/data/rx_edit_profile/rx.dart';
import 'package:claradonaldson_app/features/group_chat/data/rx_chat_retrip_api/rx.dart';
import 'package:claradonaldson_app/features/group_chat/model/chat_retrive_api.dart';
import 'package:claradonaldson_app/features/help_center/data/rx_chat_create/rx.dart';
import 'package:claradonaldson_app/features/help_center/data/rx_get_message/rx.dart';
import 'package:claradonaldson_app/features/help_center/data/rx_send_mesage/rx.dart';
import 'package:claradonaldson_app/features/help_center/model/get_message_response.dart';
import 'package:claradonaldson_app/features/home/data/rx_add_trip/rx.dart';
import 'package:claradonaldson_app/features/home/data/rx_delete_trip/rx.dart';
import 'package:claradonaldson_app/features/home/data/rx_get_trip/rx.dart';
import 'package:claradonaldson_app/features/home/data/rx_search_trip/rx.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/features/home/model/search_trip_response.dart';
import 'package:claradonaldson_app/features/notification_screen/data/rx_notificaiton/rx.dart';
import 'package:claradonaldson_app/features/notification_screen/data/rx_trip_accept/rx.dart';
import 'package:claradonaldson_app/features/notification_screen/data/rx_trip_invite/rx.dart';
import 'package:claradonaldson_app/features/notification_screen/model/notification_model.dart';
import 'package:claradonaldson_app/features/privecy_policy/data/rx_privacy_policy/rx.dart';
import 'package:claradonaldson_app/features/privecy_policy/model/privacy_policy_response.dart';
import 'package:claradonaldson_app/features/profile/data/rx_delete_account/rx.dart';
import 'package:claradonaldson_app/features/profile/data/rx_log_out/rx.dart';
import 'package:claradonaldson_app/features/profile/data/rx_profile/rx.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/features/reimburse_pay/data/rx_payment_client/rx.dart';
import 'package:claradonaldson_app/features/reimburse_pay/data/rx_reiburse_detials_api/rx.dart';
import 'package:claradonaldson_app/features/reimburse_pay/model/expense_details_response.dart';
import 'package:claradonaldson_app/features/terms_and_condition/data/rx_terms_and_condition/rx.dart';
import 'package:claradonaldson_app/features/terms_and_condition/model/terms_and_condition_response.dart';
import 'package:claradonaldson_app/features/travel_expense/data/rx_add_expense/rx.dart';
import 'package:claradonaldson_app/features/travel_expense/data/rx_currency/rx.dart';
import 'package:claradonaldson_app/features/travel_expense/data/rx_edit_expense/rx.dart';
import 'package:claradonaldson_app/features/travel_expense/data/rx_expense_list/rx.dart';
import 'package:claradonaldson_app/features/travel_expense/model/currency_response.dart';
import 'package:claradonaldson_app/features/travel_expense/model/get_expense_list_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/data/rx_expense/rx.dart';
import 'package:claradonaldson_app/features/travel_expense_list/data/rx_expense_balance/rx.dart';
import 'package:claradonaldson_app/features/travel_expense_list/data/rx_reimburs_balance/rx.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_balance_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/reimburse_response.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_add_booking/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_get_booking/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_get_booking_details/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_get_trip_details/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_invite_member/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_member_access/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_trip_edit/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_trip_member/rx.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_update_booking/rx.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_details.response.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_add_document/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_add_member/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_edit_member/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_delete_documents/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_delete_remove/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_edit_documents/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_get_documents/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_get_documents_person/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_get_members/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_person/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_search_ducoments/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_search_memeber/rx.dart';
import 'package:claradonaldson_app/features/wallet_list/model/documents_response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/member_search_response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/members_response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_docs_response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_response_wallet.dart';
import 'package:claradonaldson_app/features/wallet_list/model/search_documents_response.dart';
import 'package:rxdart/rxdart.dart';

SignupRx signupRx = SignupRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
UserVerifyOtpRx verifyOtpRx = UserVerifyOtpRx(
  empty: LoginResponse(),
  dataFetcher: BehaviorSubject<LoginResponse>(),
);
LoginRx loginRx = LoginRx(
  empty: LoginResponse(),
  dataFetcher: BehaviorSubject<LoginResponse>(),
);
ForgetPassRx forgetPassRx = ForgetPassRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
VerifyForgetPassOtpRx verifyForgetPassOtpRx = VerifyForgetPassOtpRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
ResetPasswordRx resetPasswordRx = ResetPasswordRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
LogoutRX logoutRX = LogoutRX(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetProfileRx getProfileRx = GetProfileRx(
  empty: ProfileResponse(),
  dataFetcher: BehaviorSubject<ProfileResponse>(),
);
EditProfileRx editProfileRx = EditProfileRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
ChangePassRx changePassRx = ChangePassRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
DeleteAccountRx deleteAccountRx = DeleteAccountRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
AddTripRx addTripRx = AddTripRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetTripDetailsRx getTripDetailsRx = GetTripDetailsRx(
  empty: TripDetailsResponse(),
  dataFetcher: BehaviorSubject<TripDetailsResponse>(),
);
AddBookingRx addBookingRx = AddBookingRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetTripRx getTripRx = GetTripRx(
  empty: GetTripResponse(),
  dataFetcher: BehaviorSubject<GetTripResponse>(),
);
GetBookingRx getBookingRx = GetBookingRx(
  empty: BookingResponse(),
  dataFetcher: BehaviorSubject<BookingResponse>(),
);
EditTripRx editTripRx = EditTripRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
UpdateBookingRx updateBookingRx = UpdateBookingRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetExpenseRx getExpenseRx = GetExpenseRx(
  empty: GetExpenseListResponse(),
  dataFetcher: BehaviorSubject<GetExpenseListResponse>(),
);
InviteMemberRx inviteMemberRx = InviteMemberRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
ExpenseRx expenseRx = ExpenseRx(
  empty: ExpenseResponse(),
  dataFetcher: BehaviorSubject<ExpenseResponse>(),
);
GetTodosListRx getTodosListRx = GetTodosListRx(
  empty: TodosResponse(),
  dataFetcher: BehaviorSubject<TodosResponse>(),
);
ToggleTodoRx toggleTodoRx = ToggleTodoRx(
  empty: ToggleTodoResponse(),
  dataFetcher: BehaviorSubject<ToggleTodoResponse>(),
);
AddTodoRx addTodoRx = AddTodoRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetFatchPersonRx getFatchPersonRx = GetFatchPersonRx(
  empty: PersonResponse(),
  dataFetcher: BehaviorSubject<PersonResponse>(),
);
EditTodosRx editTodosRx = EditTodosRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
AddDocumentsRx addDocumentsRx = AddDocumentsRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetdocumentsRx getdocumentsRx = GetdocumentsRx(
  empty: DocumentsResponse(),
  dataFetcher: BehaviorSubject<DocumentsResponse>(),
);
DeletedDocumentsRx deletedDocumentsRx = DeletedDocumentsRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetSearchDocumentsRx getSearchDocumentsRx = GetSearchDocumentsRx(
  empty: SearchDocumentsResponse(),
  dataFetcher: BehaviorSubject<SearchDocumentsResponse>(),
);
GetMemberListRx getMemberListRx = GetMemberListRx(
  empty: MemberListResponse(),
  dataFetcher: BehaviorSubject<MemberListResponse>(),
);
GetBookingDetailsRx getBookingDetailsRx = GetBookingDetailsRx(
  empty: GetBookingDetailsResponse(),
  dataFetcher: BehaviorSubject<GetBookingDetailsResponse>(),
);
EditBookingRx editBookingRx = EditBookingRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
EditDocumentsRx editDocumentsRx = EditDocumentsRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetMembersRx getMembersRx = GetMembersRx(
  empty: MembersResponse(),
  dataFetcher: BehaviorSubject<MembersResponse>(),
);
DeleteMembersRx deleteMembersRx = DeleteMembersRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
AddExpenseRx addExpenseRx = AddExpenseRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
EditExpenseRx editExpenseRx = EditExpenseRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetSearchTripRx getSearchTripRx = GetSearchTripRx(
  empty: SearchTripResponse(),
  dataFetcher: BehaviorSubject<SearchTripResponse>(),
);
ExpenseBalanceRx expenseBalanceRx = ExpenseBalanceRx(
  empty: ExpenseBalanceResponse(),
  dataFetcher: BehaviorSubject<ExpenseBalanceResponse>(),
);
ReimburseBalanceRx reimburseBalanceRx = ReimburseBalanceRx(
  empty: ReimburseBalanceResponse(),
  dataFetcher: BehaviorSubject<ReimburseBalanceResponse>(),
);
GetChatRetriveRx getChatRetriveRx = GetChatRetriveRx(
  empty: ChatRetriveResponse(),
  dataFetcher: BehaviorSubject<ChatRetriveResponse>(),
);
GetSearchMemeberRx getSearchMemeberRx = GetSearchMemeberRx(
  empty: MemberSearchResponse(),
  dataFetcher: BehaviorSubject<MemberSearchResponse>(),
);
AddPersonRx addPersonRx = AddPersonRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);

EditPersonRx editPersonRx = EditPersonRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
DeleteTripRx deleleteTripRx = DeleteTripRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
DeleteTodoRx deleteTodoRx = DeleteTodoRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
ResendRx resendRx = ResendRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
TokenRx tokenRx = TokenRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
AccessMemberRx accessMemberRx = AccessMemberRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
BookingAddDocumentsRx bookingAddDocumentsRx = BookingAddDocumentsRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
SocialLoginRx socialLoginRx = SocialLoginRx(
  empty: LoginResponse(),
  dataFetcher: BehaviorSubject<LoginResponse>(),
);
PrivecyPolicyRx privecyPolicyRx = PrivecyPolicyRx(
  empty: PrivecyPolicyResponse(),
  dataFetcher: BehaviorSubject<PrivecyPolicyResponse>(),
);
TermsAndConditionRx termsAndConditionRx = TermsAndConditionRx(
  empty: TermsAndCondition(),
  dataFetcher: BehaviorSubject<TermsAndCondition>(),
);
CalenderListRx calenderListRx = CalenderListRx(
  empty: CalenderResponse(),
  dataFetcher: BehaviorSubject<CalenderResponse>(),
);
GetPersonRx getPersonRx = GetPersonRx(
  empty: PersonResponseWallet(),
  dataFetcher: BehaviorSubject<PersonResponseWallet>(),
);
GetdocumentsPersonRx getdocumentsPersonRx = GetdocumentsPersonRx(
  empty: PersonDocsResponse(),
  dataFetcher: BehaviorSubject<PersonDocsResponse>(),
);
GetCurrencyRx getCurrencyRx = GetCurrencyRx(
  empty: CurrencyResponse(),
  dataFetcher: BehaviorSubject<CurrencyResponse>(),
);
GetMessageRx getMessageRx = GetMessageRx(
  empty: GetMessageResponse(),
  dataFetcher: BehaviorSubject<GetMessageResponse>(),
);
ChatCreateRx chatCreateRx = ChatCreateRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
SendMessageRx sendMessageRx = SendMessageRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
ExpenseDetailsRx expenseDetailsRx = ExpenseDetailsRx(
  empty: ExpenseDetailsResponse(),
  dataFetcher: BehaviorSubject<ExpenseDetailsResponse>(),
);
NotificationRx notificationRx = NotificationRx(
  empty: NotificationResponse(),
  dataFetcher: BehaviorSubject<NotificationResponse>(),
);
PaymentRx paymentRx = PaymentRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
TripAcceptRx tripAcceptRx = TripAcceptRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
TripInviteRx tripInviteRx = TripInviteRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
