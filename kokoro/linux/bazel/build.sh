#!/bin/bash
#
# Build file to set up and run tests
set -ex

# Install the latest Bazel version available
use_bazel.sh latest
bazel version

<<<<<<< HEAD   (64930e Merge "Add handcrafted libprotobuf-python BUILD.bazel file" )
=======
# Print bazel testlogs to stdout when tests failed.
function print_test_logs {
  # TODO(yannic): Only print logs of failing tests.
  testlogs_dir=$(bazel info bazel-testlogs)
  testlogs=$(find "${testlogs_dir}" -name "*.log")
  for log in $testlogs; do
    cat "${log}"
  done
}

>>>>>>> BRANCH (3cee0c Update protobuf version to 3.10.1)
# Change to repo root
cd $(dirname $0)/../../..

git submodule update --init --recursive

trap print_test_logs EXIT
bazel test :build_files_updated_unittest :protobuf_test --copt=-Werror --host_copt=-Werror
trap - EXIT

cd examples
bazel build :all
