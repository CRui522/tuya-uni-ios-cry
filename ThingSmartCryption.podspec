Pod::Spec.new do |s|
  s.name             = 'ThingSmartCryption'
  s.version          = '5.0.0'
  s.summary          = 'This is an encrypted SDK designed to ensure basic security.'
  s.description      = 'This is an encrypted SDK designed to ensure basic security.'
  s.homepage         = 'https://github.com/tuya'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'ios' => 'developer@tuya.com' }
  s.source           = { :git => '', :tag => s.version.to_s }

  s.ios.deployment_target = '9.0'
  s.watchos.deployment_target = '2.0'

  # 使用 ios-arm64 下的头文件作为源文件参考（通常 vendored_frameworks 不需要手动指定 source_files，除非为了暴露头文件）
  s.ios.source_files = 'ThingSmartCryption.xcframework/ios-arm64/ThingSmartCryption.framework/Headers/**/*'
  
  # 资源路径调整为本地实际路径（使用 ios-arm64 下的资源作为通用资源）
  s.resources = [
    'ThingSmartCryption.xcframework/ios-arm64/ThingSmartCryption.framework/CustomResources/Bundles/ThingSmartCryption.bundle',
    'ThingSmartCryption.xcframework/ios-arm64/ThingSmartCryption.framework/CustomResources/Assets/t_cdc.tcfg'
  ]

  # WatchOS 也可以指定对应的资源，如果需要的话
  s.watchos.source_files = 'ThingSmartCryption.xcframework/watchos-arm64_arm64_32_armv7k/ThingSmartCryption.framework/Headers/**/*'

  s.vendored_frameworks = 'ThingSmartCryption.xcframework'

  s.user_target_xcconfig = { 
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES',
  }
  s.pod_target_xcconfig = { 
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES',
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64',
  }
end
