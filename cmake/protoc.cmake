set(protoc_files
  ${protobuf_SOURCE_DIR}/src/google/protobuf/compiler/main.cc
)

<<<<<<< HEAD   (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)

add_executable(protoc ${protoc_files} ${protoc_rc_files})
target_link_libraries(protoc PRIVATE libprotoc libprotobuf)
=======
add_executable(protoc ${protoc_files} ${protobuf_version_rc_file})
target_link_libraries(protoc
  libprotoc
  libprotobuf
  ${protobuf_ABSL_USED_TARGETS}
)
>>>>>>> BRANCH (5f1e1d Merge pull request #16332 from protocolbuffers/26.x-20240327)
add_executable(protobuf::protoc ALIAS protoc)

set_target_properties(protoc PROPERTIES
    VERSION ${protobuf_VERSION})
