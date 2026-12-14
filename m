Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215261;
	b=N+ifxwMrdEzwxL4mB3mepmnPu+NPZJvCAqUWORF1u7fSoHNule3n4Dwo66UJ3BJmEscH
	 TiIUDDmvkYVTlbPjHqERk4OfKXoKW7PNf6Dj4r13XofQAWDriE4QReI97GKxAxtvry1M3
	 wUR0t+5f972+Qa1pOWFs1iTChVynPCJxnZNhIKOLmeHhQ1ehrskVlisT7ShHXTOCq1wyH
	 C4aKy4StU4yfpoh0DxcjLqehMkQfq7KaLj99mJsuOTdC/EVF2asFiHVNw1c7UGespOhyu
	 hCCQJsF3kEFuxJHbX+X8QueDLxSOH6q7XQhRqZ2eGuICCq49dhsyM7/ZNPUFpRPIzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jysd39i6wV2nVu+E2eFURTRJjbJQTEWP76pphBF9DE4=;
	b=RPDJMQC6GMrDOp1X9A8zlQxFQiK31d2GPK9K6oOa6d4rePrPeQRn4mzSywC2Tr8SvoW5
	 MmG8aZ2XQN4QSZ5rSvUCB7pE5H/ihBzZv6vSmldmR55+s94w51/cSBbt2dAQtzcPkKovM
	 7GcZSMJse9Yyk4+Dov8UvmL6oYYkOMtKeI5B8gL7yNxxmdlMoqiUV7qKNB35L1O0rlc8P
	 eATgkAa1UwaOpqZuynCFc75OFdMDc5vupovoAS3bRzsnf3HbRtELuBnLySTE9qSxqmsh5
	 ihNnKE+pmLtlXa8whs1xmUY+HAe0dSi69TrGfAd0AJh8GftE6v8zWE0YYftmEeoYtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZkT7jMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F56B606A33B;
	Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZkT7jMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE8B1F01564;
	Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215261;
	bh=jysd39i6wV2nVu+E2eFURTRJjbJQTEWP76pphBF9DE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oZkT7jMGwMBgpLKJIagXGNzDXPD3Pr9twgfJtBej+GQ9a1UUcy3RqhDQWDyF6IQi/
	 x0k4teXrJE/Jh+FKWPyx9MTGFIsVkYDA5dsN0xpUrXP1aWfuPJ56IatuiR3Bxf7h7n
	 fvJMKpFhCYVWoIcpDcWphm7l+OjskWeVj1Iq4X7NmzhOqjhNpEzsqh10S3ka2/lxva
	 8+ytKD5rtDKbIMeOCslW3K328gyXikNJGIJwOIF1//ZMhNT2ElaY7K7d1M8t3/6QT/
	 /qLxOZarr7Rvx/AzeDu1uwGIzvv5UjwrOVUz4eF17NfbEbuoP1Z9Wz5wH7t7gZgBjt
	 HWaciTGy0px3w==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 3/5] blk-crypto-fallback: Pass flags=0 to skcipher_request_set_callback()
Date: Sun, 13 Dec 2026 18:26:06 -0800
Message-ID: <20261214022608.72385-4-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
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

CRYPTO_TFM_REQ_MAY_BACKLOG has no effect when used in
blk-crypto-fallback, since blk-crypto-fallback uses synchronous skcipher
algorithms only.

CRYPTO_TFM_REQ_MAY_SLEEP has no effect in practice here either:

- It makes crypto_skcipher_{encrypt,decrypt}() sometimes call
  cond_resched() if the data spans multiple pages.  However, data units
  in blk-crypto-fallback are at most one page.  cond_resched() is also a
  no-op on most kernels these days anyway.

- It makes crypto_skcipher_{encrypt,decrypt}() use GFP_KERNEL instead of
  GFP_ATOMIC for any memory allocations.  But this is a bad place to be
  allocating memory anyway, and indeed there are actually no memory
  allocations in practice here since blk-crypto-fallback uses only
  synchronous skcipher algorithms and aligned data units.  (Note: the
  crypto code has also slowly been getting fixed to no longer allocate
  memory even for arbitrarily misaligned data.)

So neither of these flags is actually needed.  Remove them.  This is
also helpful because it makes it possible to start doing decryption from
an atomic context without violating the nominal API contract.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/blk-crypto-fallback.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index be6aee3d1e9d0..604661536f62d 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -255,9 +255,7 @@ static void __blk_crypto_fallback_encrypt_bio(struct bio *src_bio,
 	struct bio *enc_bio;
 	unsigned int i;
 
-	skcipher_request_set_callback(ciph_req,
-			CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
-			NULL, NULL);
+	skcipher_request_set_callback(ciph_req, 0, NULL, NULL);
 
 	memcpy(curr_dun, bc->bc_dun, sizeof(curr_dun));
 	sg_init_table(&src, 1);
@@ -384,9 +382,7 @@ static blk_status_t __blk_crypto_fallback_decrypt_bio(struct bio *bio,
 	const int data_unit_size = bc->bc_key->crypto_cfg.data_unit_size;
 	unsigned int i;
 
-	skcipher_request_set_callback(ciph_req,
-			CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
-			NULL, NULL);
+	skcipher_request_set_callback(ciph_req, 0, NULL, NULL);
 
 	memcpy(curr_dun, bc->bc_dun, sizeof(curr_dun));
 	sg_init_table(&sg, 1);
-- 
2.98.0.rc0.2.g460126620f

