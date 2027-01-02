//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//
//
//  CryptoCryptoKitBackedSHA512Hasher.swift
//  crypto-framework
//
//  Created by Fang Ling on 2026/12/27.
//
//  This source file is part of the CryptoFramework open source project
//
//  Copyright (c) 2026-2027 Fang Ling <fangling@fangl.ing>
//  Licensed under Apache License v2.0
//
//  See LICENSE for license information
//
//  SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//

import FoundationFramework
import ObjectiveCFramework

#if canImport(CryptoKit)

import CryptoKit

#endif

#if canImport(CryptoKit)

@objc
public class CryptoCryptoKitBackedSHA512Hasher: ObjectiveCObject {
#if compiler(>=6.3)
  private var __hasher: CryptoKit::SHA512
#else
  private var __hasher: CryptoKit.SHA512
#endif

  @objc
  public static func hash(data: FoundationData) -> FoundationData {
#if compiler(>=6.3)
    return CryptoKit::SHA512().hash(data: data).withUnsafeBytes({ FoundationData(bytes: $0.baseAddress, length: CryptoKit::SHA512.byteCount) })
#else
    return CryptoKit.SHA512.hash(data: data).withUnsafeBytes({ FoundationData(bytes: $0.baseAddress, length: CryptoKit.SHA512.byteCount) })
#endif
  }

  @objc
  public override init() {
#if compiler(>=6.3)
    self.__hasher = CryptoKit::SHA512()
#else
    self.__hasher = CryptoKit.SHA512()
#endif

    super.init()
  }

  @objc
  public func update(data: FoundationData) {
    self.__hasher.update(data: data)
  }

  @objc
  public func complete() -> FoundationData {
#if compiler(>=6.3)
    return self.__hasher.finalize().withUnsafeBytes({ FoundationData(bytes: $0.baseAddress, length: CryptoKit::SHA512.byteCount) })
#else
    return self.__hasher.finalize().withUnsafeBytes({ FoundationData(bytes: $0.baseAddress, length: CryptoKit.SHA512.byteCount) })
#endif
  }
}

#endif
