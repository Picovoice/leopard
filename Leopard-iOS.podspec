Pod::Spec.new do |s|
  s.name = 'Leopard-iOS'
  s.module_name = 'Leopard'
  s.version = '4.0.0'
  s.license = {:type => 'Apache 2.0'}
  s.summary = 'iOS SDK for Picovoice\'s Leopard speech-to-text engine.'
  s.description =
  <<-DESC
    TODO: REMOVE THIS FILE AFTER RELEASING
  DESC
  s.homepage = 'https://github.com/Picovoice/leopard/tree/master/binding/ios'
  s.author = { 'Picovoice' => 'hello@picovoice.ai' }
  s.source = { :git => "https://github.com/Picovoice/leopard.git", :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '5.0'
  s.vendored_frameworks = 'lib/ios/PvLeopard.xcframework'
  s.source_files = 'binding/ios/*.{swift}'
  s.exclude_files = 'binding/ios/LeopardAppTest/**'
end