Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707432;
	b=DIcHRgUmK47obj//woTXunyowyH1sxJmtZe9hKqbJRF4HAFvRECsLP269cLqKDARRi7R
	 f0HQuyomJCXmdF7Lc1StLzXfiYctcIw6Ld9U5ENJQyOQmbHre8L0SfxW/lZ5lngFwUUjT
	 BibD9KqnVvDHh4cwA1kcEeWF5U2wM8tomh5aKQ7z4EQxgIQd86s5zCVuUJUhCqgCrkCag
	 dMD/XYkxIOqv+RUS3QB8NqGO7+9Cbf07VjAYdRvXCN98IX+G4jbr1wE/k1s5W2z5iwGMo
	 P8NCBqqb2T9c6/rAVfRrFpHQJ4RYeCIMkfL6QCCBDl3XSAi5e4Av958T6usbW3vutvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707432;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mKoQH9rBVZpPCFsGaB9tiKGij6uFlv6+XGFrV3JHmhw=;
	b=WAzx2EeC00CEOQr5dBnlaiwNUidl/abw3AdnUK6iaf2lnKQYdhH6FUkdrOOnPPdyt41D
	 t26K4dR8XKWDw65Y6hIvwrrQ/Hyjyw6KP1Ibz8tynSocgvFx2tZO5pXHuvCjs5GrDlYWd
	 IJYt82nMUEeqTqXctQaT4d0utb4pRinOhdRyvP0tEgZdg12R5atimAT0P554XLagBO/iD
	 ZX9UrIZprqxs7neUx72VBQiudFsOp5VYRkVY1b/h7Z++vKSsK8biqPjvvhqyoeREtd883
	 3muw1D5CA5DygwRqMc3bzxe2K/DPbtEejqEFYVDYbZ1+xh0WtWPUnPeqa+DwFT9XO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJUkFS7s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB30606A31D
	for <linux-fscrypt@vger.kernel.org>; Tue,  8 Dec 2026 05:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJUkFS7s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FF71F0092B
	for <linux-fscrypt@vger.kernel.org>; Tue,  8 Dec 2026 05:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796707432;
	bh=mKoQH9rBVZpPCFsGaB9tiKGij6uFlv6+XGFrV3JHmhw=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=JJUkFS7sjAyWqMlVNIJOHsIZSsvB6/7UioARYxov3F+FhK7JFe7Fb/yc3jvVCAoKq
	 EZW4h3ynOguJLaVvw6EXBjvGa/PJQUiliygFaIwqAz3l04b0B8TrKoqEcmT1eBBRhV
	 9NlsQ6vhs0UJKpROSqKxnOVCgBxUSKCSVL/t4LErKyGiSlF0lqMQlKgXRaTllnTX1D
	 e3t33X1UPksK1jxjbDhzyWf35fW0nmiW/OV9fdUH6As8VzOrUYOCGYe5d/AcV+lN2e
	 ZM5F0U7zUbyBhqZzq1i9HqBDgvzotJwkvVEwJwGkBDqRnDhM+PEINwROIt1R8uWqY/
	 KGRsmeneOsQpQ==
Date: Mon, 7 Dec 2026 21:23:50 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Subject: Re: [PATCH] fscrypt: Avoid temporarily double-charging the key quota
Message-ID: <20261208052350.GC33613@sol>
References: <20261207020603.77422-1-ebiggers@kernel.org>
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
In-Reply-To: <20261207020603.77422-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 06:06:03PM -0800, Eric Biggers wrote:
> If FS_IOC_ADD_ENCRYPTION_KEY re-adds an "incompletely removed" v2 master
> key concurrently with the last referencing inode being evicted, it
> temporarily double-charges the user's keyrings quota for that key.
> 
> As a result, if the user happens to have remaining quota for only one
> key, EDQUOT could occur spuriously.
> 
> Of course, this doesn't affect practical use where usage stays well
> below the quota.  The key quotas exist only to prevent denial-of-service
> attacks; users aren't supposed to get anywhere close to them.
> 
> Nevertheless, fix it by clearing mk_users from the old struct
> fscrypt_master_key that's pending destruction.  That releases its quota
> before charging the newly created struct fscrypt_master_key.
> 
> Also drop the structural reference to the old struct a bit earlier.
> 
> Fixes: d7e7b9af104c ("fscrypt: stop using keyrings subsystem for fscrypt_master_key")
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  fs/crypto/keyring.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

- Eric
