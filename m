Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605601;
	b=Hlr7VVrbHGnaD1j38bh6t0NkM6/PqY428BrbSgm0wwu6s0E3QehJTKw+fb85uQ4hkqFt
	 ek2NVaQhMlt9QboEdg7i3M6RkZZIebG5NmhVCeUhRRcjElvI3f2tKsg7kS07HjeurOT+B
	 aTfrSaGJ4n4S3tfBrXJ7yQZ7zRvGYM0MUP9I1Yf0gH3Kt9gpnNPs5CiMdPu+3MCqX4eHX
	 rizuGw6nPJOmxbs6ycyKGk+96KQPvUhizelaQ7NRbfwGpXGlBMMEKTw7/+Bu+bcWb9JkW
	 6lwhhfQ8/L0/0Wchuei912WOz+oHRnAWWRD9JPrqUg7mOyeh9w87NxCyMMl5RZNgWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1K21ZP+UW/wp1/TmFA2ccH7whVyveK0dvpjDb0ur6M=;
	b=Tiy3d17XUdUzwSOdxHrjYD+0SgrhJbGWrgGdnlPaVaCnDbJ5ZHep5+bVDGnYEf+QaAUV
	 qrx4+VTKuAk8sxvpve+sVtW+bjhuX9zky0GHGR6Ueesx4nL+ZMgZAXtxL9agpXvl4PLYU
	 j9UvtvUZB2AMD2RKvERnaRiDiHrVDU5DwYiFMYo1WLR88cidm1UG4M/KEDj2oNStzfU4J
	 91I+AoKFZX1gc/vOGZwVOLRrh0Rl6jpm6VaTMl3vJ0NSSEyDWApnb4z6wVebnx7rbSkTp
	 zzYcnbt3c865jSxQPm/XzhFwTR/zZt/PtG6OoFuCv8DqTFNOXDkKiRRy2BMXnFHpvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkmaS7kB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD58606A33A
	for <linux-fscrypt@vger.kernel.org>; Mon,  7 Dec 2026 01:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkmaS7kB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FAE1F00A07;
	Mon,  7 Dec 2026 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605600;
	bh=r1K21ZP+UW/wp1/TmFA2ccH7whVyveK0dvpjDb0ur6M=;
	h=From:To:Cc:Subject:Date;
	b=jkmaS7kBovYsf2PnAUptOmItQn/r07yjs4iNXlLQxjT8A+r8sLi2Q7QzLx/x4a+XH
	 vSya094OlVV0PncDjVP3ww7cYbpY5V0HdKvA4gbnyN0AMejBX3XWnUvLjkPu9mKLeL
	 aHtkfD0QQ9XIVKv4OtHNqW/OEnZqnFguh4ConndqfAk7XgFmQfNCsk+ncu+Zr/T7fF
	 +Y7MPiBQsGzQ2Ol6bP8hIft9NAkRPlRFsoAVTr56izcosfuHc2Y1vPFQDfJHi1rMW1
	 wIF2wx0YoOUNCm9yVLMm/Nl1YJU+o6vfmgdS90ZAvmW4kcvMEywfvDrL3UjCfOoVEg
	 UpJzLGo8zEdDQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] fscrypt: Defensively check max_len in fscrypt_prepare_symlink()
Date: Sun,  6 Dec 2026 17:06:21 -0800
Message-ID: <20261207010621.56465-1-ebiggers@kernel.org>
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

In fscrypt_prepare_symlink(), there would be an integer underflow if a
filesystem passed max_len < sizeof(struct fscrypt_symlink_data) + 1,
i.e. max_len < 3.  All current callers pass at least 1024, so this
cannot happen today.  Nevertheless, defensively check for this case.
(Or rather <= 3, since symlink targets cannot be empty.)

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/hooks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/crypto/hooks.c b/fs/crypto/hooks.c
index 6f73cc091786b..4f1fe64474393 100644
--- a/fs/crypto/hooks.c
+++ b/fs/crypto/hooks.c
@@ -278,6 +278,8 @@ int fscrypt_prepare_symlink(struct inode *dir, const char *target,
 	 * counting it (even though it is meaningless for ciphertext) is simpler
 	 * for now since filesystems will assume it is there and subtract it.
 	 */
+	if (max_len <= sizeof(struct fscrypt_symlink_data) + 1)
+		return -ENAMETOOLONG;
 	if (!__fscrypt_fname_encrypted_size(policy, len,
 					    max_len - sizeof(struct fscrypt_symlink_data) - 1,
 					    &disk_link->len))

base-commit: 922335a27f332d2576a08c8befa17643b3521050
-- 
2.98.0.rc0.2.g460126620f

