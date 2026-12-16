class MattermostHelpers < Formula
  desc "Mark all as read, bulk-delete messages and run other Mattermost chores"
  homepage "https://github.com/maxgfr/mattermost-helpers"
  url "https://github.com/maxgfr/mattermost-helpers/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "96d580b518fb78c895a782f34bbbe2180b9ed1fc50f970f6eb97f9cb04bb27b5"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "script.sh" => "mattermost-helpers"
    generate_completions_from_executable(bin/"mattermost-helpers", "completion", shells: [:bash, :zsh])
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
