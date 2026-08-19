import 'package:flutter/material.dart';

class ErrorScreen extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;

  const ErrorScreen({
    super.key,
    this.title = 'Something went wrong',
    this.message =
        'We could not load the application.',
    this.onRetry,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF6F7FB),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding:
                const EdgeInsets.all(24),

            child: Column(
              mainAxisSize:
                  MainAxisSize.min,

              children: [
                Container(
                  height: 90,
                  width: 90,

                  decoration:
                      BoxDecoration(
                    color:
                        Colors.red
                            .withOpacity(.08),

                    borderRadius:
                        BorderRadius.circular(
                      28,
                    ),
                  ),

                  child: const Icon(
                    Icons.error_outline_rounded,

                    size: 52,

                    color: Colors.red,
                  ),
                ),

                const SizedBox(
                  height: 24,
                ),

                Text(
                  title,

                  textAlign:
                      TextAlign.center,

                  style:
                      const TextStyle(
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        Color(0xff171725),
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Text(
                  message,

                  textAlign:
                      TextAlign.center,

                  style:
                      const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.grey,
                  ),
                ),

                if (onRetry != null) ...[
                  const SizedBox(
                    height: 25,
                  ),

                  SizedBox(
                    width: 180,

                    height: 50,

                    child:
                        ElevatedButton(
                      onPressed:
                          onRetry,

                      style:
                          ElevatedButton
                              .styleFrom(
                        backgroundColor:
                            const Color(
                          0xff4F46E5,
                        ),

                        foregroundColor:
                            Colors.white,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                        ),
                      ),

                      child:
                          const Text(
                        'TRY AGAIN',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}