class hdp::default {
  file{'/etc/python/cert-verification.cfg':
    content => "[https]\nverify=disable"
  } -> package { "vim-enhanced":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> package { "ipa-client":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> package { "git":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> package { "java-1.8.0-openjdk.x86_64":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> wget::fetch { "download ambari repo":
    source      => "http://public-repo-1.hortonworks.com/ambari/centos7/2.x/updates/2.5.1.0/ambari.repo",
    destination => "/etc/yum.repos.d/ambari.repo"
  }
}
