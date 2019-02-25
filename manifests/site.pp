node 'dns.natucci.de' {
  class {'hdp::dns':} ->
  class {'hdp::default':} ->
  class {'hdp::server':}
}

node 'node1.natucci.de' {
  class {'hdp::default':} ->
  class {'hdp::agent':}
}

node 'node2.natucci.de' {
  class {'hdp::default':} ->
  class {'hdp::agent':}
}

node 'node3.natucci.de' {
  class {'hdp::default':} ->
  class {'hdp::agent':}
}

node 'osmaster.natucci.de' {
  class { selinux:
    mode => 'permissive',
    type => 'targeted',
  } ->
  class {'hdp::default':} ->
  class {'openshift::default':}
}

node 'osnode1.natucci.de' {
  class { selinux:
    mode => 'permissive',
    type => 'targeted',
  } ->
  class {'hdp::default':} ->
  class {'openshift::default':}
}

node 'ipa.natucci.de' {
  class {'hdp::default':}
}

# end !
