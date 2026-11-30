# Set configuration unique to Gnome 3
#
# @api private
class gnome::config {
  assert_private()

  dconf::profile { 'GNOME':
    target  => 'user',
    entries => $gnome::dconf_profile_hierarchy
  }

  $gnome::dconf_hash.each |String $profile_name, Hash $settings| {
    dconf::settings { "GNOME dconf settings: ${profile_name}":
      profile       => $profile_name,
      settings_hash => $settings
    }
  }
}
