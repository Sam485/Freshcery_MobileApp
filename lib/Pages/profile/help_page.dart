import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:freshcery/const/ThemeColor.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  final List<Map<String, dynamic>> faqs = const [
    {
      'question': 'How do I place an order?',
      'answer':
          'To place an order, browse our products, add items to your cart, and proceed to checkout. You\'ll need to provide delivery details and payment information.',
    },
    {
      'question': 'What are your delivery hours?',
      'answer':
          'We deliver daily from 8:00 AM to 10:00 PM. You can choose your preferred delivery time slot during checkout.',
    },
    {
      'question': 'How can I track my order?',
      'answer':
          'You can track your order in the "To Receive" section of your profile. We\'ll also send you SMS/email updates.',
    },
    {
      'question': 'What is your return policy?',
      'answer':
          'We accept returns within 24 hours of delivery for damaged or incorrect items. Please contact us immediately if you have any issues.',
    },
    {
      'question': 'Do you offer organic products?',
      'answer':
          'Yes, we have a wide selection of organic fruits, vegetables, and other products. Look for the "Organic" badge on product pages.',
    },
  ];

  final List<Map<String, dynamic>> contactMethods = const [
    {
      'title': 'Customer Service',
      'subtitle': 'Available 24/7',
      'icon': Icons.headset_mic,
      'contact': '+1 (555) 123-HELP',
    },
    {
      'title': 'Email Support',
      'subtitle': 'We respond within 24 hours',
      'icon': Icons.email,
      'contact': 'support@freshcery.com',
    },
    {
      'title': 'Live Chat',
      'subtitle': 'Available 8AM-10PM',
      'icon': Icons.chat,
      'contact': 'Start Chat',
    },
  ];

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support@freshcery.com',
      query: encodeQueryParameters(<String, String>{
        'subject': 'Freshcery Support Request',
      }),
    );

    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      throw 'Could not launch email';
    }
  }

  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+15551234353');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch phone';
    }
  }

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 600;
    final double horizontalPadding = isSmallScreen ? 16.0 : 32.0;
    final double titleFontSize = isSmallScreen ? 20.0 : 24.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: FreshceryColors.primary,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Contact Methods
                    Text(
                      'Get Help Quickly',
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...contactMethods.map((method) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Icon(
                            method['icon'],
                            size: isSmallScreen ? 28 : 32,
                          ),
                          title: Text(
                            method['title'],
                            style: TextStyle(fontSize: isSmallScreen ? 16 : 18),
                          ),
                          subtitle: Text(method['subtitle']),
                          trailing: isSmallScreen
                              ? null
                              : Text(
                                  method['contact'],
                                  style: TextStyle(
                                    color: FreshceryColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                          onTap: () {
                            if (method['title'] == 'Email Support') {
                              _launchEmail();
                            } else if (method['title'] == 'Customer Service') {
                              _makePhoneCall();
                            } else if (method['title'] == 'Live Chat') {
                              _startLiveChat(context);
                            }
                          },
                        ),
                      );
                    }).toList(),

                    const SizedBox(height: 32),
                    const Divider(),
                    const SizedBox(height: 16),

                    // FAQ Section
                    Text(
                      'Frequently Asked Questions',
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...faqs.map((faq) {
                      return ExpansionTile(
                        title: Text(
                          faq['question'],
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: isSmallScreen ? 15 : 16,
                          ),
                        ),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
                            child: Text(
                              faq['answer'],
                              style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 16,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),

                    const SizedBox(height: 32),
                    const Divider(),
                    const SizedBox(height: 16),

                    // Additional Help
                    Text(
                      'Additional Resources',
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      leading: Icon(
                        Icons.description,
                        size: isSmallScreen ? 24 : 28,
                      ),
                      title: Text(
                        'Terms of Service',
                        style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                      ),
                      onTap: () {
                        // Navigate to terms of service
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.privacy_tip,
                        size: isSmallScreen ? 24 : 28,
                      ),
                      title: Text(
                        'Privacy Policy',
                        style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                      ),
                      onTap: () {
                        // Navigate to privacy policy
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.shopping_bag,
                        size: isSmallScreen ? 24 : 28,
                      ),
                      title: Text(
                        'About Freshcery',
                        style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                      ),
                      onTap: () {
                        // Navigate to about us
                      },
                    ),

                    const SizedBox(height: 32),
                    Center(
                      child: SizedBox(
                        width: isSmallScreen
                            ? double.infinity
                            : MediaQuery.of(context).size.width * 0.5,
                        child: ElevatedButton(
                          onPressed: () {
                            _sendFeedback(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: FreshceryColors.primary,
                            foregroundColor: Colors.white,
                            minimumSize: Size(
                              isSmallScreen
                                  ? double.infinity
                                  : MediaQuery.of(context).size.width * 0.4,
                              50,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            'Send Feedback',
                            style: TextStyle(fontSize: isSmallScreen ? 16 : 18),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _startLiveChat(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final bool isSmallScreen = MediaQuery.of(context).size.width < 600;

        return Dialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: isSmallScreen ? 16 : 24,
            vertical: 24,
          ),
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Live Chat',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 20 : 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Our live chat service is available from 8AM to 10PM. Would you like to start a chat now?',
                  style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Start live chat
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Connecting you to a support agent...',
                            ),
                          ),
                        );
                      },
                      child: const Text('Start Chat'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _sendFeedback(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return const FeedbackSheet();
      },
    );
  }
}

class FeedbackSheet extends StatefulWidget {
  const FeedbackSheet({super.key});

  @override
  State<FeedbackSheet> createState() => _FeedbackSheetState();
}

class _FeedbackSheetState extends State<FeedbackSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _feedbackController = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: isSmallScreen ? 16 : 24,
        right: isSmallScreen ? 16 : 24,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Send Feedback',
            style: TextStyle(
              fontSize: isSmallScreen ? 20 : 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text('How would you rate your experience?'),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return IconButton(
                icon: Icon(
                  index < _rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: isSmallScreen ? 28 : 32,
                ),
                onPressed: () {
                  setState(() {
                    _rating = index + 1;
                  });
                },
              );
            }),
          ),
          const SizedBox(height: 16),
          Form(
            key: _formKey,
            child: TextFormField(
              controller: _feedbackController,
              decoration: const InputDecoration(
                labelText: 'Your feedback',
                border: OutlineInputBorder(),
                hintText: 'Tell us what we can improve...',
              ),
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your feedback';
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thank you for your feedback!'),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: FreshceryColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                'Submit Feedback',
                style: TextStyle(fontSize: isSmallScreen ? 16 : 18),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
