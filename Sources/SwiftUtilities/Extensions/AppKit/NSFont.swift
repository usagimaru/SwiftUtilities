//
//  NSFont.swift
//
//  Created by usagimaru on 2023/04/22.
//

import Cocoa

public extension NSFont {
	
	static var system: SystemFontProxy { SystemFontProxy() }

	static func system(controlSize: NSControl.ControlSize = .regular) -> SystemFontProxy {
		var system = SystemFontProxy()
		system.defaultControlSize = controlSize
		return system
	}

	func monospaced() -> NSFont {
		NSFont(descriptor: fontDescriptor.monospaced(), size: self.pointSize) ?? self
	}

	func monospacedDigit() -> NSFont {
		NSFont(descriptor: fontDescriptor.monospacedDigit(), size: self.pointSize) ?? self
	}

	func rounded() -> NSFont? {
		if let desc = self.fontDescriptor.withDesign(.rounded) {
			return NSFont(descriptor: desc, size: self.pointSize)
		}
		return nil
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
	
	func addingOpenTypeFeatureSet(_ builder: NSFontDescriptor.OpenTypeFeatureBuilder) -> NSFont? {
		let size = pointSize
		let newDescriptor = fontDescriptor.addingOpenTypeFeatureSet(builder.features)
		return NSFont(descriptor: newDescriptor, size: size)
	}
	
}

// MARK: - System Font Proxy

public struct SystemFontProxy {
	
	public var defaultControlSize: NSControl.ControlSize = .regular
	
	private func resolveSize(_ size: CGFloat?) -> CGFloat {
		size ?? systemFontSize(for: defaultControlSize)
	}
	
	public func systemFontSize(for controlSize: NSControl.ControlSize = .regular) -> CGFloat {
		NSFont.systemFontSize(for: controlSize)
	}
	
	public func standard(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont {
		NSFont.systemFont(ofSize: resolveSize(size), weight: weight)
	}
	
	public func monospaced(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont {
		NSFont.monospacedSystemFont(ofSize: resolveSize(size), weight: weight)
	}
	
	public func monospacedDigit(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont {
		NSFont.monospacedDigitSystemFont(ofSize: resolveSize(size), weight: weight)
	}
	
	public func monospacedSlashedZero(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont? {
		let base = standard(size: size, weight: weight)
		var f = NSFontDescriptor.OpenTypeFeatureBuilder()
		f.setSFProFeature(.slashed_0)
		let desc = base.fontDescriptor.monospaced().addingOpenTypeFeatureSet(f.features)
		return NSFont(descriptor: desc, size: base.pointSize)
	}
	
	public func monospacedDigitSlashedZero(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont? {
		let base = standard(size: size, weight: weight)
		var f = NSFontDescriptor.OpenTypeFeatureBuilder()
		f.setSFProFeature(.slashed_0)
		let desc = base.fontDescriptor.monospacedDigit().addingOpenTypeFeatureSet(f.features)
		return NSFont(descriptor: desc, size: base.pointSize)
	}
	
	public func rounded(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont? {
		let base = standard(size: size, weight: weight)
		guard let desc = base.fontDescriptor.withDesign(.rounded) else { return nil }
		return NSFont(descriptor: desc, size: base.pointSize)
	}
	
	public func capitalForms(size: CGFloat? = nil, weight: NSFont.Weight = .regular) -> NSFont {
		let base = standard(size: size, weight: weight)
		let desc = base.fontDescriptor.addingTypographicFeatures([
			.caseSensitiveLayout(true)
		])
		return NSFont(descriptor: desc, size: base.pointSize) ?? base
	}
	
	public func style(_ style: NSFont.TextStyle,
			   weight: NSFont.Weight = .regular,
			   symbolicTraits: NSFontDescriptor.SymbolicTraits? = nil) -> NSFont?
	{
		var fontDescriptor = NSFontDescriptor.preferredFontDescriptor(forTextStyle: style)
		fontDescriptor = fontDescriptor.addingAttributes([.traits: [NSFontDescriptor.TraitKey.weight: weight]])
		if let symbolicTraits {
			fontDescriptor = fontDescriptor.withSymbolicTraits(symbolicTraits)
		}
		return NSFont(descriptor: fontDescriptor, textTransform: nil)
	}
}

public extension NSFontDescriptor {
	
	func monospacedDigit() -> NSFontDescriptor {
		let settings = [
			NSFontDescriptor.FeatureKey.typeIdentifier : kNumberSpacingType,
			NSFontDescriptor.FeatureKey.selectorIdentifier : kMonospacedNumbersSelector
		]
		let attributes = [NSFontDescriptor.AttributeName.featureSettings : settings]
		return addingAttributes(attributes)
	}
	
	func monospaced() -> NSFontDescriptor {
		let settings = [
			NSFontDescriptor.FeatureKey.typeIdentifier : kTextSpacingType,
			NSFontDescriptor.FeatureKey.selectorIdentifier : kMonospacedTextSelector
		]
		let attributes = [NSFontDescriptor.AttributeName.featureSettings : settings]
		return addingAttributes(attributes)
	}
	
}

public extension NSFontDescriptor {
	
	typealias LocalizedAttributeArray = [[CFString : AnyObject]]
	
	struct TypographicFeature {
		public let type: Int
		public let selector: Int
		
		public func featureSetting() -> [NSFontDescriptor.FeatureKey : Int] {
			[
				NSFontDescriptor.FeatureKey.typeIdentifier : type,
				NSFontDescriptor.FeatureKey.selectorIdentifier : selector
			]
		}
		
		
		// More layout info: SFNTLayoutTypes.h
		
		public static func caseSensitiveLayout(_ isOn: Bool) -> Self {
			let selector = isOn ? kCaseSensitiveLayoutOnSelector : kCaseSensitiveLayoutOffSelector
			return .init(type: kCaseSensitiveLayoutType, selector: selector)
		}
		
		public static func monoDigitLayout() -> Self {
			return .init(type: kNumberSpacingType, selector: kMonospacedNumbersSelector)
		}
		
		public static func proportionalDigitLayout() -> Self {
			return .init(type: kNumberSpacingType, selector: kProportionalNumbersSelector)
		}
		
		public static func monoTextLayout() -> Self {
			return .init(type: kTextSpacingType, selector: kMonospacedTextSelector)
		}
		
		public static func proportionalTextLayout() -> Self {
			return .init(type: kTextSpacingType, selector: kProportionalTextSelector)
		}
		
		public static func halfWidthTextLayout() -> Self {
			return .init(type: kTextSpacingType, selector: kHalfWidthTextSelector)
		}
		
		public static func slashedZeroLayout(_ isOn: Bool) -> Self {
			let selector = isOn ? kSlashedZeroOnSelector : kSlashedZeroOffSelector
			return .init(type: kTypographicExtrasType, selector: selector)
		}
		
		public static func contextualAlternates(_ isOn: Bool) -> Self {
			let selector = isOn ? kContextualAlternatesOnSelector : kContextualAlternatesOffSelector
			return .init(type: kContextualAlternatesType, selector: selector)
		}
		
		public static func SFPro_verticallyCenteredColon(_ isOn: Bool) -> Self {
			// SF Pro enables "Vertically centered colon" with Type: 35, Selector: 6, so the matching constants are probably the following
			let selector = isOn ? kStylisticAltThreeOnSelector : kStylisticAltThreeOffSelector
			return .init(type: kStylisticAlternativesType, selector: selector)
		}
	}
	
	struct OpenTypeFeatureBuilder {
		public enum SFProFeature: String, CaseIterable {
			case straightSided_6_9 = "cv01"
			case open_4 = "cv02"
			case seriffedCapital_J = "cv03"
			case seriffedCapital_I = "cv05"
			case verticallyCenteredColon = "cv04"
			case tailedLowercase_l = "cv06"
			case oneStorey_a = "cv07"
			case slashed_0 = "cv08"
			case smallDollarSign = "cv09"
		}
		
		public private(set) var features = [[String : Any]]()
		
		public init() {
		}
		
		public init(featureSet: Set<SFProFeature>) {
			featureSet.forEach { feature in
				addFeature(tag: feature)
			}
		}
		
		public func isContained(_ tag: String) -> Bool {
			features.contains { $0[kCTFontOpenTypeFeatureTag as String] as? String == tag }
		}

		public func isContained(_ feature: SFProFeature) -> Bool {
			isContained(feature.rawValue)
		}

		public mutating func removeFeature(tag: String) {
			features.removeAll { $0[kCTFontOpenTypeFeatureTag as String] as? String == tag }
		}
		
		public mutating func addFeature(tag: String, value: Int) {
			removeFeature(tag: tag)
			
			var d = [String : Any]()
			d[kCTFontOpenTypeFeatureTag as String] = tag
			d[kCTFontOpenTypeFeatureValue as String] = value
			features.append(d)
		}
		
		public mutating func addFeature(tag: SFProFeature, value: Int = 1) {
			removeFeature(tag: tag.rawValue)
			
			var d = [String : Any]()
			d[kCTFontOpenTypeFeatureTag as String] = tag.rawValue
			d[kCTFontOpenTypeFeatureValue as String] = value
			features.append(d)
		}
		
		public mutating func addSFProFeatures(_ features: Set<SFProFeature>) {
			for feature in features {
				addFeature(tag: feature)
			}
		}

		public mutating func setSFProFeature(_ feature: SFProFeature, isOn: Bool = true) {
			addFeature(tag: feature, value: isOn ? 1 : 0)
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
	
	func addingOpenTypeFeatureSet(_ features: [[String : Any]]) -> NSFontDescriptor {
		var featureSettings = [String : [[String : Any]]]()
		featureSettings[kCTFontFeatureSettingsAttribute as String] = features
		return CTFontDescriptorCreateCopyWithAttributes(self, featureSettings as CFDictionary)
	}
	
	
	// MARK: -
	
	/// Returns the localized font attribute.
	/// language receives the language used for localization (out parameter).
	func localizedAttributes(language: inout String?) -> LocalizedAttributeArray {
		var languageRef: Unmanaged<CFString>?
		let result = CTFontDescriptorCopyLocalizedAttribute(self, kCTFontFeaturesAttribute, &languageRef)
		language = languageRef?.takeRetainedValue() as String?
		return result as? LocalizedAttributeArray ?? LocalizedAttributeArray()
	}

	func localizedAttributes() -> LocalizedAttributeArray {
		var language: String?
		return localizedAttributes(language: &language)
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
			
			// The purpose of kCTFontFeatureSelectorSettingKey is unknown
			// https://developer.apple.com/documentation/coretext/kctfontfeatureselectorsettingkey
		}
	}
	
}
