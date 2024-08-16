<<<<<<< HEAD   (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)
=======
// Protocol Buffers - Google's data interchange format
// Copyright 2008 Google Inc.  All rights reserved.
//
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file or at
// https://developers.google.com/open-source/licenses/bsd

package com.google.protobuf;

import com.google.protobuf.testing.Proto3TestingLite.Proto3MessageLite;
import org.junit.runner.RunWith;
import org.junit.runners.JUnit4;

@RunWith(JUnit4.class)
public class Proto3LiteSchemaTest extends AbstractProto3LiteSchemaTest {

  @Override
  protected Schema<Proto3MessageLite> schema() {
    return TestSchemasLite.genericProto3LiteSchema;
  }

  @Override
  protected void registerSchemas() {
    TestSchemasLite.registerGenericProto3LiteSchemas();
  }
}
>>>>>>> BRANCH (5f1e1d Merge pull request #16332 from protocolbuffers/26.x-20240327)
