Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004533;
	b=2b1SOSVaiffRI5mzPzeHTEScjpWGa09cUWejDTpcUrgb9ZxUPqM3zJmcTiOdkqhKOCX8
	 Ynfd+LDb168zwwcVceaoJDZEvWhYyjCMJnTu9Hyf7gSd0bD0be80ZcVhBP7CI0RT1bI0x
	 jT8ZmlOiv1nLOrxOAq8CGHfv9kZlATq02xzqAC8wG7Xc8bJr3lCEijsM3MYjwfhdAfOas
	 qlbAp6ud/YsblC0Ie8NQQUyYTCLSDpW23Wo70MZS55oa3+UtLqyowqs1k291TU0Eb54m9
	 IKqHlqHE2q5ZjBUdDNN1a6HvZ+2txYw+FHeE4l6KtgXlLzJRte9gi5r3ltQrVAkBBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KV+g/+U6ACn7560RAQGD3YggwtV7rLUyq2LNnfmQtss=;
	b=XFTe83aKNohbYfa18rs6cgqf9mXdhGMKBJDx6fH8ytkhHnA0q9CwlXDLeARbpWdOlQ7B
	 B5RN2vOOTXWLYpS1X85R90H6aW/CLsOo+GejCQVxNOWl2luUOTlQOQiZW6OJTyV26RNfO
	 eNKhBErFUWKPYUrlaiwk7XfAX1yjBIP91gio7E2A2HddlTioNunOosnTcMSGKGNpJvlWo
	 N2fAF6tEQszYNgde6/Xff8KCSyUDMdbi1ERU2UL2wCsuJ9ju+B63wuNWtIc4aWzv+oio8
	 LAI+Z14t/M6PCTqmPWsjpSU0d/iye3aMzKPy9c+4b1m9Yz0Z2cSApCfim22VqSKfpZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQlj5hjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E902606A31A
	for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 15:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQlj5hjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC821F01563;
	Fri, 11 Dec 2026 15:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004532;
	bh=KV+g/+U6ACn7560RAQGD3YggwtV7rLUyq2LNnfmQtss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fQlj5hjKykATBmAxWIig4UpJ5Rasj3N8MQm8jzAYmRD3aJJ3U8Wh/NkVu8s82qj/M
	 3Q2bkWZ7Cb/gLjhgQLK+xNNIeTSYW+T91G84XG0k2UWR6nP93Tqi/GismOgApw+B7Q
	 79PKxz0jq4uVVPW8xvxuwwRp2UFGo4Cww4qr3nGe1FLvyHdDwAGIH1kLQedF0/4V2n
	 Mb4D3wtFRmyYEuoZ23jgfvq8vmSSc9AQQLciHwhcNZYRk3IN8VNOmh7dIAmuiBgsHX
	 VIWguiS6W7kcc3L5J5OC5EhPALRQx4zW5l/xM6rjD2uEmyHutIpTkcdcannHh7gbJr
	 lQSbqE1y7F0OA==
Message-ID: <sashiko-outbox-263882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v2] fscrypt: Don't limit filesystem to 8
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Vacek via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, "Eric
 Biggers" <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Cc: "Daniel Vacek" <neelx@suse.com>
In-Reply-To: <20261211154059.778777-1-neelx@suse.com>
References: <20261211154059.778777-1-neelx@suse.com>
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
Date: Fri, 11 Dec 2026 15:55:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fscrypt: for_devices() mixes fs_reclaim eviction with
  GFP_KERNEL key setup
- [Low] fscrypt: undocumented infallibility and reclaim constraints on
  for_devices()
--

commit 1ba776c87d8660d07bb6f9b931c8419402d9906e
Author: Daniel Vacek via Linux-f2fs-devel <linux-f2fs-devel@lists.sourcefor=
ge.net>

fscrypt: Don't limit filesystem to 8 devices

This commit replaces the fscrypt_operations.get_devices() callback and its
fixed 8-device stack array with a for_devices() iterator callback implement=
ed
by multi-device filesystems.

> diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> index 67df7cdbacaae..f953d859e3cff 100644
> --- a/fs/crypto/block.c
> +++ b/fs/crypto/block.c

[ ... ]

> @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_=
prepared_key *prep_key,
>  	}
> =20
>  	/* Start using blk-crypto on all the filesystem's block devices. */
> -	num_devs =3D fscrypt_get_devices(sb, devs);
> -	for (i =3D 0; i < num_devs; i++) {
> -		err =3D blk_crypto_start_using_key(devs[i], blk_key);
> -		if (err)
> -			break;
> -		fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> -	}
> +	args.blk_key	=3D blk_key;
> +	args.mode	=3D mode;
> +	err =3D fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
>  	if (err) {
>  		if (err =3D=3D -EOPNOTSUPP && is_hw_wrapped)
>  			fscrypt_err(

[ ... ]

> @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_bl=
ock *sb,
>  	 * Evict the key from all the filesystem's block devices.
>  	 * This *must* be done before the key is freed.
>  	 */
> -	num_devs =3D fscrypt_get_devices(sb, devs);
> -	for (i =3D 0; i < num_devs; i++)
> -		blk_crypto_evict_key(devs[i], blk_key);
> +	fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
> =20
>  	kfree_sensitive(blk_key);
>  }

[Severity: Medium]
Can a dynamic multi-device filesystem like btrfs implement for_devices()
without an fs_reclaim deadlock?

fscrypt_for_devices() calls device_key_func() from both key setup and key
eviction.  During eviction, blk_crypto_evict_key() sleeps in
blk_crypto_hw_enter(), so for_devices() cannot hold rcu_read_lock() or a
spinlock, nor can it allocate a device snapshot under direct reclaim.

If for_devices() holds a sleeping lock such as btrfs's device_list_mutex,
key setup establishes device_list_mutex -> tfms_init_lock -> fs_reclaim via
GFP_KERNEL allocations in blk_crypto_fallback_start_using_mode(), inverting
the lock order with inode eviction:

CPU0                            CPU1
----                            ----
lock(&device_list_mutex)
                                fs_reclaim_acquire()
                                lock(&device_list_mutex)
lock(&tfms_init_lock)
fs_reclaim_acquire()

 *** DEADLOCK ***

CPU0: fscrypt_prepare_inline_crypt_key() -> for_devices()
      -> blk_crypto_fallback_start_using_mode()
CPU1: evict_inode() -> fscrypt_destroy_inline_crypt_key()
      -> for_devices()

Wrapping for_devices() in memalloc_nofs_save() does not break this cycle
because other filesystems acquire global tfms_init_lock without it.

In addition, iterating devices only at key setup and destruction does not
handle online device add or remove, so a newly added device misses
blk_crypto_start_using_key() and a removed device misses
blk_crypto_evict_key() before blk_key is freed.

[ ... ]

> diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> index ecf825cafa6a7..004d924f8e5df 100644
> --- a/include/linux/fscrypt.h
> +++ b/include/linux/fscrypt.h

[ ... ]

> @@ -181,20 +181,22 @@ struct fscrypt_operations {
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
> +	 * a device.  The given device_key_func() may possibly sleep so any
> +	 * for_devices() implementation should call it from preemptible context.
> +	 * for_devices() should also return and pass with the first error
> +	 * from the device_key_func().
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
> +		fscrypt_device_key_func device_key_func,
> +		const void *args);
>  };

[Severity: Low]
Should the for_devices() comment state that it must be infallible and
reclaim-safe?

Commit 6fe4e4b8259e ("fscrypt: Avoid dynamic allocation in
fscrypt_get_devices()") made device enumeration infallible to prevent
use-after-free bugs on key eviction.  Returning int makes for_devices() look
fallible, while fscrypt_destroy_inline_crypt_key() ignores its return value.

If a future for_devices() implementation fails on its own (for example on an
allocation), blk_crypto_evict_key() will be skipped on remaining devices
before kfree_sensitive(blk_key), causing a use-after-free in blk-crypto.

Documenting that for_devices() must never fail itself, runs under direct
reclaim during eviction, and invokes GFP_KERNEL allocations during setup
(plus checking the return value with WARN_ON_ONCE() in
fscrypt_destroy_inline_crypt_key()) would make the contract explicit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154059.7787=
77-1-neelx@suse.com?part=3D1
