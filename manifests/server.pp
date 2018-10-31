class hdp::server {
  $curl = '/usr/bin/curl -H "X-Requested-By: ambari" -u admin:admin'
  $api_port = '8888'
  $api_url = "http://localhost:${api_port}/api/v1/"
  $cluster_name = '0001'

  package { "ambari-server":
    install_options => ['--nogpgcheck'],
    ensure          => present
  } -> exec { "setup ambari server":
    command => "ambari-server setup -s",
    path    => "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin",
    onlyif  => "[ ! -d /usr/jdk64/ ]"
  } -> wget::fetch { "download postgresql jdbc driver":
    source => "https://jdbc.postgresql.org/download/postgresql-42.2.1.jar",
    destination => "/root/postgresql.jar"
  } -> exec { "setup ambari to use postgresql":
    command => 'ambari-server setup --jdbc-db=postgres --jdbc-driver=/root/postgresql.jar',
    path    => "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/root/bin"
  } -> exec { "change default ambari port":
    command => "echo client.api.port=${api_port} >> /etc/ambari-server/conf/ambari.properties",
    path    => "/usr/bin",
    unless  => "grep client.api.port /etc/ambari-server/conf/ambari.properties"
  } -> service { "ambari-server.service":
    ensure => "running",
  }

  /*
  exec { "post blueprint":
    command => "${curl} -X POST -d @blueprint.json ${api_url}/blueprints/${cluster_name}",
    unless  => "${curl} -X GET ${api_url}/blueprints/${cluster_name} | jq '.status' | grep -i null",
    cwd     => '/vagrant/files',
  } -> exec { "create cluster":
    command => "${curl} -X POST -d @cluster-creation-template.json ${api_url}/clusters/${cluster_name}",
    unless  => "${curl} -X GET ${api_url}/clusters | jq '.items' | grep ${cluster_name}",
    cwd     => '/vagrant/files',
  }
  */
}
