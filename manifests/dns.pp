file { "/root/.ssh/authorized_keys":
  source => "puppet:///modules/hdp/authorized_keys",
  ensure => present
}
