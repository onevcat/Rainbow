import XCTest
@testable import Rainbow

final class HSLNonFiniteTests: XCTestCase {
    func testNonFiniteInputsDoNotTrap() {
        let values: [Double] = [.nan, .infinity, -.infinity]
        for v in values {
            _ = HSLColorConverter(hue: v, saturation: 50, lightness: 50).toRGB()
            _ = HSLColorConverter(hue: 10, saturation: v, lightness: 50).toRGB()
            _ = HSLColorConverter(hue: 10, saturation: 50, lightness: v).toRGB()
        }
    }

    func testNonFiniteFallbacks() {
        let c = HSLColorConverter(hue: .nan, saturation: .infinity, lightness: .nan)
        XCTAssertEqual(c.hsl.hue, 0)
        XCTAssertEqual(c.hsl.saturation, 100)
        XCTAssertEqual(c.hsl.lightness, 0)
        XCTAssertEqual(HSLColorConverter(hue: 0, saturation: 0, lightness: .infinity).hsl.lightness, 100)
    }
}
