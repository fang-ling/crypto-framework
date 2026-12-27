/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  CryptoSHA512.h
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

#ifndef CRYPTO_SHA_512_H
#define CRYPTO_SHA_512_H

#import <CFramework/CFramework.h>
#import <FoundationFramework/FoundationFramework.h>
#import <ObjectiveCFramework/ObjectiveCFramework.h>

C_ASSUME_NONNULL_BEGIN

@interface CryptoSHA512: ObjectiveCObject

- (instancetype)init;

- (void)updateWithData:(FoundationData*)data;

- (FoundationData*)complete;

@end

C_ASSUME_NONNULL_END

#endif
