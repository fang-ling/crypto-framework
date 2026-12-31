// swift-tools-version: 6.2

//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//
//
//  Package.swift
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

import PackageDescription

let package = Package(
  name: "crypto-framework",
  platforms: [.iOS(.v13), .macOS(.v10_15)],
  products: [
    .library(name: "CryptoFramework", targets: ["CryptoFramework"])
  ],
  dependencies: [
    .package(path: "../c-framework"),
    .package(path: "../foundation-framework"),
    .package(path: "../objective-c-framework"),
    .package(path: "../testing-framework")
  ],
  targets: [
    .target(
      name: "CryptoCryptoKitBackedFramework",
      dependencies: [
        .product(name: "FoundationFramework", package: "foundation-framework"),
        .product(name: "ObjectiveCFramework", package: "objective-c-framework")
      ]
    ),
    .target(
      name: "CryptoFramework",
      dependencies: [
        .target(name: "CryptoCryptoKitBackedFramework", condition: .when(platforms: [.iOS, .macOS, .macCatalyst])),
        .product(name: "CFramework", package: "c-framework"),
        .product(name: "ObjectiveCFramework", package: "objective-c-framework")
      ],
      publicHeadersPath: "Includes"
    ),
    .testTarget(
      name: "CryptoFrameworkTests",
      dependencies: [
        "CryptoFramework",
        .product(name: "TestingFramework", package: "testing-framework")
      ]
    )
  ]
)
