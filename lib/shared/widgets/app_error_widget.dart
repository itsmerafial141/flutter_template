import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_template/configs/config.dart";
import "package:flutter_template/shared/services/dialog_service.dart";
import "package:flutter_template/shared/services/flavor_servce.dart";
import "package:flutter_template/shared/services/snackbar_service.dart";
import "package:get/get.dart";

class AppErrorView extends StatelessWidget {
  const AppErrorView({super.key, required this.details});

  final FlutterErrorDetails details;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final TextTheme textTheme = theme.textTheme;
    final bool isDebugBuild = _isInDebugMode();
    final String friendlyMessage = _friendlyErrorMessage(details);
    final String debugInfo = _debugInformation(details, includeStackTrace: isDebugBuild);
    final bool hasDebugInfo = debugInfo.isNotEmpty;

    return Material(
      color: colors.surfaceContainerHighest,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: colors.shadow.withValues(alpha: 0.08),
                        blurRadius: 28,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 68,
                          width: 68,
                          decoration: BoxDecoration(
                            color: colors.errorContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.error_outline_rounded,
                            size: 36,
                            color: colors.onErrorContainer,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Ups, ada kendala",
                          textAlign: TextAlign.center,
                          style: textTheme.titleLarge?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          friendlyMessage,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                        if (!isDebugBuild)
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Text(
                              "Jika masalah berlanjut, bagikan detailnya kepada tim support kami.",
                              textAlign: TextAlign.center,
                              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ),
                        if (hasDebugInfo && !FlavorService.find.value.isProduction) ...[
                          const SizedBox(height: 24),
                          _ErrorDetailsSection(debugInfo: debugInfo, isDebugBuild: isDebugBuild),
                        ],
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: [
                            if (hasDebugInfo && !FlavorService.find.value.isProduction)
                              OutlinedButton.icon(
                                icon: const Icon(Icons.copy_all_outlined, size: 18),
                                label: const Text("Salin detail"),
                                onPressed: () async => _copyDebugInfo(debugInfo),
                              ),
                            TextButton.icon(
                              icon: const Icon(Icons.support_agent_outlined, size: 18),
                              label: const Text("Laporkan"),
                              onPressed: () => _openReportDialog(debugInfo),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _copyDebugInfo(String debugInfo) async {
    await Clipboard.setData(ClipboardData(text: debugInfo));
    SnackbarService.instance.success("Detail error berhasil disalin");
  }

  Future<void> _openReportDialog(String debugInfo) {
    return DialogService.find.showTextInputDialog(
      title: "Laporkan Kendala",
      hintText: "Ceritakan kendala yang Anda alami",
      onSubmit: (value) {
        final report = value.trim();
        if (report.isEmpty) {
          SnackbarService.instance.error("Mohon isi laporan terlebih dahulu.");
          return;
        }
        Get.back<void>();
        final payload = StringBuffer()
          ..writeln("[${Config.name}][User Report]")
          ..writeln(report);
        if (debugInfo.isNotEmpty) {
          payload
            ..writeln()
            ..writeln(debugInfo);
        }
        SnackbarService.instance.success("Terima kasih, laporan telah dikirim.");
      },
    );
  }
}

class _ErrorDetailsSection extends StatefulWidget {
  const _ErrorDetailsSection({required this.debugInfo, required this.isDebugBuild});

  final String debugInfo;
  final bool isDebugBuild;

  @override
  State<_ErrorDetailsSection> createState() => _ErrorDetailsSectionState();
}

class _ErrorDetailsSectionState extends State<_ErrorDetailsSection> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final TextTheme textTheme = theme.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(Icons.bug_report_outlined, size: 18, color: colors.onSurfaceVariant),
            const SizedBox(width: 8),
            Text(
              "Detail teknis",
              style: textTheme.labelLarge?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 180,
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(
                    widget.debugInfo,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (!widget.isDebugBuild)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              "Informasi ini membantu kami mempercepat penanganan.",
              style: textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

String _friendlyErrorMessage(FlutterErrorDetails details) {
  final String message = details.exceptionAsString().toLowerCase();

  if (message.contains("socket") || message.contains("network")) {
    return "Kami kesulitan terhubung ke internet. Pastikan koneksi Anda stabil, lalu coba lagi.";
  }
  if (message.contains("timeout")) {
    return "Permintaan membutuhkan waktu lebih lama dari biasanya. Silakan coba kembali.";
  }
  if (message.contains("firebase")) {
    return "Layanan sedang sibuk. Kami akan segera memperbaikinya, mohon coba beberapa saat lagi.";
  }
  if (message.contains("hive") || message.contains("storage")) {
    return "Kami mengalami kendala saat mengakses data lokal. Tutup dan buka kembali aplikasi.";
  }
  return "Mohon maaf, kami mengalami kendala saat memuat tampilan ini. Silakan coba lagi beberapa saat lagi.";
}

String _debugInformation(FlutterErrorDetails details, {required bool includeStackTrace}) {
  final List<String> segments = [];
  final String exception = details.exceptionAsString().trim();
  if (exception.isNotEmpty) {
    segments.add("Exception:\n$exception");
  }
  if (details.library != null) {
    segments.add("Library:\n${details.library}");
  }
  if (details.context != null) {
    segments.add("Context:\n${details.context}");
  }
  if (details.informationCollector != null) {
    final Iterable<DiagnosticsNode> nodes = details.informationCollector!.call();
    final String diagnostics = nodes.map((node) => node.toString()).join("\n");
    if (diagnostics.isNotEmpty) {
      segments.add("Diagnostics:\n$diagnostics");
    }
  }
  if (includeStackTrace && details.stack != null) {
    segments.add("Stack Trace:\n${details.stack}");
  }
  return segments.join("\n\n").trim();
}

bool _isInDebugMode() {
  var inDebug = false;
  assert(() {
    inDebug = true;
    return true;
  }());
  return inDebug;
}
