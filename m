Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620059;
	b=BnKVWZArkld78lw1So6PEVMfb7nQL0KFys4b6y5tXKb6E2bMyHeX8pC4evrH6gJ2Xbst
	 DPiKCXheNR4VjRMg84Kw7sTDN0TF2ii8CLHFQGZxAM5zYPwIgTayLvwEoP+vDR/D+nO8r
	 OrMZ4Kk7IFyikbpDvqtbtacDkXDlX0QVF48prPoLqLQEcY1nuskpCZDCUCIJOSogg05nn
	 3MixCQSQ5bWDd7AD6+l9pWqPGcwXtEf0RInhV4pp5zAD4cpbT77AAw8ExXdztJ+jygCNm
	 Y0d0JKJd/5msMSpdXMkGXjPKJB93mTZoUayP7lq7/uebwrcpVB2hCTEuOafFZ4gpZYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BwdQRfec91LTgHcXEfeE8e/LnHBRYMVriFJcfch/sx0=;
	b=JPSzbV3wyIugmKm5VX4ggAMSCf3Uv+rISQ64siiMpUqQB60DOdgKC3u88LhLxb/h6B8E
	 xzQSTlJ5C9okTzKAerTfhHDee7xDyY4fmCwwHPvUVN22nKdIxk0Z6XRYWJiRWGdkct6g9
	 ADmQqsFpnjPIcuP/imh5qJxS9RRXqLu0BIk1utfYjt/s7JZMGqrYieD3Tu54BFPT6YGvU
	 D9eo92xkiITSii6Z97q5NuSrTfkk7zwTsaOfElpnPDYivludri6jYx0IRLFs2OrZW5Kng
	 dkdA0NDTkszSKybO6Ay8SK7/24+tD2ExVceTyj1DK3qGbYy0bx6phFT/+dlms9xlZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XzhJdt/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE3E606A31F;
	Wed, 30 Dec 2026 08:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzhJdt/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3AA1F008B4;
	Wed, 30 Dec 2026 08:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620059;
	bh=BwdQRfec91LTgHcXEfeE8e/LnHBRYMVriFJcfch/sx0=;
	h=From:To:Cc:Subject:Date;
	b=XzhJdt/St7gX85qaSNjakbhuu0AoQGYzd1cUaik5jM6iGW75GRqEzdDcolDBJIPCq
	 ICCs4cXbBqghy1EX09PmoJiXDRW52Ufsh1SV258yVzqEv9GLAtR1+sKL/CoWkLeP/A
	 t0vs/OJQsz2NLTgZBNVsNtG04kn1G87xgE5pPBVMIhYpm6t00rUelHoJO3bYSrs22j
	 MyCrMN/JguP67V3lGsfdzTI9UQtFnARKSwwkTf+6nyI6CAKDRv2ii14RxPlApakf9v
	 3R//gk+Y0+RlhehsvNIyQsgyH45xrHB4n7U3TNUsSgmUK4tHONdlDNLUmNVe4q601z
	 pU4UdMs4vrMUQ==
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
Subject: [PATCH v2 1/2] ceph: return -EPERM on inconsistent encryption context in ceph_atomic_open()
Date: Wed, 30 Dec 2026 08:40:52 +0000
Message-ID: <20261230084051.3372853-3-chao@kernel.org>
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
v2:
- Add Reviewed-by and Tested-by tags from Xiubo Li.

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

