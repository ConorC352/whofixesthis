namespace :links do
  desc "Check agency website and source URLs"
  task check: :environment do
    result = AgencyLinkCheckRunner.new.call
    puts "Checked #{result[:checked]} agencies; #{result[:issues]} need attention (#{result[:ignored_issues]} ignored)."
  end
end
