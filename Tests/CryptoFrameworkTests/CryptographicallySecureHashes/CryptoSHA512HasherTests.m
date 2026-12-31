/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  CryptoSHA512HasherTests.m
 *  crypto-framework
 *
 *  Created by Fang Ling on 2026/12/27.
 *
 *  This source file is part of the CryptoFramework open source project
 *
 *  Copyright (c) 2026 Fang Ling <fangling@fangl.ing>
 *  Licensed under Apache License v2.0
 *
 *  See LICENSE for license information
 *
 *  SPDX-License-Identifier: Apache-2.0
 *
 *===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*/

#import "CryptoFramework/CryptoFramework.h"

#import <CFramework/CFramework.h>
#import <FoundationFramework/FoundationFramework.h>
#import <TestingFramework/TestingFramework.h>

C_ASSUME_NONNULL_BEGIN

@interface CryptoSHA512HasherTests: TestingTestCase

@end

@implementation CryptoSHA512HasherTests

- (void)testEmptyInput {
  let hasher = [[CryptoSHA512Hasher alloc] init];
  let digest = [hasher complete];

  XCTAssertEqualObjects([digest base64EncodedStringWithOptions:0], @"z4PhNX7vuL3xVChQ1m2AB9Yg5AULVxXcg/SpIdNs6c5H0NE8XYXysP+DGNKHfuwvY7kxvUdBeoGlODJ6+SfaPg==");
}

- (void)testStringInput {
  let hasher = [[CryptoSHA512Hasher alloc] init];
  [hasher updateWithData:[@"19358" dataUsingEncoding:FoundationUTF8StringEncoding]];
  let digest = [hasher complete];

  XCTAssertEqualObjects([digest base64EncodedStringWithOptions:0], @"ys7EsQOXrOZxTgpZWjWpMecByDGmgDSq/k1WyQz4ZgGBuccRd/vEmWJkEw2YyWhyk/qB83WbkG+OdpdZFL3yhA==");
}

@end

C_ASSUME_NONNULL_END
