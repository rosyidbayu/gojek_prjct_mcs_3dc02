import 'package:flutter/material.dart';

class UserNotRegisteredError extends StatelessWidget {
  const UserNotRegisteredError({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Color(0xFFF8FAFC), // slate-50
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFF1F5F9)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ================= ICON =================
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEDD5), // orange-100
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    size: 32,
                    color: Color(0xFFEA580C), // orange-600
                  ),
                ),

                const SizedBox(height: 24),

                // ================= TITLE =================
                const Text(
                  'Access Restricted',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A), // slate-900
                  ),
                ),

                const SizedBox(height: 12),

                // ================= DESCRIPTION =================
                const Text(
                  'You are not registered to use this application. '
                  'Please contact the app administrator to request access.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF475569), // slate-600
                  ),
                ),

                const SizedBox(height: 24),

                // ================= INFO BOX =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC), // slate-50
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'If you believe this is an error, you can:',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF475569),
                        ),
                      ),
                      SizedBox(height: 8),
                      _BulletText(
                          text:
                              'Verify you are logged in with the correct account'),
                      _BulletText(
                          text:
                              'Contact the app administrator for access'),
                      _BulletText(
                          text:
                              'Try logging out and back in again'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BulletText extends StatelessWidget {
  final String text;

  const _BulletText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('•  ',
              style: TextStyle(
                  fontSize: 14, color: Color(0xFF475569))),
          Expanded(
            child: Text(
              '',
            ),
          ),
        ],
      ),
    );
  }
}
