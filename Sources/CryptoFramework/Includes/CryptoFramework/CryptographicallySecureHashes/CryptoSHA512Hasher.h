/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  CryptoSHA512Hasher.h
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

#ifndef CRYPTO_SHA_512_HASHER_H
#define CRYPTO_SHA_512_HASHER_H

#import <CFramework/CFramework.h>
#import <FoundationFramework/FoundationFramework.h>
#import <ObjectiveCFramework/ObjectiveCFramework.h>

C_ASSUME_NONNULL_BEGIN

/**
 * An implementation of Secure Hashing Algorithm 2 (SHA-2) hashing with a 512-bit digest.
 *
 * The ``CryptoSHA512Hasher`` hash implements the specific case of SHA-2 hashing with a 512-bit digest. Larger digests take more space but are more secure.
 *
 * You can compute the digest by calling the static ``hashWithData:`` method once. Alternatively, if the data that you want to hash is too large to fit in memory, you can compute the digest
 * iteratively by creating a new hash instance, calling the ``updateWithData:`` method repeatedly with blocks of data, and then calling the ``complete`` method to get the result.
 *
 * ## Topics
 *
 * ### Computing a hash in one call
 *
 * - ``hashWithData:``
 *
 * ### Computing a hash iteratively
 *
 * - ``init``
 * - ``updateWithData:``
 * - ``complete``
 */
@interface CryptoSHA512Hasher: ObjectiveCObject

/**
 * Computes the digest of the bytes in the given data instance and returns the computed digest.
 *
 * Use this method if all your data fits into a single data instance. If the data you want to hash is too large, initialize a hasher and use the ``updateWithData:`` and ``complete`` methods to compute
 * the digest in blocks.
 *
 * - Parameter data: The data whose digest the hash function should compute.
 *
 * - Returns: The computed digest of the data.
 */
+ (FoundationData*)hashWithData:(FoundationData*)data;

/**
 * Creates a SHA512 hash function.
 *
 * Initialize a new hash function by calling this method if you want to hash the data iteratively, such as when you don't have a buffer large enough to hold all the data at once. Provide data blocks
 * to the hash function using the ``updateWithData:`` method. After providing all the data, call ``complete`` to get the digest.
 *
 * If your data fits into a single buffer, you can use the ``hashWithData:`` method instead, to compute the digest in a single call.
 */
- (instancetype)init;

/**
 * Incrementally updates the hash function with the given data.
 *
 * Call this method one or more times to provide data to the hash function in blocks. After providing the last block of data, call the ``complete`` method to get the computed digest. Don't call the
 * update method again after finalizing the hash function.
 *
 * - Parameter data: The next block of data for the ongoing digest calculation.
 */
- (void)updateWithData:(FoundationData*)data;

/**
 * Finalizes the hash function and returns the computed digest.
 *
 * Call this method after you provide the hash function with all the data to hash by making one or more calls to the ``updateWithData:`` method. After finalizing the hash function, discard it. To
 * compute a new digest, create a new hash function with a call to the ``init`` method.
 *
 * - Returns: The computed digest of the data.
 */
- (FoundationData*)complete;

@end

C_ASSUME_NONNULL_END

#endif
