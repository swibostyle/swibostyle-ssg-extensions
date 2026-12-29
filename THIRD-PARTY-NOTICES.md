# Third-party notices

This file lists code and packages that ship as part of this project, with their licenses.

Material that was only consulted during design, and is not included in the project, belongs in [REFERENCES.md](REFERENCES.md) instead.

## Inside the SwiboStyle.Ssg.Extensions.EpubCheck package

The package holds these as .NET assemblies, converted from the jar files published on Maven Central with IKVM. Nothing in them is changed apart from the conversion. The license texts are in the `licenses` folder of the package and of this repository: `licenses/epubcheck-5.4.0` is what a release of EPUBCheck carries for itself and its libraries, and `licenses/notices` has the notice files found inside the jar files.

| Component | Version | License |
| --- | --- | --- |
| [EPUBCheck](https://github.com/w3c/epubcheck) (`org.w3c:epubcheck`) | 5.4.0 | BSD-3-Clause |
| [Saxon-HE](https://www.saxonica.com/) (`net.sf.saxon:Saxon-HE`) | 11.4 | MPL-2.0 |
| [ICU4J](https://icu.unicode.org/) (`com.ibm.icu:icu4j`) | 77.1 | [Unicode-3.0](https://www.unicode.org/license.txt) |
| [Jing](https://github.com/relaxng/jing-trang) (`org.relaxng:jing`) | 20181222 | BSD-3-Clause |
| isorelax (`isorelax:isorelax`) | 20030108 | MIT |
| SAC (`org.w3c.css:sac`) | 1.3 | W3C Software License |
| [XML APIs](https://xerces.apache.org/xml-commons/) (`xml-apis:xml-apis`) | 1.4.01 | Apache-2.0; the SAX parts are in the public domain, the DOM parts under the W3C Software License |
| [Xerces2-J](https://xerces.apache.org/xerces2-j/) (`xerces:xercesImpl`) | 2.12.2 | Apache-2.0 |
| [XML Resolver](https://xmlresolver.org/) (`org.xmlresolver:xmlresolver` and its data) | 4.4.3 | Apache-2.0 |
| [Galimatias](https://github.com/smola/galimatias) (`nu.validator:galimatias`) | 0.1.3 | MIT |
| [Guava](https://github.com/google/guava) (`guava`, `failureaccess`, `listenablefuture`) | 33.4.8-jre, 1.0.3, 9999.0-empty-to-avoid-conflict-with-guava | Apache-2.0 |
| [Error Prone annotations](https://github.com/google/error-prone) | 2.36.0 | Apache-2.0 |
| [J2ObjC annotations](https://github.com/google/j2objc) | 3.0.0 | Apache-2.0 |
| [JSpecify](https://jspecify.dev/) | 1.0.0 | Apache-2.0 |
| [Jackson](https://github.com/FasterXML/jackson) (`jackson-core`, `jackson-annotations`, `jackson-databind`) | 2.18.8, 2.18.9, 2.18.9 | Apache-2.0 |
| [JsonPath](https://github.com/json-path/JsonPath) (`json-path`, `json-path-assert`) | 2.8.0 | Apache-2.0 |
| [json-smart](https://github.com/netplex/json-smart-v2) (`json-smart`, `accessors-smart`) | 2.4.10, 2.4.9 | Apache-2.0 |
| [ASM](https://asm.ow2.io/) (`org.ow2.asm:asm`) | 9.3 | BSD-3-Clause |
| [Hamcrest](https://hamcrest.org/JavaHamcrest/) (`org.hamcrest:hamcrest`) | 2.2 | BSD-3-Clause |
| [SLF4J](https://www.slf4j.org/) (`slf4j-api`, `slf4j-nop`) | 1.7.36 | MIT |
| [Apache Commons](https://commons.apache.org/) (`commons-codec`, `commons-io`, `commons-compress`, `commons-lang3`) | 1.19.0, 2.20.0, 1.28.0, 3.18.0 | Apache-2.0 |
| [Apache HttpComponents](https://hc.apache.org/) (`httpclient5`, `httpcore5`, `httpcore5-h2`) | 5.1.3 | Apache-2.0 |
| [TwelveMonkeys](https://github.com/haraldk/TwelveMonkeys) (`common-lang`, `common-io`, `common-image`, `imageio-core`, `imageio-metadata`, `imageio-jpeg`) | 3.9.4 | BSD-3-Clause |

Saxon-HE is under the Mozilla Public License 2.0. Its source is published with it, as `net.sf.saxon:Saxon-HE:11.4` (`sources` classifier) on [Maven Central](https://repo1.maven.org/maven2/net/sf/saxon/Saxon-HE/11.4/).

## NuGet dependencies of the package

| Component | Version | License | Used for |
| --- | --- | --- | --- |
| [IKVM](https://github.com/ikvmnet/ikvm) (`IKVM` and the packages it brings), with the class library of OpenJDK 8 inside | 8.16.3 | MIT (the class library: GPL-2.0 with the Classpath exception) | Running the converted assemblies |
| [SwiboStyle.Ssg](https://github.com/swibostyle/swibostyle-ssg) | 0.19.0 | MIT | The type findings are reported as |

## Used only to build and test

| Component | Version | License | Used for |
| --- | --- | --- | --- |
| [IKVM.Maven.Sdk](https://github.com/ikvmnet/ikvm-maven) | 1.12.2 | MIT | Resolving EPUBCheck and its libraries from Maven Central when the package is built |
| [Microsoft.NET.Test.Sdk](https://github.com/microsoft/vstest) | 18.13.0 | MIT | Running tests |
| [xunit](https://github.com/xunit/xunit) | 2.9.3 | Apache-2.0 | Writing tests |
| [xunit.runner.visualstudio](https://github.com/xunit/visualstudio.xunit) | 4.0.2 | Apache-2.0 | Running tests |
