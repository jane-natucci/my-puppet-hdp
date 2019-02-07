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
