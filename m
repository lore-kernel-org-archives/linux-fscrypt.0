Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707453;
	b=K1NLHNtE+FSvE07fxKo+OnkvXTMtTatgN29fg60NiiR9M7adf+WU8afSZvOr/5Oz1Spr
	 KDoXzLDgdUGEA32RzbvK/T0G0dpW4lJp1y6tB2kpnzorpedEUD98bw+Zsu6NnqmcyDt7U
	 dQO7zbzvxl8psjebYvLSH18THX+oX9/eYiDEMLd23ipohDcHYmCPT3uEd14d0m7UYBruu
	 qzLZP2osJueLK1WGVFzwBorw2P0j7sP7lLrvT3IuNyY/4V36YRh7OwUa5JRcsKfvNb01A
	 jyL36QeH2eZNfGpdEvEamAHwkJbxsrNuZusR5C5zDleaeDAq7YSD1DnpN7zfR2vapuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707453;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VJtZb1jUkfOQpsMzkwBYD8MuzaA4amhY3KQKWxvED84=;
	b=LCwkyM0+O+7u5RN6BNdgAjM6qzsAysSfKIFhwca992ctKSZrzDkJtLuCyuVziIdINow4
	 vOn2cweV8VS5gevO1SkQJwxtw6u5zWlA0Rz5QJePnpDjh4Ba1hjTG7tTH+5I9ncyQ4sDX
	 IDakv8HOvKseQfZU2fXqRCpWc+Iy07tAfdCODJu7N12D3fYhcp/JM9F6I3vj2umxKl6Ry
	 w/KWtAFT1iE11S5QXfbQsclxSW8bJnm1P1dqWcD049eJcEyHAdVvzNKLnOaoBidltVb7I
	 FYqrAPAo7H3hWNQ/0rnzdcH6i5GGyngwyKIClHl0WfvSfTO2V6rLV4P3LNJIvUAOPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aE9wC5Wr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F59606A687
	for <linux-fscrypt@vger.kernel.org>; Tue,  8 Dec 2026 05:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aE9wC5Wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A921F0092B
	for <linux-fscrypt@vger.kernel.org>; Tue,  8 Dec 2026 05:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796707452;
	bh=VJtZb1jUkfOQpsMzkwBYD8MuzaA4amhY3KQKWxvED84=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=aE9wC5Wr2wPi99TycxtBLca56i/FENzdjc/cQxUqA1K+bo4lfRk2s38x6xSqwII6U
	 rUNivjNgU/wB6Y4iH6D0p642gN586DGHegoKh+zOBDABFg4KS6ia/Y2A/yK8zaxLZC
	 jVLf1Y/FuJhFM49V11PagJhXSxdR+jDr86VIIkXz25fCSwMi/285eh2hiat4vIV6p+
	 hRowTE0jy6grhW2V548AcQOoeuNwx4KsZmqz/2PTZPLmW5fvBThAnjDgSvO/tjNjCe
	 LcHjYR46lS7cPu4os0Mtjn0jxrwC6hIs2dzI5hYMDuHMVqwfRhjCe+6kj8ydWZ385A
	 i2RDMw0vt6XxA==
Date: Mon, 7 Dec 2026 21:24:11 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Subject: Re: [PATCH] fscrypt: Defensively check oname->len in
 fscrypt_fname_disk_to_usr()
Message-ID: <20261208052411.GD33613@sol>
References: <20261207031456.91592-1-ebiggers@kernel.org>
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
In-Reply-To: <20261207031456.91592-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 07:14:56PM -0800, Eric Biggers wrote:
> fscrypt_fname_disk_to_usr() assumes that its caller provided an output
> buffer of sufficient size.  While all current callers (except ext4's
> dx_show_leaf() which is debugging code not built into the binary)
> satisfy this precondition, add defensive checks to enforce it.
> 
> Also update the dst_sg initialization to use iname->len rather than
> oname->len, matching the length actually decrypted.  This doesn't change
> behavior, but it avoids an edge case in crypto_skcipher.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  fs/crypto/fname.c | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

- Eric
