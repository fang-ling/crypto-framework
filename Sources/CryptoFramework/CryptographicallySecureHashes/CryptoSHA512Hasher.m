/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  CryptoSHA512Hasher.m
 *  crypto-framework
 *
 *  Created by Fang Ling on 2026/12/27.
 *
 *  This source file is part of the CryptoFramework open source project
 *
 *  Copyright (c) 2026-2027 Fang Ling <fangling@fangl.ing>
 *  Licensed under Apache License v2.0
 *
 *  See LICENSE for license information
 *
 *  SPDX-License-Identifier: Apache-2.0
 *
 *===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*/

#import "CryptoFramework/CryptographicallySecureHashes/CryptoSHA512Hasher.h"

@import CryptoCryptoKitBackedFramework;

C_ASSUME_NONNULL_BEGIN

@interface CryptoSHA512Hasher ()

@property (nonatomic, strong, nonnull, readwrite, direct) CryptoCryptoKitBackedSHA512Hasher* __hasher;

@end

@implementation CryptoSHA512Hasher

+ (FoundationData*)hashWithData:(FoundationData*)data {
  return [CryptoCryptoKitBackedSHA512Hasher hashWithData:data];
}

- (instancetype)init {
  if (!(self = [super init])) {
    return naught;
  }

  self.__hasher = [[CryptoCryptoKitBackedSHA512Hasher alloc] init];

  return self;
}

- (void)updateWithData:(FoundationData*)data {
  [self.__hasher updateWithData:data];
}

- (FoundationData*)complete {
  return [self.__hasher complete];
}

@end

C_ASSUME_NONNULL_END
