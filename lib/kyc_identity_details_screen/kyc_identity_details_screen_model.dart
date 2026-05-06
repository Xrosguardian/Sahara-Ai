import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'kyc_identity_details_screen_widget.dart'
    show KycIdentityDetailsScreenWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class KycIdentityDetailsScreenModel
    extends FlutterFlowModel<KycIdentityDetailsScreenWidget> {
  ///  Local state fields for this page.

  DateTime? selectedDob;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for CNIC widget.
  FocusNode? cnicFocusNode;
  TextEditingController? cnicTextController;
  late MaskTextInputFormatter cnicMask;
  String? Function(BuildContext, String?)? cnicTextControllerValidator;
  // State field(s) for DOB widget.
  FocusNode? dobFocusNode;
  TextEditingController? dobTextController;
  String? Function(BuildContext, String?)? dobTextControllerValidator;
  DateTime? datePicked;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ProfilesRow>? existingProfile;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<KycSubmissionsRow>? existingKyc;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    cnicFocusNode?.dispose();
    cnicTextController?.dispose();

    dobFocusNode?.dispose();
    dobTextController?.dispose();
  }
}
