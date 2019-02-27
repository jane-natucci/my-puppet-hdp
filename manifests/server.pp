class hdp::server {
  $curl = "/usr/bin/curl -H 'X-Requested-By: ambari' -u admin:admin"
  $api_url = 'https://localhost:${api_port}/api/v1/'
  $hostname = 'dns.natucci.de'
  $password = 'changeme'

  package { 'ambari-server':
    ensure          => present,
    install_options => ['--nogpgcheck']
  } -> exec { 'setup ambari server':
    command => 'ambari-server setup -s',
    path    => '/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin',
    onlyif  => '[ ! -d /usr/jdk64/ ]'
  } -> wget::fetch { 'download postgresql jdbc driver':
    source      => 'https://jdbc.postgresql.org/download/postgresql-42.2.1.jar',
    destination => '/root/postgresql.jar'
  } -> exec { 'setup ambari to use postgresql':
    command => 'ambari-server setup --jdbc-db=postgres --jdbc-driver=/root/postgresql.jar',
    path    => '/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin',
    unless  => 'grep -irl postgresql.jar /etc/ambari-server/conf/ambari.properties'
  } -> exec { 'change default ambari port':
    command => 'echo client.api.port=${api_port} >> /etc/ambari-server/conf/ambari.properties',
    path    => '/usr/bin',
    unless  => 'grep client.api.port /etc/ambari-server/conf/ambari.properties'
  } -> exec { 'generate ambari ssl answers':
    command => 'echo -e "DE\nBerlin\nBerlin\nNatucci\ndns.natucci.de\neugen.prokhorenko@gmail.com\n\n\n" > /root/ambari_ssl_answers',
    path    => '/usr/bin',
    unless  => '[ -f /root/ambari_ssl_answers ]'
  } -> exec { 'generate ssl':
    command => 'mkdir -p /root/ssl && cd /root/ssl && openssl genrsa -out ${hostname}.key 2048 && openssl req -new -key ${hostname}.key -out ${hostname}.csr < /root/ambari_ssl_answers && openssl x509 -req -days 365 -in ${hostname}.csr -signkey ${hostname}.key -out ${hostname}.crt',
    path    => '/usr/bin',
    unless  => '[ -d /root/ssl ]'
  } -> exec { 'enable ssl':
    command => "ambari-server setup-security --security-option=setup-https --api-ssl=true --api-ssl-port=${api_port} --import-cert-path=/root/ssl/${hostname}.crt --import-key-path=/root/ssl/${hostname}.key --pem-password=''",
    path    => '/usr/bin:/usr/sbin',
    unless  => '[ ss -nltp | grep -i ${api_port} ]'
  } -> service { 'ambari-server.service':
    ensure => 'running',
  } ->
  exec {'create user hive':
    command => "psql -c \"CREATE USER hive WITH PASSWORD '${password}';\"",
    cwd     => '/var/lib/pgsql',
    unless  => 'psql -c \'\du\' | grep -i hive',
    user    => 'postgres',
    path    => '/usr/bin'
  } -> exec {'createdb -O hive hive':
    unless  => 'psql -c \'\l\' | grep hive',
    cwd     => '/var/lib/pgsql',
    user    => 'postgres',
    path    => '/usr/bin'
  } ->
  exec {'create user oozie':
    command => "psql -c \"CREATE USER oozie WITH PASSWORD '${password}';\"",
    cwd     => '/var/lib/pgsql',
    unless  => 'psql -c \'\du\' | grep -i oozie',
    user    => 'postgres',
    path    => '/usr/bin'
  } -> exec {'createdb -O oozie oozie':
    unless  => 'psql -c \'\l\' | grep oozie',
    cwd     => '/var/lib/pgsql',
    user    => 'postgres',
    path    => '/usr/bin'
  }

  /*
  exec { 'post blueprint':
    command => '${curl} -X POST -d @blueprint.json ${api_url}/blueprints/${cluster_name}',
    unless  => '${curl} -X GET ${api_url}/blueprints/${cluster_name} | jq '.status' | grep -i null',
    cwd     => '/vagrant/files',
  } -> exec { 'create cluster':
    command => '${curl} -X POST -d @cluster-creation-template.json ${api_url}/clusters/${cluster_name}',
    unless  => '${curl} -X GET ${api_url}/clusters | jq '.items' | grep ${cluster_name}',
    cwd     => '/vagrant/files',
  }
  */
}
