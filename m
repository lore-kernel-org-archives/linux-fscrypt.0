Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595544;
	b=0035vjg3IpT4h88eFvcuq63pgEKSkdPUYOf4wXgLuUoehjIg9evYbcLTHtlQvRJZuK/K
	 Hr+qyR4Cq7yswXo05rDJguf+pmFVCBLEI3BIa1EUZ8xlljUVRhR54ukX28fCTVHPQFO8l
	 Y52NME/mYMGREDoYtSew2MTIXjsuwSo0SIGxjhRm1Xe/j3uu2qjGO9VlbbqGxh5Xixq4Q
	 DUFJ0BR8+mcjjAJmJGG+4liz6Az4H/Y2QXhtwN+rPpm+wA45Uzivvk0W5S4fUQv+qAJ6x
	 p0abyGjqcABMI7z9ZbgkOILZkVLPt9T+E7EwzyPHQxFqdg36t2NLyU69YFV9Yrc5JYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrb9l9DbJbWWqALoy3DH8jCPiIL+q+Qokmo3k4TiV3w=;
	b=2aNawjPPvceYuSVcH4vdvi5uhY1o8ay3DdDkyekD1bnIdl+HczFNvzIULhQUXjmIwTTM
	 ykqbvmziBBhSf8m3ElDpAvJLYFleZQEBXw2m2O2het5MP8nII5BIiIlqGYjE2jLsqqymD
	 jkobY0V/oZtDuuPU6/DAzkiOhUf9wEI3gfw+r8IYqOZDNmrCarrHw6fXdJzcUBsS2HZYu
	 3UpRY/Yd3h4i+l0cJTla2urKeGClDdg3V0CsP62W/t7y2ne7MUYoj1DXcmf80J1an7Pcx
	 HcP6RmvOFAgPj7OmHuObvJwkqs4jXTS93I1oKZ8c4jBgkraiUOq7zHolUddbeQGRxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSRZdDwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4F0606A32D;
	Fri, 18 Dec 2026 12:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSRZdDwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF0F1F000D9;
	Fri, 18 Dec 2026 12:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595543;
	bh=vrb9l9DbJbWWqALoy3DH8jCPiIL+q+Qokmo3k4TiV3w=;
	h=From:To:Cc:Subject:Date;
	b=CSRZdDwg2q7Rsw+2EjkNtEeUIglQFcRrXeayawOucqq782//zNUjyhrT8ZpFFqFpj
	 1k1GPkQORqSNysvL7CjQg2fkvk0snJrWbtNH4wt3lQIUG0dKMRc2V91iR4IOz71Wmb
	 JbuTumzsQBqQxbWOVhLYqteaTYfyTN8hRL0/gFnaRy4xRIqPw8rYApSaWJj2ERM+Yz
	 e3BWCEY4HE6yWLVvWhBuQceP3M+EOkIppdGUQ0xWN9PHXX8hdlIMr5BEaMxPZt6ZGL
	 NrMkPExXTLgiTKyE5qvZ0qQQKaGF66JpVwHwiwp1fyo9vL1ShV0/f8WVx1YoiJEi6M
	 TErcjky2B0fIw==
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
Subject: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption context in ceph_atomic_open()
Date: Fri, 18 Dec 2026 12:05:34 +0000
Message-ID: <20261218120533.2866891-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
still 0, so jumping to out_req returns 0 without calling finish_open() or
finish_no_open().  This triggers the VFS warning
"->atomic_open() left file->f_path.dentry unset!" and returns -EIO instead
of -EPERM.

Set err = -EPERM before jumping to out_req.

Cc: stable@vger.kernel.org
Fixes: 94af0470924c ("ceph: add some fscrypt guardrails")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index bbb986781891..49b6e66d2577 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -992,6 +992,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			pr_warn_client(cl,
 				"Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
 				ceph_vinop(dir), ceph_vinop(d_inode(dentry)));
+			err = -EPERM;
 			goto out_req;
 		}
 
-- 
2.49.0

