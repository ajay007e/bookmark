/// "1 item", "5 items"
String itemCountLabel(int count) => count == 1 ? '1 item' : '$count items';

/// "1 episode", "5 episodes"
String episodeCountLabel(int count) =>
    '$count episode${count == 1 ? '' : 's'}';
