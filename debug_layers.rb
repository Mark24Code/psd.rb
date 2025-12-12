require './lib/psd'

psd = PSD.new('spec/files/example.psd')
psd.parse!

psd.layers.each_with_index do |l, i|
  puts "#{i}: #{l.name} (folder: #{l.folder?}, folder_end: #{l.folder_end?})"
end
