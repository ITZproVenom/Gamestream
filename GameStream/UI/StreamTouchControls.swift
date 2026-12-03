import SwiftUI

/// The in-app gamepad. Only the controls claim touches; the exposed video
/// remains the Xbox player's own hit surface.
@MainActor
struct StreamTouchControls: View {
    let bridge: GamepadBridge

    var body: some View {
        VStack {
            Spacer(minLength: 0)
            HStack(alignment: .bottom, spacing: 4) {
                VStack(spacing: 3) {
                    HStack(spacing: 3) {
                        key("LT", "Left trigger", 6)
                        key("LB", "Left bumper", 4)
                    }
                    stick("Move", index: 0)
                    HStack(spacing: 1) {
                        key("◀", "D-pad left", 14, width: 29)
                        key("▲", "D-pad up", 12, width: 29)
                        key("▼", "D-pad down", 13, width: 29)
                        key("▶", "D-pad right", 15, width: 29)
                    }
                }
                Spacer(minLength: 0)
                VStack(spacing: 3) {
                    key("☰", "Start", 9, width: 34)
                    key("▣", "View", 8, width: 34)
                }
                Spacer(minLength: 0)
                HStack(alignment: .bottom, spacing: 4) {
                    VStack(spacing: 3) {
                        HStack(spacing: 3) {
                            key("RB", "Right bumper", 5)
                            key("RT", "Right trigger", 7)
                        }
                        stick("Aim", index: 2)
                        HStack(spacing: 3) {
                            key("L3", "Left stick click", 10)
                            key("R3", "Right stick click", 11)
                        }
                    }
                    VStack(spacing: 4) {
                        HStack(spacing: 4) {
                            key("X", "X", 2, width: 34)
                            key("Y", "Y", 3, width: 34)
                        }
                        HStack(spacing: 4) {
                            key("A", "A", 0, width: 34)
                            key("B", "B", 1, width: 34)
                        }
                    }
                }
            }
        }
        .accessibilityIdentifier("stream-touch-controls")
    }

    private func key(_ label: String, _ accessibility: String, _ index: Int,
                     width: CGFloat = 39) -> some View {
        StreamTouchKey(label: label, name: accessibility, width: width) {
            bridge.setTouchButton(index, pressed: $0)
        }
    }

    private func stick(_ name: String, index: Int) -> some View {
        StreamTouchStick(name: name) { x, y in
            bridge.setTouchStick(index, x: x, y: y)
        }
    }
}

private struct StreamTouchKey: View {
    let label: String
    let name: String
    let width: CGFloat
    let update: (Bool) -> Void
    @GestureState private var pressed = false

    var body: some View {
        Text(label)
            .font(.system(size: 12, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: width, height: 42)
            .background(.black.opacity(pressed ? 0.8 : 0.48), in: Capsule())
            .overlay { Capsule().strokeBorder(.white.opacity(pressed ? 0.8 : 0.35)) }
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0)
                .updating($pressed) { _, down, _ in down = true }
                .onChanged { _ in update(true) }
                .onEnded { _ in update(false) })
            .onChange(of: pressed) { _, down in
                if !down { update(false) }
            }
            .accessibilityLabel(name)
            .accessibilityAddTraits(.isButton)
            .accessibilityAction {
                update(true)
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(85))
                    update(false)
                }
            }
    }
}

private struct StreamTouchStick: View {
    let name: String
    let update: (Double, Double) -> Void
    @GestureState private var offset = CGSize.zero

    private let range: CGFloat = 28

    var body: some View {
        ZStack {
            Circle()
                .fill(.black.opacity(0.45))
                .overlay { Circle().strokeBorder(.white.opacity(0.38)) }
            Circle()
                .fill(.white.opacity(0.24))
                .frame(width: 38, height: 38)
                .offset(offset)
        }
        .frame(width: 92, height: 92)
        .contentShape(Circle())
        .gesture(
            DragGesture(minimumDistance: 0).updating($offset) { value, position, _ in
                let x = value.translation.width
                let y = value.translation.height
                let scale = range / max(range, (x * x + y * y).squareRoot())
                position = CGSize(width: x * scale, height: y * scale)
            }
        )
        .onChange(of: offset) { _, value in
            update(Double(value.width / range), Double(value.height / range))
        }
        .accessibilityLabel(name)
    }
}
