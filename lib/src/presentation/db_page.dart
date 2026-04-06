import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:digit_ui_components/widgets/atoms/table_cell.dart';
import 'package:digit_ui_components/widgets/atoms/table_container.dart';
import 'package:digit_ui_components/widgets/molecules/digit_table.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_state.dart' as form;
import 'package:tanuh_poc/src/data/models/habit_screening_entry.dart';
import 'package:tanuh_poc/src/data/models/phq9_entry.dart';
import 'package:tanuh_poc/src/data/models/reproductive_risk_entry.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

class DbPage extends StatelessWidget {
  const DbPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DigitPageScaffold(
      title: 'Local DB',
      body: BlocBuilder<FormBloc, form.FormState>(
        builder: (context, state) {
          if (state.totalRecordCount == 0) {
            return const Center(child: DigitText('No local records found.'));
          }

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
                  title: 'habit_screening_entries',
                  subtitle: 'Form-1 — Habit screening (API: HabitScreeningApplications)',
                  count: state.habitEntries.length,
                  icon: Icons.table_chart_outlined,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => _HabitTablePage(
                          entries: state.habitEntries,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _TableCard(
                  title: 'reproductive_risk_entries',
                  subtitle: 'Form-2 — Reproductive risk (API: ReproductiveRiskApplications)',
                  count: state.reproductiveEntries.length,
                  icon: Icons.table_view_outlined,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => _ReproductiveTablePage(
                          entries: state.reproductiveEntries,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _TableCard(
                  title: 'phq9_entries',
                  subtitle: 'Form-3 — PHQ-9 (API: Phq9Applications)',
                  count: state.phq9Entries.length,
                  icon: Icons.psychology_alt_outlined,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => _Phq9TablePage(
                          entries: state.phq9Entries,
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
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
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

class _HabitTablePage extends StatelessWidget {
  const _HabitTablePage({required this.entries});

  final List<HabitScreeningEntry> entries;

  @override
  Widget build(BuildContext context) {
    final columns = <DigitTableColumn>[
      DigitTableColumn(header: 'Local ID', cellValue: 'id'),
      DigitTableColumn(header: 'Name', cellValue: 'name'),
      DigitTableColumn(
          header: 'Age', cellValue: 'age', type: ColumnType.numeric),
      DigitTableColumn(header: 'Gender', cellValue: 'gender'),
      DigitTableColumn(header: 'State', cellValue: 'state'),
      DigitTableColumn(header: 'District', cellValue: 'district'),
      DigitTableColumn(
          header: 'Photos', cellValue: 'photos', type: ColumnType.numeric),
      DigitTableColumn(header: 'Risk', cellValue: 'risk'),
      DigitTableColumn(header: 'Synced', cellValue: 'synced'),
      DigitTableColumn(header: 'Server UUID', cellValue: 'remoteId'),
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
          DigitTableData('${entry.imagePaths.length}', cellKey: 'photos'),
          DigitTableData(
            '${entry.riskLevel ?? '-'} (${entry.riskScore ?? 0})',
            cellKey: 'risk',
          ),
          DigitTableData(entry.synced ? 'Yes' : 'No', cellKey: 'synced'),
          DigitTableData(entry.remoteId ?? '-', cellKey: 'remoteId'),
          DigitTableData(created, cellKey: 'created'),
        ],
      );
    }).toList();

    return DigitPageScaffold(
      title: 'habit_screening_entries',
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

class _ReproductiveTablePage extends StatelessWidget {
  const _ReproductiveTablePage({required this.entries});

  final List<ReproductiveRiskEntry> entries;

  @override
  Widget build(BuildContext context) {
    final columns = <DigitTableColumn>[
      DigitTableColumn(header: 'Local ID', cellValue: 'id'),
      DigitTableColumn(
          header: 'Age', cellValue: 'age', type: ColumnType.numeric),
      DigitTableColumn(
          header: 'Age 1st period',
          cellValue: 'ageAtFirstPeriod',
          type: ColumnType.numeric),
      DigitTableColumn(header: 'Irregular', cellValue: 'irregular'),
      DigitTableColumn(
          header: 'Age 1st birth',
          cellValue: 'ageAtFirstChildbirth',
          type: ColumnType.numeric),
      DigitTableColumn(header: 'Breastfeeding', cellValue: 'bf'),
      DigitTableColumn(header: 'Family hx', cellValue: 'fh'),
      DigitTableColumn(header: 'Ethnicity', cellValue: 'eth'),
      DigitTableColumn(
          header: 'Risk score', cellValue: 'riskScore', type: ColumnType.numeric),
      DigitTableColumn(header: 'Risk level', cellValue: 'riskLevel'),
      DigitTableColumn(header: 'Synced', cellValue: 'synced'),
      DigitTableColumn(header: 'Server UUID', cellValue: 'remoteId'),
      DigitTableColumn(header: 'Created', cellValue: 'created'),
    ];

    final rows = entries.map((entry) {
      final created = DateFormat('yyyy-MM-dd HH:mm').format(entry.createdAt);
      return DigitTableRow(
        tableRow: [
          DigitTableData('${entry.id ?? '-'}', cellKey: 'id'),
          DigitTableData('${entry.age}', cellKey: 'age'),
          DigitTableData('${entry.ageAtFirstPeriod}', cellKey: 'ageAtFirstPeriod'),
          DigitTableData(entry.irregularPeriods ? 'Yes' : 'No', cellKey: 'irregular'),
          DigitTableData('${entry.ageAtFirstChildbirth ?? '-'}',
              cellKey: 'ageAtFirstChildbirth'),
          DigitTableData(entry.breastfeedingHistory, cellKey: 'bf'),
          DigitTableData(entry.familyHistory ? 'Yes' : 'No', cellKey: 'fh'),
          DigitTableData(entry.ethnicity, cellKey: 'eth'),
          DigitTableData('${entry.riskScore}', cellKey: 'riskScore'),
          DigitTableData(entry.riskLevel, cellKey: 'riskLevel'),
          DigitTableData(entry.synced ? 'Yes' : 'No', cellKey: 'synced'),
          DigitTableData(entry.remoteId ?? '-', cellKey: 'remoteId'),
          DigitTableData(created, cellKey: 'created'),
        ],
      );
    }).toList();

    return DigitPageScaffold(
      title: 'reproductive_risk_entries',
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

class _Phq9TablePage extends StatelessWidget {
  const _Phq9TablePage({required this.entries});

  final List<Phq9Entry> entries;

  @override
  Widget build(BuildContext context) {
    final columns = <DigitTableColumn>[
      DigitTableColumn(header: 'Local ID', cellValue: 'id'),
      DigitTableColumn(header: 'Scores (9)', cellValue: 'scores'),
      DigitTableColumn(
          header: 'Total', cellValue: 'total', type: ColumnType.numeric),
      DigitTableColumn(header: 'Severity', cellValue: 'sev'),
      DigitTableColumn(header: 'Synced', cellValue: 'synced'),
      DigitTableColumn(header: 'Server UUID', cellValue: 'remoteId'),
      DigitTableColumn(header: 'Created', cellValue: 'created'),
    ];

    final rows = entries.map((entry) {
      final created = DateFormat('yyyy-MM-dd HH:mm').format(entry.createdAt);
      return DigitTableRow(
        tableRow: [
          DigitTableData('${entry.id ?? '-'}', cellKey: 'id'),
          DigitTableData(entry.scores.join(','), cellKey: 'scores'),
          DigitTableData('${entry.totalScore}', cellKey: 'total'),
          DigitTableData(entry.severity, cellKey: 'sev'),
          DigitTableData(entry.synced ? 'Yes' : 'No', cellKey: 'synced'),
          DigitTableData(entry.remoteId ?? '-', cellKey: 'remoteId'),
          DigitTableData(created, cellKey: 'created'),
        ],
      );
    }).toList();

    return DigitPageScaffold(
      title: 'phq9_entries',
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
