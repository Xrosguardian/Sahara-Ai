import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'kyc_document_upload_screen_widget.dart'
    show KycDocumentUploadScreenWidget;
import 'package:flutter/material.dart';

class KycDocumentUploadScreenModel
    extends FlutterFlowModel<KycDocumentUploadScreenWidget> {
  ///  Local state fields for this page.

  String? cnicFrontUrl = '';

  String? cnicBackUrl = '';

  String? certUrl = '';

  String? cnicFrontPreview = '';

  String? cnicBackPreview = '';

  String? certPreview = '';

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataV8j = false;
  FFUploadedFile uploadedLocalFile_uploadDataV8j =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataV8j = '';

  // Stores action output result for [Custom Action - getSignedUrl] action in Button widget.
  String? cnicFrontPreviewUrl;
  bool isDataUploading_uploadDataCnicBack = false;
  FFUploadedFile uploadedLocalFile_uploadDataCnicBack =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataCnicBack = '';

  // Stores action output result for [Custom Action - getSignedUrl] action in Button widget.
  String? cnicBackPreviewUrl;
  bool isDataUploading_uploadDataCert = false;
  FFUploadedFile uploadedLocalFile_uploadDataCert =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataCert = '';

  // Stores action output result for [Custom Action - getSignedUrl] action in Button widget.
  String? certPreviewUrl;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
