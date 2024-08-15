<<<<<<< HEAD   (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)
=======
// Protocol Buffers - Google's data interchange format
// Copyright 2008 Google Inc.  All rights reserved.
//
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file or at
// https://developers.google.com/open-source/licenses/bsd

#ifndef GOOGLE_PROTOBUF_PYTHON_CPP_FIELD_H__
#define GOOGLE_PROTOBUF_PYTHON_CPP_FIELD_H__

#define PY_SSIZE_T_CLEAN
#include <Python.h>

namespace google {
namespace protobuf {

class FieldDescriptor;

namespace python {

// A data descriptor that represents a field in a Message class.
struct PyMessageFieldProperty {
  PyObject_HEAD;

  // This pointer is owned by the same pool as the Message class it belongs to.
  const FieldDescriptor* field_descriptor;
};

extern PyTypeObject* CFieldProperty_Type;

PyObject* NewFieldProperty(const FieldDescriptor* field_descriptor);

}  // namespace python
}  // namespace protobuf
}  // namespace google

#endif  // GOOGLE_PROTOBUF_PYTHON_CPP_FIELD_H__
>>>>>>> BRANCH (5f1e1d Merge pull request #16332 from protocolbuffers/26.x-20240327)
