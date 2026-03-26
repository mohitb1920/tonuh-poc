import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:digit_ui_components/widgets/atoms/table_cell.dart';
import 'package:digit_ui_components/widgets/atoms/table_container.dart';
import 'package:digit_ui_components/widgets/molecules/digit_table.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_state.dart' as form;
import 'package:tanuh_poc/src/data/models/form_entry.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

class DbPage extends StatelessWidget {
  const DbPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DigitPageScaffold(
      title: 'Local DB',
      body: BlocBuilder<FormBloc, form.FormState>(
        builder: (context, state) {
          if (state.entries.isEmpty) {
            return const Center(child: DigitText('No local records found.'));
          }

          final form1Entries =
              state.entries.where((e) => e.formType == 'form1').toList();
          final form2Entries =
              state.entries.where((e) => e.formType == 'form2').toList();
          final form3Entries =
              state.entries.where((e) => e.formType == 'form3').toList();

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const DigitText(
                  'Select table',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                _TableCard(
                  title: 'form1_entries',
                  subtitle: 'Form-1 local records',
                  count: form1Entries.length,
                  icon: Icons.table_chart_outlined,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => _DbTablePage(
                          title: 'form1_entries',
                          entries: form1Entries,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _TableCard(
                  title: 'form2_entries',
                  subtitle: 'Form-2 local records',
                  count: form2Entries.length,
                  icon: Icons.table_view_outlined,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => _DbTablePage(
                          title: 'form2_entries',
                          entries: form2Entries,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _TableCard(
                  title: 'form3_entries',
                  subtitle: 'Form-3 PHQ-9 records',
                  count: form3Entries.length,
                  icon: Icons.psychology_alt_outlined,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => _DbTablePage(
                          title: 'form3_entries',
                          entries: form3Entries,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TableCard extends StatelessWidget {
  const _TableCard({
    required this.title,
    required this.subtitle,
    required this.count,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final int count;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DigitCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(radius: 22, child: Icon(icon)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                    DigitText(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                    DigitText(subtitle),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: DigitText('$count rows'),
          ),
        ],
      ),
    );
  }
}

class _DbTablePage extends StatelessWidget {
  const _DbTablePage({
    required this.title,
    required this.entries,
  });

  final String title;
  final List<FormEntry> entries;

  @override
  Widget build(BuildContext context) {
    final columns = <DigitTableColumn>[
      DigitTableColumn(header: 'ID', cellValue: 'id'),
      DigitTableColumn(header: 'Name', cellValue: 'name'),
      DigitTableColumn(header: 'Age', cellValue: 'age', type: ColumnType.numeric),
      DigitTableColumn(header: 'Gender', cellValue: 'gender'),
      DigitTableColumn(header: 'State', cellValue: 'state'),
      DigitTableColumn(header: 'District', cellValue: 'district'),
      DigitTableColumn(header: 'Ethnicity', cellValue: 'ethnicity'),
      DigitTableColumn(header: 'PHQ9 Score', cellValue: 'phq9Score', type: ColumnType.numeric),
      DigitTableColumn(header: 'PHQ9 Severity', cellValue: 'phq9Severity'),
      DigitTableColumn(header: 'Photos', cellValue: 'photos', type: ColumnType.numeric),
      DigitTableColumn(header: 'Risk', cellValue: 'risk'),
      DigitTableColumn(header: 'Synced', cellValue: 'synced'),
      DigitTableColumn(header: 'Created', cellValue: 'created'),
    ];

    final rows = entries.map((entry) {
      final created = DateFormat('yyyy-MM-dd HH:mm').format(entry.createdAt);
      return DigitTableRow(
        tableRow: [
          DigitTableData('${entry.id ?? '-'}', cellKey: 'id'),
          DigitTableData(entry.name, cellKey: 'name'),
          DigitTableData('${entry.age}', cellKey: 'age'),
          DigitTableData(entry.gender.name, cellKey: 'gender'),
          DigitTableData(entry.state, cellKey: 'state'),
          DigitTableData(entry.district, cellKey: 'district'),
          DigitTableData(entry.ethnicity ?? '-', cellKey: 'ethnicity'),
          DigitTableData('${entry.phq9TotalScore ?? '-'}', cellKey: 'phq9Score'),
          DigitTableData(entry.phq9Severity ?? '-', cellKey: 'phq9Severity'),
          DigitTableData('${entry.imagePaths.length}', cellKey: 'photos'),
          DigitTableData(
            '${entry.riskLevel ?? '-'} (${entry.riskScore ?? 0})',
            cellKey: 'risk',
          ),
          DigitTableData(entry.synced ? 'Yes' : 'No', cellKey: 'synced'),
          DigitTableData(created, cellKey: 'created'),
        ],
      );
    }).toList();

    return DigitPageScaffold(
      title: title,
      body: entries.isEmpty
          ? const Center(child: DigitText('No records in this table.'))
          : Padding(
              padding: const EdgeInsets.all(12),
              child: TableContainer(
                child: DigitTable(
                  columns: columns,
                  rows: rows,
                  showPagination: rows.length > 10,
                  showRowsPerPage: rows.length > 10,
                  rowsPerPageOptions: const [5, 10, 15, 20],
                  withRowDividers: true,
                  withColumnDividers: false,
                  enableBorder: true,
                  stickyHeader: true,
                  tableHeight: MediaQuery.of(context).size.height * 0.72,
                ),
              ),
            ),
    );
  }
}
