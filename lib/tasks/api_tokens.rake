namespace :api_tokens do
  desc "Create an API token (prints the plaintext token once)"
  task :create, [:name] => :environment do |_t, args|
    name = args[:name].presence || "default"

    plaintext = SecureRandom.hex(32)
    digest = Digest::SHA256.hexdigest(plaintext)

    ApiToken.create!(name: name, token_digest: digest)

    puts plaintext
  end
end

