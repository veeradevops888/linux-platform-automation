class profile::log_cleanup {
  file { '/opt/scripts/log_cleanup.sh':
    ensure => file,
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
    source => 'puppet:///modules/profile/log_cleanup.sh',
  }

  cron { 'daily-log-cleanup':
    command => '/opt/scripts/log_cleanup.sh /var/log 7',
    user    => 'root',
    hour    => 2,
    minute  => 0,
  }
}
