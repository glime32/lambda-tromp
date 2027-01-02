Name:           lambda-tromp
Version:        1.1.0
Release:        1%{?dist}
Summary:        Lambda calculus interpreter that draws its terms as Tromp diagrams
License:        MIT
URL:            https://github.com/glime32/lambda-tromp
Source0:        %{url}/releases/download/v%{version}/%{name}-%{version}.tar.gz
BuildArch:      noarch

BuildRequires:  python3-devel
BuildRequires:  python3-pip
BuildRequires:  python3-setuptools
BuildRequires:  python3-wheel
%if 0%{?suse_version}
BuildRequires:  python-rpm-macros
%else
BuildRequires:  pyproject-rpm-macros
%endif

%description
A pure lambda calculus interpreter: Church numerals, step by step reduction,
and Tromp diagrams saved as SVG files.

%prep
%autosetup

%build
%pyproject_wheel

%install
%pyproject_install

%check
python3 tests.py

%files
%license LICENSE
%doc README.md README.fr.md exemples.lam
%{_bindir}/lambda-tromp
%{python3_sitelib}/lambda_tromp/
%{python3_sitelib}/lambda_tromp-%{version}.dist-info/

%changelog
* Sat Jan 02 2027 glime32 <205535516+glime32@users.noreply.github.com> - 1.1.0-1
- First package
