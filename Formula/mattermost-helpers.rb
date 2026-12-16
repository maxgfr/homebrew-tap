class MattermostHelpers < Formula
  desc "Mark all as read, bulk-delete messages and run other Mattermost chores"
  homepage "https://github.com/maxgfr/mattermost-helpers"
  url "https://github.com/maxgfr/mattermost-helpers/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "66ee626a5e699451e471f6680d3a4155332c1d8f3c121c21c433e6d236765d56"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "script.sh" => "mattermost-helpers"
  end

  service do
    run [opt_bin/"mattermost-helpers", "keep-online"]
    environment_variables PATH: std_service_path_env
    log_path var/"log/mattermost-helpers.log"
    error_log_path var/"log/mattermost-helpers.log"
  end

  test do
    ENV["XDG_CONFIG_HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/mattermost-helpers --version")
    assert_match "Not logged in", shell_output("#{bin}/mattermost-helpers teams 2>&1", 1)
  end
end
