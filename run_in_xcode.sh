#!/bin/bash

# Скрипт для запуска проекта BudgetPlanner в Xcode

echo "🚀 Запуск проекта BudgetPlanner в Xcode"
echo "====================================="

# Проверяем наличие Xcode
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode не найден. Установите Xcode из App Store."
    exit 1
fi

echo "✅ Xcode найден: $(xcodebuild -version | head -1)"

# Проверяем наличие файлов проекта
if [ ! -f "BudgetPlannerApp.swift" ]; then
    echo "❌ Файлы проекта не найдены"
    exit 1
fi

echo "✅ Файлы проекта найдены"

# Создаем простой проект Xcode
echo "📦 Создаем проект Xcode..."

# Создаем папку проекта
mkdir -p BudgetPlanner.xcodeproj

# Создаем простой project.pbxproj
cat > BudgetPlanner.xcodeproj/project.pbxproj << 'EOF'
// !$*UTF8*$!
{
	archiveVersion = 1;
	classes = {
	};
	objectVersion = 56;
	objects = {

/* Begin PBXBuildFile section */
		A1234567890ABCDEF1234567 /* BudgetPlannerApp.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234566 /* BudgetPlannerApp.swift */; };
		A1234567890ABCDEF1234569 /* ContentView.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234568 /* ContentView.swift */; };
		A1234567890ABCDEF123456B /* DashboardView.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF123456A /* DashboardView.swift */; };
		A1234567890ABCDEF123456D /* DashboardViewModel.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF123456C /* DashboardViewModel.swift */; };
		A1234567890ABCDEF123456F /* AllocationService.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF123456E /* AllocationService.swift */; };
		A1234567890ABCDEF1234571 /* PersistenceController.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234570 /* PersistenceController.swift */; };
		A1234567890ABCDEF1234573 /* CategoryType.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234572 /* CategoryType.swift */; };
		A1234567890ABCDEF1234575 /* CategoryModel.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234574 /* CategoryModel.swift */; };
		A1234567890ABCDEF1234577 /* UserProfileModel.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234576 /* UserProfileModel.swift */; };
		A1234567890ABCDEF1234579 /* BudgetAllocationModel.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF1234578 /* BudgetAllocationModel.swift */; };
		A1234567890ABCDEF123457B /* BudgetPlanModel.swift in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF123457A /* BudgetPlanModel.swift */; };
		A1234567890ABCDEF123457D /* BudgetPlanner.xcdatamodeld in Sources */ = {isa = PBXBuildFile; fileRef = A1234567890ABCDEF123457C /* BudgetPlanner.xcdatamodeld */; };
/* End PBXBuildFile section */

/* Begin PBXFileReference section */
		A1234567890ABCDEF1234563 /* BudgetPlanner.app */ = {isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = BudgetPlanner.app; sourceTree = BUILT_PRODUCTS_DIR; };
		A1234567890ABCDEF1234566 /* BudgetPlannerApp.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = BudgetPlannerApp.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF1234568 /* ContentView.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = ContentView.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF123456A /* DashboardView.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DashboardView.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF123456C /* DashboardViewModel.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DashboardViewModel.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF123456E /* AllocationService.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = AllocationService.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF1234570 /* PersistenceController.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = PersistenceController.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF1234572 /* CategoryType.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = CategoryType.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF1234574 /* CategoryModel.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = CategoryModel.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF1234576 /* UserProfileModel.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = UserProfileModel.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF1234578 /* BudgetAllocationModel.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = BudgetAllocationModel.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF123457A /* BudgetPlanModel.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = BudgetPlanModel.swift; sourceTree = "<group>"; };
		A1234567890ABCDEF123457C /* BudgetPlanner.xcdatamodel */ = {isa = PBXFileReference; lastKnownFileType = wrapper.xcdatamodel; path = BudgetPlanner.xcdatamodel; sourceTree = "<group>"; };
		A1234567890ABCDEF123457E /* Info.plist */ = {isa = PBXFileReference; lastKnownFileType = text.plist.xml; path = Info.plist; sourceTree = "<group>"; };
/* End PBXFileReference section */

/* Begin PBXFrameworksBuildPhase section */
		A1234567890ABCDEF1234560 /* Frameworks */ = {
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXFrameworksBuildPhase section */

/* Begin PBXGroup section */
		A1234567890ABCDEF123455A = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF123455B /* Products */,
				A1234567890ABCDEF1234565 /* BudgetPlanner */,
			);
			sourceTree = "<group>";
		};
		A1234567890ABCDEF123455B /* Products */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF1234563 /* BudgetPlanner.app */,
			);
			name = Products;
			sourceTree = "<group>";
		};
		A1234567890ABCDEF1234565 /* BudgetPlanner */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF1234566 /* BudgetPlannerApp.swift */,
				A1234567890ABCDEF1234568 /* ContentView.swift */,
				A1234567890ABCDEF1234580 /* Models */,
				A1234567890ABCDEF1234581 /* ViewModels */,
				A1234567890ABCDEF1234582 /* Views */,
				A1234567890ABCDEF1234583 /* Services */,
				A1234567890ABCDEF1234584 /* Persistence */,
				A1234567890ABCDEF123457C /* BudgetPlanner.xcdatamodeld */,
				A1234567890ABCDEF123457E /* Info.plist */,
			);
			path = BudgetPlanner;
			sourceTree = "<group>";
		};
		A1234567890ABCDEF1234580 /* Models */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF1234572 /* CategoryType.swift */,
				A1234567890ABCDEF1234574 /* CategoryModel.swift */,
				A1234567890ABCDEF1234576 /* UserProfileModel.swift */,
				A1234567890ABCDEF1234578 /* BudgetAllocationModel.swift */,
				A1234567890ABCDEF123457A /* BudgetPlanModel.swift */,
			);
			path = Models;
			sourceTree = "<group>";
		};
		A1234567890ABCDEF1234581 /* ViewModels */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF123456C /* DashboardViewModel.swift */,
			);
			path = ViewModels;
			sourceTree = "<group>";
		};
		A1234567890ABCDEF1234582 /* Views */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF123456A /* DashboardView.swift */,
			);
			path = Views;
			sourceTree = "<group>";
		};
		A1234567890ABCDEF1234583 /* Services */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF123456E /* AllocationService.swift */,
			);
			path = Services;
			sourceTree = "<group>";
		};
		A1234567890ABCDEF1234584 /* Persistence */ = {
			isa = PBXGroup;
			children = (
				A1234567890ABCDEF1234570 /* PersistenceController.swift */,
			);
			path = Persistence;
			sourceTree = "<group>";
		};
/* End PBXGroup section */

/* Begin PBXNativeTarget section */
		A1234567890ABCDEF1234562 /* BudgetPlanner */ = {
			isa = PBXNativeTarget;
			buildConfigurationList = A1234567890ABCDEF1234587 /* Build configuration list for PBXNativeTarget "BudgetPlanner" */;
			buildPhases = (
				A1234567890ABCDEF123455F /* Sources */,
				A1234567890ABCDEF1234560 /* Frameworks */,
				A1234567890ABCDEF1234561 /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
			);
			name = BudgetPlanner;
			productName = BudgetPlanner;
			productReference = A1234567890ABCDEF1234563 /* BudgetPlanner.app */;
			productType = "com.apple.product-type.application";
		};
/* End PBXNativeTarget section */

/* Begin PBXProject section */
		A1234567890ABCDEF123455C /* Project object */ = {
			isa = PBXProject;
			attributes = {
				BuildIndependentTargetsInParallel = 1;
				LastSwiftUpdateCheck = 1500;
				LastUpgradeCheck = 1500;
				TargetAttributes = {
					A1234567890ABCDEF1234562 = {
						CreatedOnToolsVersion = 15.0;
					};
				};
			};
			buildConfigurationList = A1234567890ABCDEF123455F /* Build configuration list for PBXProject "BudgetPlanner" */;
			compatibilityVersion = "Xcode 14.0";
			developmentRegion = ru;
			hasScannedForEncodings = 0;
			knownRegions = (
				en,
				ru,
			);
			mainGroup = A1234567890ABCDEF123455A;
			productRefGroup = A1234567890ABCDEF123455B /* Products */;
			projectDirPath = "";
			projectRoot = "";
			targets = (
				A1234567890ABCDEF1234562 /* BudgetPlanner */,
			);
		};
/* End PBXProject section */

/* Begin PBXResourcesBuildPhase section */
		A1234567890ABCDEF1234561 /* Resources */ = {
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXResourcesBuildPhase section */

/* Begin PBXSourcesBuildPhase section */
		A1234567890ABCDEF123455F /* Sources */ = {
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				A1234567890ABCDEF1234569 /* ContentView.swift in Sources */,
				A1234567890ABCDEF123456B /* DashboardView.swift in Sources */,
				A1234567890ABCDEF123456D /* DashboardViewModel.swift in Sources */,
				A1234567890ABCDEF123456F /* AllocationService.swift in Sources */,
				A1234567890ABCDEF1234571 /* PersistenceController.swift in Sources */,
				A1234567890ABCDEF1234573 /* CategoryType.swift in Sources */,
				A1234567890ABCDEF1234575 /* CategoryModel.swift in Sources */,
				A1234567890ABCDEF1234577 /* UserProfileModel.swift in Sources */,
				A1234567890ABCDEF1234579 /* BudgetAllocationModel.swift in Sources */,
				A1234567890ABCDEF123457B /* BudgetPlanModel.swift in Sources */,
				A1234567890ABCDEF123457D /* BudgetPlanner.xcdatamodeld in Sources */,
				A1234567890ABCDEF1234567 /* BudgetPlannerApp.swift in Sources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXSourcesBuildPhase section */

/* Begin XCBuildConfiguration section */
		A1234567890ABCDEF1234585 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++20";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				CLANG_ENABLE_OBJC_WEAK = YES;
				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
				CLANG_WARN_BOOL_CONVERSION = YES;
				CLANG_WARN_COMMA = YES;
				CLANG_WARN_CONSTANT_CONVERSION = YES;
				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
				CLANG_WARN_EMPTY_BODY = YES;
				CLANG_WARN_ENUM_CONVERSION = YES;
				CLANG_WARN_INFINITE_RECURSION = YES;
				CLANG_WARN_INT_CONVERSION = YES;
				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
				CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES;
				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
				CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES;
				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
				CLANG_WARN_STRICT_PROTOTYPES = YES;
				CLANG_WARN_SUSPICIOUS_MOVE = YES;
				CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE;
				CLANG_WARN_UNREACHABLE_CODE = YES;
				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = dwarf;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				ENABLE_TESTABILITY = YES;
				ENABLE_USER_SCRIPT_SANDBOXING = YES;
				GCC_C_LANGUAGE_STANDARD = gnu17;
				GCC_DYNAMIC_NO_PIC = NO;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_OPTIMIZATION_LEVEL = 0;
				GCC_PREPROCESSOR_DEFINITIONS = (
					"DEBUG=1",
					"$(inherited)",
				);
				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
				GCC_WARN_UNDECLARED_SELECTOR = YES;
				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
				GCC_WARN_UNUSED_FUNCTION = YES;
				GCC_WARN_UNUSED_VARIABLE = YES;
				IPHONEOS_DEPLOYMENT_TARGET = 16.0;
				LOCALIZATION_PREFERS_STRING_CATALOGS = YES;
				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
				MTL_FAST_MATH = YES;
				ONLY_ACTIVE_ARCH = YES;
				SDKROOT = iphoneos;
				SWIFT_ACTIVE_COMPILATION_CONDITIONS = "DEBUG $(inherited)";
				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
			};
			name = Debug;
		};
		A1234567890ABCDEF1234586 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++20";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				CLANG_ENABLE_OBJC_WEAK = YES;
				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
				CLANG_WARN_BOOL_CONVERSION = YES;
				CLANG_WARN_COMMA = YES;
				CLANG_WARN_CONSTANT_CONVERSION = YES;
				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
				CLANG_WARN_EMPTY_BODY = YES;
				CLANG_WARN_ENUM_CONVERSION = YES;
				CLANG_WARN_INFINITE_RECURSION = YES;
				CLANG_WARN_INT_CONVERSION = YES;
				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
				CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES;
				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
				CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES;
				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
				CLANG_WARN_STRICT_PROTOTYPES = YES;
				CLANG_WARN_SUSPICIOUS_MOVE = YES;
				CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE;
				CLANG_WARN_UNREACHABLE_CODE = YES;
				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
				ENABLE_NS_ASSERTIONS = NO;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				ENABLE_USER_SCRIPT_SANDBOXING = YES;
				GCC_C_LANGUAGE_STANDARD = gnu17;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
				GCC_WARN_UNDECLARED_SELECTOR = YES;
				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
				GCC_WARN_UNUSED_FUNCTION = YES;
				GCC_WARN_UNUSED_VARIABLE = YES;
				IPHONEOS_DEPLOYMENT_TARGET = 16.0;
				LOCALIZATION_PREFERS_STRING_CATALOGS = YES;
				MTL_ENABLE_DEBUG_INFO = NO;
				MTL_FAST_MATH = YES;
				SDKROOT = iphoneos;
				SWIFT_COMPILATION_MODE = wholemodule;
				VALIDATE_PRODUCT = YES;
			};
			name = Release;
		};
		A1234567890ABCDEF1234588 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				DEVELOPMENT_ASSET_PATHS = "\"BudgetPlanner/Preview Content\"";
				ENABLE_PREVIEWS = YES;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_FILE = Info.plist;
				INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
				INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES;
				INFOPLIST_KEY_UILaunchScreen_Generation = YES;
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.budgetplanner.app;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
			};
			name = Debug;
		};
		A1234567890ABCDEF1234589 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				DEVELOPMENT_ASSET_PATHS = "\"BudgetPlanner/Preview Content\"";
				ENABLE_PREVIEWS = YES;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_FILE = Info.plist;
				INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
				INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES;
				INFOPLIST_KEY_UILaunchScreen_Generation = YES;
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.budgetplanner.app;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
			};
			name = Release;
		};
/* End XCBuildConfiguration section */

/* Begin XCConfigurationList section */
		A1234567890ABCDEF123455F /* Build configuration list for PBXProject "BudgetPlanner" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				A1234567890ABCDEF1234585 /* Debug */,
				A1234567890ABCDEF1234586 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
		A1234567890ABCDEF1234587 /* Build configuration list for PBXNativeTarget "BudgetPlanner" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				A1234567890ABCDEF1234588 /* Debug */,
				A1234567890ABCDEF1234589 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
/* End XCConfigurationList section */
	};
	rootObject = A1234567890ABCDEF123455C /* Project object */;
}
EOF

# Создаем workspace
mkdir -p BudgetPlanner.xcodeproj/project.xcworkspace
cat > BudgetPlanner.xcodeproj/project.xcworkspace/contents.xcworkspacedata << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<Workspace
   version = "1.0">
   <FileRef
      location = "self:BudgetPlanner.xcodeproj">
   </FileRef>
</Workspace>
EOF

echo "✅ Проект Xcode создан"

# Открываем проект в Xcode
echo "🚀 Открываем проект в Xcode..."
open BudgetPlanner.xcodeproj

echo ""
echo "🎉 Проект открыт в Xcode!"
echo ""
echo "📋 Следующие шаги в Xcode:"
echo "1. Выберите симулятор iPhone в верхней панели"
echo "2. Нажмите кнопку ▶️ (Run) или Cmd+R"
echo "3. Дождитесь сборки и запуска приложения"
echo ""
echo "💡 Если возникнут ошибки:"
echo "• Очистите проект: Product > Clean Build Folder (Cmd+Shift+K)"
echo "• Перезапустите Xcode"
echo "• Проверьте, что все файлы добавлены в проект"
