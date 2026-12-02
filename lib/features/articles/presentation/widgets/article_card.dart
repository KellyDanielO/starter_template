import 'package:flutter/material.dart';

import '../../../../core/design/app_radius.dart' show AppRadius;
import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/design/extension.dart'
    show TextStyleExtension, TypoExtension;
import '../../../../core/helpers/formatters.dart' show AppFormat;
import '../../../../core/widgets/app_card.dart' show AppCard;
import '../../../../core/widgets/network_image.dart' show CustomNetworkImage;
import '../../../../core/widgets/status_pill.dart' show PillTone, StatusPill;
import '../../models/article.dart' show Article;
import '../screens/article_detail_screen.dart' show showArticleDetail;

class ArticleCard extends StatelessWidget {
  final Article article;

  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () => showArticleDetail(context, article),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.lg),
            ),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Hero(
                tag: 'article-cover-${article.id}',
                child: CustomNetworkImage(imageUrl: article.coverUrl),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.space4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.space2,
              children: [
                StatusPill(
                  label: article.category.label,
                  tone: PillTone.accent,
                ),
                Text(
                  article.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.title3,
                ),
                Text(
                  article.summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.callout.muted,
                ),
                Text(
                  '${article.authorName} · ${article.readMinutes} min read · '
                  '${AppFormat.timeAgo(article.publishedAt)}',
                  style: context.footnote,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
