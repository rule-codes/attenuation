#if (os(macOS) || os(Linux)) && !DEBUG
    import Attenuation
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Attenuation absorbed`() {
            let density = 0.5
            let distance = 2.0
            Self.record("Attenuation.absorbed(density:over:)", expected: 0) {
                Benchmark.consume(Attenuation.absorbed(density: density, over: distance))
            }
        }
    }
#endif
