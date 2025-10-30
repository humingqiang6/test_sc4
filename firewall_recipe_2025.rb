#
# Cookbook:: firewall
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Configure firewall rules using Chef resources

# Allow SSH connections (port 22)
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTP connections (port 80)
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTPS connections (port 443)
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action    :allow
end

# Allow specific application port (e.g., 3000)
firewall_rule 'application_port' do
  port     3000
  protocol :tcp
  direction :in
  action    :allow
end

# Block all other incoming connections by default
firewall_rule 'block_incoming' do
  port     0
  protocol :tcp
  direction :in
  action    :block
  only_if   { node['firewall']['allow_ssh'] != true }
end

# Allow all outgoing connections by default
firewall_rule 'allow_outgoing' do
  protocol :tcp
  direction :out
  action    :allow
end

# Example: Allow specific IP address range
firewall_rule 'allow_trusted_network' do
  source   '192.168.1.0/24'
  protocol :tcp
  direction :in
  action    :allow
end

# Example: Block specific IP address
firewall_rule 'block_malicious_ip' do
  source   '10.0.0.100'
  protocol :tcp
  direction :in
  action    :block
end