String limitText(String text, [int limit = 40]) {
  if (text.length <= limit) return text;
  return "${text.substring(0, limit)}...";
}
