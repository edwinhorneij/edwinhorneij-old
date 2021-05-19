# rails "setup:create_admin_user[some.email@example.com,some password]"
namespace :setup do
  desc "Creates an admin user"
  task :create_admin_user, [:email_address, :password] => :environment do |t, args|
    puts 'Create an admin user with the following credentials:'
    puts "\tEmail address: #{args[:email_address]}"
    puts "\tPassword: #{args[:password]}"
    @user = User.new(email: args[:email_address], password: args[:password], password_confirmation: args[:password])
    @user.save!
  end
end
