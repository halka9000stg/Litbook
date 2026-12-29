# LWLM: Literature Work Living Markup-language

> version: Ver. 1.0, at 2026-08-25 JST  
> author: Haruka Sato \<[haruka@adm.dev-pack.org](mailto:haruka@adm.dev-pack.org)\>, DevelopersPackages.org  
> status: Draft (for/under Public Comment Requesting)  

文学作品、特に詩 (歌曲の歌詞を含む) を構造的に記録するためのマークアップ言語である。XMLのデータ構造を背景に、Gradle/Groovy DSLやYAMLの文法を援用して策定された。

LWTM (Literature Work Temporary Markup-language) と併せて LWM (Literature Work Markup-language) と呼ばれ、 また LWLM は LWM の LWM構文とも呼ばれる。

- 拡張子: `*.lwm` 又は `*.lwlm`
- MIME型: `application/lwm`

## 基本構文

LWM要素と呼ばれる下記の構文による。

```
<Identifier> " " [<key> ":" [" "] <value>("," [" "] <key> ":" [" "] <value>)*] "{"
  <child>+
}
```

上述では見やすさのため改行とインデントをしたが、なくてもよい。

子要素は後に規定するとおり、LWM要素、制限付きYAMLマップ、生文字列のいずれかである。