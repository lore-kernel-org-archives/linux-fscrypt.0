Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374263;
	b=In5Oye3/ArNrNVTRmDXxTGVdb3EQ2MgvInUt4BW8YY16ode6uPzBQN5uOfxbCG34g1f7
	 Z2vVBHYWZyx1H8Ox2cDVPqZAsMKKcPyXAlwlSLXbyxfUWNNDd8ovwK6Tw1a8wu4nbltih
	 QU6jDTyOdOypLvCR9hCo0kdEJvH8BBptbLsuIRnYhBf1o8Qf4cUvWU54r96kQqWVZeHFw
	 JRHTOy4+yjPFbZsgyQiXICgPLrd5jQk6eXBaBoRRxjVFUjfAL83kuVcokmCUgoLLjpEID
	 2HvMsyCrjkLODtDBetMtRyNgLrwtN6j4p9djkU0WLpgTCSsjc+Zq3szTGyZJY+pywSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0+ucuVDCOO3DJN37KZlNBAA7tOt9K7uKArU2wqhdpU=;
	b=L/t0kmORIT350RpvdgTxU3cB/WhT7E4NL+bUIdhO6XmlV66ujKUbCElGtHRGydc5ZWrD
	 UCo4QxPXpNedStBsx94s+eE8pmkNO/QDFPObSv3JxotHtQxvU/q1VqiX9VRThbElytJuy
	 jjTecyzP8wvtl7zEQ1Q2o5sGAr4SmQf9+UATXu1bRNpory/LYPimPmtsP6BBusPEm9Gf+
	 U5R9BPUBs68vMvza3aBTbDKbqkR6ZfVluIxAKDjeBe65FdZCDV3dNLLpbAzELSDOl/Bqg
	 HEciv10hxEq5jIaZDBuvV5duSvZNoz1HLtFeOVfwCSG3PNqXnBxCZKPLwRcG2bWHtDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnNJPea4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1909A606A681
	for <linux-fscrypt@vger.kernel.org>; Fri,  4 Dec 2026 08:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnNJPea4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DFAB1F000C2;
	Fri,  4 Dec 2026 08:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374262;
	bh=s0+ucuVDCOO3DJN37KZlNBAA7tOt9K7uKArU2wqhdpU=;
	h=From:To:Cc:Subject:Date;
	b=UnNJPea4iNzBL9m0ttsOn8b9mcANWMhWNxSUM18L1wNEYisojanNUupaNT9toLWiV
	 D5DRAaWBqNYk5vJ8ag3zKEiYdJkXgetBbhcg6X/k1Jndl8yj/7wQf+1PvjTEH6FGPA
	 VJ2PngFvdwq8IsHrDG7iaDo8k33PtfxZuxCDoMSTOc+I7jr+VVCoOz+QE3YW4BuM7q
	 2+28KEN7wdHeqoHOvdHUTfo6SHp3lk+c9S2g0sKYBDrmGR539sdwsFj7f/4qOHuspw
	 uCnoP5wJLv4CczP+JMDq6oADkOXqS2YgzZuIGlzAqKEZgXzEoDQAPkNj7vHwB+i+qZ
	 F79IEzpe8LByg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] fscrypt: Remove extra newlines from log messages
Date: Fri,  4 Dec 2026 00:50:58 -0800
Message-ID: <20261204085058.51420-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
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

The calls to fscrypt_warn() in fscrypt_derive_sw_secret() pass a format
string ending with a newline.  Since fscrypt_msg() already appends a
newline, this causes extra blank lines in the kernel log.  Remove them.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/block.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/crypto/block.c b/fs/crypto/block.c
index 5193f8ba3ee09..aa0f33d79148d 100644
--- a/fs/crypto/block.c
+++ b/fs/crypto/block.c
@@ -180,7 +180,7 @@ int fscrypt_derive_sw_secret(struct super_block *sb,
 	/* The filesystem must be mounted with -o inlinecrypt. */
 	if (!(sb->s_flags & SB_INLINECRYPT)) {
 		fscrypt_warn(NULL,
-			     "%s: filesystem not mounted with inlinecrypt\n",
+			     "%s: filesystem not mounted with inlinecrypt",
 			     sb->s_id);
 		return -EOPNOTSUPP;
 	}
@@ -189,7 +189,7 @@ int fscrypt_derive_sw_secret(struct super_block *sb,
 					  wrapped_key_size, sw_secret);
 	if (err == -EOPNOTSUPP)
 		fscrypt_warn(NULL,
-			     "%s: block device doesn't support hardware-wrapped keys\n",
+			     "%s: block device doesn't support hardware-wrapped keys",
 			     sb->s_id);
 	return err;
 }

base-commit: 1928c0add8851741d20ad1e7ca41b0426cfb03fc
-- 
2.56.1

