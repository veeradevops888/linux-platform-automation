class profile::base {
  package { ['curl', 'wget', 'vim', 'unzip']:
    ensure => installed,
  }

  service { 'crond':
    ensure => running,
    enable => true,
  }

  file { '/opt/scripts':
    ensure => directory,
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
  }
}
