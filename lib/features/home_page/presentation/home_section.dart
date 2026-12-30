/// A row of listings on the home page, and the list its "see more" button opens.
enum HomeSection {
  newest('المضافة حديثا', 'newest'),
  investment('للاستثمار', 'investment'),
  urgent('للبيع العاجل', 'urgent');

  const HomeSection(this.title, this.category);

  final String title;

  /// The name the server knows this list by.
  final String category;
}
