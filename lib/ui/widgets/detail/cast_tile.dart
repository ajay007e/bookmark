import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../models/detail/cast_member.dart';

/// A round photo with the actor's name and character.
class CastTile extends StatelessWidget {
  const CastTile({super.key, required this.member});

  final CastMember member;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final photo = member.photoUrl;
    final role = member.character;

    return SizedBox(
      width: 84,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: scheme.surfaceContainerHighest,
            backgroundImage: photo == null
                ? null
                : CachedNetworkImageProvider(photo),
            child: photo == null
                ? Icon(Icons.person, color: scheme.onSurfaceVariant)
                : null,
          ),
          const SizedBox(height: 6),
          Text(
            member.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: text.labelMedium,
          ),
          if (role != null && role.isNotEmpty)
            Text(
              role,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}
