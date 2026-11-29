class nfs::params (
  $client_package_ensure      = 'installed',
  $server_package_ensure      = 'installed',
  $nfs_v4                     = false,
  $nfs_v4_export_root         = '/export',
  $nfs_v4_export_root_clients = "*.${facts['networking']['domain']}(ro,fsid=root,insecure,no_subtree_check,async,root_squash)",
  $nfs_v4_mount_root          = '/srv',
  $nfs_v4_idmap_domain        = $facts['networking']['domain']
) {

  # Somehow the ::osfamily fact doesnt exist on some systems

  case $facts['os']['name'] {
    'CentOS', 'RedHat', 'scientific', 'Fedora', 'SLC', 'OracleLinux', 'Amazon' : { $osfamily = 'redhat' }
    'Debian'  : { $osfamily = 'debian' }
    'Ubuntu'  : { $osfamily = 'ubuntu' }
    'darwin'  : { $osfamily = 'darwin' }
    'gentoo'  : { $osfamily = 'gentoo' }
    default   : { fail("OS: ${facts['os']['name']} not supported") }
  }
}
