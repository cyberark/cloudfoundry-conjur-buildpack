# frozen_string_literal: true

require 'English'

Given('I create an org and space') do
  login_to_pcf
  cf_ci_org
  cf_ci_space
end

Given('I install the buildpack') do
  cf_auth('admin', ENV['CF_ADMIN_PASSWORD'])

  Dir.chdir('..') do
    ShellSession.execute('../upload.sh', 'BUILDPACK_NAME' => cf_ci_buildpack_name)
  end
end

When('I push a {string} app with the {string} buildpack') do |language, buildpack_type|
  login_to_pcf
  cf_target(cf_ci_org, cf_ci_space)

  @app_name = "#{buildpack_type}-#{language}-app"

  Dir.chdir("apps/#{language}") do
    if buildpack_type == 'online'
      create_online_app_manifest
    else
      create_offline_app_manifest
    end
    push_output = `cf push #{@app_name} --random-route 2>&1`
    push_status = $CHILD_STATUS.exitstatus
    puts push_output
    puts `cf logs #{@app_name} --recent 2>&1`
    raise "cf push #{@app_name} failed with exit status #{push_status}" unless push_status.zero?
  end
end

Then('the secrets.yml values are available in the app') do
  page_content = cf_app_content
  expect(page_content).to match(/Database Username: space_username/)
  expect(page_content).to match(/Database Password: space_password/)
end
