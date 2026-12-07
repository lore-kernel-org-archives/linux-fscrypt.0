Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609175;
	b=BU1Fcd1P+8iuUatmOx9wI6AkZCs785rXZGx6jrUNqpolpiPoLl4kGvU3LjaQwOy7vySH
	 h0U+qb3bdFhGmnRU8xRs2vg6iQ+d/BwNuJEgxwYc53eux5eyyrxTMMWZCYhOnyPwSITNr
	 9Uuv7MmHXxVTz16/2DlYKy5BfH03G7G/n+dNEoIuJ9Is5w8u9U/R6JzmTl+DJVnNXOcib
	 /VCMeU7HXTfFtvStq0MXaZo09deWob6UzhIR15dymSCCmKgn1Rks3X8LzP6R6JdCzOk+s
	 yCbMWHp8e8kLbrvgxGSZgt3U47tsG7cxH/Md1oMBVr7OmTWoXGNM42MN93O6Q7gL04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F1kKcVkszEYpLPyDZolqxUhtIQxi+qEqcMoLzYUxcp0=;
	b=ZZ8icCB3aHdHdRW9VIDtPoQQJljptpHE76DFgS2cZNaKe8W0JGmZNql/tJRNRnpaLvSm
	 HTn3Kk+n3GfxaETubvJLt9/ZL0VPXcbhSP8ELpSJ348wWbHNadrrqaxAX/V6DoRdWzhHl
	 NqxlcgkV16mQs5pSUGUcuuVD1mqtWv1S/2z6mcEdFovO8+RgfejedLKd31MMfn1wc2a6g
	 7E7AdiAX6xh+c2aVqJsVLrk+jW9om3VE2Q3RanC4+4/hCY0aBw8CSZWsOmehzLg7y6YTo
	 1LnzzpFh1/A6XtQ7VmNJkAB9FYpvfdqhJDqXTKY/rjgupI5YGFMKK+6va8MtjOMy2BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL779sSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543F4606A321
	for <linux-fscrypt@vger.kernel.org>; Mon,  7 Dec 2026 02:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL779sSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE5781F00936;
	Mon,  7 Dec 2026 02:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609174;
	bh=F1kKcVkszEYpLPyDZolqxUhtIQxi+qEqcMoLzYUxcp0=;
	h=From:To:Cc:Subject:Date;
	b=AL779sSZkLifmBoZ0zxx9heSwJqDz1ZnoszAPigAX9/qH+PD4u/LTX7e8BWyo3rnb
	 Z0jlAwoIJCCZ0GAVttdtdU1XRgLwVVBNtlzu6P6B16qav4ampmik7h7HRYCRSCQ2VX
	 Z4nJvAb58/PBFNaC1N+rK1y0On5XNB2wCHoCr9xShUHD/KQWhAj9Hjdkz1y5tXXwLo
	 BoU0x9b9uhdBozC9nDjtDVUFXZvhxeCz+TTWWp5gRJNPLUth3hoTXXvcRqNEmlb1cl
	 bO3l9sGY4UBvuoyWoYNE3hiwtNwzIX0bQKJYR89V/CMtW9E5/NH/OqgR/uwbf9IZXo
	 R6rOTsqZm1fUw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] fscrypt: Avoid temporarily double-charging the key quota
Date: Sun,  6 Dec 2026 18:06:03 -0800
Message-ID: <20261207020603.77422-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If FS_IOC_ADD_ENCRYPTION_KEY re-adds an "incompletely removed" v2 master
key concurrently with the last referencing inode being evicted, it
temporarily double-charges the user's keyrings quota for that key.

As a result, if the user happens to have remaining quota for only one
key, EDQUOT could occur spuriously.

Of course, this doesn't affect practical use where usage stays well
below the quota.  The key quotas exist only to prevent denial-of-service
attacks; users aren't supposed to get anywhere close to them.

Nevertheless, fix it by clearing mk_users from the old struct
fscrypt_master_key that's pending destruction.  That releases its quota
before charging the newly created struct fscrypt_master_key.

Also drop the structural reference to the old struct a bit earlier.

Fixes: d7e7b9af104c ("fscrypt: stop using keyrings subsystem for fscrypt_master_key")
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/keyring.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/crypto/keyring.c b/fs/crypto/keyring.c
index 37365fa1abf85..aa9638a40b099 100644
--- a/fs/crypto/keyring.c
+++ b/fs/crypto/keyring.c
@@ -492,7 +492,11 @@ static int add_existing_master_key(struct fscrypt_master_key *mk,
 			 * Raced with the last active ref being dropped, so the
 			 * key has become, or is about to become, "absent".
 			 * Therefore, we need to allocate a new key struct.
+			 *
+			 * For v2 keys, the key quota was already charged.
+			 * Release it to avoid temporarily double-charging.
 			 */
+			clear_mk_users(mk);
 			return KEY_DEAD;
 		}
 		move_master_key_secret(&mk->mk_secret, secret);
@@ -526,6 +530,7 @@ static int do_add_master_key(struct super_block *sb,
 		down_write(&mk->mk_sem);
 		err = add_existing_master_key(mk, secret);
 		up_write(&mk->mk_sem);
+		fscrypt_put_master_key(mk);
 		if (err == KEY_DEAD) {
 			/*
 			 * We found a key struct, but it's already been fully
@@ -535,7 +540,6 @@ static int do_add_master_key(struct super_block *sb,
 			 */
 			err = add_new_master_key(sb, secret, mk_spec);
 		}
-		fscrypt_put_master_key(mk);
 	}
 	return err;
 }

base-commit: 922335a27f332d2576a08c8befa17643b3521050
-- 
2.98.0.rc0.2.g460126620f

