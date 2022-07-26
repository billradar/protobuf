#!/bin/bash
#
# Build file to set up and run tests
set -ex

<<<<<<< HEAD   (e31624 Merge "Snap for 8733927 from 64930e52bfab382bf12e0a1f9ee60a0)
# Install the latest Bazel version available
use_bazel.sh latest
bazel version
=======
# Install Bazel 4.0.0.
use_bazel.sh 4.0.0
bazel version

# Print bazel testlogs to stdout when tests failed.
function print_test_logs {
  # TODO(yannic): Only print logs of failing tests.
  testlogs_dir=$(bazel info bazel-testlogs)
  testlogs=$(find "${testlogs_dir}" -name "*.log")
  for log in $testlogs; do
    cat "${log}"
  done
}
>>>>>>> BRANCH (fb6f8d Merge pull request #10225 from deannagarcia/3.20.x)

# Change to repo root
cd $(dirname $0)/../../..

git submodule update --init --recursive

#  Disabled for now, re-enable if appropriate.
#  //:build_files_updated_unittest \

trap print_test_logs EXIT
bazel test -k --copt=-Werror --host_copt=-Werror \
  //java:tests \
  //:protoc \
  //:protobuf \
  //:protobuf_python \
  //:protobuf_test \
  @com_google_protobuf//:cc_proto_blacklist_test
trap - EXIT

pushd examples
bazel build //...
popd

# Verify that we can build successfully from generated tar files.
./autogen.sh && ./configure && make -j$(nproc) dist
DIST=`ls *.tar.gz`
tar -xf $DIST
cd ${DIST//.tar.gz}
bazel build //:protobuf //:protobuf_java
