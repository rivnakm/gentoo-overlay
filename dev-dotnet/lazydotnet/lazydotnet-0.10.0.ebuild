# Copyright 2026 Mike Rivnak

EAPI=8

DOTNET_PKG_COMPAT="10.0"
NUGET_APIS=(
    "https://api.nuget.org/v3-flatcontainer"
    "https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet-tools/nuget/v3/flat2"
)

NUGETS="
argon@0.35.2
castle.core@5.1.1
cliwrap@3.10.5
diffengine@19.3.3
emptyfiles@8.18.2
fluentassertions@8.10.0
messagepack@2.5.302
messagepack.annotations@2.5.302
microsoft.applicationinsights@2.23.0
microsoft.bcl.asyncinterfaces@10.0.10
microsoft.bcl.asyncinterfaces@6.0.0
microsoft.build@18.9.6
microsoft.build.framework@18.9.6
microsoft.build.locator@1.11.2
microsoft.diagnostics.netcore.client@0.2.607501
microsoft.extensions.configuration@10.0.11
microsoft.extensions.configuration.abstractions@10.0.11
microsoft.extensions.configuration.binder@10.0.11
microsoft.extensions.configuration.environmentvariables@10.0.11
microsoft.extensions.configuration.fileextensions@10.0.11
microsoft.extensions.configuration.json@10.0.11
microsoft.extensions.dependencyinjection@10.0.11
microsoft.extensions.dependencyinjection.abstractions@10.0.11
microsoft.extensions.fileproviders.abstractions@10.0.11
microsoft.extensions.fileproviders.physical@10.0.11
microsoft.extensions.filesystemglobbing@10.0.11
microsoft.extensions.logging.abstractions@6.0.4
microsoft.extensions.options@10.0.11
microsoft.extensions.options.configurationextensions@10.0.11
microsoft.extensions.primitives@10.0.11
microsoft.net.stringtools@18.9.6
microsoft.testing.extensions.hangdump@2.3.3
microsoft.testing.extensions.telemetry@2.3.3
microsoft.testing.extensions.trxreport.abstractions@2.3.3
microsoft.testing.platform@2.3.3
microsoft.testing.platform.msbuild@2.3.3
microsoft.testplatform.objectmodel@18.9.0
microsoft.testplatform.translationlayer@18.9.0
microsoft.visualstudio.solutionpersistence@1.0.52
microsoft.visualstudio.threading.only@17.14.15
microsoft.visualstudio.validation@17.13.22
microsoft.win32.registry@5.0.0
minver@7.0.0
namotion.reflection@3.5.0
nerdbank.messagepack@1.2.4
nerdbank.streams@2.13.16
newtonsoft.json@13.0.3
njsonschema@11.6.1
njsonschema.annotations@11.6.1
nsubstitute@6.0.0
nsubstitute@6.2.0
nuget.versioning@7.9.0
polytype@1.3.1
simpleinfoname@3.2.0
sonaranalyzer.csharp@10.33.0.1635
spectre.console@0.57.2
spectre.console.ansi@0.57.2
spectre.console.cli@0.55.0
spectre.console.testing@0.57.2
streamjsonrpc@2.25.29
system.configuration.configurationmanager@10.0.8
system.diagnostics.eventlog@10.0.8
system.diagnostics.eventlog@6.0.0
system.reflection.metadataloadcontext@10.0.8
system.security.accesscontrol@6.0.1
system.security.cryptography.protecteddata@10.0.8
textcopy@6.2.1
thisassembly.assemblyinfo@2.1.2
thisassembly.constants@2.1.2
verify@31.28.0
verify.xunitv3@31.28.0
xunit.analyzers@2.0.0
xunit.v3@4.0.0
xunit.v3.assert@4.0.0
xunit.v3.common@4.0.0
xunit.v3.core.mtp-v2@4.0.0
xunit.v3.extensibility.core@4.0.0
xunit.v3.mtp-v2@4.0.0
xunit.v3.runner.common@4.0.0
xunit.v3.runner.inproc.console@4.0.0
"

inherit dotnet-pkg

DESCRIPTION="A TUI for managing dotnet solutions and projects"
HOMEPAGE="https://github.com/ckob/lazydotnet"

SRC_URI="
    ${NUGET_URIS}
    https://github.com/ckob/${PN}/archive/refs/tags/cli-${PV}.tar.gz -> ${P}.tar.gz
"
KEYWORDS="~amd64"

LICENSE="MIT"
SLOT="0"

DOTNET_PKG_BUILD_EXTRA_ARGS=(
	-p:AssemblyVersion="${PV}.0"
	-p:FileVersion="${PV}.0"
	-p:InformationalVersion="${PV}"
	-p:PackageVersion="${PV}"
	-p:RollForward="Major"
	-p:MinVerSkip="true"
)
DOTNET_PKG_PROJECTS=( src/lazydotnet.csproj )
S="${WORKDIR}/$PN-cli-${PV}"
