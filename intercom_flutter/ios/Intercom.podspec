#
# Intercom stopped publishing to CocoaPods trunk after 19.13.0 (trunk became read-only on 2 December 2026).
# Apps that resolve this plugin through CocoaPods can point the `Intercom` pod at this podspec, which installs
# the xcframework from the Intercom iOS GitHub release that matches the version in Package.swift:
#
#   pod 'Intercom', :podspec => '.symlinks/plugins/intercom_flutter/ios/Intercom.podspec'
#

package_swift = File.read(File.join(__dir__, 'intercom_flutter', 'Package.swift'))
intercom_version = package_swift.match(/exact:\s*"([^"]+)"/)[1]

Pod::Spec.new do |s|
  s.name                = 'Intercom'
  s.version             = intercom_version
  s.summary             = 'The Intercom iOS SDK, for integrating Intercom into your iOS application.'
  s.license             = { :type => 'Apache 2.0', :file => 'Intercom.xcframework/LICENSE' }
  s.authors             = { 'Intercom' => 'https://www.intercom.com' }
  s.homepage            = 'https://github.com/intercom/intercom-ios'
  s.description         = 'The Intercom iOS SDK, for integrating Intercom into your iOS application. The SDK supports iOS 15+.'
  s.frameworks          = ['Foundation', 'UIKit', 'Accelerate', 'Security', 'SystemConfiguration', 'MobileCoreServices', 'ImageIO', 'AudioToolbox', 'QuartzCore', 'CoreGraphics', 'Photos', 'WebKit']
  s.library             = 'icucore', 'xml2'
  s.requires_arc        = true
  s.source              = { :http => "https://github.com/intercom/intercom-ios/releases/download/#{intercom_version}/Intercom.xcframework.zip" }
  s.platform            = :ios, '15.0'
  s.preserve_paths      = 'Intercom.xcframework', 'dSYM'
  s.vendored_frameworks = 'Intercom.xcframework'
end
