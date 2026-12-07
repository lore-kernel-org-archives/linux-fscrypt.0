Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607682;
	b=XOOj2wj1tukHcT5OtumBWvuy5zF2X22p/sb9x2TNusPpDi/8wLQSFnB2l7XJ+S4c1Use
	 N1KKTGo1Bvf+YU6XU7PKWJ1KWDry23LzEPM/rNUORUs++n/lvtR2zzea+8mtRVPnQK/bL
	 bh5IQxwKdfhTlsbS8pywryMda1jMWbpzqGAoLjaoHFT0tHpx0ozb3QD9MNTFD1iP/mlm2
	 lPBl5NEcXXHFSLHdxT23sZaETsLHgKPAdQLKsXYoQhvV4dNHdAhvSv5zIMKXcSq/5nV6E
	 546qf+/YHexDs5Ou1hrTL5fWUCfQShuBZWqwdgSE+iBbsXbUR62ItC0IUGO8XmLICOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TYsHs0rQeAoaka4Mg5u/pxEFfJmheNsF7lXt2wILrC0=;
	b=lm/r/1dytblZuOJKC0nfEQyhGYc5ezSt81TZcNqEHQkJrHuYv52DKMvX2DJsEx57DtRv
	 ZuKHiRRA6rvJ6One0c3VEXuYKRMWkJ1n9Rty90MPLtQ30pqOEN0H9I+UL4xJffaHEEDm8
	 G9HVsy+efeEnXPAELroDmaXFRZOKjhjbtJOtOpL1wpbM9Kje+dxEv7jbtsPuz70gguva0
	 QWGnrDqPWwFmiiFEDmpTDA853/fDaSmBbaOLPGe7i/3QHE9ij70Pk5R5nnaDx3MuRrMIV
	 lvMRlYVzS1rkFgjWOAg56UsXljTtn06n6DPsHzVaW/Yml3Kl8VVCXQ0JAYGUURUwI7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9zz9F8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCA9606A31F;
	Mon,  7 Dec 2026 01:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9zz9F8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5401F00A10;
	Mon,  7 Dec 2026 01:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607682;
	bh=TYsHs0rQeAoaka4Mg5u/pxEFfJmheNsF7lXt2wILrC0=;
	h=From:To:Cc:Subject:Date;
	b=U9zz9F8Ryb/HIympooRPWMEP+vq75HFoc91yGK8TryIq0rdw7Z+2MXAyRkaoRKW4s
	 y5UE4VvabktXXoFb+OL3XAO3Aw9c4AaJfwl6ZS1/oMY9/+n6HnBz2YeYEVb+4yFRSu
	 EmGLR5xk3ZKeouh20xY459Mn/800scEDvFZeQ2Ng304+6S3HwW2oYZeEUDfA/pRbsH
	 +0OEZon8jMztHUxXmpF97g2Zob2XdcsuINtCwFuXexf45he4wuuP5yi3Lw896TiOc/
	 8qOh4kzTjZ8EL3IxXW+/f6BbkDe9Y1RHr/Z1idI5qNd4aHDlhJXzWIKAM9qpJgRuph
	 DH5WdFdWSvUnw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] fscrypt: Don't allow test_dummy_encryption to create v1 casefolded dirs
Date: Sun,  6 Dec 2026 17:40:39 -0800
Message-ID: <20261207014039.68041-1-ebiggers@kernel.org>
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

Directories that are encrypted with a v1 encryption policy cannot be
casefolded.

Normally, that's already enforced:

- FS_IOC_SET_ENCRYPTION_POLICY fails if it's used to try to set a v1
  encryption policy on a casefolded directory.

- FS_IOC_SETFLAGS fails if it's used to try to enable casefolding on a
  directory encrypted with a v1 encryption policy.

However, the "test_dummy_encryption=v1" mount option bypasses the above
checks.  With test_dummy_encryption, all new files, directories, and
symlinks on the filesystem get automatically encrypted using the test
dummy policy.  If a subdirectory is created in a pre-existing
unencrypted casefolded directory, the resulting subdirectory inherits
both the casefolded flag and the test dummy v1 policy.

That makes the 'WARN_ON_ONCE(!ci->ci_dirhash_key_initialized);' in
fscrypt_fname_siphash() reachable.  (SipHash is also done with an
all-zeroes key instead of a key derived from the test dummy key.)

Of course, this only matters if the test_dummy_encryption mount option
is used.  That option is only for testing and isn't used in production.

Nevertheless, fix it by rejecting this combination in
fscrypt_prepare_new_inode().

Fixes: aa408f835d02 ("fscrypt: derive dirhash key for casefolded directories")
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/keysetup.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/crypto/keysetup.c b/fs/crypto/keysetup.c
index 1b64eb12ea3e4..37ca45f27c553 100644
--- a/fs/crypto/keysetup.c
+++ b/fs/crypto/keysetup.c
@@ -754,6 +754,7 @@ int fscrypt_prepare_new_inode(struct inode *dir, struct inode *inode,
 {
 	const union fscrypt_policy *policy;
 	u8 nonce[FSCRYPT_FILE_NONCE_SIZE];
+	bool need_dirhash_key;
 
 	policy = fscrypt_policy_to_inherit(dir);
 	if (policy == NULL)
@@ -776,12 +777,24 @@ int fscrypt_prepare_new_inode(struct inode *dir, struct inode *inode,
 	    !S_ISLNK(inode->i_mode))
 		return 0;
 
+	need_dirhash_key = IS_CASEFOLDED(dir) && S_ISDIR(inode->i_mode);
+
+	if (need_dirhash_key && policy->version == FSCRYPT_POLICY_V1) {
+		/*
+		 * Normally this case was already rejected.  However,
+		 * "test_dummy_encryption=v1" bypasses the normal checks.
+		 */
+		fscrypt_warn(
+			dir,
+			"v1 policies can't be used on casefolded directories");
+		return -EINVAL;
+	}
+
 	*encrypt_ret = true;
 
 	get_random_bytes(nonce, FSCRYPT_FILE_NONCE_SIZE);
 	return fscrypt_setup_encryption_info(inode, policy, nonce,
-					     IS_CASEFOLDED(dir) &&
-					     S_ISDIR(inode->i_mode));
+					     need_dirhash_key);
 }
 EXPORT_SYMBOL_GPL(fscrypt_prepare_new_inode);
 

base-commit: 922335a27f332d2576a08c8befa17643b3521050
-- 
2.98.0.rc0.2.g460126620f

