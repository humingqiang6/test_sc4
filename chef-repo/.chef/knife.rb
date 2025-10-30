# Configuração do knife para o Chef
current_dir = File.dirname(__FILE__)
log_level                :info
log_location             STDOUT
node_name                "local"
client_key               "#{current_dir}/dummy.pem"
chef_server_url          "https://localhost:4000"
cookbook_path            ["#{current_dir}/../cookbooks"]