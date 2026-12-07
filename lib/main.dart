
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: ChatScreen(),
));

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();

  final messages = [
    {'text': 'Hello !', 'incoming': true},
    {'text': 'Hello !', 'incoming': false},
    {
      'text': "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
      'incoming': true,
    },
    {
      'text': 'what a Great Content Tp learn Flutter',
      'incoming': true,
      'image': true,
    },
    {
      'text': 'what a Great Content Tp learn Flutter',
      'incoming': false,
    },
  ];

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({
        'text': controller.text.trim(),
        'incoming': false,
      });
    });

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),

      appBar: AppBar(
        backgroundColor: const Color(0xFF168C4B),
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        titleSpacing: 0,

        title: Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage('assets/profille.png'),
            ),

            const SizedBox(width: 12),

            const Text(
              'John Safwat',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: const [
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 20),
          Icon(Icons.videocam, color: Colors.white),
          SizedBox(width: 20),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/image.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  itemCount: messages.length,

                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final incoming = message['incoming'] as bool;

                    return Align(
                      alignment: incoming
                          ? Alignment.centerLeft
                          : Alignment.centerRight,

                      child: Container(
                        constraints: BoxConstraints(
                          maxWidth:
                          MediaQuery.of(context).size.width * .78,
                        ),

                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: incoming
                              ? const Color(0xFF168C4B)
                              : const Color(0xFF232D36),

                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(incoming ? 0 : 16),
                            topRight: Radius.circular(incoming ? 16 : 0),
                            bottomLeft: const Radius.circular(16),
                            bottomRight: const Radius.circular(16),
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              message['text'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),

                            if (message['image'] == true) ...[
                              const SizedBox(height: 10),

                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),

                                child: Image.asset(
                                  'assets/route.png',
                                  height: 170,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(
                  bottom: 12,
                  top: 8,
                ),

                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        onSubmitted: (_) => sendMessage(),

                        style: const TextStyle(
                          color: Colors.white,
                        ),

                        decoration: InputDecoration(
                          hintText: 'Type a Message ...',

                          hintStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),

                          prefixIcon: const Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                          ),

                          suffixIcon: IconButton(
                            onPressed: sendMessage,
                            icon: const Icon(
                              Icons.send,
                              color: Colors.white,
                            ),
                          ),

                          filled: true,
                          fillColor: const Color(0xFF232D36),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: Color(0xFF168C4B),
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: Color(0xFF168C4B),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: Color(0xFF168C4B),

                      child: Icon(
                        Icons.mic,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}