import "package:xml_parser/xml_parser.dart";
import "package:yaml/yaml.dart";

extension type LwmIdent._(String id) {
}

extension type LwmAttrIdent._(String id) {
}

sealed class LwmNode {
}

class LwmElement extends LwmNode {
  final LwmIdent id;
  final List<AttrEntry> attributes;
  final List<LwmNode> children;
  
  LwmElement({required this.id,
      List<AttrEntry>? attributes,
      List<LwmNode>? children}):
    this.attributes = attributes ?? <AttrEntry>[],
    this.children = children ?? <LwmNode>[];
}

abstract class StrictYaml<NV extends Object> extends LwmNode {
  NV get nvalue;
  
  static  StrictYaml fromYaml(YamlNode yaml) {
    throw 0;
  }
}

class SYamlMap<Y extends StrictYaml> extends StrictYaml {
  final List<SYamlPair<Y>> entries;
  
  SYamlMap(this.entries);
  
  Map<String, Object> get nvalue
    => Map<String, Object>.fromEntries(
      this.entries
        .map<MapEntry<String, Object>>(
          (SYamlPair<Y> pair) => pair.nvalue));
}

class SYamlPair<Y extends StrictYaml> extends StrictYaml<MapEntry<String, Object>> {
  final SYamlIdent key;
  final Y value;
  
  SYamlPair(this.key, this.value);
  
  MapEntry<String, Object> get nvalue
    => MapEntry<String, Object>(
      this.key.nvalue, this.value.nvalue);
}

class SYamlList<Y extends StrictYaml> extends StrictYaml<List<Object>> {
  final List<Y> elements;
  
  SYamlList(this.elements);
  
  List<Object> get nvalue
    => this.elements
      .map<Object>((Y e) => e.nvalue).toList();
}

abstract class SYamlScalar<NV extends Object> extends StrictYaml<NV> {
  NV get value;
  @override
  NV get nvalue => this.value;
}

class SYamlIdent extends SYamlScalar<String> {
  @override
 final String value;
 
 SYamlIdent._(this.value);
}

class SYamlString extends SYamlScalar<String> {
  @override
  final String value;
  
  SYamlString(this.value);
}

class SYamlUri extends SYamlScalar<Uri> {
  @override
  final Uri value;
  
  SYamlUri(this.value);
}

class SYamlDateTime extends SYamlScalar<DateTime> {
  @override
  final DateTime value;
  
  SYamlDateTime(this.value);
}

class SYamlBool extends SYamlScalar<bool> {
  @override
  final bool value;
  
  SYamlBool(this.value);
}

class SYamlInt extends SYamlScalar<int> {
  @override
  final int value;
  
  SYamlInt(this.value);
}

class SYamlDouble extends SYamlScalar<double> {
  @override
  final double value;
  
  SYamlDouble(this.value);
}

class AttrEntry {
  final LwmAttrIdent id;
  
  AttrEntry(this.id);
}

class AtomStringArray extends LwmNode {
  final List<AtomString> strings;
  
  AtomStringArray._(this.strings);
}

class AtomString {
}
