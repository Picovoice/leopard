Pod::Spec.new do |s|
  s.name             = 'leopard_flutter'
  s.version          = '3.1.1'
  s.summary          = 'A Flutter package plugin for Picovoice\'s Leopard Speech-to-Text engine'
  s.description      = <<-DESC
  A Flutter package plugin for Picovoice\'s Leopard Speech-to-Text engine
                       DESC
  s.homepage         = 'https://picovoice.ai/'
  s.license          = { :type => 'Apache-2.0' }
  s.author           = { 'Picovoice' => 'hello@picovoice.ai' }
  s.source           = { :git => "https://github.com/Picovoice/leopard.git" }
  s.source_files = 'leopard_flutter/Sources/leopard_flutter/**/*'
  s.platform = :ios, '16.0'
  s.dependency 'Flutter'
  s.dependency 'Leopard-iOS', '~> 3.1.0'

  s.swift_version = '5.0'
end
