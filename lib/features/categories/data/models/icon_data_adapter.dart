import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/utils/icon_resolver.dart';

class IconDataAdapter extends TypeAdapter<IconData> {
  @override
  final int typeId = 4;

  @override
  IconData read(BinaryReader reader) {
    final codePoint = reader.readInt();
    reader.readString(); // fontFamily (kept for Hive binary compatibility)
    reader.readString(); // fontPackage (kept for Hive binary compatibility)
    return IconResolver.resolve(codePoint);
  }

  @override
  void write(BinaryWriter writer, IconData obj) {
    writer.writeInt(obj.codePoint);
    writer.writeString(obj.fontFamily ?? '');
    writer.writeString(obj.fontPackage ?? '');
  }
}

class ColorAdapter extends TypeAdapter<Color> {
  @override
  final int typeId = 5;

  @override
  Color read(BinaryReader reader) {
    return Color(reader.readInt());
  }

  @override
  void write(BinaryWriter writer, Color obj) {
    writer.writeInt(obj.toARGB32());
  }
}
