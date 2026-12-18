Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595545;
	b=CH48clDWjB7SiE2RbeGcpSoChTdUsJV8sAjLkjxkLOIq3xaD0RltdaZpPwH3UTws3qhA
	 OxbC5f3kU/vklOyptdqorpmdJsKhzC5CkXR6hQlvqh1do8drGdpy80Vx1/q6zCxH1NHC/
	 789bP5TUsqTSodQIe/OrqTlGq6grNIAETOHDBjD9t74OAqygkP7xgFETnJX4XIQ4fhScS
	 J6GcfeX8xA/xjesuK2WqekrOV6xmoc/J6HfvIeCpSci7rZxCWknKhfPCPA8NN4f5BZvN4
	 5hxqRqWDZFnwiaVspkirFnqdcnKdSTJDUiDiEyMx91CQNKDiupc0+HqgIDB2iwZm0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5/jk4VrHNYeJBgTXiwmjIV+Dp0o2R6pstIK9WAQJxuU=;
	b=n3nvD0AsAa3h8QCdFIZc9vFQ43zpsIbdt5SMt+zl1ZQSuUpUw40PCBbmkWzDt3ZYx1Hi
	 9B6jisvPQHSS9P1WcP4gmy60GJMZ9OFto/ZvYVNzQLXXGYP7kjMwpiY1trrXZxWMpFsEw
	 WnqHiLReXotK1kJjwLfeD4/2Fkxy7tQK4WaubL3iGdE4tCmyYg0R3QD6oxC7hB8zn26dF
	 zmwpFPdbzQTo1uxM/v2UcAFGS6bhp37U9b9SHAYayI5skU+nw5ueLmiVa/eaoAOIYaJ9K
	 StxwhvRpAt8exua5rzRBuwbtCLLYon/oitfSfhygHizxMh+fOrJJlprJ3TXqJMYSkJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjjBwWdy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF7F606A33B;
	Fri, 18 Dec 2026 12:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjjBwWdy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3613E1F000DB;
	Fri, 18 Dec 2026 12:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595545;
	bh=5/jk4VrHNYeJBgTXiwmjIV+Dp0o2R6pstIK9WAQJxuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RjjBwWdy0mkfSOMBJ1wDlFMBffJENcDNAI6I5pCHEgisv7lZm3+8kEtn4r5/5TVIH
	 mpC2ViPUQEJ8yAv+r0LNhcMaly3OB4j0wZxkeUokQ6LxNpzyRs1v44MutFmtFqLz/p
	 BU7gfrLH0q4CFbOqW5kkvVsNXqLGL2URxeNanX1f2I8Lw/QGiWtjWRg/54trVC1bpl
	 3w+WXTAh2iUZc5GFoVGabFXTeeV35X5YYwNWHTvkV986D5HK8ybfNiXvAxPlseKib6
	 SoaG6/hcZU5YM1ioOcTClTRhCWIZE11tzlSKP3ENRHHIULVJZQ79s1lGZdb9QPGJM8
	 c/GvhvYUrrb2g==
From: Chao Yu <chao@kernel.org>
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-mtd@lists.infradead.org,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] fscrypt: don't report errors as policy violation in permitted context check
Date: Fri, 18 Dec 2026 12:05:35 +0000
Message-ID: <20261218120533.2866891-4-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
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

From: Chao Yu <chao@kernel.org>

fscrypt_has_permitted_context() falls back to "forbidden" if it fails to
retrieve encryption context of parent or child, e.g. due to -ENOMEM, then
its callers, e.g. fscrypt_file_open() and ->lookup() of filesystems, will
warn "Inconsistent encryption context" and return -EPERM, so a transient
memory allocation failure will be reported as a permanent encryption policy
violation to userspace.

It was found by f2fs consistency test w/ memory allocation fault injection:

F2FS-fs (vdd): inject slab alloc in f2fs_kmem_cache_alloc of f2fs_get_context+0x28/0x34
fscrypt (vdd, inode 29): Error -12 getting encryption context
F2FS-fs (vdd): Inconsistent encryption contexts: 28/29

Failed to open /mnt/f2fs/atomic_dir/encrypt/f2fs_io/rabort_94.dat: Operation not permitted

Let's introduce fscrypt_check_permitted_context() which returns 0 if
permitted, -EPERM if forbidden, or another -errno code on error, and
convert all callers to it, so that they only warn on and report a real
policy violation, and propagate the real error otherwise.  Access is still
denied on any error:

- fscrypt_file_open(), ->lookup() of ext4/f2fs/ubifs, and
  ceph_atomic_open() return the error, and only warn on -EPERM.
- __fscrypt_prepare_link() and __fscrypt_prepare_rename() map -EPERM to
  -EXDEV as before, and return other errors as is rather than -EXDEV,
  which would make userspace, e.g. mv(1), fall back to copy + unlink.

Return value of the check for each case:

  case                                          before      after
  ----------------------------------------------------------------
  unencrypted child in encrypted parent         forbidden   -EPERM
  error getting context/policy, e.g. -ENOMEM    forbidden   error
  both have unrecognized policy                 permitted   0
  only one has unrecognized policy              forbidden   -EPERM
  different policies                            forbidden   -EPERM
  same policy                                   permitted   0

Remove fscrypt_has_permitted_context() since it has no user any more.

Cc: stable@vger.kernel.org
Fixes: 9bd8212f981e ("ext4 crypto: add encryption policy and password salt support")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/ceph/file.c          | 17 +++++++++-------
 fs/crypto/hooks.c       | 38 +++++++++++++++++++---------------
 fs/crypto/policy.c      | 45 ++++++++++++++++++++++++-----------------
 fs/ext4/namei.c         | 18 ++++++++++-------
 fs/f2fs/namei.c         | 15 ++++++++------
 fs/ubifs/dir.c          | 15 ++++++++------
 include/linux/fscrypt.h |  8 ++++----
 7 files changed, 92 insertions(+), 64 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 49b6e66d2577..2e8c0ff3f2c1 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -987,13 +987,16 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 		doutc(cl, "finish_no_open on dn %p\n", dn);
 		err = finish_no_open(file, dn);
 	} else {
-		if (IS_ENCRYPTED(dir) &&
-		    !fscrypt_has_permitted_context(dir, d_inode(dentry))) {
-			pr_warn_client(cl,
-				"Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
-				ceph_vinop(dir), ceph_vinop(d_inode(dentry)));
-			err = -EPERM;
-			goto out_req;
+		if (IS_ENCRYPTED(dir)) {
+			err = fscrypt_check_permitted_context(dir,
+							d_inode(dentry));
+			if (err) {
+				if (err == -EPERM)
+					pr_warn_client(cl,
+						"Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
+						ceph_vinop(dir), ceph_vinop(d_inode(dentry)));
+				goto out_req;
+			}
 		}
 
 		doutc(cl, "finish_open on dn %p\n", dn);
diff --git a/fs/crypto/hooks.c b/fs/crypto/hooks.c
index 149498bdab94..599f6bccd557 100644
--- a/fs/crypto/hooks.c
+++ b/fs/crypto/hooks.c
@@ -69,12 +69,11 @@ int fscrypt_file_open(struct inode *inode, struct file *filp)
 	rcu_read_unlock();
 
 	dentry_parent = dget_parent(dentry);
-	if (!fscrypt_has_permitted_context(d_inode(dentry_parent), inode)) {
+	err = fscrypt_check_permitted_context(d_inode(dentry_parent), inode);
+	if (err == -EPERM)
 		fscrypt_warn(inode,
 			     "Inconsistent encryption context (parent directory: %llu)",
 			     d_inode(dentry_parent)->i_ino);
-		err = -EPERM;
-	}
 	dput(dentry_parent);
 	return err;
 }
@@ -83,6 +82,8 @@ EXPORT_SYMBOL_GPL(fscrypt_file_open);
 int __fscrypt_prepare_link(struct inode *inode, struct inode *dir,
 			   struct dentry *dentry)
 {
+	int err;
+
 	if (fscrypt_is_nokey_name(dentry))
 		return -ENOKEY;
 	/*
@@ -90,10 +91,10 @@ int __fscrypt_prepare_link(struct inode *inode, struct inode *dir,
 	 * available, as it's implied by the dentry not being a no-key name.
 	 */
 
-	if (!fscrypt_has_permitted_context(dir, inode))
+	err = fscrypt_check_permitted_context(dir, inode);
+	if (err == -EPERM)
 		return -EXDEV;
-
-	return 0;
+	return err;
 }
 EXPORT_SYMBOL_GPL(__fscrypt_prepare_link);
 
@@ -101,6 +102,8 @@ int __fscrypt_prepare_rename(struct inode *old_dir, struct dentry *old_dentry,
 			     struct inode *new_dir, struct dentry *new_dentry,
 			     unsigned int flags)
 {
+	int err;
+
 	if (fscrypt_is_nokey_name(old_dentry) ||
 	    fscrypt_is_nokey_name(new_dentry))
 		return -ENOKEY;
@@ -110,16 +113,19 @@ int __fscrypt_prepare_rename(struct inode *old_dir, struct dentry *old_dentry,
 	 */
 
 	if (old_dir != new_dir) {
-		if (IS_ENCRYPTED(new_dir) &&
-		    !fscrypt_has_permitted_context(new_dir,
-						   d_inode(old_dentry)))
-			return -EXDEV;
-
-		if ((flags & RENAME_EXCHANGE) &&
-		    IS_ENCRYPTED(old_dir) &&
-		    !fscrypt_has_permitted_context(old_dir,
-						   d_inode(new_dentry)))
-			return -EXDEV;
+		if (IS_ENCRYPTED(new_dir)) {
+			err = fscrypt_check_permitted_context(new_dir,
+							d_inode(old_dentry));
+			if (err)
+				return err == -EPERM ? -EXDEV : err;
+		}
+
+		if ((flags & RENAME_EXCHANGE) && IS_ENCRYPTED(old_dir)) {
+			err = fscrypt_check_permitted_context(old_dir,
+							d_inode(new_dentry));
+			if (err)
+				return err == -EPERM ? -EXDEV : err;
+		}
 	}
 	return 0;
 }
diff --git a/fs/crypto/policy.c b/fs/crypto/policy.c
index 6dd510f93e6d..6ed01862302f 100644
--- a/fs/crypto/policy.c
+++ b/fs/crypto/policy.c
@@ -642,8 +642,8 @@ int fscrypt_ioctl_get_nonce(struct file *filp, void __user *arg)
 EXPORT_SYMBOL_GPL(fscrypt_ioctl_get_nonce);
 
 /**
- * fscrypt_has_permitted_context() - is a file's encryption policy permitted
- *				     within its directory?
+ * fscrypt_check_permitted_context() - check whether a file's encryption policy
+ *				       is permitted in its directory
  *
  * @parent: inode for parent directory
  * @child: inode for file being looked up, opened, or linked into @parent
@@ -658,9 +658,9 @@ EXPORT_SYMBOL_GPL(fscrypt_ioctl_get_nonce);
  * malicious offline violations of this constraint, while the link and rename
  * checks are needed to prevent online violations of this constraint.
  *
- * Return: 1 if permitted, 0 if forbidden.
+ * Return: 0 if permitted, -EPERM if forbidden, or another -errno code on error.
  */
-int fscrypt_has_permitted_context(struct inode *parent, struct inode *child)
+int fscrypt_check_permitted_context(struct inode *parent, struct inode *child)
 {
 	union fscrypt_policy parent_policy, child_policy;
 	int err, err1, err2;
@@ -668,15 +668,15 @@ int fscrypt_has_permitted_context(struct inode *parent, struct inode *child)
 	/* No restrictions on file types which are never encrypted */
 	if (!S_ISREG(child->i_mode) && !S_ISDIR(child->i_mode) &&
 	    !S_ISLNK(child->i_mode))
-		return 1;
+		return 0;
 
 	/* No restrictions if the parent directory is unencrypted */
 	if (!IS_ENCRYPTED(parent))
-		return 1;
+		return 0;
 
 	/* Encrypted directories must not contain unencrypted files */
 	if (!IS_ENCRYPTED(child))
-		return 0;
+		return -EPERM;
 
 	/*
 	 * Both parent and child are encrypted, so verify they use the same
@@ -690,33 +690,42 @@ int fscrypt_has_permitted_context(struct inode *parent, struct inode *child)
 	 * such access is even possible), given that any attempted access
 	 * already causes a fscrypt_context retrieval and keyring search.
 	 *
-	 * In any case, if an unexpected error occurs, fall back to "forbidden".
+	 * If an error occurs (e.g. -ENOMEM), return it rather than -EPERM so
+	 * that a transient failure is not reported as an encryption policy
+	 * violation.  Access is denied either way.
 	 */
 
 	err = fscrypt_get_encryption_info(parent, true);
 	if (err)
-		return 0;
+		return err;
 	err = fscrypt_get_encryption_info(child, true);
 	if (err)
-		return 0;
+		return err;
 
 	err1 = fscrypt_get_policy(parent, &parent_policy);
+	if (err1 && err1 != -EINVAL)
+		return err1;
 	err2 = fscrypt_get_policy(child, &child_policy);
+	if (err2 && err2 != -EINVAL)
+		return err2;
 
 	/*
-	 * Allow the case where the parent and child both have an unrecognized
-	 * encryption policy, so that files with an unrecognized encryption
-	 * policy can be deleted.
+	 * Now each of err1 and err2 is either 0 or -EINVAL, which means an
+	 * unrecognized encryption policy.  Allow the case where the parent and
+	 * child both have an unrecognized encryption policy, so that files with
+	 * an unrecognized encryption policy can be deleted, but forbid the case
+	 * where only one of them does.
 	 */
 	if (err1 == -EINVAL && err2 == -EINVAL)
-		return 1;
-
-	if (err1 || err2)
 		return 0;
+	if (err1 || err2)
+		return -EPERM;
 
-	return fscrypt_policies_equal(&parent_policy, &child_policy);
+	if (!fscrypt_policies_equal(&parent_policy, &child_policy))
+		return -EPERM;
+	return 0;
 }
-EXPORT_SYMBOL(fscrypt_has_permitted_context);
+EXPORT_SYMBOL_GPL(fscrypt_check_permitted_context);
 
 /*
  * Return the encryption policy that new files in the directory will inherit, or
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 354fc2d22df1..604930a7c00f 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1792,13 +1792,17 @@ static struct dentry *ext4_lookup(struct inode *dir, struct dentry *dentry, unsi
 			return ERR_PTR(-EFSCORRUPTED);
 		}
 		if (!IS_ERR(inode) && IS_ENCRYPTED(dir) &&
-		    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
-		    !fscrypt_has_permitted_context(dir, inode)) {
-			ext4_warning(inode->i_sb,
-				     "Inconsistent encryption contexts: %llu/%llu",
-				     dir->i_ino, inode->i_ino);
-			iput(inode);
-			return ERR_PTR(-EPERM);
+		    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode))) {
+			int err = fscrypt_check_permitted_context(dir, inode);
+
+			if (err) {
+				if (err == -EPERM)
+					ext4_warning(inode->i_sb,
+						"Inconsistent encryption contexts: %llu/%llu",
+						dir->i_ino, inode->i_ino);
+				iput(inode);
+				return ERR_PTR(err);
+			}
 		}
 	}
 
diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index ce5d536d892b..314f97f0c24e 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -538,12 +538,15 @@ static struct dentry *f2fs_lookup(struct inode *dir, struct dentry *dentry,
 	}
 
 	if (IS_ENCRYPTED(dir) &&
-	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
-	    !fscrypt_has_permitted_context(dir, inode)) {
-		f2fs_warn(F2FS_I_SB(inode), "Inconsistent encryption contexts: %llu/%llu",
-			  dir->i_ino, inode->i_ino);
-		err = -EPERM;
-		goto out_iput;
+	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode))) {
+		err = fscrypt_check_permitted_context(dir, inode);
+		if (err) {
+			if (err == -EPERM)
+				f2fs_warn(F2FS_I_SB(inode),
+					"Inconsistent encryption contexts: %llu/%llu",
+					dir->i_ino, inode->i_ino);
+			goto out_iput;
+		}
 	}
 out_splice:
 	if (IS_ENABLED(CONFIG_UNICODE) && !inode && IS_CASEFOLDED(dir)) {
diff --git a/fs/ubifs/dir.c b/fs/ubifs/dir.c
index c67954f6bee0..b9026fef1e44 100644
--- a/fs/ubifs/dir.c
+++ b/fs/ubifs/dir.c
@@ -279,12 +279,15 @@ static struct dentry *ubifs_lookup(struct inode *dir, struct dentry *dentry,
 	}
 
 	if (IS_ENCRYPTED(dir) &&
-	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
-	    !fscrypt_has_permitted_context(dir, inode)) {
-		ubifs_warn(c, "Inconsistent encryption contexts: %llu/%llu",
-			   dir->i_ino, inode->i_ino);
-		iput(inode);
-		inode = ERR_PTR(-EPERM);
+	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode))) {
+		err = fscrypt_check_permitted_context(dir, inode);
+		if (err) {
+			if (err == -EPERM)
+				ubifs_warn(c, "Inconsistent encryption contexts: %llu/%llu",
+					   dir->i_ino, inode->i_ino);
+			iput(inode);
+			inode = ERR_PTR(err);
+		}
 	}
 
 done:
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index 28f2108e29f3..57898af1956f 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -384,7 +384,7 @@ int fscrypt_ioctl_set_policy(struct file *filp, const void __user *arg);
 int fscrypt_ioctl_get_policy(struct file *filp, void __user *arg);
 int fscrypt_ioctl_get_policy_ex(struct file *filp, void __user *arg);
 int fscrypt_ioctl_get_nonce(struct file *filp, void __user *arg);
-int fscrypt_has_permitted_context(struct inode *parent, struct inode *child);
+int fscrypt_check_permitted_context(struct inode *parent, struct inode *child);
 int fscrypt_context_for_new_inode(void *ctx, struct inode *inode);
 int fscrypt_set_context(struct inode *inode, void *fs_data);
 
@@ -577,10 +577,10 @@ static inline int fscrypt_ioctl_get_nonce(struct file *filp, void __user *arg)
 	return -EOPNOTSUPP;
 }
 
-static inline int fscrypt_has_permitted_context(struct inode *parent,
-						struct inode *child)
+static inline int fscrypt_check_permitted_context(struct inode *parent,
+						  struct inode *child)
 {
-	return 0;
+	return -EOPNOTSUPP;
 }
 
 static inline int fscrypt_set_context(struct inode *inode, void *fs_data)
-- 
2.49.0

