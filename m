Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992917;
	b=vFLm5IDuroJcAe1gDhHycMkijd3tUiA9o95fkeXqLX7qXOsJG5Y/T2Xy5Og9MkajNgyp
	 TzYz/DYicwUAlJaJRyNnFOaOVK3wZsdg0RNAgOd44iVrRAO8VfDrO6rRHeP6+oZ1b5kKr
	 vfWuYqHUMsYFP5S+nH6JilY4vGbsE6vWaGK5SZREgipaTusqjtp7TWpl7x+jT0dP28G6E
	 gWKlXH1OFj7eeKXauew3mOf4N0ElI9fVQn1Bu6CHTOOCYFQL0bkwp+mICy60aSvXQrGK9
	 9chXdWN/5E/w2qnnbABI0C+38KajgZ15MhXnA/iVb+CLACiR07KEfpn/DSxkcHOoeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992917;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=;
	b=X1Wuzj5CHOO6tpcJWmU/zRwjc3BvRiMmQEUStEWXhNiirN5VjE41ObOO0CSPQJyZND0E
	 bc9x3mFifWIYY0O6wCOUmkOdNbFh0XPc3zUXKuuJ88ZkDOszM6ylpgsTBpnRzGVkMXIRo
	 lcssDbgJoTa18VQBqxuLP3r/ZjR/olhrXGULJyxHauiq+Vghgd96nfq23CmBhKrQOdJZs
	 uRAiQa55PkbJNOsb9dncy9OapjYaaJwXtphLlm7/ok9AObd5cjKORAUUaOyP2Mbr+84wk
	 wTq4qEDR7ss7vWgaYl/ja7S73OlTIzmPQgu7CSqKpQ0GHegL76BAhVqdwug/2mwof9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IywFrhOY;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IywFrhOY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDAC606A31D;
	Fri, 11 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IywFrhOY;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IywFrhOY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 921D61FD30;
	Fri, 11 Dec 2026 12:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796992914; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=;
	b=IywFrhOYoGt4BwFzTYbFEcL2KqXNfIa4ExaTeGpKmOUURXEa4ncn4DQcqBsIFQ0CHStDxr
	pxM7KfKebsWBaJsac2UWLQRqH6f7neOtpGj5E31nJkwcRWGYOcC9V9+Vx8O8U2NRQnfvXX
	vAV7WV5hR25+zQx1UeFBjyJASApi3eA=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796992914; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=;
	b=IywFrhOYoGt4BwFzTYbFEcL2KqXNfIa4ExaTeGpKmOUURXEa4ncn4DQcqBsIFQ0CHStDxr
	pxM7KfKebsWBaJsac2UWLQRqH6f7neOtpGj5E31nJkwcRWGYOcC9V9+Vx8O8U2NRQnfvXX
	vAV7WV5hR25+zQx1UeFBjyJASApi3eA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5BA5F134B2;
	Fri, 11 Dec 2026 12:41:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id pF7rDJLvG2uEFgAAD6G6ig
	(envelope-from <neelx@suse.com>); Fri, 11 Dec 2026 12:41:54 +0000
From: Daniel Vacek <neelx@suse.com>
To: Eric Biggers <ebiggers@kernel.org>,
	linux-fscrypt@vger.kernel.org
Cc: Daniel Vacek <neelx@suse.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH] fscrypt: Don't limit filesystem to 8 devices
Date: Fri, 11 Dec 2026 13:41:33 +0100
Message-ID: <20261211124133.758578-1-neelx@suse.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

When a blk_crypto_key starts being used or is evicted, fs/crypto/ calls
fscrypt_get_devices() to get the filesystem's list of block devices,
then iterates over them and calls blk_crypto_start_using_key() or
blk_crypto_evict_key() on each one.

Currently, the block device pointers are placed in a fixed stack array
of 8.  This will be a limitation for btrfs implementation which may
use more than 8 devices.

Instead, let the filesystems iterate over their block devices and call
the given functions themselves.

Signed-off-by: Daniel Vacek <neelx@suse.com>
---
To: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net
---
 fs/crypto/block.c       | 59 +++++++++++++++++++++++------------------
 fs/f2fs/super.c         | 31 +++++++++-------------
 include/linux/fscrypt.h | 21 ++++++++-------
 3 files changed, 57 insertions(+), 54 deletions(-)

diff --git a/fs/crypto/block.c b/fs/crypto/block.c
index 67df7cdbacaa..c181b05bb6a2 100644
--- a/fs/crypto/block.c
+++ b/fs/crypto/block.c
@@ -22,16 +22,6 @@
 
 #include "fscrypt_private.h"
 
-static unsigned int
-fscrypt_get_devices(struct super_block *sb,
-		    struct block_device *devs[FSCRYPT_MAX_DEVICES])
-{
-	if (sb->s_cop->get_devices)
-		return sb->s_cop->get_devices(sb, devs);
-	devs[0] = sb->s_bdev;
-	return 1;
-}
-
 static unsigned int fscrypt_get_dun_bytes(const struct fscrypt_inode_info *ci)
 {
 	const struct super_block *sb = ci->ci_inode->i_sb;
@@ -75,6 +65,37 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
 	}
 }
 
+static int fscrypt_for_devices(struct super_block *sb,
+			       const struct blk_crypto_key *blk_key,
+			       struct fscrypt_mode *mode,
+			       fscrypt_device_key_func device_key_func)
+{
+	if (sb->s_cop->for_devices)
+		return sb->s_cop->for_devices(sb, blk_key, mode, device_key_func);
+	return device_key_func(sb->s_bdev, blk_key, mode);
+}
+
+static int fscrypt_start_using_key(struct block_device *dev,
+				   const struct blk_crypto_key *blk_key,
+				   void *mode)
+{
+	int err = blk_crypto_start_using_key(dev, blk_key);
+
+	if (err)
+		return err;
+
+	fscrypt_log_blk_crypto_impl(mode, dev, blk_key);
+	return 0;
+}
+
+static int fscrypt_evict_key(struct block_device *dev,
+			     const struct blk_crypto_key *blk_key,
+			     void *mode)
+{
+	blk_crypto_evict_key(dev, blk_key);
+	return 0;
+}
+
 int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 				     const u8 *key_bytes, size_t key_size,
 				     bool is_hw_wrapped,
@@ -87,9 +108,6 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	enum blk_crypto_key_type key_type = is_hw_wrapped ?
 		BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
 	struct blk_crypto_key *blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
 	int err;
 
 	if (is_hw_wrapped && !inlinecrypt) {
@@ -118,13 +136,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	}
 
 	/* Start using blk-crypto on all the filesystem's block devices. */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++) {
-		err = blk_crypto_start_using_key(devs[i], blk_key);
-		if (err)
-			break;
-		fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
-	}
+	err = fscrypt_for_devices(sb, blk_key, mode, fscrypt_start_using_key);
 	if (err) {
 		if (err == -EOPNOTSUPP && is_hw_wrapped)
 			fscrypt_err(
@@ -148,9 +160,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 				      struct fscrypt_prepared_key *prep_key)
 {
 	struct blk_crypto_key *blk_key = prep_key->blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
 
 	if (!blk_key)
 		return;
@@ -159,9 +168,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 	 * Evict the key from all the filesystem's block devices.
 	 * This *must* be done before the key is freed.
 	 */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++)
-		blk_crypto_evict_key(devs[i], blk_key);
+	fscrypt_for_devices(sb, blk_key, NULL, fscrypt_evict_key);
 
 	kfree_sensitive(blk_key);
 }
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc2..078f9a006069 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3853,27 +3853,22 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
 	return true;
 }
 
-static unsigned int
-f2fs_get_devices(struct super_block *sb,
-		 struct block_device *devs[FSCRYPT_MAX_DEVICES])
+static int
+f2fs_for_devices(struct super_block *sb,
+		 const struct blk_crypto_key *blk_key,
+		 void *mode,
+		 fscrypt_device_key_func device_key_func)
 {
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
-	int ndevs;
-	int i;
-
-	static_assert(MAX_DEVICES <= FSCRYPT_MAX_DEVICES);
+	int i, err;
 
-	if (!f2fs_is_multi_device(sbi)) {
-		devs[0] = sb->s_bdev;
-		return 1;
-	}
-	ndevs = sbi->s_ndevs;
-	if (WARN_ON_ONCE(ndevs > FSCRYPT_MAX_DEVICES))
-		ndevs = FSCRYPT_MAX_DEVICES;
+	if (!f2fs_is_multi_device(sbi))
+		return device_key_func(sb->s_bdev, blk_key, mode);
 
-	for (i = 0; i < ndevs; i++)
-		devs[i] = FDEV(i).bdev;
-	return ndevs;
+	for (i = 0; i < sbi->s_ndevs; i++)
+		if ((err = device_key_func(FDEV(i).bdev, blk_key, mode)))
+			return err;
+	return 0;
 }
 
 static const struct fscrypt_operations f2fs_cryptops = {
@@ -3888,7 +3883,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
 	.get_dummy_policy	= f2fs_get_dummy_policy,
 	.empty_dir		= f2fs_empty_dir,
 	.has_stable_inodes	= f2fs_has_stable_inodes,
-	.get_devices		= f2fs_get_devices,
+	.for_devices		= f2fs_for_devices,
 };
 #endif /* CONFIG_FS_ENCRYPTION */
 
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index ecf825cafa6a..815fcef50914 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -52,11 +52,12 @@ struct fscrypt_name {
 /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
 #define FSCRYPT_SET_CONTEXT_MAX_SIZE	40
 
-/* Maximum supported number of block devices per filesystem */
-#define FSCRYPT_MAX_DEVICES	8
-
 #ifdef CONFIG_FS_ENCRYPTION
 
+typedef int (*fscrypt_device_key_func)(struct block_device *dev,
+				       const struct blk_crypto_key *blk_key,
+				       void *mode);
+
 /* Crypto operations for filesystems */
 struct fscrypt_operations {
 	/*
@@ -181,20 +182,20 @@ struct fscrypt_operations {
 	bool (*has_stable_inodes)(struct super_block *sb);
 
 	/*
-	 * Retrieve the list of block devices to which the filesystem may write
-	 * encrypted file contents.
-	 *
-	 * This writes the block_device pointers to @devs and returns the count
-	 * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
+	 * Walk the list of block devices to which the filesystem may write
+	 * encrypted file contents and call the given function on each such
+	 * a device.
 	 *
 	 * If the filesystem is block-based and can use multiple block devices
 	 * (other than block devices that aren't used for encrypted file
 	 * contents, such as external journal devices), then it must implement
 	 * this function.  Otherwise it's not needed.
 	 */
-	unsigned int (*get_devices)(
+	int (*for_devices)(
 		struct super_block *sb,
-		struct block_device *devs[FSCRYPT_MAX_DEVICES]);
+		const struct blk_crypto_key *blk_key,
+		void *mode,
+		fscrypt_device_key_func device_key_func);
 };
 
 int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
-- 
2.53.0

