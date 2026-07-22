import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/neon_components.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final List<ChatMessage> _messages = [
    ChatMessage(
      text:
          "Welcome to Safe Guard Legal Advisor. Your dialogue is securely encrypted inside sandbox runtimes. Please feel free to ask questions regarding restraining orders, report filings, or safety resources.",
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
  ];

  final _textController = TextEditingController();
  final _scrollController = ScrollController();
  bool _isTyping = false;

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final query = _textController.text.trim();
    if (query.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(text: query, isUser: true, timestamp: DateTime.now()),
      );
      _textController.clear();
      _isTyping = true;
    });
    _scrollToBottom();

    Timer(const Duration(milliseconds: 1500), () {
      final responseText = _generateChatbotReply(query);
      setState(() {
        _isTyping = false;
        _messages.add(
          ChatMessage(text: responseText, isUser: false, timestamp: DateTime.now()),
        );
      });
      _scrollToBottom();
    });
  }

  String _generateChatbotReply(String query) {
    final lowercaseQuery = query.toLowerCase();
    if (lowercaseQuery.contains('abuse') || lowercaseQuery.contains('danger')) {
      return "URGENT SAFETY: If you are experiencing physical threat or danger, please trigger the SOS button immediately at the bottom of the screen. We can guide you through the process of filing restraining orders once your immediate safety is established.";
    } else if (lowercaseQuery.contains('restraining') || lowercaseQuery.contains('court')) {
      return "To apply for an emergency protective order, we can help check the requirements in your area. Typically, you will need to document the incidents chronologically. Our Incident Report forms (use the navigation below) help organize compile-ready summaries for court filings. Would you like assistance navigating the form?";
    } else if (lowercaseQuery.contains('anonymous') || lowercaseQuery.contains('records')) {
      return "We employ a strict zero-log proxy. Files you label under mock attachments remain client-side only. You may choose to transmit reports directly to advocacy partners whenever you are safe and ready.";
    }
    return "I am processing your inquiry regarding legal safeguarding. All guidelines suggest securing evidence files and logging details chronologically in our 'New Report' tool. Could you provide a bit more context, or would you like to review immediate safety contacts?";
  }

  void _handleSafeExit() {
    Provider.of<AppState>(context, listen: false).logout();
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    return NeonPageScaffold(
      title: 'Legal Assistance AI',
      subtitle: 'Encrypted safe advocacy chat',
      safeAction: _handleSafeExit,
      showBackButton: false,
      body: Column(
        children: [
          if (state.isSosActive)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: NeonColors.pink.withOpacity(.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: NeonColors.pink.withOpacity(.5)),
                boxShadow: [
                  BoxShadow(color: NeonColors.pink.withOpacity(.3), blurRadius: 18),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.emergency, color: NeonColors.pink, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'SOS WARNING IS ACTIVE. Tap the Dashboard tab to enter Pin override.',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _ChatBubble(message: message);
              },
            ),
          ),

          if (_isTyping)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                children: [
                  const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(NeonColors.purple),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Advisor is typing...',
                    style: GoogleFonts.poppins(
                      fontStyle: FontStyle.italic,
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

          // Glass input bar
          ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.06),
                  border: Border(
                    top: BorderSide(color: Colors.white.withOpacity(.12)),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.attach_file, color: Colors.white54),
                        onPressed: () {
                          showNeonSnackBar(context,
                              'Attachments must be added via the Incident Report Form.',
                              color: NeonColors.cyan);
                        },
                      ),
                      Expanded(
                        child: TextField(
                          controller: _textController,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _sendMessage(),
                          style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
                          cursorColor: NeonColors.purple,
                          decoration: neonInputDecoration(
                            hint: 'Type your secure legal inquiry...',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Gradient send button
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [NeonColors.blue, NeonColors.purple, NeonColors.pink],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: NeonColors.purple.withOpacity(.5),
                              blurRadius: 16,
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _sendMessage,
                            customBorder: const CircleBorder(),
                            child: const Icon(Icons.send, color: Colors.white, size: 20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final alignment = message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;

    final bubble = Container(
      constraints: const BoxConstraints(maxWidth: 600),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: message.isUser
          ? BoxDecoration(
              gradient: const LinearGradient(
                colors: [NeonColors.blue, NeonColors.purple],
              ),
              borderRadius: BorderRadius.circular(18).copyWith(
                bottomRight: const Radius.circular(4),
              ),
              boxShadow: [
                BoxShadow(color: NeonColors.purple.withOpacity(.35), blurRadius: 16),
              ],
            )
          : BoxDecoration(
              color: Colors.white.withOpacity(.08),
              borderRadius: BorderRadius.circular(18).copyWith(
                topLeft: const Radius.circular(4),
              ),
              border: Border.all(color: Colors.white.withOpacity(.12)),
            ),
      child: Text(
        message.text,
        style: GoogleFonts.poppins(color: Colors.white, height: 1.4, fontSize: 13.5),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          bubble,
          const SizedBox(height: 4),
          Text(
            _formatTime(message.timestamp),
            style: GoogleFonts.poppins(fontSize: 10, color: Colors.white38),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    return '${dt.hour.toString().padLeft(2, "0")}:${dt.minute.toString().padLeft(2, "0")}';
  }
}