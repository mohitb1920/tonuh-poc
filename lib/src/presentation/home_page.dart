import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:digit_ui_components/widgets/molecules/landing_page_card.dart';
import 'package:digit_ui_components/widgets/molecules/landing_page_card_list.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/bloc/form_state.dart' as form;
import 'package:tanuh_poc/src/presentation/db_page.dart';
import 'package:tanuh_poc/src/presentation/form_one_page.dart';
import 'package:tanuh_poc/src/presentation/form_three_page.dart';
import 'package:tanuh_poc/src/presentation/form_two_page.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<FormBloc, form.FormState>(
      listenWhen: (previous, current) =>
          current.message != null && current.message!.isNotEmpty,
      listener: (context, state) {
        final route = ModalRoute.of(context);
        if (route != null && !route.isCurrent) {
          return;
        }
        final message = state.message;
        if (message != null && message.isNotEmpty) {
          DigitFeedback.showSnack(context, message);
        }
      },
      child: DigitPageScaffold(
        title: 'Health Capture Forms',
        showBackButton: false,
        body: BlocBuilder<FormBloc, form.FormState>(
          builder: (context, state) {
            final gridHeight = MediaQuery.of(context).size.height * 0.65;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const DigitText(
                    'Choose a health form',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: gridHeight,
                    child: MatrixListScrollComponent(
                      matrixWidth: 380,
                      matrixListComponents: [
                        MatrixListComponent(
                          icon: Icons.description_outlined,
                          heading: 'Health Form-1',
                          actions: [
                            ActionItem(
                              label: 'Open',
                              icon: Icons.arrow_forward,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const FormOnePage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        MatrixListComponent(
                          icon: Icons.assignment_outlined,
                          heading: 'Health Form-2',
                          actions: [
                            ActionItem(
                              label: 'Open',
                              icon: Icons.arrow_forward,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const FormTwoPage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        MatrixListComponent(
                          icon: Icons.article_outlined,
                          heading: 'Health Form-3',
                          actions: [
                            ActionItem(
                              label: 'Open',
                              icon: Icons.arrow_forward,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const FormThreePage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        // MatrixListComponent(
                        //   icon: Icons.storage_outlined,
                        //   heading: 'Health DB',
                        //   actions: [
                        //     ActionItem(
                        //       label: 'Open',
                        //       icon: Icons.arrow_forward,
                        //       onPressed: () {
                        //         Navigator.of(context).push(
                        //           MaterialPageRoute<void>(
                        //             builder: (_) => const DbPage(),
                        //           ),
                        //         );
                        //       },
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  DigitElevatedButton(
                    label: state.isSyncing ? 'Syncing...' : 'Sync',
                    onPressed: state.isSyncing
                        ? null
                        : () async {
                            final connectivityResult =
                                await Connectivity().checkConnectivity();
                            final isOnline = connectivityResult
                                    .contains(ConnectivityResult.wifi) ||
                                connectivityResult
                                    .contains(ConnectivityResult.mobile);
                            if (!context.mounted) {
                              return;
                            }
                            if (!isOnline) {
                              DigitFeedback.showSnack(
                                context,
                                'No internet. Please connect and try sync.',
                              );
                              return;
                            }
                            context
                                .read<FormBloc>()
                                .add(const SyncEntriesRequested());
                          },
                    prefixIcon: state.isSyncing ? null : Icons.sync,
                  ),
                  const SizedBox(height: 12),
                  DigitText(
                    'Saved records: ${state.totalRecordCount}',
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
