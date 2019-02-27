class hdp::default {
  Package { install_options => ['--nogpgcheck'] }

  file {'/etc/python/cert-verification.cfg':
    content => '[https]\nverify=disable'
  } -> package { 'vim-enhanced':
    ensure          => present,
  } -> package { 'ipa-client':
    ensure          => present,
  } -> package { 'git':
    ensure          => present,
  } -> package { 'telnet':
    ensure          => present,
  } -> package { 'traceroute':
    ensure          => present,
  } -> package { 'java-1.8.0-openjdk.x86_64':
    ensure          => present,
  } -> wget::fetch { 'download ambari repo':
    source      => 'http://public-repo-1.hortonworks.com/ambari/centos7/2.x/updates/2.5.1.0/ambari.repo',
    destination => '/etc/yum.repos.d/ambari.repo'
  } -> package { 'firewalld':
    ensure => present
  } -> service { 'firewalld':
    ensure => running
  } -> file { "/root/.ssh/":
    ensure => directory
  } -> file { "/root/.ssh/authorized_keys":
    source => "puppet:///modules/hdp/authorized_keys",
    owner  => 0,
    mode   => '0400',
    ensure => present
  } -> file { "/root/.vimrc":
    source => "puppet:///modules/hdp/.vimrc",
    owner  => 0,
    ensure => present
  }
}
