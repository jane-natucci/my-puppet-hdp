class hdp::agent {
  package { "ambari-agent":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> exec { "set hostname of the ambari server":
    command => 'sed -i \'s/^hostname=localhost$/hostname=ambari-server.centos.hetzner/g\' /etc/ambari-agent/conf/ambari-agent.ini',
    path    => "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin"
  } -> service { "ambari-agent.service":
    ensure => "running"
  }
}
