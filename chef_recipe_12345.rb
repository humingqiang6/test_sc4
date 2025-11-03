#
# Cookbook:: example
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Install a package (using curl as an example)
package 'curl' do
  action :install
end

# You can add more resources here as needed
# For example, to install multiple packages:
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end