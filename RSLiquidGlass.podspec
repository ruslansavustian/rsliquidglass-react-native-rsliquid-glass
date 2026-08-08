require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))

Pod::Spec.new do |s|
  s.name         = 'RSLiquidGlass'
  s.version      = package['version']
  s.summary      = package['description']
  s.homepage     = 'https://github.com/rsliquidglass/react-native-rsliquid-glass'
  s.license      = { :type => 'MIT' }
  s.authors      = { 'RS Liquid Glass' => 'hello@rsplayer.com' }
  s.platforms    = { :ios => '15.1' }
  s.source       = { :git => 'https://github.com/rsliquidglass/react-native-rsliquid-glass.git', :tag => s.version.to_s }
  s.source_files = 'ios/**/*.{h,m,mm}'
  s.dependency 'React-Core'
end
