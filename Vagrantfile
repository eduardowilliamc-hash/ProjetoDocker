Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"
  config.ssh.insert_key = false
  config.vm.hostname = "eduardo"
  config.vm.network "private_network", ip: "192.168.56.119"

  config.vm.provider "virtualbox" do |v|
    v.memory = 1024
    v.check_guest_additions = false
  end

  config.vm.synced_folder ".", "/vagrant"

  config.vm.provision "ansible_local" do |ansible|
    ansible.install = true
    ansible.playbook = "playbook_ansible.yml"
    ansible.provisioning_path = "/vagrant"
  end
end
