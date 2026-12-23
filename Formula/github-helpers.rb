class GithubHelpers < Formula
  desc "Bulk-unstar repos, clone whole orgs and run other GitHub maintenance tasks"
  homepage "https://github.com/maxgfr/github-helpers"
  url "https://github.com/maxgfr/github-helpers/archive/refs/tags/v1.10.5.tar.gz"
  sha256 "597217aa8110f9c88658b71003ec25d64500747b5db07f1824f99dd8f98f26e2"
  license "MIT"

  depends_on "gh"
  depends_on "jq"

  def install
    bin.install "script.sh" => "github-helpers"
  end

  test do
    system bin/"github-helpers", "--help"
  end
end
