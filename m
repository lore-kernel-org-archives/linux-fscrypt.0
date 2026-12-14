Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215261;
	b=KM4CE0ua9PCJGevF5/DMljXRsIPzoqVGTKWi45BFQQqBJOH8iRXTPjWxOHFgBpIl1dR6
	 B56S+2syDMRKI4hyUM8ZToTZAA1Urz/4T2PRYlqkhJW/Dd0rK5cTX5y8YBMe0CL3/MOsu
	 7Qc3CVVxh7FYQbXykyFbOdb4woh7c8v6OtKemFuy2PS9xzeK0an0C1tKYK8Ttykk/Eo+s
	 gm6+l9z8gBmMChsF9etkvTdO/j9LsE1x7boDsudYvbwhhH12E7FqQiXdZX/TDD0E0Inpr
	 BCzhjq8TQA2Pd9+o6Rysn0Zj6euyLNwc8T8ag/X5F1EhiGT+hFRgu2vzsrnTwtc0VgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8WgDHW+bdGSK33bQXwNDo+tf0WYPTlEJKNaWrnyWFpg=;
	b=Xg/RRM5Y62JveOWFHLJ3bx0hGsTk97e2OOF7PMJkGiFFmtNqMEeWIcu2VoEbBE3KC7H4
	 LHfidmqqylrKaFdBIRXFiE5V0bedVowly2R5ZLcxOuXwhCzWqjJp04evYPpOMy4LXs3yh
	 jaSPrNLfh3ov1UQNTBzwJNeywBHSzSQygNdrf6E8htYIigDp6pBP+icDEVo/sb958rWMc
	 1COaRzsVbCTtLkxpx+7SzCu7927Cr5oY69qQ0b551OMt5niSiC/f5dT5603+hQhiQMDAr
	 FYLjeTRPs6vLoUe+7InUWNbLojYPTx3YtWFgeQ/ek88Gyp8iGlZhe8Nc92Psk+scs0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8OMIpgt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C763606A32D;
	Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8OMIpgt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B131F01565;
	Mon, 14 Dec 2026 02:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215260;
	bh=8WgDHW+bdGSK33bQXwNDo+tf0WYPTlEJKNaWrnyWFpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8OMIpgtSxCHYEuM97b5hcnwvvoHcQl7TLErMh86fVCj7qhDX5Awd5V1uFWWnDsFk
	 aPKA2+9qeps8cEsmlfB7skBzByHvEDspu6/5AYRwIYCDtIxIjTfqZYI6wOtb9nKkXO
	 hxVys3GpvyGGt4BDca+T8KbplWhfseFb2Q6IdG2XpMWeOWLFak0A1rYFpSzpaWnipI
	 /JX2v9uC78hS71Ml+AUSw9g0zdzyYIuXzsgrxrM5nUzF4PXJVmsdmnfE9t5URrFk/K
	 7Z5MjnITOJkq8Z6uUUAY9jfuZqIRGYa63iM6rMLUgCS4ngfDOdqSdLIh893V9PR++o
	 7Csv8jYW8ITxA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 2/5] blk-crypto: Add blk_crypto_try_get_keyslot()
Date: Sun, 13 Dec 2026 18:26:05 -0800
Message-ID: <20261214022608.72385-3-ebiggers@kernel.org>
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

Add a non-sleeping counterpart to blk_crypto_get_keyslot() that uses
blk_crypto_find_and_grab_keyslot() to look up an already-programmed
keyslot under RCU without blocking or programming a new keyslot.  It
returns NULL if the key is not currently programmed in any slot.

This allows blk-crypto-fallback to look up a keyslot for decryption from
atomic context, and fall back to a kworker only on a keyslot miss.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/blk-crypto-internal.h |  4 ++++
 block/blk-crypto-profile.c  | 21 +++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/block/blk-crypto-internal.h b/block/blk-crypto-internal.h
index 2c7a0446572aa..33b605e0b169e 100644
--- a/block/blk-crypto-internal.h
+++ b/block/blk-crypto-internal.h
@@ -75,6 +75,10 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 				    const struct blk_crypto_key *key,
 				    struct blk_crypto_keyslot **slot_ptr);
 
+struct blk_crypto_keyslot *
+blk_crypto_try_get_keyslot(struct blk_crypto_profile *profile,
+			   const struct blk_crypto_key *key);
+
 void blk_crypto_put_keyslot(struct blk_crypto_keyslot *slot);
 
 int __blk_crypto_evict_key(struct blk_crypto_profile *profile,
diff --git a/block/blk-crypto-profile.c b/block/blk-crypto-profile.c
index acf392d9a3373..89a88f7d93c3a 100644
--- a/block/blk-crypto-profile.c
+++ b/block/blk-crypto-profile.c
@@ -378,6 +378,27 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 	return BLK_STS_OK;
 }
 
+/**
+ * blk_crypto_try_get_keyslot() - Try to get a keyslot without sleeping
+ * @profile: the crypto profile of the device the key will be used on
+ * @key: the key that will be used
+ *
+ * Try to acquire a reference to a keyslot that is already programmed with @key,
+ * without blocking or programming a new keyslot.
+ *
+ * Context: Any context.
+ * Return: The keyslot if @key is already programmed, or NULL otherwise.
+ */
+struct blk_crypto_keyslot *
+blk_crypto_try_get_keyslot(struct blk_crypto_profile *profile,
+			   const struct blk_crypto_key *key)
+{
+	if (profile->num_slots == 0)
+		return NULL;
+
+	return blk_crypto_find_and_grab_keyslot(profile, key);
+}
+
 /**
  * blk_crypto_put_keyslot() - Release a reference to a keyslot
  * @slot: The keyslot to release the reference of
-- 
2.98.0.rc0.2.g460126620f

