require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "leopard-react-native"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => "16.0" }
  s.source       = { :git => "https://github.com/Picovoice/leopard.git", :tag => "#{s.version}" }

  s.source_files = "ios/*.{h,m,mm,swift}"

  s.dependency "React"
  spm_dependency(s,
    url: "https://github.com/Picovoice/leopard.git",
    requirement: { kind: "upToNextMajorVersion", minimumVersion: "3.1.0"}
    products: ['Leopard']
  )
end
