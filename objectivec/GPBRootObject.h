<<<<<<< HEAD   (5f1e1d Merge pull request #16332 from protocolbuffers/26.x-20240327)
// Protocol Buffers - Google's data interchange format
// Copyright 2008 Google Inc.  All rights reserved.
//
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file or at
// https://developers.google.com/open-source/licenses/bsd

#import <Foundation/Foundation.h>

@class GPBExtensionRegistry;

NS_ASSUME_NONNULL_BEGIN

/**
 * Every generated proto file defines a local "Root" class that exposes a
 * GPBExtensionRegistry for all the extensions defined by that file and
 * the files it depends on.
 **/
@interface GPBRootObject : NSObject

/**
 * @return An extension registry for the given file and all the files it depends
 * on.
 **/
+ (GPBExtensionRegistry *)extensionRegistry;

@end

NS_ASSUME_NONNULL_END
=======
>>>>>>> BRANCH (30fff2 Merge "Remove obsolete JavaScript generator" into emu-master)
