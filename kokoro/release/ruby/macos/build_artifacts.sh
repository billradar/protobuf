<<<<<<< HEAD   (093e25 Updating version.json and repo version numbers to: 24.0)
=======
#!/bin/bash

set -ex
  
# change to repo root
cd $(dirname $0)/../../../..

chmod ugo+x ${KOKORO_GFILE_DIR}/use_bazel.sh
${KOKORO_GFILE_DIR}/use_bazel.sh 5.1.1

# all artifacts come here
mkdir artifacts
export ARTIFACT_DIR=$(pwd)/artifacts

# ruby environment
bash kokoro/release/ruby/macos/ruby/ruby_build_environment.sh

# build artifacts
bash kokoro/release/ruby/macos/ruby/ruby_build.sh
>>>>>>> BRANCH (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)
