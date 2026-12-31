Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682950;
	b=QAnOiVRYA9Sa87IlKBkXXP6LMjTQNjd0Hc35ptMbbnfe5+1zGZtiId9S+Dl5mit7mkhE
	 08+ikQQ6Q4lHr/e8xOaHtCd5mtBJfCkQmDzJfUyeabfC9Z6/OeRdGSxNt5OvChx+ZOlxZ
	 jNMBn9VmexyYZ6ov8jhUIRk7xgsxt2nTbRrEaLCw9WIzHsLwF8u8kKZSHjGOGGXWPUvF4
	 mhl9PuTCwSpBLWpsGTGdj2vRTN8v1u7ZNJAD0a4jATaDYC0YOKtoknB9DYlS3KlH3Fj18
	 Ibe9TxTXPPOa24GU7a4IL7HaPgYlbfuX2tIZQwXOOEMlVpuxli8ju8ZFl3Y2//a1Y9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AhV0yZRKHLaYCLwk81Z5TpgaMAInt6WpQrC5mrghTc=;
	b=5AtUknNDwVrlBso3kJV1ayGgTkJ9lZurCVyo/+G+axgBfz7+lnG2pl+1T9g5yu6ic8Qx
	 GzMZAM9u1VU16AgfwuL3q2FyZwg4Sroe5w8FK0ZyfZ38T1kJGUTP3iLuvpGwuE2ecSIjY
	 wzFDYgsQ7XyUb53NomOyOpsUdCyyO062JFTYuPRLIlEt2q9mT40fh+WjTGYgYYReEZG/i
	 zQ+CvRQI4PzCAuPfsBwKEPCsoYXfS/Xv5r5dKavydgHPafjjX0GONkWXJUE/jOjG23ZHQ
	 oP/gp4jOT8zk7LSK9/f+XCV/L1A6rZjHWzCaPl4T6aw1RxAo5fHSUp6so3RD6bAbg7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuhORmOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C789F606A31F;
	Thu, 31 Dec 2026 02:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuhORmOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F76F1F000DA;
	Thu, 31 Dec 2026 02:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682950;
	bh=1AhV0yZRKHLaYCLwk81Z5TpgaMAInt6WpQrC5mrghTc=;
	h=From:To:Cc:Subject:Date;
	b=UuhORmOR5zkgVSBBF1hhaxsA6KdrSMkCjjzSco18sL/wHtUGW1dg/ozhtmCELqGL9
	 rsVAvRbOpYbsvy3crwuTdADGvRKxqvGZobkYjFqVMTxoJ60X3T3q3mWdSm6YuBzlHt
	 cDpI0W8b5JdX/RLwyuCbm/EgMwcY6WA8TMndbooDC6jf81XNjdGIfWY7HTTF7G/ErU
	 of1C/b8+iSHo4EOReSDYJ0+VMtZLMWPNC7qY4L/cQ/ib6A7YeaG/lIMcBo2ScmLw7s
	 iWdDIXZ6YAepSe0ek0SV4syhaJ3g6m8LNjlaqbtfENSMUtIR3lCDZLXHY2J8wSajYZ
	 MwsJpbPaRRy/g==
From: Chao Yu <chao@kernel.org>
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Xiubo Li <xiubo.li@clyso.com>,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-mtd@lists.infradead.org,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH v3 0/2] fscrypt: propagate errors in permitted context check
Date: Thu, 31 Dec 2026 02:09:03 +0000
Message-ID: <20261231020902.1116488-4-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Currently, fscrypt_has_permitted_context() returns a boolean and falls back
to "forbidden" on any error (e.g. -ENOMEM) when retrieving an inode's
encryption context or policy.  As a result, callers warn about an
"Inconsistent encryption context" and return -EPERM (or -EXDEV for
link/rename), turning transient failures into apparent encryption policy
violations.

This series fixes an independent bug in ceph_atomic_open() first, and then
replaces fscrypt_has_permitted_context() with
fscrypt_check_permitted_context() so callers only warn on and report -EPERM
for real policy violations while propagating other errors as is:

- Patch 1 fixes ceph_atomic_open() jumping to out_req with err == 0 on
  inconsistent encryption context, which triggered a VFS WARN() and
  returned -EIO instead of -EPERM.
- Patch 2 introduces fscrypt_check_permitted_context() (exported with
  EXPORT_SYMBOL_GPL()), converts all callers (fscrypt hooks, ceph, ext4,
  f2fs, and ubifs), and removes fscrypt_has_permitted_context().

Changes since v2:
- Rebase onto fscrypt/for-current (86d355d34e65).
- Add cover letter and base-commit.

Changes since v1:
- Patch 1: Add Reviewed-by and Tested-by tags from Xiubo Li.
- Patch 2:
  - Explicitly list missing encryption context (-ENODATA) and unparseable
    ceph encryption context (-ENOBUFS) in the commit message table.
  - Mention EXPORT_SYMBOL -> EXPORT_SYMBOL_GPL change in the commit message.
  - Drop Cc: stable@vger.kernel.org due to backport conflicts on v6.12/v6.18
    and errno behavior changes for invalid/missing contexts.
  - Fix 6 checkpatch --strict parenthesis alignment nits.

Chao Yu (2):
  ceph: return -EPERM on inconsistent encryption context in
    ceph_atomic_open()
  fscrypt: don't report errors as policy violation in permitted context
    check

 fs/ceph/file.c          | 17 ++++++++++------
 fs/crypto/hooks.c       | 38 +++++++++++++++++++---------------
 fs/crypto/policy.c      | 45 ++++++++++++++++++++++++-----------------
 fs/ext4/namei.c         | 18 ++++++++++-------
 fs/f2fs/namei.c         | 15 ++++++++------
 fs/ubifs/dir.c          | 15 ++++++++------
 include/linux/fscrypt.h |  8 ++++----
 7 files changed, 93 insertions(+), 63 deletions(-)


base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
-- 
2.49.0

