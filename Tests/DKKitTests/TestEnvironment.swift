import Foundation
import XCTest

/// Switches CI sets on runners that cannot do what a test needs.
enum TestEnvironment {
    /// The Intel CI runner is a virtual machine whose Metal device is an Apple
    /// Paravirtual device. Depth packing does not round-trip and colourized
    /// depth comes back black on it, every run, where real GPUs pass. With
    /// this set every test that needs the GPU is skipped.
    static var skipGPU: Bool { ProcessInfo.processInfo.environment["DKLINK_SKIP_GPU_TESTS"] != nil }

    /// Wall-clock bounds assume a real machine; a virtual one can be several
    /// times slower without anything being wrong.
    static var skipTiming: Bool { ProcessInfo.processInfo.environment["DKLINK_SKIP_TIMING_TESTS"] != nil }

    static func requireGPU() throws {
        if skipGPU { throw XCTSkip("GPU tests are off (DKLINK_SKIP_GPU_TESTS)") }
    }
}
