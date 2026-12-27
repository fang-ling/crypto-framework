//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//
//
//  CryptoAppleOSBackendSHA512.swift
//  crypto-framework
//
//  Created by Fang Ling on 2026/12/27.
//
//  This source file is part of the CryptoFramework open source project
//
//  Copyright (c) 2026 Fang Ling <fangling@fangl.ing>
//  Licensed under Apache License v2.0
//
//  See LICENSE for license information
//
//  SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//

import CryptoKit
import FoundationFramework
import ObjectiveCFramework

@objc
public class CryptoAppleOSBackendSHA512: ObjectiveCObject {
  private var __hasher: CryptoKit.SHA512

  @objc
  public override init() {
    self.__hasher = CryptoKit.SHA512()

    super.init()
  }

  @objc
  public func update(data: FoundationData) {
    self.__hasher.update(data: data)
  }

  @objc
  public func complete() -> FoundationData {
    return self.__hasher.finalize().withUnsafeBytes({ FoundationData(bytes: $0.baseAddress, length: CryptoKit.SHA512.byteCount) })
  }
}
