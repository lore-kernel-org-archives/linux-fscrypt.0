Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707356;
	b=4jQ3b3sljVU4R4MUN6NLTNMTEFMgkX/EbRgkqwKMIXDdw4qgK/dqlyE8j3yXUFak//od
	 Cd4vj0LN3QQikZ8Yt6W4ETWP4SuxvyITrr3TIO3HuG/oHtfmVutkHEonFCGiAFJ5M4OGU
	 JOc7CoVwWaw87iAUtjHFv5giX675ldRJZpPfouHQSVzCmZvHdO0+x0PgtrDcFNjk1rAkj
	 k+t9KtVtsUyg+EMXtNiqyBVJn1ytQvG/JL5c5XITvxUnO7iJGr9bcegLJeWxCbafrcSpX
	 GmmnVoCS13DnN/XFOtXmPIh8V4sQ05AGiKmIFULEei//wQ15RuTP+A1IR+URNpuHkeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707356;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=duYDG6yfiWhMcjZbJpUG+AmSNdCO6gYr+m3p9ZWM8wM=;
	b=fjmD3RI9J+XwSpwGSKQ3RSG4tbHmkeS3tgYAKc3GWbxXbJuPmXwTzi3LhgWP4Qitc9B7
	 rzUR8pNQIK87atlf233uYKqzldK+Ggq4nm/FNc/E1FREKLglPUVVZdsp3Pp8ATNUW9C2o
	 M/kgvbzch2V2Io8mKLqynv+qe3YzHhItlm2F5tNzsHjvXe7m6P50NjAWns0OdLz14/Zlw
	 lZtKSBHmbqUfA4ZDu7pa7SNzsSBQ4tRtV4lJwgXByySsTKegYUdXQiQk1gOXlUlk3SxSO
	 8qmArEmGSGNb8hPiaqrK6GelnAQUSOphwFlOq0G+GpEEteGXz0U7y7bj4paA9W6AF2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3OF2JEU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9510606A31D
	for <linux-fscrypt@vger.kernel.org>; Tue,  8 Dec 2026 05:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3OF2JEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B331F0092B
	for <linux-fscrypt@vger.kernel.org>; Tue,  8 Dec 2026 05:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796707356;
	bh=duYDG6yfiWhMcjZbJpUG+AmSNdCO6gYr+m3p9ZWM8wM=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=V3OF2JEUL3z1YKFtrmmKWmrN/mApYbbVpiVKTCp0B+MFhYyu+N9gWc3iIHbQM9ZFO
	 DFh4gC1dRWdHACvWsKYUBcC60NTEwmN1ydf2pDK0jEAgoo7wCv1Rm/9Z31l5BmFTqz
	 6HJKLYxd0d9xLY3gq464aP08C9/eiyklUMaGwjrbYp6+QiKyH2BK00JUZLktSOCex0
	 nfbtcfyfWPp3pvMvlhb8BB/PC74Zu8dj1lW5WZbisw5CrvwGQnH36C5EmHqAVPh++I
	 qlMuSUl9KB4oieiT8YPXknWu6FQDaZoqVzfeoOenZXkbqpOmqEtm2laRNjNJTvcxJ5
	 bnZCbrxbN0JyQ==
Date: Mon, 7 Dec 2026 21:22:34 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Subject: Re: [PATCH] fscrypt: Defensively check max_len in
 fscrypt_prepare_symlink()
Message-ID: <20261208052234.GA33613@sol>
References: <20261207010621.56465-1-ebiggers@kernel.org>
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
In-Reply-To: <20261207010621.56465-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 05:06:21PM -0800, Eric Biggers wrote:
> In fscrypt_prepare_symlink(), there would be an integer underflow if a
> filesystem passed max_len < sizeof(struct fscrypt_symlink_data) + 1,
> i.e. max_len < 3.  All current callers pass at least 1024, so this
> cannot happen today.  Nevertheless, defensively check for this case.
> (Or rather <= 3, since symlink targets cannot be empty.)
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  fs/crypto/hooks.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/fs/crypto/hooks.c b/fs/crypto/hooks.c
> index 6f73cc091786b..4f1fe64474393 100644
> --- a/fs/crypto/hooks.c
> +++ b/fs/crypto/hooks.c
> @@ -278,6 +278,8 @@ int fscrypt_prepare_symlink(struct inode *dir, const char *target,
>  	 * counting it (even though it is meaningless for ciphertext) is simpler
>  	 * for now since filesystems will assume it is there and subtract it.
>  	 */
> +	if (max_len <= sizeof(struct fscrypt_symlink_data) + 1)
> +		return -ENAMETOOLONG;
>  	if (!__fscrypt_fname_encrypted_size(policy, len,
>  					    max_len - sizeof(struct fscrypt_symlink_data) - 1,
>  					    &disk_link->len))
> 
> base-commit: 922335a27f332d2576a08c8befa17643b3521050

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

- Eric
