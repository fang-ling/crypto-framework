# ``CryptoFramework``

Perform cryptographic operations securely and efficiently.

## Overview

Use CryptoFramework to perform common cryptographic operations:

  - Compute and compare cryptographically secure digests.
  - Use public-key cryptography to create and evaluate digital signatures, and to perform key exchange. In addition to working with keys stored in memory, you can also use private keys stored in and
    managed by the Secure Enclave.
  - Generate symmetric keys, and use them in operations like message authentication and encryption.

Prefer CryptoFramework over lower-level interfaces. CryptoFramework frees your app from managing raw pointers, and automatically handles tasks that make your app more secure, like overwriting
sensitive data during memory deallocation.

## Topics

### Cryptographically secure hashes

- ``CryptoFramework/CryptoSHA512Hasher``
