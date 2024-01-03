set(protoc_files
  ${protobuf_SOURCE_DIR}/src/google/protobuf/compiler/main.cc
)

<<<<<<< HEAD   (6b5d8d Updating version.json and repo version numbers to: 25.0)
add_executable(protoc ${protoc_files} ${protobuf_version_rc_file})
target_link_libraries(protoc
  libprotoc
  libprotobuf
  ${protobuf_ABSL_USED_TARGETS}
)
=======

add_executable(protoc ${protoc_files} ${protoc_rc_files})
target_link_libraries(protoc PRIVATE libprotoc libprotobuf)
>>>>>>> BRANCH (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)
add_executable(protobuf::protoc ALIAS protoc)

set_target_properties(protoc PROPERTIES
    VERSION ${protobuf_VERSION})
