//
//  SwiftUISizeCalculator.swift
//
//  Created by usagimaru on 2026/01/19.
//

import SwiftUI

/// 最大幅（横）をPreferenceに送信
struct MaxWidthPreferenceAnchor: View {
	
	struct Key: PreferenceKey {
		
		static var defaultValue: CGFloat = 0
		static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
			value = max(value, nextValue())
		}
		
	}
	
	var body: some View {
		GeometryReader { proxy in
			Color.clear.anchorPreference(key: Key.self, value: .bounds) { anchor in
				proxy[anchor].size.width
			}
		}
	}
	
}

#Preview("Demo: MaxWidthPreferenceAnchor") {
	@Previewable @State var maxTextWidth: CGFloat = 0
	@Previewable @State var sliderValue: Double = 300
	
	ZStack {
		VStack {
			VStack {
				Text(verbatim: "Maximum text width: \(maxTextWidth)")
					.font(.system(.caption))
					.foregroundStyle(.secondary)
				Spacer()
					.frame(height: 20)
				HStack(alignment: .top) {
					Text(verbatim: "I have a pen. I have an apple.\n Ah! Apple pen!")
						.background(MaxWidthPreferenceAnchor()) // 1: Add the anchor view to a background (or overlay).
						.background(.red.opacity(0.5))
					Text(verbatim: "I have a pen. I have a pineapple.\n Ah! Pineapple pen!")
						.background(MaxWidthPreferenceAnchor()) // 1
						.background(.red.opacity(0.5))
					Text(verbatim: "Pineapple pen,\napple pen… ah!\nPen-pineapple-apple-pen!")
						.background(MaxWidthPreferenceAnchor()) // 1
						.background(.red.opacity(0.5))
				}
			}
			.frame(maxWidth: sliderValue, maxHeight: .infinity)
			
			Slider(value: $sliderValue, in: 100...600) { flag in
				
			}
		}
	}
	.padding()
	// 2: Receive preference change message as a CGFloat.
	.onPreferenceChange(MaxWidthPreferenceAnchor.Key.self) { value in
		maxTextWidth = value
	}
}

/// 最大幅（縦）をPreferenceに送信
struct MaxHeightPreferenceAnchor: View {
	
	struct Key: PreferenceKey {
		
		static var defaultValue: CGFloat = 0
		static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
			value = max(value, nextValue())
		}
		
	}
	
	var body: some View {
		GeometryReader { proxy in
			Color.clear.anchorPreference(key: Key.self, value: .bounds) { anchor in
				proxy[anchor].size.height
			}
		}
	}
	
}

#Preview("Demo: MaxHeightPreferenceAnchor") {
	@Previewable @State var maxTextHeight: CGFloat = 0
	@Previewable @State var sliderValue: Double = 300
	
	ZStack {
		VStack {
			VStack {
				Text(verbatim: "Maximum text height: \(maxTextHeight)")
					.font(.system(.caption))
					.foregroundStyle(.secondary)
				Spacer()
					.frame(height: 20)
				HStack(alignment: .top) {
					Text(verbatim: "I have a pen. I have an apple.\n Ah! Apple pen!")
						.background(MaxHeightPreferenceAnchor()) // 1: Add the anchor view to a background (or overlay).
						.background(.red.opacity(0.5))
					Text(verbatim: "I have a pen. I have a pineapple.\n Ah! Pineapple pen!")
						.background(MaxHeightPreferenceAnchor()) // 1
						.background(.red.opacity(0.5))
					Text(verbatim: "Pineapple pen,\napple pen… ah!\nPen-pineapple-apple-pen!")
						.background(MaxHeightPreferenceAnchor()) // 1
						.background(.red.opacity(0.5))
				}
			}
			.frame(maxWidth: sliderValue, maxHeight: .infinity)
			
			Slider(value: $sliderValue, in: 100...600) { flag in
				
			}
		}
	}
	.padding()
	// 2: Receive preference change message as a CGFloat.
	.onPreferenceChange(MaxHeightPreferenceAnchor.Key.self) { value in
		maxTextHeight = value
	}
}

/// サイズをPreferenceに送信
struct SizePreferenceAnchor: View {
	
	struct Key: PreferenceKey {
		
		static var defaultValue: CGSize = .zero
		static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
			value = nextValue()
		}
		
	}
	
	var body: some View {
		GeometryReader { proxy in
			Color.clear.preference(key: Key.self, value: proxy.size)
		}
	}
}

#Preview("Demo: SizePreferenceAnchor") {
	@Previewable @State var textSize: CGSize = .zero
	
	ZStack {
		VStack {
			Text(verbatim: "Pineapple pen,\napple pen… ah!\nPen-pineapple-apple-pen!")
				.background(SizePreferenceAnchor()) // 1: Add the anchor view to a background (or overlay).
			Text(verbatim: "\(textSize)")
				.font(.system(.caption))
				.foregroundStyle(.secondary)
		}
	}
	.padding()
	// 2: Receive preference change message as a CGSize
	.onPreferenceChange(SizePreferenceAnchor.Key.self) { value in
		textSize = value
	}
}
