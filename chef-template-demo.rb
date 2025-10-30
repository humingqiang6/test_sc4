#!/usr/bin/env ruby

require 'erb'
require 'securerandom'

# Definindo variáveis para o template
template_vars = {
  server_name: 'myserver.example.com',
  port: 8080,
  max_connections: 100,
  debug_mode: false,
  ssl_enabled: true
}

# Lendo o template
template_content = File.read('/workspace/chef-repo/templates/config.erb')

# Criando uma classe para armazenar as variáveis do template
class TemplateVars
  def initialize(vars)
    vars.each { |k, v| instance_variable_set("@#{k}", v) }
  end
  
  def get_binding
    binding
  end
end

# Criando o template ERB
erb_template = ERB.new(template_content)

# Gerando o conteúdo do arquivo de configuração
template_vars_obj = TemplateVars.new(template_vars)
config_content = erb_template.result(template_vars_obj.get_binding)

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "/tmp/config_#{SecureRandom.hex(8)}.conf"

# Escrevendo o conteúdo no arquivo com nome aleatório
File.write(random_filename, config_content)

puts "Arquivo de configuração gerado com nome aleatório: #{random_filename}"
puts "Conteúdo do arquivo:"
puts config_content