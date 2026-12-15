#!/usr/bin/env ruby
# frozen_string_literal: true

# This script can be used to pull objects from preservation, if we need to re-accession it into DOR.
#
# usage: ROBOT_ENVIRONMENT=production bin/create_bag.rb /directory/with/druids/druid-list.txt /some/directory
# where /directory/with/druids/druid-list.txt is wherever your druid file list is
# NOTE: druids should be each on their own line in the list. Provide either the fully qualified druid (druid:pv564yb1711) or not (pv564yb1711)
# and where /some/directory is wherever you want the bags to land.  i usually place them in the tmp directory.
# ROBOT_ENVIRONMENT selects config/environments/<env>.yml (defaults to development).

require_relative '../config/boot' # loads Settings and configures Moab

druids = []
File.open(ARGV[0]) do |druidlist|
  druidlist.each_line { |line| druids.push line.chomp }
end

druids.each do |druid|
  druid = druid.delete_prefix('druid:')
  storage_object = Stanford::StorageServices.find_storage_object(druid)
  version_id = storage_object.current_version_id
  bag_dir = "#{ARGV[1]}/bags/#{druid}"
  storage_object.reconstruct_version(version_id, bag_dir)
rescue Moab::ObjectNotFoundException => e
  puts "#{druid}, #{e}"
end
