public import Numeric

public enum Attenuation {}

extension Attenuation: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1) }
}

extension Attenuation {
    public typealias Value<Scalar> = Tagged<Attenuation, Scalar>
}

extension Attenuation {
    @inlinable
    @inline(__always)
    public static func absorbed<Scalar: BinaryFloatingPoint & Numeric.Transcendental>(density: Scalar, over distance: Scalar) -> Scalar {
        guard density > 0, distance > 0 else { return 0 }
        let share = -Scalar.expm1(-density * distance)
        return share.isNaN ? 0 : share
    }
}
