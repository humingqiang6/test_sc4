# Receita Chef para gerar um arquivo de configuração com nome aleatório
require 'securerandom'

# Definindo variáveis para o template
node.default['myapp']['server_name'] = 'myserver.example.com'
node.default['myapp']['port'] = 8080
node.default['myapp']['max_connections'] = 100
node.default['myapp']['debug_mode'] = false
node.default['myapp']['ssl_enabled'] = true

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "/tmp/config_#{SecureRandom.hex(8)}.conf"

# Usando o template para gerar o arquivo de configuração
template random_filename do
  source 'config.erb'
  variables(
    server_name: node['myapp']['server_name'],
    port: node['myapp']['port'],
    max_connections: node['myapp']['max_connections'],
    debug_mode: node['myapp']['debug_mode'],
    ssl_enabled: node['myapp']['ssl_enabled']
  )
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

puts "Arquivo de configuração gerado com nome aleatório: #{random_filename}"