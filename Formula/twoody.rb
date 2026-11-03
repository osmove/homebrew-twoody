class Twoody < Formula
  desc "Run your computer's AI models from the terminal, with an OpenAI-compatible local API"
  homepage "https://twoody.com"
  url "https://registry.npmjs.org/twoody/-/twoody-0.2.1.tgz"
  sha256 "214818716cdebb8eeb78b8f5cf38249f1bbc41178798096f1adc3b48b66e7b46"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twoody --version")
  end
end
