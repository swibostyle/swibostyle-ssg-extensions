# swibostyle-ssg-extensions

[SwiboStyle.Ssg](https://github.com/swibostyle/swibostyle-ssg) に足すもののうち、本体のリポジトリには置かないものを集めています。本体が自分に課している寛容なライセンス以外のソフトウェアを持ち込むものや、大きいものです。

English: [README.md](README.md)

> [!WARNING]
> **実験的で、サポートはありません。** メンテナ自身が使うために作っています。予告なく変わります。

## SwiboStyle.Ssg.Extensions.EpubCheck

書店が使う検査の道具 [EPUBCheck](https://github.com/w3c/epubcheck) 5.4.0 を、ビルドの中で、Java なしで動かします。

```csharp
using SwiboStyle.Ssg.Extensions.EpubCheck;

if (EpubCheckRunner.Check("dist/book.epub", new EpubCheckOptions { Locale = "ja" }).Write())
{
    throw new InvalidOperationException("EPUBCheck found errors in the book.");
}
```

- 見つけたものは、SwiboStyle.Ssg の `SiteDiagnostic` で返します。識別子は EPUBCheck のもの（`RSC-005`・`PKG-006`）なので、書店からの報告と突き合わせられます。
- 返すのは誤りと警告だけです。`EpubCheckOptions.IncludeInfo` で残りも返します。`Profile` は EPUBCheck のプロファイル、`Locale` はメッセージの言語です。
- 動く EPUBCheck の版は、`EpubCheckRunner.Version` で分かります。
- プロセスの 1 冊目は、スキーマの用意に数秒かかります。2 冊目からは、1 冊 0.1 秒に満たない時間です。

EPUBCheck は Java で書かれています。このパッケージは、EPUBCheck とそれが使うライブラリを、[IKVM](https://github.com/ikvmnet/ikvm) で .NET のアセンブリに変換した形で持っています。参照するプロジェクトは、ビルドのときに変換もせず、Maven Central からの取得もしません。動かすのは、IKVM の Java クラスライブラリです。

### 引き受けること

- **大きさ**。IKVM は Java のクラスライブラリを環境ごとに持ちます。プロジェクトにビルドする環境を書くと、その分だけが出力に入ります。

  ```xml
  <RuntimeIdentifier>$(NETCoreSdkRuntimeIdentifier)</RuntimeIdentifier>
  ```

- **Native AOT では動きません**。IKVM は実行のときにクラスを読み、コードを作ります。
- **ライセンス**。パッケージ自身のコードは MIT です。中のアセンブリは EPUBCheck（BSD-3-Clause）とそのライブラリで、それぞれのライセンスに従います。そのうち Saxon-HE は MPL-2.0 です。NuGet の依存として入る IKVM のクラスライブラリは OpenJDK のもので、GPL-2.0 にクラスパス例外を付けたものです。すべて [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) に書いてあり、同じファイルがパッケージの中にもあります。

### 入れ方

パッケージは、SwiboStyle.Ssg と同じ GitHub Packages（`https://nuget.pkg.github.com/swibostyle/index.json`）にあります。リリースにも `.nupkg` を添えています。

```xml
<PackageReference Include="SwiboStyle.Ssg.Extensions.EpubCheck" Version="0.1.0" />
```

`SwiboStyle.Ssg.EpubCheck` 0.18.0・0.19.0 の置き換えです。そちらは、参照したプロジェクトごとに EPUBCheck を変換していました。型は同じで、名前空間が `SwiboStyle.Ssg.Extensions.EpubCheck` に変わります。

## ビルド

```sh
dotnet build  SwiboStyle.Ssg.Extensions.slnx
dotnet test   SwiboStyle.Ssg.Extensions.slnx
dotnet format SwiboStyle.Ssg.Extensions.slnx --verify-no-changes
```

復元には、GitHub Packages のパッケージを読めるトークンを、環境変数 `NUGET_GITHUB_TOKEN` に入れます。最初のビルドは、EPUBCheck を Maven Central から取得して変換するので、数分かかります。

## ライセンス

ここで書いたものは MIT です（[LICENSE](LICENSE)）。パッケージが持つもの、頼るものは [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) にあります。
