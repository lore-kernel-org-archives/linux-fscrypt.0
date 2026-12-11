Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993437;
	b=XHnzOV6SjW9dZ+RbsDqT/f468eMDAPxXmyNcrYLYIJeTvT5A5YlxceT4EUCp+UACdjyC
	 FruVVMADkUAoPbA33TTUdA9gcKGkWCVK0npxWuT1HYqRF36eO2SwSnVYJEPCYjRLlW2XX
	 VaJTmDh3MLZJ6NwNrBCcZxC7TDD5aIbMFTNRRkFCTjLCQYSbLBEGoaJnkP9RgCQZRMS5b
	 46Do+q6oFSvZPOUQTnd8jX2WvwBpcs2V+2VHaAWUtJ5ZpRGNrW3peI382l6Xn3b0Fz8oJ
	 cUQAeTtxj7vGKJzE5/aZDyQMwBtO7isLKk2m0vds1dVV4Xgez4JyOv6Agq7layBGPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3bkA5ROfZkfy4RMTT9f7D7j5XrjDTnmeWVVPxGlSXZo=;
	b=Df2LIpXZD4r/lRzC6HXk3ne6CEmikaEHml08XuyWstSgVVNlRKOZeseCT0TtVGHmmcrN
	 yS6RDjuksYzdBiPJe+Intz/Kum5Qq4NpvWgBNngnmdzX6jWKp+X3wZ0GIUvItIPfS0iM8
	 x6BDXbxdOGi5g4BEZ6pXHa+neyfzwl4Yt4czQskJFefaLo/Wit5R04Ca2tAGNWnH/fifr
	 zvFQ7QyOujMiMmQP0oK1/jCzy0CdRoE1E7sPBKDBu3zIEUGPpNc5ShujD9tiaHTHGVcrX
	 o/O3AHJ4rlx8OVo8oD+ETXBvjU+UIy/E7cZ5rCu4f+q+HuRZ6vnUUAk0AM1tf4qQAxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRaydmCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC98606A31A
	for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 12:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRaydmCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5A51F0092B;
	Fri, 11 Dec 2026 12:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993436;
	bh=3bkA5ROfZkfy4RMTT9f7D7j5XrjDTnmeWVVPxGlSXZo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XRaydmCeSnuiEt0LGm2HvwAvwsWD9/evaocNRSzbZ50D/BFA6HbI12+Tn1UqPQRZU
	 sCMuUFBMxYMGTmJ4iihso5mWZBRMReOWt8iQotwteVCaXmTc/g4Fqxpywz7OTn6hp4
	 78SvP2m7Tyq1xBhYVNpu1RRz1/mZdCoNk38ntWygqfNX+Sgwur4mTJ9TgtSYfPB1qR
	 gG90FeK3XWxgK/GyEMvuwid0oB7JmCWsEI9uF7fp6JYUEwqwoEJguPs55oOUnDPmkm
	 64Y+XyyiciKKb+X3hqz86OE8hXgQ3hTsoJ+tpSkQdfLsxLAYsI0hG1PWqBB2gOOtPX
	 WBGbyKZyURHFQ==
Message-ID: <sashiko-outbox-263436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fscrypt: Don't limit filesystem to 8 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Vacek" <neelx@suse.com>, "Eric Biggers" <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
In-Reply-To: <20261211124133.758578-1-neelx@suse.com>
References: <20261211124133.758578-1-neelx@suse.com>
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
Date: Fri, 11 Dec 2026 12:50:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fscrypt: missing struct blk_crypto_key forward declaration
  breaks builds
- [Low] fscrypt: for_devices() lacks locking/no-fail docs and leaks
  internal args
--

commit 39c25c3b529cd96bc5fe2a07deddb3c379449768
Author: Daniel Vacek <neelx@suse.com>

fscrypt: Don't limit filesystem to 8 devices

This commit replaces fscrypt_operations.get_devices() and its 8-device
stack array with a for_devices() iterator callback so filesystems can
walk their own block devices when setting up or evicting inline
encryption keys.

> diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> index ecf825cafa6a7..815fcef509148 100644
> --- a/include/linux/fscrypt.h
> +++ b/include/linux/fscrypt.h
> @@ -52,11 +52,12 @@ struct fscrypt_name {
>  /* Maximum value for the third parameter of fscrypt_operations.set_conte=
xt(). */
>  #define FSCRYPT_SET_CONTEXT_MAX_SIZE	40
> =20
> -/* Maximum supported number of block devices per filesystem */
> -#define FSCRYPT_MAX_DEVICES	8
> -
>  #ifdef CONFIG_FS_ENCRYPTION
> =20
> +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> +				       const struct blk_crypto_key *blk_key,
> +				       void *mode);
> +
>  /* Crypto operations for filesystems */
>  struct fscrypt_operations {

[Severity: High]
Does this break the build when linux/blk-crypto.h has not been included
first?

include/linux/fscrypt.h does not include linux/blk-crypto.h or
forward-declare struct blk_crypto_key, so using it in the parameter
lists of fscrypt_device_key_func and for_devices() creates distinct
prototype-scoped types.

Because fs/f2fs/super.c never includes linux/blk-crypto.h,
f2fs_for_devices() declares a third incompatible struct blk_crypto_key
tag and fails to compile on the device_key_func() calls and the
.for_devices assignment.

Adding a file-scope struct blk_crypto_key forward declaration, or
passing a single opaque void *data pointer instead of blk_key and mode,
would fix this.

[ ... ]

> @@ -181,20 +182,20 @@ struct fscrypt_operations {
>  	bool (*has_stable_inodes)(struct super_block *sb);
> =20
>  	/*
> -	 * Retrieve the list of block devices to which the filesystem may write
> -	 * encrypted file contents.
> -	 *
> -	 * This writes the block_device pointers to @devs and returns the count
> -	 * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> +	 * Walk the list of block devices to which the filesystem may write
> +	 * encrypted file contents and call the given function on each such
> +	 * a device.
>  	 *
>  	 * If the filesystem is block-based and can use multiple block devices
>  	 * (other than block devices that aren't used for encrypted file
>  	 * contents, such as external journal devices), then it must implement
>  	 * this function.  Otherwise it's not needed.
>  	 */
> -	unsigned int (*get_devices)(
> +	int (*for_devices)(
>  		struct super_block *sb,
> -		struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> +		const struct blk_crypto_key *blk_key,
> +		void *mode,
> +		fscrypt_device_key_func device_key_func);
>  };

[Severity: Low]
Should the comment on for_devices() document its locking, no-fail, and
error-propagation contracts for future multi-device filesystems?

Both callbacks passed by fs/crypto/block.c can sleep
(blk_crypto_start_using_key() acquires tfms_init_lock and allocates, and
blk_crypto_evict_key() calls blk_crypto_hw_enter()), so for_devices()
cannot hold spinlocks or rcu_read_lock() across device_key_func().

fscrypt_destroy_inline_crypt_key() ignores the return value of
fscrypt_for_devices() and immediately frees blk_key.  for_devices() must
not fail or skip devices on its own during eviction (including under
reclaim), or blk_key will be freed while still in use.

The comment should also note that for_devices() must stop and return the
first non-zero error from device_key_func().  Replacing blk_key and the
internal void *mode (NULL during eviction) with a single opaque
void *data pointer would also keep fs/crypto internals out of the
callback signature.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211124133.7585=
78-1-neelx@suse.com?part=3D1
