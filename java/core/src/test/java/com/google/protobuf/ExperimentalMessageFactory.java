<<<<<<< HEAD   (6b5d8d Updating version.json and repo version numbers to: 25.0)
// Protocol Buffers - Google's data interchange format
// Copyright 2008 Google Inc.  All rights reserved.
//
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file or at
// https://developers.google.com/open-source/licenses/bsd

package com.google.protobuf;

/** Interface for a test factory for messages. */
public interface ExperimentalMessageFactory<T extends MessageLite> {
  /** Creates a new random message instance. */
  T newMessage();

  /** Gets the underlying data provider. */
  ExperimentalTestDataProvider dataProvider();
}
=======
>>>>>>> BRANCH (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)
