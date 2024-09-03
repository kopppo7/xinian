enum BalanceType {
  fireProsperous('火', '火旺', '耗火', '水', '黑色、蓝色', '黑骨干'),
  firePowerful('火', '火强', '泻火', '土', '黄/咖、棕色', '蜜蜡'),
  fireBalance('火', '火平衡', '/', '/', '/', '/'),
  fireFeeble('火', '火弱', '生火、补火', '生：木、补：火', '青色/绿色、红色/粉色', '碧玉、南红'),

  earthProsperous('土', '土旺', '耗土', '木', '青色、绿色', '碧玉'),
  earthPowerful('土', '土强', '泻土', '金', '白/金、银色', '珍珠'),
  earthBalance('土', '土平衡', '/', '/', '/', '/'),
  earthFeeble('土', '土弱', '生土、补土', '生：火、补：土', '红色/粉色、黄/咖/棕', '南红、蜜蜡'),

  waterProsperous('水', '水旺', '耗水', '土', '黄/咖、棕色', '蜜蜡'),
  waterPowerful('水', '水强', '泻水', '木', '青色、绿色', '碧玉'),
  waterBalance('水', '水平衡', '/', '/', '/', '/'),
  waterFeeble('水', '水弱', '生水、补水', '生：金、补：水', '白/金/银色、黑色/蓝色', '珍珠、黑骨干'),

  woodProsperous('木', '木旺', '耗木', '金', '白/金、银色', '珍珠'),
  woodPowerful('木', '木强', '泻木', '火', '红色、粉色', '南红'),
  woodBalance('木', '木平衡', '/', '/', '/', '/'),
  woodFeeble('木', '木弱', '生木、补木', '生：水、补：木', '黑色/蓝色、青色/绿色', '黑骨干、碧玉'),

  goldProsperous('金', '金旺', '耗金', '火', '红色、粉色', '南红'),
  goldPowerful('金', '金强', '泻金', '水', '黑色、蓝色', '黑骨干'),
  goldBalance('金', '金平衡', '/', '/', '/', '/'),
  goldFeeble('金', '金弱', '生金、补金', '生：土、补：金', '黄/咖/棕色、白/金/银色', '蜜蜡、珍珠');

  const BalanceType(this.fiveElements, this.strengthAndWeakness, this.balanceMode, this.useElement, this.color, this.gem);

  final String fiveElements;
  final String strengthAndWeakness;
  final String balanceMode;
  final String useElement;
  final String color;
  final String gem;

  static BalanceType fromStrengthAndWeakness(String value) {
    return BalanceType.values.firstWhere((element) => element.strengthAndWeakness == value);
  }

  @override
  String toString() {
    return '五行: $fiveElements, 五行强弱: $strengthAndWeakness, 平衡方式: $balanceMode, 使用元素: $useElement, 对应颜色: $color, 对应晶石: $gem}';
  }
}
