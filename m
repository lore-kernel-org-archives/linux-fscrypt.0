Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003694;
	b=lpCS2qXUg6bFfujoLxozjmT5Fwk87XRLjUP/0Zixzg6vKThrTUC3EG/PaM9YEQBVREZr
	 QJAPELoJcnwT84I34SMSl/xZqwKhE2zwLdqGdiY3EJ0tgQ64oRtFuWHNfNIV7M8oFwOMt
	 OF0ibIsOtlRauwsk4nchBDJj3xoQ29jlKiUE7gAY7PrhUiarIyz9ZPAG+3wGIxdy78dEI
	 ED/E71EX1e8YHGosSNZLwyGfrQeenXO3b68YtPisToPnnCk7Dd/6L+Gz1VkVJ7nlczWkD
	 wPAVJpK42JMqYfAg1+Xo09WjVml1SVDXIpTEZ+Ic7q//PY6jRNXFeM9Tegq/Q/TiBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003694;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=;
	b=jbTortqyswmBVyoLiR8SC2gDS8MWdjCzEHsSL8GCo+CxpEz5cXcryuj2CZ3eOOi5BweU
	 nJ8OdUww4uSdMcMI/llSGChP8ta1JuKqSEe7wl9gZXM1h+P0PCODqRO3ToCLRMJH+LuWU
	 fMYnaBePgmurJihJh2vlpApwVtikkVJX+mGLZ6N2wrGxFBmXqO1Gi92hrvxqVmB6/JYHF
	 e6VW3XXAUr9vljfctATQm2QDv6dR7CKiMBrHd0KX+QqpbyIIcSeAvt0iA5sL0eCChbfHG
	 zBkfiHW7wgb+5n8GMnFU0ZnzgazD/HHZkDwT/qAZBWSA8hU3zx8u/LrllaSFSmBMkqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gnR3lpOQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gnR3lpOQ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1E7606A31A;
	Fri, 11 Dec 2026 15:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gnR3lpOQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gnR3lpOQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 480541F7E6;
	Fri, 11 Dec 2026 15:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797003692; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=;
	b=gnR3lpOQbPHtTnXRWVZ4HgeabxUCOAfy5vWA7HLd31w77ve8UQ7X86M81S2fwoYwDh1VGd
	B8I/MWBgg15QIZuARSXmVwEdvNMOyk9t35QTd1TQJZa+dXGFlnLb9rkFV4u+abIt++YdHi
	67vXrk+PA9CuXC0kf7oITMfg9fI+KTo=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=gnR3lpOQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797003692; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=;
	b=gnR3lpOQbPHtTnXRWVZ4HgeabxUCOAfy5vWA7HLd31w77ve8UQ7X86M81S2fwoYwDh1VGd
	B8I/MWBgg15QIZuARSXmVwEdvNMOyk9t35QTd1TQJZa+dXGFlnLb9rkFV4u+abIt++YdHi
	67vXrk+PA9CuXC0kf7oITMfg9fI+KTo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0FCA0132C9;
	Fri, 11 Dec 2026 15:41:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id nGNpLqsZHGsjYQAAD6G6ig
	(envelope-from <neelx@suse.com>); Fri, 11 Dec 2026 15:41:31 +0000
From: Daniel Vacek <neelx@suse.com>
To: Eric Biggers <ebiggers@kernel.org>,
	linux-fscrypt@vger.kernel.org
Cc: Daniel Vacek <neelx@suse.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
Date: Fri, 11 Dec 2026 16:40:59 +0100
Message-ID: <20261211154059.778777-1-neelx@suse.com>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	URIBL_BLOCKED(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_FIVE(0.00)[6];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 480541F7E6
X-Spam-Flag: NO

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
 fs/crypto/block.c       | 65 ++++++++++++++++++++++++-----------------
 fs/f2fs/super.c         | 30 ++++++++-----------
 include/linux/fscrypt.h | 22 +++++++-------
 3 files changed, 63 insertions(+), 54 deletions(-)

diff --git a/fs/crypto/block.c b/fs/crypto/block.c
index 67df7cdbacaa..f953d859e3cf 100644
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
@@ -75,6 +65,40 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
 	}
 }
 
+static int fscrypt_for_devices(struct super_block *sb,
+			       fscrypt_device_key_func device_key_func,
+			       const void *args)
+{
+	if (sb->s_cop->for_devices)
+		return sb->s_cop->for_devices(sb, device_key_func, args);
+	return device_key_func(sb->s_bdev, args);
+}
+
+struct fscrypt_start_using_key_args {
+	const struct blk_crypto_key *blk_key;
+	struct fscrypt_mode *mode;
+};
+
+static int fscrypt_start_using_key(struct block_device *dev,
+				   const void *args)
+{
+	const struct fscrypt_start_using_key_args *my = args;
+	int err = blk_crypto_start_using_key(dev, my->blk_key);
+
+	if (err)
+		return err;
+
+	fscrypt_log_blk_crypto_impl(my->mode, dev, my->blk_key);
+	return 0;
+}
+
+static int fscrypt_evict_key(struct block_device *dev,
+			     const void *blk_key)
+{
+	blk_crypto_evict_key(dev, blk_key);
+	return 0;
+}
+
 int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 				     const u8 *key_bytes, size_t key_size,
 				     bool is_hw_wrapped,
@@ -87,9 +111,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	enum blk_crypto_key_type key_type = is_hw_wrapped ?
 		BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
 	struct blk_crypto_key *blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
+	struct fscrypt_start_using_key_args args;
 	int err;
 
 	if (is_hw_wrapped && !inlinecrypt) {
@@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	}
 
 	/* Start using blk-crypto on all the filesystem's block devices. */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++) {
-		err = blk_crypto_start_using_key(devs[i], blk_key);
-		if (err)
-			break;
-		fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
-	}
+	args.blk_key	= blk_key;
+	args.mode	= mode;
+	err = fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
 	if (err) {
 		if (err == -EOPNOTSUPP && is_hw_wrapped)
 			fscrypt_err(
@@ -148,9 +166,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 				      struct fscrypt_prepared_key *prep_key)
 {
 	struct blk_crypto_key *blk_key = prep_key->blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
 
 	if (!blk_key)
 		return;
@@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 	 * Evict the key from all the filesystem's block devices.
 	 * This *must* be done before the key is freed.
 	 */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++)
-		blk_crypto_evict_key(devs[i], blk_key);
+	fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
 
 	kfree_sensitive(blk_key);
 }
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc2..c1a1ca83a7ca 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3853,27 +3853,21 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
 	return true;
 }
 
-static unsigned int
-f2fs_get_devices(struct super_block *sb,
-		 struct block_device *devs[FSCRYPT_MAX_DEVICES])
+static int
+f2fs_for_devices(struct super_block *sb,
+		 fscrypt_device_key_func device_key_func,
+		 const void *args)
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
+		return device_key_func(sb->s_bdev, args);
 
-	for (i = 0; i < ndevs; i++)
-		devs[i] = FDEV(i).bdev;
-	return ndevs;
+	for (i = 0; i < sbi->s_ndevs; i++)
+		if ((err = device_key_func(FDEV(i).bdev, args)))
+			return err;
+	return 0;
 }
 
 static const struct fscrypt_operations f2fs_cryptops = {
@@ -3888,7 +3882,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
 	.get_dummy_policy	= f2fs_get_dummy_policy,
 	.empty_dir		= f2fs_empty_dir,
 	.has_stable_inodes	= f2fs_has_stable_inodes,
-	.get_devices		= f2fs_get_devices,
+	.for_devices		= f2fs_for_devices,
 };
 #endif /* CONFIG_FS_ENCRYPTION */
 
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index ecf825cafa6a..004d924f8e5d 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -52,11 +52,11 @@ struct fscrypt_name {
 /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
 #define FSCRYPT_SET_CONTEXT_MAX_SIZE	40
 
-/* Maximum supported number of block devices per filesystem */
-#define FSCRYPT_MAX_DEVICES	8
-
 #ifdef CONFIG_FS_ENCRYPTION
 
+typedef int (*fscrypt_device_key_func)(struct block_device *dev,
+				       const void *args);
+
 /* Crypto operations for filesystems */
 struct fscrypt_operations {
 	/*
@@ -181,20 +181,22 @@ struct fscrypt_operations {
 	bool (*has_stable_inodes)(struct super_block *sb);
 
 	/*
-	 * Retrieve the list of block devices to which the filesystem may write
-	 * encrypted file contents.
-	 *
-	 * This writes the block_device pointers to @devs and returns the count
-	 * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
+	 * Walk the list of block devices to which the filesystem may write
+	 * encrypted file contents and call the given function on each such
+	 * a device.  The given device_key_func() may possibly sleep so any
+	 * for_devices() implementation should call it from preemptible context.
+	 * for_devices() should also return and pass with the first error
+	 * from the device_key_func().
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
+		fscrypt_device_key_func device_key_func,
+		const void *args);
 };
 
 int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
-- 
2.53.0

