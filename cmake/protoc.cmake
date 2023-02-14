set(protoc_files
  ${protobuf_SOURCE_DIR}/src/google/protobuf/compiler/main.cc
)

add_executable(protoc ${protoc_files} ${protobuf_version_rc_file})
target_link_libraries(protoc
  libprotoc
  libprotobuf
)
<<<<<<< HEAD   (10cd4c Merge "Exclude javascript generator" into emu-master-dev)
endif()

add_executable(protoc ${protoc_files} ${protoc_rc_files})
target_link_libraries(protoc PRIVATE libprotoc libprotobuf)
=======
>>>>>>> BRANCH (cd7f3b Adding targets for bootstrap proto srcs (#11657))
add_executable(protobuf::protoc ALIAS protoc)

set_target_properties(protoc PROPERTIES
    VERSION ${protobuf_VERSION})
