# Recurso Chef para gestionar archivos
file '/tmp/example.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de recurso para eliminar un archivo
file '/tmp/old_file.txt' do
  action :delete
end

# Ejemplo de recurso para gestionar permisos de un archivo existente
file '/tmp/permissions_example.txt' do
  owner 'root'
  group 'root'
  mode '0644'
  action :create
  content 'Archivo para demostrar gestión de permisos'
end