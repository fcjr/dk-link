import Foundation
@testable import DKCore

/// Switches CI sets on runners that cannot do what a test needs.
enum TestEnvironment {
    /// The Intel CI runner is a virtual machine whose Metal device is an Apple
    /// Paravirtual device. Its depth pass consistently differs from the CPU's
    /// by a unit on a few dozen pixels of every fixture, where real Intel GPUs
    /// agree with the CPU bit for bit. With this set the GPU checks are
    /// skipped; the CPU checks still run.
    static var skipGPU: Bool { ProcessInfo.processInfo.environment["DKLINK_SKIP_GPU_TESTS"] != nil }

    /// The Metal depth decoder, or nil where there is none or GPU tests are off.
    static func metalDecoder() -> UnsafeMutableRawPointer? {
        skipGPU ? nil : openk4a_metal_decoder_create()
    }
}
