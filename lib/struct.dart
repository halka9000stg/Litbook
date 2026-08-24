import "package:intl/intl.dart" show Bidi;

sealed class PoetryElement {
}

class Poetry extends PoetryElement {
  final String name;
  final List<Canto> cantos;
  final String lang;

  Poetry(this.name, this.cantos, {this.lang = "ja"});
  Poetry.single(this.name, Canto canto, {this.lang = "ja"}): this.cantos = <Canto>[canto];

  @override
  String toString(){
   String ret = this.cantos
      .map<String>((Canto c) => c.toString(this.lang))
      .join("\n\n");
    if(Bidi.isRtlLanguage(this.lang)){
      return Bidi.RLE + ret + Bidi.PDF;
    }
    return ret;
  }
}

//編
class Canto extends PoetryElement {
  final int? number;
  final String? name;
  final List<Stanze> stanzes;

  Canto(this.stanzes, {this.name, this.number});
  Canto.single(List<Verse> verses, {this.name, this.number}):
  this.stanzes = <Stanze>[Stanze(verses)];

  @override
  String toString([String lang = "ja"]){
    late String fl;
    if(this.number == null && this.name == null) {
      fl = "";
    } else if(this.number == null) {
      fl = "[${this.name}]\n";
    } else if(this.name == null) {
      fl = "[nr. ${this.number}]\n";
    } else {
      fl = "[nr. ${this.number}: ${this.name}]\n";
    }
    String ret = this.stanzes
      .map<String>((Stanze s) => s.toString(lang))
      .join("\n\n");
    return fl + ret;
  }
}

//連
class Stanze extends PoetryElement {
  final int? number;
  final List<Verse> verses;

  Stanze(this.verses, {this.number});

  @override
  String toString([String lang = "ja"])
    => this.number == null ? "" : "${this.number}.\n"
      + this.verses
        .map<String>((Verse v)
          => this.number == null
            ? v.toString(lang): "\t${v.toString(lang)}")
        .join("\n");
}

//行
class Verse extends PoetryElement {
  final List<Foot> foots;

  Verse(this.foots);
  Verse.single(String text):
    this.foots = <Foot>[Foot(text)];

  @override
  String toString([String lang = "ja"]){
    String il = lang.contains("-") ? lang.split("-").first : lang;
    if(il == "ja" || il == "zh"){
      return this.foots.join("　");
    }
    return this.foots.join(" ");
  }
}

//句
class Foot extends PoetryElement {
  String text;
  Foot(this.text);
  @override
  String toString() => this.text;
}