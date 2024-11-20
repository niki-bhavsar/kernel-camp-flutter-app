import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import '../list/article_cubit.dart';

class AddArticlePage extends StatelessWidget {
  const AddArticlePage({super.key});

  static Future show(BuildContext ctx) async {
    // Log analytics screen view
    AnalyticsScreen.addArticle.logScreenView();

    // UI Widgets
    return showDialog(
      context: ctx,
      builder: (BuildContext context) {
        return BlocProvider(
          create: (_) => ArticleCubit(
            articleRepository: context.read<ArticleRepository>(),
          ),
          child: AddArticlePage(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final textController = TextEditingController();
    return AlertDialog(
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          "Add Article",
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      content: Container(
        constraints: BoxConstraints(
          maxWidth: 720,
          minWidth: 620,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Form(
          key: formKey,
          child: TextFormField(
            controller: textController,
            decoration: InputDecoration(
              hintText: "Enter article link here",
              labelText: "Link",
            ),
            style: Theme.of(context).textTheme.bodySmall,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter article link";
              } else if (!UrlLauncherUtil.checkIfUrlIsValid(value)) {
                return "Please enter valid article link";
              }
              return null;
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          child: Text(
            "Cancel",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        TextButton(
          child: Text(
            "Ok",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
          onPressed: () {
            if (formKey.currentState?.validate() == true) {
              context.read<ArticleCubit>().saveArticles(textController.text);
              Navigator.of(context).pop(true);
            }
          },
        ),
      ],
    );
  }
}
