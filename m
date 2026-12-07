Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613307;
	b=uJbot4vcM9ql2Yz3NROgKdFkAWZm50V1QrAm3R46JA9ulqvu5a7IpDY3C8Tq4uYrLAhJ
	 GgxmxYY7WCQPYbJVXs3+irB67iJv2R1Ng5sO2iKSE5m/ADmGiz+65WVk2EOwI1RnYSYMu
	 tWTas0r7RKywLaZ9TVnOE8L2ajM2DZaijOraIpHCcPYY1vK4suwbpfvm20Yg71F3gnH68
	 Y5kE2on0LHAexZXppkRURqqMlkQhtG3rjJgU8QMWSiAqAqE1XTgx/e2YtWg1QOhvaISAQ
	 y/oyzajkLascNqBsdfJt2AigyhYmt/meS1PFM08/IyXoJAxPP72iRBwp2MVCq7dVA8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VeljfC+yBFoZqkOp/8zbuJ6OOH174+A7kytqfJVrzi8=;
	b=DM9rtzP7B1aSzq4IFGu/vEyBObC+vQHm8LV+nVvyj3GUMCNcqOPaxJ+J05ZAc5FUOh3E
	 Kwoi3c66Yt5mZBkcOJ3O0DEyXKtH97P5owwzodAIzKdPN6xdRQzOOm/igHyxwRsrMo1ah
	 8SMap+x22wk4fwYIxl5a4Xgnne/TCM+eT8f2Co7sESriI88Xw6HsNj5X16XfdZEReC+2f
	 WyieHgCEbVk233Kn4E63ybN3npv3BbBTKVcFXAZUcuSt7B69I9WpQdtnnBZaiG0XCsMnf
	 Ue63nxZClxY8VIVVSKEeOxRfFqQoWYW1gy4xSwYN5QaeW/n0BxQVSh1AHqVzrFz3MoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eu27sDX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3C2606A31F
	for <linux-fscrypt@vger.kernel.org>; Mon,  7 Dec 2026 03:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eu27sDX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219D21F0093B;
	Mon,  7 Dec 2026 03:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613307;
	bh=VeljfC+yBFoZqkOp/8zbuJ6OOH174+A7kytqfJVrzi8=;
	h=From:To:Cc:Subject:Date;
	b=Eu27sDX4bexftUSOk+TRtbPHnNPq5PWNP1LVQFISDEg55KfTd5bRiFap+wC2mM2rA
	 t+5IYC0zN4sbejXAYOj9IwLEUI3hHDzia8iZ2KQ+H8ypkjqz8b2QRjEb1nDq+9sCEm
	 Bw26WDdBBMrjCQ5NXEH892ADDjGygzJIUQ2ebVbvVvBQD0KOqCNtjdrMK5Fny3EeQz
	 SFcr627RNdqaMRuLl8t9mGgyQjFXgJMmZYJFyeM6RaSfZ9qSxCF/YEOgMQScMhOt9B
	 h083ZQ8s0kBLu8RpgKMUGjyog6+ScqSgBkbjqdIH0mWHO4hGje9sTjF1k4gyf5xjqB
	 uounSNeq+e4dQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] fscrypt: Defensively check oname->len in fscrypt_fname_disk_to_usr()
Date: Sun,  6 Dec 2026 19:14:56 -0800
Message-ID: <20261207031456.91592-1-ebiggers@kernel.org>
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

fscrypt_fname_disk_to_usr() assumes that its caller provided an output
buffer of sufficient size.  While all current callers (except ext4's
dx_show_leaf() which is debugging code not built into the binary)
satisfy this precondition, add defensive checks to enforce it.

Also update the dst_sg initialization to use iname->len rather than
oname->len, matching the length actually decrypted.  This doesn't change
behavior, but it avoids an edge case in crypto_skcipher.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/fname.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/fs/crypto/fname.c b/fs/crypto/fname.c
index be2a7e2b7e86d..bac63df0e1bf8 100644
--- a/fs/crypto/fname.c
+++ b/fs/crypto/fname.c
@@ -124,8 +124,9 @@ EXPORT_SYMBOL_GPL(fscrypt_fname_encrypt);
  * @inode: inode of the parent directory (for regular filenames)
  *	   or of the symlink (for symlink targets)
  * @iname: the encrypted filename to decrypt
- * @oname: (output) the decrypted filename.  The caller must have allocated
- *	   enough space for this, e.g. using fscrypt_fname_alloc_buffer().
+ * @oname: output buffer for the decrypted filename.  Its size, @oname->len,
+ *	   must be at least @iname->len.  On success, @oname->len is set to the
+ *	   actual length of the decrypted filename.
  *
  * Return: 0 on success, -errno on failure
  */
@@ -140,13 +141,16 @@ static int fname_decrypt(const struct inode *inode,
 	struct scatterlist src_sg, dst_sg;
 	int err;
 
+	if (WARN_ON_ONCE(oname->len < iname->len))
+		return -ENOBUFS;
+
 	fscrypt_generate_iv(&iv, 0, ci);
 
 	skcipher_request_set_callback(
 		req, CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
 		NULL, NULL);
 	sg_init_one(&src_sg, iname->name, iname->len);
-	sg_init_one(&dst_sg, oname->name, oname->len);
+	sg_init_one(&dst_sg, oname->name, iname->len);
 	skcipher_request_set_crypt(req, &src_sg, &dst_sg, iname->len, &iv);
 	err = crypto_skcipher_decrypt(req);
 	if (err) {
@@ -250,8 +254,12 @@ EXPORT_SYMBOL(fscrypt_fname_free_buffer);
  * @iname: encrypted filename to convert.  May also be "." or "..", which
  *	   aren't actually encrypted.
  * @oname: output buffer for the user-presentable filename.  The caller must
- *	   have allocated enough space for this, e.g. using
- *	   fscrypt_fname_alloc_buffer().
+ *	   have allocated @oname->name and set @oname->len to its size.  If the
+ *	   inode's encryption key is known to have already been set up, then
+ *	   @iname->len bytes suffices; otherwise, max(@iname->len, NAME_MAX)
+ *	   bytes suffices (preferably just use fscrypt_fname_alloc_buffer()).
+ *	   On success, the user-presentable filename (not NUL-terminated) is
+ *	   written to @oname->name, and @oname->len is set to its actual length.
  *
  * If the key is available, we'll decrypt the disk name.  Otherwise, we'll
  * encode it for presentation in fscrypt_nokey_name format.
@@ -269,6 +277,8 @@ int fscrypt_fname_disk_to_usr(const struct inode *inode,
 	u32 size; /* size of the unencoded no-key name */
 
 	if (fscrypt_is_dot_dotdot(&qname)) {
+		if (WARN_ON_ONCE(oname->len < iname->len))
+			return -ENOBUFS;
 		oname->name[0] = '.';
 		oname->name[iname->len - 1] = '.';
 		oname->len = iname->len;
@@ -305,6 +315,8 @@ int fscrypt_fname_disk_to_usr(const struct inode *inode,
 		       nokey_name.sha256);
 		size = FSCRYPT_NOKEY_NAME_MAX;
 	}
+	if (WARN_ON_ONCE(oname->len < BASE64_CHARS(size)))
+		return -ENOBUFS;
 	oname->len = base64_encode((const u8 *)&nokey_name, size,
 				   oname->name, false, BASE64_URLSAFE);
 	return 0;

base-commit: 922335a27f332d2576a08c8befa17643b3521050
-- 
2.98.0.rc0.2.g460126620f

