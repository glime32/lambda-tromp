class LambdaTromp < Formula
  include Language::Python::Virtualenv

  desc "Lambda calculus interpreter that draws its terms as Tromp diagrams"
  homepage "https://github.com/glime32/lambda-tromp"
  url "https://github.com/glime32/lambda-tromp/releases/download/v1.1.0/lambda-tromp-1.1.0.tar.gz"
  sha256 "81f078f79f163cecb2c1f82bd2151e892e2c6872582cabdc2d1a69b4f7d7c887"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "= 24", shell_output("#{bin}/lambda-tromp -e 'FACT 4'")
  end
end
