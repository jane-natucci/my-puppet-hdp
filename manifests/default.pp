class hdp::default {
  Package { install_options => ['--nogpgcheck'] }

  file {'/etc/python/cert-verification.cfg':
    content => '[https]\nverify=disable'
  } -> package { 'java-1.8.0-openjdk.x86_64':
    ensure          => present,
  } -> wget::fetch { 'download ambari repo':
    source      => 'http://public-repo-1.hortonworks.com/ambari/centos7/2.x/updates/2.5.1.0/ambari.repo',
    destination => '/etc/yum.repos.d/ambari.repo'
  } -> file { "/root/.ssh/":
    ensure => directory
  } -> file { "/root/.vimrc":
    source => "puppet:///modules/hdp/.vimrc",
    owner  => 0,
    ensure => present
  }
}
