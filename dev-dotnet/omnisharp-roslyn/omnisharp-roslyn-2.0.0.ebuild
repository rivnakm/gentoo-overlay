EAPI=8

DOTNET_PKG_COMPAT="10.0"
NUGET_APIS=(
    "https://api.nuget.org/v3-flatcontainer"
    "https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet-tools/nuget/v3/flat2"
)
NUGETS="
cake.scripting.abstractions@0.16.0
cake.scripting.transport@0.16.0
diffplex@1.8.0
dotnet.script.dependencymodel.nuget@1.5.0
dotnet.script.dependencymodel@1.5.0
humanizer.core@2.14.1
icsharpcode.decompiler@9.1.0.7988
mcmaster.extensions.commandlineutils@4.1.0
mediatr@8.1.0
microsoft.bcl.asyncinterfaces@10.0.10
microsoft.bcl.asyncinterfaces@7.0.0
microsoft.build.framework@18.7.1
microsoft.codeanalysis.analyzers@5.9.0
microsoft.codeanalysis.common@5.12.0-1.26463.1
microsoft.codeanalysis.csharp.features@5.12.0-1.26463.1
microsoft.codeanalysis.csharp.scripting@5.12.0-1.26463.1
microsoft.codeanalysis.csharp.workspaces@5.12.0-1.26463.1
microsoft.codeanalysis.csharp@5.12.0-1.26463.1
microsoft.codeanalysis.elfie@1.0.0
microsoft.codeanalysis.externalaccess.aspnetcore@5.12.0-1.26463.1
microsoft.codeanalysis.features.externalaccess@5.12.0-1.26463.1
microsoft.codeanalysis.features@5.12.0-1.26463.1
microsoft.codeanalysis.scripting.common@5.12.0-1.26463.1
microsoft.codeanalysis.scripting@5.12.0-1.26463.1
microsoft.codeanalysis.workspaces.common@5.12.0-1.26463.1
microsoft.codeanalysis.workspaces.msbuild@5.12.0-1.26463.1
microsoft.codecoverage@17.14.0-preview-25107-01
microsoft.diasymreader@2.2.10
microsoft.dotnet.platformabstractions@3.1.6
microsoft.extensions.caching.abstractions@10.0.10
microsoft.extensions.caching.memory@10.0.10
microsoft.extensions.configuration.abstractions@10.0.10
microsoft.extensions.configuration.binder@10.0.10
microsoft.extensions.configuration.commandline@10.0.10
microsoft.extensions.configuration.environmentvariables@10.0.10
microsoft.extensions.configuration.fileextensions@10.0.10
microsoft.extensions.configuration.json@10.0.10
microsoft.extensions.configuration@10.0.10
microsoft.extensions.dependencyinjection.abstractions@10.0.10
microsoft.extensions.dependencyinjection.abstractions@8.0.0
microsoft.extensions.dependencyinjection@10.0.10
microsoft.extensions.dependencymodel@10.0.10
microsoft.extensions.fileproviders.abstractions@10.0.10
microsoft.extensions.fileproviders.physical@10.0.10
microsoft.extensions.filesystemglobbing@10.0.10
microsoft.extensions.logging.abstractions@10.0.10
microsoft.extensions.logging.abstractions@8.0.0
microsoft.extensions.logging.configuration@10.0.10
microsoft.extensions.logging.console@10.0.10
microsoft.extensions.logging@10.0.10
microsoft.extensions.options.configurationextensions@10.0.10
microsoft.extensions.options@10.0.10
microsoft.extensions.primitives@10.0.10
microsoft.net.stringtools@18.7.1
microsoft.net.test.sdk@17.14.0-preview-25107-01
microsoft.netcore.platforms@1.1.0
microsoft.testplatform.objectmodel@17.14.0-preview-25107-01
microsoft.testplatform.testhost@17.14.0-preview-25107-01
microsoft.testplatform.translationlayer@17.14.0-preview-25107-01
microsoft.visualstudio.solutionpersistence@1.0.52
microsoft.visualstudio.threading.analyzers@17.6.40
microsoft.visualstudio.threading@17.6.40
microsoft.visualstudio.validation@17.0.71
microsoft.visualstudio.validation@17.6.11
nerdbank.streams@2.10.69
netstandard.library@2.0.0
newtonsoft.json@13.0.3
nuget.common@6.15.0-preview.1.86
nuget.configuration@6.15.0-preview.1.86
nuget.dependencyresolver.core@6.15.0-preview.1.86
nuget.frameworks@6.15.0-preview.1.86
nuget.librarymodel@6.15.0-preview.1.86
nuget.packaging@6.15.0-preview.1.86
nuget.projectmodel@6.15.0-preview.1.86
nuget.protocol@6.15.0-preview.1.86
nuget.versioning@6.15.0-preview.1.86
omnisharp.extensions.jsonrpc.generators@0.19.9
omnisharp.extensions.jsonrpc.testing@0.19.9
omnisharp.extensions.jsonrpc@0.19.9
omnisharp.extensions.languageclient@0.19.9
omnisharp.extensions.languageprotocol.testing@0.19.9
omnisharp.extensions.languageprotocol@0.19.9
omnisharp.extensions.languageserver.shared@0.19.9
omnisharp.extensions.languageserver@0.19.9
sqlitepclraw.bundle_green@2.1.11
sqlitepclraw.core@2.1.11
sqlitepclraw.lib.e_sqlite3@2.1.11
sqlitepclraw.provider.e_sqlite3@2.1.11
system.componentmodel.annotations@5.0.0
system.componentmodel.composition@10.0.10
system.composition.attributedmodel@10.0.10
system.composition.convention@10.0.10
system.composition.hosting@10.0.10
system.composition.runtime@10.0.10
system.composition.typedparts@10.0.10
system.composition@10.0.10
system.configuration.configurationmanager@10.0.10
system.data.datasetextensions@4.5.0
system.diagnostics.eventlog@10.0.10
system.reactive@6.0.1
system.security.cryptography.pkcs@6.0.4
system.security.cryptography.protecteddata@10.0.10
system.security.cryptography.protecteddata@4.4.0
xunit.abstractions@2.0.3
xunit.analyzers@1.14.0
xunit.assert@2.8.1
xunit.core@2.8.1
xunit.extensibility.core@2.8.1
xunit.extensibility.execution@2.8.1
xunit.runner.visualstudio@2.8.2
xunit@2.8.1
"

inherit check-reqs dotnet-pkg

DESCRIPTION="OmniSharp server (HTTP, STDIO) based on Roslyn workspaces"
HOMEPAGE="https://www.omnisharp.net/
	https://github.com/OmniSharp/omnisharp-roslyn/"

if [[ "${PV}" == *9999* ]] ; then
	inherit git-r3

	EGIT_REPO_URI="https://github.com/OmniSharp/${PN}.git"
else
	SRC_URI="https://github.com/OmniSharp/${PN}/archive/refs/tags/v${PV}.tar.gz
		-> ${P}.tar.gz"

	KEYWORDS="~amd64"
fi

SRC_URI+=" ${NUGET_URIS} "

LICENSE="MIT"
SLOT="0"
RESTRICT="test"  # Tests fail.

CHECKREQS_DISK_BUILD="2G"
DOTNET_PKG_PROJECTS=( src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj )

# These flags are set by Cake build script, except the removed below.
DOTNET_PKG_RESTORE_EXTRA_ARGS=(
	-p:AssemblyVersion="${PV}.0"
	-p:FileVersion="${PV}.0"
	-p:InformationalVersion="${PV}"
	-p:PackageVersion="${PV}"
	-p:RollForward="Major"
)
DOTNET_PKG_BUILD_EXTRA_ARGS=(
	"${DOTNET_PKG_RESTORE_EXTRA_ARGS[@]}"
	--framework net10.0
)
DOTNET_PKG_TEST_EXTRA_ARGS=( "${DOTNET_PKG_RESTORE_EXTRA_ARGS[@]}" )

DOCS=( CHANGELOG.md README.md )

pkg_setup() {
	check-reqs_pkg_setup
	dotnet-pkg_pkg_setup
}

src_unpack() {
	dotnet-pkg_src_unpack

	if [[ -n "${EGIT_REPO_URI}" ]] ; then
		git-r3_src_unpack
	fi
}

src_prepare() {
	sed -i ./*/*/*.csproj \
		-e "/.*<RuntimeIdentifiers>.*/d" \
		-e "/.*<RuntimeFrameworkVersion>.*/d" \
		|| die
	find "${S}" -type f -iname "nuget.config" -exec rm -v {} + || die

	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg-base_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/OmniSharp" OmniSharp

	einstalldocs
}
