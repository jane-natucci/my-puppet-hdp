class hdp::agent {
  package { "ambari-agent":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> exec { "set hostname of the ambari server":
    command => 'sed -i \'s/^hostname=localhost$/hostname=dns.natucci.de/g\' /etc/ambari-agent/conf/ambari-agent.ini',
    path    => "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin"
  } -> exec { "[security] force_https_protocol=PROTOCOL_TLSv1_2":
    command => 'sed -i \'s/\[security\]/\[security\]\nforce_https_protocol=PROTOCOL_TLSv1_2/\' /etc/ambari-agent/conf/ambari-agent.ini',
    unless  => 'grep force_https_protocol /etc/ambari-agent/conf/ambari-agent.ini',
    path    => '/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin'
  } -> service { "ambari-agent.service":
    ensure => "running"
  } -> file { "/root/.ssh/":
    ensure => directory
  } -> file { "/root/.ssh/authorized_keys":
    source => "puppet:///modules/hdp/authorized_keys",
    ensure => present
  }
}
