# This package contains Rust protobuf runtime implementation built on top of the C++ backend.

load("@rules_rust//rust:defs.bzl", "rust_library")

cc_library(
    name = "cpp_api",
    srcs = [
        "debug.cc",
        "map.cc",
        "repeated.cc",
        "strings.cc",
    ],
    hdrs = [
        "debug.h",
        "map.h",
        "rust_alloc_for_cpp_api.h",
        "serialized_data.h",
        "strings.h",
    ],
    visibility = [
        "//rust:__subpackages__",
        "//src/google/protobuf:__subpackages__",
    ],
    deps = [
        ":rust_alloc_for_cpp_api",  # buildcleaner: keep
        "//src/google/protobuf",
        "//src/google/protobuf:protobuf_lite",
<<<<<<< HEAD   (57f716 Merge "fix: Only install protobuf DLLs" into emu-master-dev)
        "@com_google_absl//absl/strings:string_view",
||||||| BASE
        "@com_google_absl//absl/strings:string_view",
=======
        "@com_google_absl//absl/log:absl_check",
        "@com_google_absl//absl/log:absl_log",
>>>>>>> BRANCH (3a748a Remove CMake downgrade workaround from Windows CI tests (#19)
    ],
)

rust_library(
    name = "rust_alloc_for_cpp_api",
    srcs = ["rust_alloc_for_cpp_api.rs"],
    visibility = [
        "//rust:__subpackages__",
    ],
)
