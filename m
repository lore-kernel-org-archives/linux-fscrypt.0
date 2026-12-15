Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314841;
	b=BxGLq3sfZzEAT5WBTHLDaPzit0n6eTGL8SqQ6a7VRpuFgsmpEv0CSii7GGWsroUMvW3/
	 Ikd258qyHT4F3Dvi7Tnw8BH0IHI36rGZDYjRDCJELJCXd29VevenIcCvs15NqZimEPWqu
	 xCstDKyOpW+mW/0+dR596LuvRFzneHg43cgH7JwSTPBOdgxc7TgOcW3R3d2WxelWZ65Dc
	 mNIFkO1Nl43y/qbExJTPuw6meO4YHUVldNkiLzcrPmEvASYxZeO9MjWuvk3Yrd0GzZhuV
	 9e5Zdpa0FY5hoC/PbdCi0pm4eNu1VOhHeVtxleYnmco8V/oXkZ5gnBFacVAq7QY0KoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y1MTVggygc02w4IyinlBlrote3t/PPk82LJvh1evevM=;
	b=F5ziSfHpOfVzebkTgPpKKeuGxkdu5sxIlaZ0YBDLl3MXJMLaFcJohqfn7DtBXkQrhXuv
	 iXcxo6bAFe1UdOJyGOQZNS2+NAeSJWzVZIeK6t6l82dnwx3ICI4LvbGLg1LmfYDXr+RA8
	 d8duZ5SE3IlLKC6lgShbAem+GLnjePZYwCoqhJJ0fz8QSLrp82MCPiAQnQA3vnzPKhqi5
	 QxB+V54/gahk9z1mxVStWU65nXq/BbJ2ibTeT2XsvHLXHAMemohylLyYZFrTdqtkF235e
	 LiSXTGVegmwJHVTprplqCWKJAIaG4oqrxd/kNsNc1MDgGZcdTK61YWxvxRF+zVUzeDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsfTsnav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B059606A339;
	Tue, 15 Dec 2026 06:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsfTsnav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8CCC1F01566;
	Tue, 15 Dec 2026 06:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314841;
	bh=y1MTVggygc02w4IyinlBlrote3t/PPk82LJvh1evevM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsfTsnavy/1wfeNEXLloZtRHwWg5/gs+IKDUlY1ei7xajVHZ5l4jtsFQd2WxVWTWx
	 RPJM4jQGqP8j8TRnaF2Vs3hYY57NC/Kx6c6nPrOTqhQUhYXKGOq4G5JoxD1r3kZKRq
	 V+DG0W0KDqpjZ5Q05N1IHqMTSoEh62HnlIA2zLl6bT1dxTp/1cd3I5zHbyJ2xhRK1R
	 M8sfD+SFnHb19ZBW0s3wM0h3XEIRP6lD4pDH67rX4SHqv2VmLg2Jit/vui3KTRnUG5
	 8YdFJKKJEAfm19xPyI2q93TTak/qPEM9fv+O4vlxD8Wds7UBLQknJLJn4T+WtVzIEr
	 0NRC/dyxyuhsA==
Date: Mon, 14 Dec 2026 22:07:19 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jens Axboe <axboe@kernel.dk>, linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH 3/5] blk-crypto-fallback: Pass flags=0 to
 skcipher_request_set_callback()
Message-ID: <20261215060719.GF2830@sol>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-4-ebiggers@kernel.org>
 <sashiko-outbox-267677@kernel.org>
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-267677@kernel.org>

On Mon, Dec 14, 2026 at 02:37:18AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can clearing CRYPTO_TFM_REQ_MAY_SLEEP cause skcipher_copy_iv() to fail
> encrypted I/O under memory pressure when union blk_crypto_iv on the stack
> is not 16-byte aligned?
> 
> Both functions allocate union blk_crypto_iv iv on the stack without an
> explicit alignment attribute, so it only has __le64 alignment (4 or 8
> bytes).  Synchronous drivers such as padlock-aes set cra_alignmask = 15,
> which xts(aes) propagates in xts_create().
> 
> When iv.bytes is not 16-byte aligned, skcipher_walk_first() calls
> skcipher_copy_iv(), which now allocates a bounce buffer with GFP_ATOMIC
> instead of GFP_KERNEL.  Under memory pressure, kmalloc() can return -ENOMEM
> and fail the bio with BLK_STS_IOERR.
> 
> Marking union blk_crypto_iv as __aligned(16) would avoid the
> skcipher_copy_iv() allocation for synchronous drivers with
> cra_alignmask <= 15.

It's exceedingly rare to still be using a legacy driver like padlock-aes
that could theoretically run into this issue.

But until we can switch this code to use the lib/crypto/ APIs don't have
this problem, sure, we can align the IV to 16 bytes on the stack.

- Eric
