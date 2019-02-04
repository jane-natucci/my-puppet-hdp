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
    content => "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYpef+1Jty8MMfUtUAlsjExR06rpJLnTNfYj+Y7K/fbuuWoCzg4fJuUCtiRYA9Vc0fvirdUzNY38S3cgr8t4SJ0vnvXFGV7YK/wXARSPICNyll0W4fPoa5zdMnTVRpzTc8li9R+uXuwViuGhaKz4zWqwz2UemoktcL1GogfporUCMWvTrQxDpW0eoU6XLurGKUEbY2K9tb2PZl40DMT0VLTzLBJE6U1lmW9NqwtS6azKt9aA0G8k92Fwdm+lYypnuFl6yW5zkr2iJQKAVJ/E03L32/RcqCRANxvXGugjPR2gxAxqpTUy/fjTOENtku3gWyz7kxfI0oELiL492k7Qh5 root@CentOS-75-64-minimal",
    ensure => present
  }
}
