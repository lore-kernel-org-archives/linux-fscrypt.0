Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536263;
	b=g1Sn/S1ZwpyQZ7TkGeLgYsn4qy3FV+aTegaCg7IK+epyqTgjB1djycYHx0NqCHV228KJ
	 hQxr/cj/BxCz8VHb0gNwyN+aJHJAVNlyoEjoMaJkmJ1Jwq8c7+CPS91O4cPuF8kGUO7ae
	 V/ZCZmH/FWA6GLAZqz28rH4rWksPooWQ8wxF9m1PM1h+2bNoy2vFuOl+8/9dlhrL0qCiP
	 Qgv2WROUGved3/Ycp5Y6Je2FJGikP4Wvm7F1ZhdjV0yYyYfAbHl8XBB9La3Y+lBAYtNxj
	 hS588jh6RaA4rE8ZaRP4L8uqxwK1FKeS7WCWLx8aDjea9bjGpmAY8F6zlPT9640zI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7e0vapaMwl7avLuTUQxJYfEd9ZzrdAtyRGnuG0J01Kk=;
	b=CBa8iO/eSvO5ukWeSXAJ+UYvxVRCcjJSwl+zScRmH5lROTzJZE/bh41vjd3H79sfl9nc
	 Ov4S51vMKg60FgBScpEU/uqluhGu7L+toVhtvMAiQafCqDLbPw1QKMhxEhlHcxQBIEcLy
	 9kixqr5jHgobhIXfQrf+gflGSz5ZjRd+aN4a235TPr4JEkUgTLuHAGHPojVB+Lu2uiOCK
	 hmhJY7OfZjUh18vOUT1PENapNlNbDyJMAgGOvJhmW55j4toyTQm6V64zFcYJnXCDNPsCK
	 JpHfS0+FRKyl2mKdKgrgkl7BO3MVM1cDugiFWvBmPPjuDtjCYjlCNzd1cSLd91vMWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdNjq8OP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8A3606A31F;
	Sun,  6 Dec 2026 05:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdNjq8OP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7661F0093B;
	Sun,  6 Dec 2026 05:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536262;
	bh=7e0vapaMwl7avLuTUQxJYfEd9ZzrdAtyRGnuG0J01Kk=;
	h=From:To:Cc:Subject:Date;
	b=KdNjq8OPhLgo9O8YZIqkHao2x04/rHGMcU9/MzHlKU6G//RJbUYZn5x+jWMfGL4Ta
	 RZet3bGy5xMk4QUa2PS8vX2cqaHuVZwCV0RJ2CgY0pSciAEe1hjjcR2Ro8LrHtpU6Y
	 6RpRhPF2mM9C9QlsRiRPoUzLkcbO7wOJ6NfgI73jzGBISocVd/UGLgkJZebvjlMUgk
	 Cyr1bxv7IOWx20d7/AqueLaOE0AgqnJmeNXZQMLj66io7M58KEczUbFzV/+kWKjUKe
	 ynoRsu9NcHqJzo5p3OLfpQLkZ/lsfCyQIHm+5niwbL54Mf3lv0/Ly4sZX9ayUBy0Jk
	 WPnMqxyFpeyqQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] fscrypt: Defensively clear dangling crypto_buf pointer
Date: Sat,  5 Dec 2026 21:50:45 -0800
Message-ID: <20261206055045.320196-1-ebiggers@kernel.org>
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

After fscrypt_name::crypto_buf.name is freed by fscrypt_free_filename()
or by the error path of fscrypt_setup_filename(), set it to NULL.

This doesn't matter for any current code.  However, this prevents double
frees from accidentally being introduced in the future, such as if
fscrypt_free_filename() is called after fscrypt_setup_filename() returns
an error.  In fact, btrfs_link() does exactly that; the only reason it's
benign currently is that btrfs encryption is not finished yet, so the
IS_ENCRYPTED() path never gets taken on btrfs.

Note: most calls to fscrypt_free_filename() are on a stack variable
that's going out of scope.  The NULL assignment gets optimized out from
those anyway.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/fname.c       | 2 +-
 include/linux/fscrypt.h | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/crypto/fname.c b/fs/crypto/fname.c
index d8c9d442c7fbb..be2a7e2b7e86d 100644
--- a/fs/crypto/fname.c
+++ b/fs/crypto/fname.c
@@ -407,7 +407,7 @@ int fscrypt_setup_filename(struct inode *dir, const struct qstr *iname,
 	return 0;
 
 errout:
-	kfree(fname->crypto_buf.name);
+	fscrypt_free_filename(fname);
 	return ret;
 }
 EXPORT_SYMBOL(fscrypt_setup_filename);
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index f6c462e70f01a..ecf825cafa6a7 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -421,6 +421,7 @@ int fscrypt_setup_filename(struct inode *inode, const struct qstr *iname,
 static inline void fscrypt_free_filename(struct fscrypt_name *fname)
 {
 	kfree(fname->crypto_buf.name);
+	fname->crypto_buf.name = NULL;
 }
 
 int fscrypt_fname_alloc_buffer(u32 max_encrypted_len,

base-commit: 481f4e477b715a5c4e3f4fe81551e0bb68007679
-- 
2.56.1

