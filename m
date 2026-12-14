Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216289;
	b=4wquHBwZd4JmFCjroORAW++5ZhDxW6UhyuDXm9Y0FPrFtQr7uRO7V78RuYIoZnnIdVGQ
	 K9tpq7iKomZJnsv052hFlDJA+m7CCIrfY7fyLpNr/s0nqzSlhn0j9zAWJyHHxBRpt5b+i
	 NwtXtDk65b6brM0WFc1h7WpJpjvLnJDvRXILcSwdC5T8cq7F25yu510aBGmXq8z5KBKvm
	 EtWCxGh6rFQdjrZ7rcSoo6dPIYz2oPgn1yvtu0BugI3N38isfeuHIlv0sK2qODYyQ2/BL
	 KGTHtt8i6+NRTPxFJCPB+mVNTz1X8o1BhG/qhCNeiKa7ORrHgnIbz3oJlZaB3TcTcWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ooOPnEpwSzpXNfHj12WRnHCyaHl3lvFrwIN5WFCMpQ=;
	b=2Xka1bm2TiBo0OmWTPNFFC6QfHZuT9jq7De5vtOpWBPI7iitgXNIBWHAW8WqAl8ids6o
	 tCCzsr9qtxFfZ9fLHL118aUcRLKCm9O10SACBHSvqQefwJrXawFXcBqryVXN2DAJcuWtT
	 UhXi/qMd73EdqqvsigEz94Q3LDia2WrtWv3nA9KotodCGEvONlE6p8QPnWPwoJLivPU2U
	 2gI9/vOahnsRfnQhB2wBCD+L8YkjmikSq4RTH/iVwo7BMJoX7SwilplWUQSxgmSIH73vI
	 iXNbZpVmu656Qn4uXtzUYUaNU8eOTxoswsOA3MBBbCwuDakIJxv2iaKXfG8yRfmb0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G11pFJ7J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7A4606A31D;
	Mon, 14 Dec 2026 02:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G11pFJ7J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174121F00936;
	Mon, 14 Dec 2026 02:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216289;
	bh=3ooOPnEpwSzpXNfHj12WRnHCyaHl3lvFrwIN5WFCMpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G11pFJ7JHP5InXQb5yG/bJjWBGYjJhaHMl3EZdtvSNHiLBmwWEyen+vyTC35GabZs
	 riDrqy6XqfcUPTBVVdKgbzBrpRwIrmTZJHoixJhIXkMcarfbHs5QBwvnZMMhvK3182
	 we0idpR2GVY5I1OASwrCy9hLhvb8bSgu83VeSdou0zmaeriO11JbchsP5F23mOXnMc
	 K279N+FlzKqNQd2VAwAHREOXErBL4P8Ce3Mz6nBdNumxrKajtwjitjDDzm1bcdMlKu
	 PHv9yh6tZJlXM+iFMKNCbuCz+U+PVHBvV9ux4YNAOpr75XnJeBf9JK6hnB7T4Rd2QQ
	 7AelyKKLHDzOQ==
Message-ID: <sashiko-outbox-267697@kernel.org>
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
Date: Mon, 14 Dec 2026 02:44:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] blk-crypto: GFP_ATOMIC IV copy alloc in fallback
  encrypt/decrypt
--

commit 6de30a4ffe100d3854be4cf2fb53a8d3d49065c3
Author: Eric Biggers <ebiggers@kernel.org>

blk-crypto-fallback: Pass flags=3D0 to skcipher_request_set_callback()

This commit clears CRYPTO_TFM_REQ_MAY_BACKLOG and CRYPTO_TFM_REQ_MAY_SLEEP
from the skcipher callback flags in __blk_crypto_fallback_encrypt_bio() and
__blk_crypto_fallback_decrypt_bio().

> diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
> index 12e0b487e23ab..5e0dd74a23a80 100644
> --- a/block/blk-crypto-fallback.c
> +++ b/block/blk-crypto-fallback.c
> @@ -253,9 +253,7 @@ static void __blk_crypto_fallback_encrypt_bio(struct =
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
> @@ -382,9 +380,7 @@ static blk_status_t __blk_crypto_fallback_decrypt_bio=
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
Can clearing CRYPTO_TFM_REQ_MAY_SLEEP here cause skcipher_copy_iv() to fail
with -ENOMEM under memory pressure?

union blk_crypto_iv has no alignment attribute, so stack iv only gets
natural __le64 alignment (8 bytes on 64-bit, 4 bytes on 32-bit x86).  When
iv.bytes fails cra_alignmask, skcipher_walk_first() -> skcipher_copy_iv()
now allocates with GFP_ATOMIC instead of GFP_KERNEL.

This happens with synchronous drivers requiring 16-byte alignment (such as
cbc-aes-padlock) or generic xts(aes) on 32-bit x86, where xts_create()
requires 8-byte alignment.  Under memory pressure, kmalloc() failing per
data unit turns into BLK_STS_IOERR in both paths.

This also means the commit message's claim that no memory allocations occur
here does not hold.  Adding __aligned(MAX_CIPHER_ALIGNMASK + 1) to union
blk_crypto_iv would eliminate the skcipher_copy_iv() allocation altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-2-ebiggers@kernel.org?part=3D3
