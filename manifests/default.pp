class hdp::default {
  file {'/etc/python/cert-verification.cfg':
    content => '[https]\nverify=disable'
  } -> package { 'vim-enhanced':
    ensure          => present,
    install_options => ['--nogpgcheck'],
  } -> package { 'ipa-client':
    ensure          => present,
    install_options => ['--nogpgcheck'],
  } -> package { 'git':
    ensure          => present,
    install_options => ['--nogpgcheck'],
  } -> package { 'java-1.8.0-openjdk.x86_64':
    ensure          => present,
    install_options => ['--nogpgcheck'],
  } -> wget::fetch { 'download ambari repo':
    source      => 'http://public-repo-1.hortonworks.com/HDP/centos7/2.x/updates/2.6.5.0/hdp.repo',
    destination => '/etc/yum.repos.d/ambari.repo'
  }
}
