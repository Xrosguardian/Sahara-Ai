import '/components/chat_message_widget.dart';
import '/components/text_field_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ai_assistant_chat_screen_widget.dart' show AiAssistantChatScreenWidget;
import 'package:flutter/material.dart';

class AiAssistantChatScreenModel
    extends FlutterFlowModel<AiAssistantChatScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ChatMessage.
  late ChatMessageModel chatMessageModel1;
  // Model for ChatMessage.
  late ChatMessageModel chatMessageModel2;
  // Model for ChatMessage.
  late ChatMessageModel chatMessageModel3;
  // Model for TextField.
  late TextFieldModel textFieldModel;

  @override
  void initState(BuildContext context) {
    chatMessageModel1 = createModel(context, () => ChatMessageModel());
    chatMessageModel2 = createModel(context, () => ChatMessageModel());
    chatMessageModel3 = createModel(context, () => ChatMessageModel());
    textFieldModel = createModel(context, () => TextFieldModel());
  }

  @override
  void dispose() {
    chatMessageModel1.dispose();
    chatMessageModel2.dispose();
    chatMessageModel3.dispose();
    textFieldModel.dispose();
  }
}
