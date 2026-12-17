# Inception-Of-Things

## Tech Stack

<!-- Use utils/TECH_STACK_LIST.md -->

**Tools:**   
<div>

</div>
<br />

**Infrastructure:**   
<div>

</div>
<br />

**Development Environment:**   
<div>
</div>

## Technical Restrictions

### Distribution choice for Box

The box has to meet three requirements. It must be the latest stable version of its distribution. It must be published by the distribution itself through `config.vm.box_url`, because the HashiCorp public registry isn't guaranteed after 2026. And it must boot on VirtualBox 7.0, the version installed on 42 school computers.

Candidates checked (November 2026):

| Distribution | Result |
|---|---|
| Ubuntu | ❌ Official Vagrant boxes only for 22.04, which isn't the latest version |
| Rocky Linux / AlmaLinux 10 | ❌ Kernel panic at boot: they require the x86-64-v3 CPU level (including FMA), and VirtualBox 7.0 doesn't pass FMA through to the VM |
| Debian 13 / Arch Linux | ❌ Vagrant boxes only on the HashiCorp registry (not guaranteed after 2026.) |
| openSUSE Leap 16 / Tumbleweed | ❌ Vagrant boxes only for libvirt, none for VirtualBox |
| **Fedora 45** | ✅ Meets all requirements |

Fedora 45 is the only candidate that meets all three requirements, so it is the distribution used here. The box URL points to a fixed release file from the [official Fedora mirror](https://dl.fedoraproject.org/pub/fedora/linux/releases/45/Cloud/x86_64/images/), and Vagrant checks the download against its SHA256 checksum.

On Fedora, Vagrant's `private_network` setup (NetworkManager with SELinux) adds an unwanted default gateway on the host-only network card, which breaks internet access inside the VM. For this reason, the private IP is configured manually in the Vagrantfile.

## Getting Started

### Prerequisites

#### `Vagrant`

To install on 42 school session:
```bash
# Download zip from https://developer.hashicorp.com/vagrant/install

mkdir -p ~/.local/bin
cd /tmp
unzip <path to downloaded zip>
mv vagrant ~/.local/bin/

# Check if installed successfully
vagrant --version
```

If `~/.local/bin` is not in `PATH` yet:
```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### Usage

Up VM
```bash
vagrant up
```

VMs status
```bash
vagrant status
```

Connect to VM
```bash
vagrant ssh
```

Stop VM
```bash
vagrant halt
```

Destroy VMs
```bash
vagrant destroy -f
```

Remove box
```bash
vagrant box remove <box name>
```
