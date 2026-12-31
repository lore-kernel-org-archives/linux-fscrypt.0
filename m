Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682953;
	b=p0ntBUq+lDiLqOxPy24TGLgPZX/uBacteU53aCdWinYElikT8KEFlRXIsoPdELhYJSas
	 TyF406XJMCfg1YhvPpoukBGpDrwqn5oTSh7HBADWFAqgyRz7WeIrev+wrReM+EQnATR3A
	 qW73E5YXqg31/bOzny3JVbGWOmxfqAzL8651oLxAVMqANR7g8pCaiKUT89G3z6LChIWki
	 bcRJi/AhDd02S5rvuTxFrwJcqMmoLgNnB/dMI9DaRfRa1ajWcohp0R4ns/fQQiPH6rRVq
	 GsyOKTjkUpHyI4oH5LPjQucV/DUBh7NpQofTD+Z1qUYA4m23aeVqMfkx3kkDQfEjuHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6KP0xz8oJJ0COmIHkIxLSxekG9yg5qndIq4sxPeUj/s=;
	b=3DuiBnDymD+bFKQ27hkUdy10u9D85scoZ6RDNxkLt0sRq1BjDvDVaYhGI3h+kYfJyudB
	 P8xn84OZajrkoTDAbOYRpmvvJLiiStu6sVK29EqwlSBVlIi6uYuNpegqbMhdr5BXqQQ23
	 GK7jGCVEvYgNrMeYs93zVTunvQQ5RJFCzSdLsKVcZl1E7ethGLxgYbRbxTdx+kP7E3PW3
	 MdFWP+ntddMlteYwSWlToJ11UdIxnfPJZgVl2X6Ql3KMbdYrKYJiOUyrS8uOg0CvCjsXw
	 xz0jvMRGP8mKUCr18hQ8n9AwenkWrSa15Lo7LUe4MjlPdLBkb9iWJtM5TONFQwHEqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYde8LqO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFEF606A683;
	Thu, 31 Dec 2026 02:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYde8LqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A8F1F000DA;
	Thu, 31 Dec 2026 02:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682952;
	bh=6KP0xz8oJJ0COmIHkIxLSxekG9yg5qndIq4sxPeUj/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IYde8LqOn++uygGstLbERE6DK+MkD46qT88hzHtR6+YZsxtrRBuRL48egTr3FPiGw
	 K+NA48VVz7519M5C+nC6OmWcoFadB/KmY0DOz6WAUWN3NbFCcFXmWh/qpfsp/WddMt
	 wZJWSykXy79ItnXV1Dzu8abQjdYE5aOXBxk8qLSRVHmEwQxmfwt/0btAPPYhbuOI0W
	 5pBJDWmfyJzggChQK71hzQg4I/wiIgvFYHurRO/+GUGMfnjoJ/jDCJCo50vm3159al
	 IGAWwQV/+Q0DfXl9WVWy6VTYDbNoNbPagBAgVbhDsENGEKkQcdY+ycGDfTKNaKVzT1
	 TAlI+Q5MzagJw==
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
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ceph: return -EPERM on inconsistent encryption context in ceph_atomic_open()
Date: Thu, 31 Dec 2026 02:09:04 +0000
Message-ID: <20261231020902.1116488-5-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261231020902.1116488-4-chao@kernel.org>
References: <20261231020902.1116488-4-chao@kernel.org>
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
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
---
v3:
- Rebase onto fscrypt/for-current.
v2:
- Add Reviewed-by and Tested-by tags from Xiubo Li.

 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4a19a00be96f..4e3a5eeb46cb 100644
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

