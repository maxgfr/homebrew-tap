class GithubHelpers < Formula
  desc "Bulk-unstar repos, clone whole orgs and run other GitHub maintenance tasks"
  homepage "https://github.com/maxgfr/github-helpers"
  url "https://github.com/maxgfr/github-helpers/archive/refs/tags/v1.10.7.tar.gz"
  sha256 "f776ae9b4773693a6c3363e7b78ea5a9d152ec3f107d250ae566ca9d8f138de1"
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
