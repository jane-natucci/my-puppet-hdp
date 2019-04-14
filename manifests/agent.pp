class hdp::agent {
  Exec{path    => "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin"}

  package { "ambari-agent":
    ensure          => present,
    install_options => ['--nogpgcheck'],
  } -> exec { "set hostname of the ambari server":
    command => 'sed -i \'s/^hostname=localhost$/hostname=dns.natucci.de/g\' /etc/ambari-agent/conf/ambari-agent.ini',
    unless  => 'grep dns.natucci.de /etc/ambari-agent/conf/ambari-agent.ini',
  } -> exec { "[security] force_https_protocol=PROTOCOL_TLSv1_2":
    command => 'sed -i \'s/\[security\]/\[security\]\nforce_https_protocol=PROTOCOL_TLSv1_2/\' /etc/ambari-agent/conf/ambari-agent.ini',
    unless  => 'grep force_https_protocol /etc/ambari-agent/conf/ambari-agent.ini',
  } -> service { "ambari-agent.service":
    ensure => "running"
  }
}
