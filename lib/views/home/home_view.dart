import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/route_constants.dart';
import '../../constants/snackbar_text_constants.dart';
import '../../helpers/snackbar_helper.dart';
import '../../view_models/home_view_model.dart';
import '../../view_models/notes_view_model.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/page_navigation_bar.dart';
import 'widgets/pdf_viewer.dart';
import 'widgets/tools_box.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: HomeAppBar(
        surah: homeViewModel.currentSurah,
        onNotesPressed: () =>
            Navigator.pushNamed(context, RouteConstants.notes),
        onSettingsPressed: () =>
            Navigator.pushNamed(context, RouteConstants.settings),
      ),
      body: SafeArea(
        child: PdfViewer(
          fileName: homeViewModel.fileName,
          pdfViewerController: homeViewModel.pdfViewerController,
          surah: homeViewModel.currentSurah,
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: PageNavigationBar(
          onPrevious: homeViewModel.navigateToPreviousPage,
          onNext: homeViewModel.navigateToNextPage,
          onJumpBack: homeViewModel.jumpTo5PagesBack,
          onJumpForward: homeViewModel.jumpTo5PagesForward,
          onSurahSelected: (surah) => homeViewModel.goToSurah(surah.number),
        ),
      ),
      floatingActionButton: ToolsBox(
        onPinPage: () {
          homeViewModel.pinPage();
          SnackBarHelper.showCustomSnackBar(
              context, SnackBarMessageConstants.pinnedPage);
        },
        onAddNote: (note) => context.read<NotesViewModel>().addNote(note),
      ),
    );
  }
}
