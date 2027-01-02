{ lib, python3Packages, fetchurl }:

python3Packages.buildPythonApplication rec {
  pname = "lambda-tromp";
  version = "1.1.0";
  pyproject = true;

  src = fetchurl {
    url = "https://github.com/glime32/lambda-tromp/releases/download/v${version}/lambda-tromp-${version}.tar.gz";
    sha256 = "81f078f79f163cecb2c1f82bd2151e892e2c6872582cabdc2d1a69b4f7d7c887";
  };

  build-system = [ python3Packages.setuptools ];

  checkPhase = ''
    python tests.py
  '';

  meta = {
    description = "A lambda calculus interpreter that draws its terms as Tromp diagrams";
    homepage = "https://github.com/glime32/lambda-tromp";
    license = lib.licenses.mit;
    mainProgram = "lambda-tromp";
  };
}
