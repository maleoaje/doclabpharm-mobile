import 'package:injectable/injectable.dart';
import 'package:doc_lab_pharm/core/connect_end/model/call_token_generate_entity_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/call_token_generate_response_model/call_token_generate_response_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/care_giver_entity_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/care_giver_resiter_entity_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/care_giver_response_model/care_giver_response_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/checkout_entity_model/checkout_entity_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/get_doc_detail_response_model/get_doc_detail_response_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/get_user_response_model/get_user_response_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/registration_entity_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/search_doctor_entity_model.dart';
import 'package:doc_lab_pharm/core/connect_end/model/user_registration/user_registration.dart';
import '../../api_folder/auth_api.dart';
import '../../core_folder/app/app.locator.dart';
import '../model/add_booking_entity_model.dart';
import '../model/call_entity_model.dart';
import '../model/care_giver_registration_model/care_giver_registration_model.dart';
import '../model/forgot_password_entity_model.dart';
import '../model/get_all_consultant_response_model/get_all_consultant_response_model.dart';
import '../model/get_all_doctors_response_model/get_all_doctors_response_model.dart';
import '../model/get_all_lab_tech_response_model/get_all_lab_tech_response_model.dart';
import '../model/get_all_medicine_response_model/get_all_medicine_response_model.dart';
import '../model/get_all_pharmacies_response_model/get_all_pharmacies_response_model.dart';
import '../model/get_doctors_wallet_response_model/get_doctors_wallet_response_model.dart';
import '../model/get_list_of_lab_diagnosis_model/get_list_of_lab_diagnosis_model.dart';
import '../model/get_medicine_detail_response_model/get_medicine_detail_response_model.dart';
import '../model/get_message_index_response_model/get_message_index_response_model.dart';
import '../model/get_pharmacy_detail_response_model/get_pharmacy_detail_response_model.dart';
import '../model/get_report_response_model/get_report_response_model.dart';
import '../model/get_specialization_response_model/get_specialization_response_model.dart';
import '../model/get_user_notification_model/get_user_notification_model.dart';
import '../model/get_user_order_history_model/get_user_order_history_model.dart';
import '../model/get_users_appointment_model/get_users_appointment_model.dart';
import '../model/login_entity.dart';
import '../model/login_response_model/login_response_model.dart';
import '../model/pay_stack_payment_model/pay_stack_payment_model.dart';
import '../model/post_user_cloud_entity_model.dart';
import '../model/post_user_verification_cloud_response/post_user_verification_cloud_response.dart';
import '../model/received_message_response_model/received_message_response_model.dart';
import '../model/request_otp_entity_model.dart';
import '../model/reset_password_entity_model.dart';
import '../model/searched_doctor_response_model/searched_doctor_response_model.dart';
import '../model/searched_medicine_response_model/searched_medicine_response_model.dart';
import '../model/searched_pharmacy_response_model/searched_pharmacy_response_model.dart';
import '../model/send_message_entity_model.dart';
import '../model/send_message_response_model/send_message_response_model.dart';
import '../model/update_user_entity_model.dart';
import '../model/update_user_response_model/update_user_response_model.dart';
import '../model/verify_otp_entity_model.dart';
import '../model/view_doctors_prescription_model/view_doctors_prescription_model.dart';

@lazySingleton
class AuthContractsImpl {
  final _api = locator<AuthApi>();

  Future<UserRegistration> register(
    RegistrationEntityModel registerEntity,
  ) async => await _api.register(registerEntity);

  Future<CareGiverRegistrationModel> registerCareGiver(
    CareGiverResiterEntityModel registerEntity,
  ) async => await _api.registerCareGiver(registerEntity);

  Future<LoginResponseModel> login(LoginEntityModel loginEntity) async =>
      await _api.login(loginEntity);

  Future<dynamic> delete({String? email,String? password}) async =>
      await _api.delete(email:email,password: password);

  Future<dynamic> checkout(CheckoutEntityModel checkout) async =>
      await _api.checkout(checkout);

  Future<UpdateUserResponseModel> updateUser(
    UpdateUserEntityModel update,
  ) async => await _api.updateUser(update);

  Future<CareGiverResponseModel> loginCareGiver(
    CareGiverEntityModel careGiverEntity,
  ) async => await _api.loginCareGiver(careGiverEntity);

  Future<GetUserResponseModel> getUserDetail() async =>
      await _api.getUserDetail();

  Future<GetAllDoctorsResponseModelList> getAllDoctorDetail() async =>
      await _api.getAllDoctors();

  Future<GetAllPharmaciesResponseModelList> getAllPharmacistsDetail() async =>
      await _api.getAllPharmacies();

  Future<GetAllMedicineResponseModelList> getAllMedicineDetail() async =>
      await _api.getAllMedicine();

  Future<GetAllConsultantResponseModelList> getAllConsultant() async =>
      await _api.getAllConsultant();

  Future<SearchedDoctorResponseModelList> getSearchedDoctors(
    SearchDoctorEntityModel searchDoctor,
  ) async => await _api.getSearchedDoctors(searchDoctor);

  Future<SearchedPharmacyResponseModelList> getSearchedPharmacists(
    SearchDoctorEntityModel searchPharmacist,
  ) async => await _api.getSearchedPharmacist(searchPharmacist);

  Future<SearchedMedicineResponseModelList> getSearchedMedicine(
    SearchDoctorEntityModel searchedMedicine,
  ) async => await _api.getSearchedMedicine(searchedMedicine);

  Future<dynamic> addBooking(AddBookingEntityModel addBooking) async =>
      await _api.addBooking(addBooking);

  Future<GetDocDetailResponseModel> getSpecificDoctorDetail(id) async =>
      await _api.getSpecificDoctors(id);

  Future<GetPharmacyDetailResponseModel> getSpecificPharmacyDetail(id) async =>
      await _api.getSpecificPharmacy(id);

  Future<GetMedicineDetailResponseModel> getSpecificMedicineDetail(id) async =>
      await _api.getSpecificMedicine(id);

  Future<dynamic> forgotPassword(
    ForgotPasswordEntityModel forgotPassword,
  ) async => await _api.forgotPassword(forgotPassword);

  Future<dynamic> forgotPasswordCareGiver(
    ForgotPasswordEntityModel forgotPassword,
  ) async => await _api.forgotPasswordCareGiver(forgotPassword);

  Future<dynamic> updatePassword(
    ResetPasswordEntityModel updatePassword,
  ) async => await _api.updatePassword(updatePassword);

  Future<GetUsersAppointmentModelList> getUsersAppointment() async =>
      await _api.getUsersAppointment();

  Future<dynamic> verifyOtp(VerifyOtpEntityModel verifyOtp) async =>
      await _api.verifyOtp(verifyOtp);

  Future<dynamic> resendOtp(RequestOtpEntityModel requestPassword) async =>
      await _api.resendOtp(requestPassword);
  Future<dynamic> verifyOtpCareGiver(VerifyOtpEntityModel verifyOtp) async =>
      await _api.verifyOtpCareGiver(verifyOtp);

  Future<dynamic> resendOtpCareGiver(
    RequestOtpEntityModel requestPassword,
  ) async => await _api.resendOtpCareGiver(requestPassword);

  Future<PostUserVerificationCloudResponse> postCloudinary(
    PostUserCloudEntityModel postCloudinary,
  ) async => await _api.postTocloudinary(postCloudinary);

  Future<GetMessageIndexResponseModelList> chatIndex() async =>
      await _api.chatIndex();
  Future<ReceivedMessageResponseModelList> receiveMessage(String id) async =>
      await _api.receiveConversation(id);
  Future<SendMessageResponseModel> sendMessage(
    SendMessageEntityModel send,
  ) async => await _api.sendMessage(send);
  Future<CallTokenGenerateResponseModel> generateToken(
    CallTokenGenerateEntityModel callToken,
  ) async => await _api.genCallToken(callToken);
  Future<dynamic> acceptCall(int callId) async => await _api.acceptCall(callId);
  Future<dynamic> rejectCall(CallEntityModel callEntity) async =>
      await _api.rejectCall(callEntity);
  Future<dynamic> endCall(CallEntityModel callEntity) async =>
      await _api.endCall(callEntity);
  Future<ViewDoctorsPrescriptionModelList> viewDocPrescription() async =>
      await _api.viewDocPrescription();
  Future<GetDoctorsWalletResponseModel> userWallet() async =>
      await _api.userWallet();
  Future<PayStackPaymentModel> paymentTopUp(String amount) async =>
      await _api.paymentTopUp(amount);
  Future<GetListOfLabDiagnosisModelList> getDiagnosisList(String id) async =>
      await _api.getDiagnosisList(id);
  Future<GetAllLabTechResponseModelList> getAllLabTech() async =>
      await _api.getAllLabTech();

  Future<GetSpecializationResponseModel> specializationList() async =>
      await _api.specializationList();
  Future<GetReportResponseModel> getReport() async => await _api.getReport();
  Future<GetUserOrderHistoryModelList> orderHistory() async =>
      await _api.orderHistory();
  Future<GetUserNotificationModelList> notification() async =>
      await _api.notification();
  Future<dynamic> readMessage(int id) async => await _api.readMessage(id);
  Future<dynamic> logout() async => await _api.logout();
}
