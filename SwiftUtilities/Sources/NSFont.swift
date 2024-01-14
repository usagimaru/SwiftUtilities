//
//  NSFont.swift
//
//  Created by usagimaru on 2023/04/22.
//

import Cocoa

extension NSFont {
	
	static func systemFontWithCapitalForms(ofSize size: CGFloat, weight: NSFont.Weight) -> NSFont {
		let systemFont = NSFont.systemFont(ofSize: size, weight: weight)
		
		let descriptor_capitalForms = systemFont.fontDescriptor.addingTypographicFeatures([
			.caseSensitiveLayout(true)
		])
		
		return NSFont(descriptor: descriptor_capitalForms, size: size) ?? systemFont
	}
	
	var traits: [NSFontDescriptor.TraitKey : Any] {
		fontDescriptor.object(forKey: .traits) as? [NSFontDescriptor.TraitKey : Any] ?? [:]
	}
	
	var weight: NSFont.Weight {
		if let weightValue = traits[.weight] as? CGFloat {
			return NSFont.Weight(weightValue)
		}
		return .regular
	}
	
	var supportedLanguages: [String] {
		CTFontCopySupportedLanguages(self) as? [String] ?? []
	}
	
	func addingTypographicFeatures(_ features: [NSFontDescriptor.TypographicFeature]) -> NSFont? {
		let size = pointSize
		let newDescriptor = fontDescriptor.addingTypographicFeatures(features)
		return NSFont(descriptor: newDescriptor, size: size)
	}
	
	func addingOpenTypeFeatures(_ features: NSFontDescriptor.OpenTypeFeatures) -> NSFont? {
		let size = pointSize
		let newDescriptor = fontDescriptor.addingOpenTypeFeatures(features.features)
		return NSFont(descriptor: newDescriptor, size: size)
	}
	
}

extension NSFontDescriptor {
	
	typealias LocalizedAttributeArray = [[CFString : AnyObject]]
	
	struct TypographicFeature {
		let type: Int
		let selector: Int
		
		func featureSetting() -> [NSFontDescriptor.FeatureKey : Int] {
			[
				NSFontDescriptor.FeatureKey.typeIdentifier : type,
				NSFontDescriptor.FeatureKey.selectorIdentifier : selector
			]
		}
		
		
		// More layout info: SFNTLayoutTypes.h
		
		static func caseSensitiveLayout(_ isOn: Bool) -> Self {
			let selector = isOn ? kCaseSensitiveLayoutOnSelector : kCaseSensitiveLayoutOffSelector
			return .init(type: kCaseSensitiveLayoutType, selector: selector)
		}
		
		static func monoDigitLayout() -> Self {
			return .init(type: kNumberSpacingType, selector: kMonospacedNumbersSelector)
		}
		
		static func proportionalDigitLayout() -> Self {
			return .init(type: kNumberSpacingType, selector: kProportionalNumbersSelector)
		}
		
		static func monoTextLayout() -> Self {
			return .init(type: kTextSpacingType, selector: kMonospacedTextSelector)
		}
		
		static func proportionalTextLayout() -> Self {
			return .init(type: kTextSpacingType, selector: kProportionalTextSelector)
		}
		
		static func halfWidthTextLayout() -> Self {
			return .init(type: kTextSpacingType, selector: kHalfWidthTextSelector)
		}
		
		static func slashedZeroLayout(_ isOn: Bool) -> Self {
			let selector = isOn ? kSlashedZeroOnSelector : kSlashedZeroOffSelector
			return .init(type: kTypographicExtrasType, selector: selector)
		}
		
		static func contextualAlternates(_ isOn: Bool) -> Self {
			let selector = isOn ? kContextualAlternatesOnSelector : kContextualAlternatesOffSelector
			return .init(type: kContextualAlternatesType, selector: selector)
		}
		
		static func SFPro_verticallyCenteredColon(_ isOn: Bool) -> Self {
			// SFProの"Vertically centered colon"の有効化は Type: 35, Selector: 6 なので、それと値が一致するのは以下と思われる
			let selector = isOn ? kStylisticAltThreeOnSelector : kStylisticAltThreeOffSelector
			return .init(type: kStylisticAlternativesType, selector: selector)
		}
	}
	
	struct OpenTypeFeatures {
		private(set) var features = [[String : Any]]()
		
		func isContained(_ tag: String) -> Bool {
			for feature in features {
				if feature[tag] != nil {
					return true
				}
			}
			return false
		}
		
		mutating func removeFeature(tag: String) {
			features.removeAll { feature in
				feature[tag] != nil
			}
		}
		
		mutating func addFeature(tag: String, value: Int) {
			removeFeature(tag: tag)
			
			var d = [String : Any]()
			d[kCTFontOpenTypeFeatureTag as String] = tag
			d[kCTFontOpenTypeFeatureValue as String] = value
			features.append(d)
		}
		
		mutating func SFPro_straightSided_6_9(_ isOn: Bool) {
			addFeature(tag: "cv01", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_open_4(_ isOn: Bool) {
			addFeature(tag: "cv02", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_seriffedCapital_J(_ isOn: Bool) {
			addFeature(tag: "cv03", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_verticallyCenteredColon(_ isOn: Bool) {
			addFeature(tag: "cv04", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_seriffedCapital_I(_ isOn: Bool) {
			addFeature(tag: "cv05", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_tailedLowercase_l(_ isOn: Bool) {
			addFeature(tag: "cv06", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_oneStorey_a(_ isOn: Bool) {
			addFeature(tag: "cv07", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_slashed_0(_ isOn: Bool) {
			addFeature(tag: "cv08", value: isOn ? 1 : 0)
		}
		
		mutating func SFPro_smallDollarSign(_ isOn: Bool) {
			addFeature(tag: "cv09", value: isOn ? 1 : 0)
		}
	}
	
	
	// MARK: -
	
	func addingTypographicFeatures(_ features: [TypographicFeature]) -> NSFontDescriptor {
		let featureSettings = features.map {
			$0.featureSetting()
		}
		let newDescriptor = self.addingAttributes(
			[
				NSFontDescriptor.AttributeName.featureSettings : featureSettings
			]
		)
		
		return newDescriptor
	}
	
	func addingOpenTypeFeatures(_ features: [[String : Any]]) -> NSFontDescriptor {
		var featureSettings = [String : [[String : Any]]]()
		featureSettings[kCTFontFeatureSettingsAttribute as String] = features
		return CTFontDescriptorCreateCopyWithAttributes(self, featureSettings as CFDictionary)
	}
	
	
	// MARK: -
	
	func localizedAttributes(_ lang: String? = nil) -> LocalizedAttributeArray {
		// Unmanaged<T>の扱いについて
		// Core Foundation の値は Swift だと Unmanaged で扱われる
		// http://seeku.hateblo.jp/entry/2014/06/20/205708
		// https://qiita.com/omochimetaru/items/2aa00c7cb0eef4e57999
		
		var languagePtr: UnsafeMutablePointer<Unmanaged<CFString>?>? = nil
		if let lang {
			let language: Unmanaged<CFString>? = Unmanaged<CFString>.passRetained(lang as CFString)
			languagePtr = unsafeBitCast(language, to: UnsafeMutablePointer<Unmanaged<CFString>?>.self)
		}
		
		let localizedAttribute = CTFontDescriptorCopyLocalizedAttribute(self, kCTFontFeaturesAttribute, languagePtr)
		return localizedAttribute as? LocalizedAttributeArray ?? LocalizedAttributeArray()
	}
	
	func printLocalizedAttributes() {
		let attributeArray = localizedAttributes()
		for attributes in attributeArray {
			if let featureTypeIdentifier = attributes[kCTFontFeatureTypeIdentifierKey] as? Int {
				print("Feature Type ID: \(featureTypeIdentifier)")
			}
			if let featureTypeNameID = attributes["CTFeatureTypeNameID" as CFString] as? Int {
				print("Feature Type Name ID: \(featureTypeNameID)")
			}
			if let featureTypeName = attributes[kCTFontFeatureTypeNameKey] as? String {
				print("Feature Type Name: \(featureTypeName)")
			}
			
			if let openTypeFeatureTag = attributes[kCTFontOpenTypeFeatureTag] as? String {
				print("OpenType Feature Tag: \(openTypeFeatureTag)")
			}
			
			if let featureTypeExclusive = attributes[kCTFontFeatureTypeExclusiveKey] as? Bool, featureTypeExclusive == true {
				print("Is exclusive: YES")
			}
			else {
				print("Is exclusive: NO")
			}
			
			if let sampleText = attributes[kCTFontFeatureSampleTextKey] as? String {
				print("Sample: \(sampleText)")
			}
			
			if let featureTypeSelectors = attributes[kCTFontFeatureTypeSelectorsKey] as? LocalizedAttributeArray {
				print("Feature selectors:")
				
				for selector in featureTypeSelectors {
					if let selectorID = selector[kCTFontFeatureSelectorIdentifierKey] as? Int {
						print("  Selector ID: \(selectorID)")
					}
					if let selectorNameID = selector["CTFeatureSelectorNameID" as CFString] as? Int {
						print("  Selector Name ID: \(selectorNameID)")
					}
					if let selectorName = selector[kCTFontFeatureSelectorNameKey] as? String {
						print("  Selector Name: \(selectorName)")
					}
					if let openTypeFeatureTag = selector[kCTFontOpenTypeFeatureTag] as? String {
						print("  OpenType Feature Tag: \(openTypeFeatureTag)")
					}
					if let openTypeFeatureValue = selector[kCTFontOpenTypeFeatureValue] as? Int {
						print("  OpenType Feature Value: \(openTypeFeatureValue)")
					}
					if let isDefaultSelector = selector[kCTFontFeatureSelectorDefaultKey] as? Bool, isDefaultSelector == true {
						print("  Is default: YES")
					}
					else {
						print("  Is default: NO")
					}
					
					print("\n")
				}
			}
			
			if let tooltip = attributes[kCTFontFeatureTooltipTextKey] as? String {
				print("Tooltip: \(tooltip)")
			}
			
			print("---------------------------")
			
			// kCTFontFeatureSelectorSettingKey の用途が不明
			// https://developer.apple.com/documentation/coretext/kctfontfeatureselectorsettingkey
		}
	}
	
}
