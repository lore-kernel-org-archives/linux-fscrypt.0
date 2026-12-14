Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215839;
	b=rnhXgbDdD/KTsNW3eWgnInEP68hSKdTuPPn/sGs9bfBJfgUXXaXzE3CWfZhXyEqOoXon
	 LC5pbmsahSXdOIxGVxT1eadGMu9Yt3L6K0RAjMtbIH3x9sIWJS2z+43RK71SxAbeaE3Q1
	 7g+4bRhey0BxdyMesS6nBdCebi8A9HjRYCLCSWfrvrVSlJRqWojSzwMzdh18DHrTJJtny
	 Fv9uQ2m5kt4yqkdkgblNInx2voF0xssbIBOP7gL5Oo3I9lCL2fg/uTXJgxidkLqpSIloB
	 DL4FwkgksO+IllSd7CiV/PRLlSO2GWLK047+A/X4k+ePPzjQTzGP4reS1js+l4/TRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EytlCspiMl/RnObB9fI1KHJGNOPTZa22rRICMj4oAuo=;
	b=NuXxmaDh5Ogd5CoQtI2nHA0mHJVJSof89t8HuS4A0RTLhjztG8HgjikDcsxp/VYAPF6i
	 jnzq898zRsvH5hp3tKQXevjVi1JS5f+meHfUvjBYZxG0qG9obTpOEJgL4Barn+4Af8CQP
	 rc+G4izW2n6zQ+OVQvNz/lXkxl6aD3V5WAB4/ZLO/0QjC4Ux0vAALLP5kgixR3gOact/6
	 DwGwQPp9j0Ym+5Q08QYJpsj54ROL25YJiUPANlaV7xEOC0r2XbYx5XQGF0buaxKFQvocF
	 ekDek/iwp3ssPi728CnZ6V0uMrVRYQDcn18CKRdct7iobCOA1sfKqhkbjcQlFOYTc3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpL3DCrm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D58E606A31D;
	Mon, 14 Dec 2026 02:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpL3DCrm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C537F1F00936;
	Mon, 14 Dec 2026 02:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215839;
	bh=EytlCspiMl/RnObB9fI1KHJGNOPTZa22rRICMj4oAuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QpL3DCrmp+JSdX/rCnKPUubxWatN+m7cFTBvtBMKCx+/d8Hn4kNpnwnccq/2IMkm0
	 NrCD9CMlSQ+IvALuGuhzMoOBvitaP5NidlD1IA3YpZGsBRJoTnEAbU9Jp9fvWm1+xv
	 sgT5STFCgTiUPX/AKH7lbNkwc8sHwqCpbYbSLwbxL0yIRSyLipBuAKL2cHQLlrSI3g
	 XcVdcJ5s8IIRWcWem35SC2DFFdy93yZqiMP0+mR1mwIypkgAKWxu2NUGg7Z4Ca7ZnA
	 Y1/bLN4LvwoN5XG7+nq9tWMbtPNNkYPw+3aMnpRwLsDpj85Gb4viyfbKW+AGHQhqcc
	 QxBzH+mBv6yWw==
Message-ID: <sashiko-outbox-267677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] blk-crypto-fallback: Pass flags=0 to
 skcipher_request_set_callback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, "Jens Axboe" <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214022608.72385-4-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-4-ebiggers@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:37:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] blk-crypto-fallback: GFP_ATOMIC IV copy on unaligned stack
  blk_crypto_iv
--

commit eea87a9bdd3256f2b09b19a08f97838d9108b189
Author: Eric Biggers <ebiggers@kernel.org>

blk-crypto-fallback: Pass flags=3D0 to skcipher_request_set_callback()

This commit removes CRYPTO_TFM_REQ_MAY_BACKLOG and CRYPTO_TFM_REQ_MAY_SLEEP
from the skcipher_request_set_callback() calls in
__blk_crypto_fallback_encrypt_bio() and __blk_crypto_fallback_decrypt_bio().

> diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
> index be6aee3d1e9d0..604661536f62d 100644
> --- a/block/blk-crypto-fallback.c
> +++ b/block/blk-crypto-fallback.c
> @@ -255,9 +255,7 @@ static void __blk_crypto_fallback_encrypt_bio(struct =
bio *src_bio,
>  	struct bio *enc_bio;
>  	unsigned int i;
> =20
> -	skcipher_request_set_callback(ciph_req,
> -			CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
> -			NULL, NULL);
> +	skcipher_request_set_callback(ciph_req, 0, NULL, NULL);
> =20
>  	memcpy(curr_dun, bc->bc_dun, sizeof(curr_dun));
>  	sg_init_table(&src, 1);
> @@ -384,9 +382,7 @@ static blk_status_t __blk_crypto_fallback_decrypt_bio=
(struct bio *bio,
>  	const int data_unit_size =3D bc->bc_key->crypto_cfg.data_unit_size;
>  	unsigned int i;
> =20
> -	skcipher_request_set_callback(ciph_req,
> -			CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
> -			NULL, NULL);
> +	skcipher_request_set_callback(ciph_req, 0, NULL, NULL);
> =20
>  	memcpy(curr_dun, bc->bc_dun, sizeof(curr_dun));
>  	sg_init_table(&sg, 1);

[Severity: Medium]
Can clearing CRYPTO_TFM_REQ_MAY_SLEEP cause skcipher_copy_iv() to fail
encrypted I/O under memory pressure when union blk_crypto_iv on the stack
is not 16-byte aligned?

Both functions allocate union blk_crypto_iv iv on the stack without an
explicit alignment attribute, so it only has __le64 alignment (4 or 8
bytes).  Synchronous drivers such as padlock-aes set cra_alignmask =3D 15,
which xts(aes) propagates in xts_create().

When iv.bytes is not 16-byte aligned, skcipher_walk_first() calls
skcipher_copy_iv(), which now allocates a bounce buffer with GFP_ATOMIC
instead of GFP_KERNEL.  Under memory pressure, kmalloc() can return -ENOMEM
and fail the bio with BLK_STS_IOERR.

Marking union blk_crypto_iv as __aligned(16) would avoid the
skcipher_copy_iv() allocation for synchronous drivers with
cra_alignmask <=3D 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-1-ebiggers@kernel.org?part=3D3
