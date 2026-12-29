# References

Specifications, documentation, and other projects consulted while designing this project.

Nothing listed here is included in the repository. Components that ship with the project are listed in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## How entries are recorded

Each entry states what it is, where it was read (with the commit or date), its license, and what was learned from it.
For other implementations, only the design side reads the source. See the clean-room rules in [AGENTS.md](AGENTS.md).

## Specifications and official documentation

| What | Read | What was learned |
| --- | --- | --- |
| [EPUBCheck](https://github.com/w3c/epubcheck) 5.4.0 as published on Maven Central (the signatures of `com.adobe.epubcheck.api.Report`, `com.adobe.epubcheck.util.MasterReport`, `ReportingLevel` and `Severity`, listed with `javap`; the names of the command line options; no source read), and the [IKVM](https://github.com/ikvmnet/ikvm) and [IKVM.Maven.Sdk](https://github.com/ikvmnet/ikvm-maven) READMEs (`MavenReference`) | 2026-12-26 | How to run a check through the API with a report of one's own, which reporting level lets usage messages through, and how a project references a Maven artifact |
| The release archive of [EPUBCheck](https://github.com/w3c/epubcheck/releases/tag/v5.4.0) 5.4.0 (`LICENSE.txt`, `THIRD-PARTY.txt` and the `licenses` folder; BSD-3-Clause) | 2026-12-29 | Which license texts a distribution of EPUBCheck carries for itself and its libraries. These files are copied into `licenses/epubcheck-5.4.0` |
| [NuGet: including build output in a package](https://learn.microsoft.com/nuget/reference/msbuild-targets#targetsfortfmspecificbuildoutput) (`TargetsForTfmSpecificBuildOutput`, `BuildOutputInPackage`) | 2026-12-29 | How to put more assemblies into the `lib` folder of a package |
