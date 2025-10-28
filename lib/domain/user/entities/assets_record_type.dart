enum AssetsRecordType {
  deposit(name: 'deposit', value: 7),
  withdraw(name: 'withdraw', value: 8),
  internalDeposit(name: 'internalDeposit', value: 27),
  internalWithdraw(name: 'internalWithdraw', value: 26);

  final String name;
  final int value;

  const AssetsRecordType({required this.name, required this.value});

  static String toValueString(List<AssetsRecordType> list) {
    return list.map((e) => e.value.toString()).join(",");
  }
}

extension ListExt on List<AssetsRecordType> {
  String get toValueString => AssetsRecordType.toValueString(this);
}
