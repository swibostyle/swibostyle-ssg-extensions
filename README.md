# swibostyle-ssg-extensions

Additions to [SwiboStyle.Ssg](https://github.com/swibostyle/swibostyle-ssg) that are kept out of its repository, because they bring in software under licenses other than the permissive ones SwiboStyle.Ssg holds itself to, or because they are large.

日本語は [README.ja.md](README.ja.md) にあります。

> [!WARNING]
> **Status: experimental and unsupported.** Built for its maintainer's own use. Anything here may change without notice.

## SwiboStyle.Ssg.Extensions.EpubCheck

Runs [EPUBCheck](https://github.com/w3c/epubcheck) 5.4.0, the conformance checker stores use, on a written book, inside the build and without a Java runtime.

```csharp
using SwiboStyle.Ssg.Extensions.EpubCheck;

if (EpubCheckRunner.Check("dist/book.epub", new EpubCheckOptions { Locale = "ja" }).Write())
{
    throw new InvalidOperationException("EPUBCheck found errors in the book.");
}
```

- The findings are `SiteDiagnostic` values of SwiboStyle.Ssg, under EPUBCheck's own identifiers (`RSC-005`, `PKG-006`), so they can be matched with what a store reports.
- Only errors and warnings are returned. `EpubCheckOptions.IncludeInfo` adds the rest. `Profile` chooses a profile of EPUBCheck, and `Locale` the language of the messages.
- `EpubCheckRunner.Version` says which EPUBCheck runs.
- The first book of a process takes a few seconds, for the schemas. Later books take less than a tenth of a second each.

EPUBCheck is written in Java. The package holds it, and the libraries it uses, already converted into .NET assemblies with [IKVM](https://github.com/ikvmnet/ikvm), so a project that references the package converts nothing and downloads nothing from Maven Central when it builds. It runs on the Java class library of IKVM.

### What it costs

- **Size.** IKVM brings a Java class library for every platform. Give the project the platform it is built on, and only that one is copied to the output:

  ```xml
  <RuntimeIdentifier>$(NETCoreSdkRuntimeIdentifier)</RuntimeIdentifier>
  ```

- **No Native AOT.** IKVM loads classes and makes code when it runs.
- **Licenses.** The package's own code is MIT. The assemblies inside it are EPUBCheck (BSD-3-Clause) and its libraries, each under its own license; one of them, Saxon-HE, is under MPL-2.0. The class library of IKVM, which comes as a NuGet dependency, is OpenJDK's, under GPL-2.0 with the Classpath exception. [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) lists every one, and is inside the package as well.

### Install

The package is on GitHub Packages, at `https://nuget.pkg.github.com/swibostyle/index.json`, next to those of SwiboStyle.Ssg, and each release has the `.nupkg` attached.

```xml
<PackageReference Include="SwiboStyle.Ssg.Extensions.EpubCheck" Version="0.1.0" />
```

It replaces `SwiboStyle.Ssg.EpubCheck` 0.18.0 and 0.19.0, which converted EPUBCheck in every project that referenced them. The types are the same; the namespace is now `SwiboStyle.Ssg.Extensions.EpubCheck`.

## Build

```sh
dotnet build  SwiboStyle.Ssg.Extensions.slnx
dotnet test   SwiboStyle.Ssg.Extensions.slnx
dotnet format SwiboStyle.Ssg.Extensions.slnx --verify-no-changes
```

Restoring needs a token that can read packages of GitHub Packages, in the environment variable `NUGET_GITHUB_TOKEN`. The first build downloads EPUBCheck from Maven Central and converts it, which takes a few minutes.

## License

MIT for what is written here: see [LICENSE](LICENSE). What the packages hold or depend on is listed in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
