Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525673;
	b=tmdLPO7oRG5wUIQQYGoChfE0fjN6MMrcS0/CVfE/bebZYFu7wmuOHsKS4PI+2zfMhr3E
	 Ds45qwtr5N4PFxNnDmhKn/U1pSRz1cK4++E/letFqu0QH959GGsskIYlBAmvCKvFlWdIz
	 TuWYXGuXVzShtuyfYUCE2WUY1R3jcriV9psKgYwqXbMVmQCOxPDO+HDOjLcgBPQ0YFCmN
	 xlGKXsaBX5n+RNWlJC+WIEGfl2k/bAsbpV/99DRDV7KrkmoZX0BXiQv44Zv3FjddQNRmU
	 6GLMNWs3/1KXd5gZA4wnQ5Pr6VYoPI4TUe/9Kezn92yWjWy4LdgOtJrM3xzhlf8CE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525673;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zR5hNLADbIWnGnREg0ZCsPYPLG8ya0H5kNRuudsG0pY=;
	b=RL8+vFKt43WtPpZzigsRt++7TFKaWMTV7jcJoBpgGZLBSmlmeZQDPxOehMVLwyTwDHtw
	 9lzAF5jM0vpmgndmEHkI5AuQ3VtX+Ei8g0DsyWGuSpUTklY91dS0HckT5wIpOhXP3IofX
	 x1HVDRP18zc4BHP0J18GhQxCh2+VEObGa6K8+GMREP8cOZfALGObrHapPQw50ZpK5p2xE
	 FGWfHJSAUqqpX1NecYUEBZvl+b59uqk0Kb1SMToWi5jR4fIhq7nYdy/W/7tOHtCAPzimI
	 n1h3X/T1K65FBoNHLDMyEsOavFMlj7dspkYNvaf7hmhk7vMFzTtb5Xda8XgyGhEBsLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxKMzD8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CA8606A321
	for <linux-fscrypt@vger.kernel.org>; Sun,  6 Dec 2026 02:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxKMzD8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32031F00A10
	for <linux-fscrypt@vger.kernel.org>; Sun,  6 Dec 2026 02:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525672;
	bh=zR5hNLADbIWnGnREg0ZCsPYPLG8ya0H5kNRuudsG0pY=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=nxKMzD8oHqJgLCD9i+mfN2JILg9eQql/VrYPt+C+FwZ/niM5tk6koheewLhykNeMe
	 F+zdIZ7wzurp+uloaBf6bf4Fhb7S4WHDz+0e3HRjtZfusc2db0iwpGHvlkPfVWYRdW
	 FoFTea+SViB//xeFSSK4tz5KCxGAeuoGjIi1dDXwn8R+88w2NE4Sh/kL8UOjDEVcRJ
	 XODq1hxWkUA3MXSz35wbSDF4PmRq5hwrWDPr1AA9v1Ljr0BfI181kSXe5q5T5pmM2Z
	 sSZgISyXuRew6bZ0oXAqZaNOEWrEIh0bPxBelawLfFJJ8c0brvYhWizCsgLzyqTTG5
	 LrYcy9QFWIHOg==
Date: Sat, 5 Dec 2026 18:54:30 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Subject: Re: [PATCH] fscrypt: Clean up outdated and incorrect comments
Message-ID: <20261206025430.GB367854@quark>
References: <20261204084845.50255-1-ebiggers@kernel.org>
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
In-Reply-To: <20261204084845.50255-1-ebiggers@kernel.org>

On Fri, Dec 04, 2026 at 12:48:45AM -0800, Eric Biggers wrote:
> Clean up a lot of comments that aren't worth their own commits:
> 
> - Fix outdated comments:
> 
>     - inode::i_ino is no longer 'unsigned long'
>     - fscrypt_get_encryption_info() is no longer exported
>     - fscrypt_initialize() no longer allocates multiple buffers
>     - fscrypt_encrypt_pagecache_blocks() is no longer used with bios
>     - blk-crypto is now used for all block-based filesystems, not just
>       for inline encryption
>     - fscrypt_verify_key_added() no longer returns arbitrary errno codes
>     - FSCRYPT_CRYPTOAPI_MASK is no longer passed to multiple functions
>     - Folios now exist, and various things are now folios, not pages
>     - Prepared keys can now be blk-crypto keys, not just "tfms"
> 
> - Remove some remaining mentions of a file's own name.
> 
> - Remove file-level change notes.  They're redundant with git, they're
>   very outdated and incomplete, they convey very little information, and
>   many of the notes were on the wrong files or referred to removed code.
> 
> - Remove vague notes about there not having been a "rigorous security
>   audit".  This code and the cryptography used have been extensively
>   reviewed by now.  It's not clear what the notes had in mind.
> 
> - Remove the vague and misplaced AES-XTS standards note from crypto.c.
> 
> - Fix inaccurate descriptions and references (@ci->ci_policy.flags,
>   fscrypt_prepare_link(), ->descriptor / ->identifier, HKDF context
>   byte placement, and ->set_context() locking).
> 
> - Move kernel-doc Return: sections to the end of their comments.
> 
> - Fix various typos, grammar errors, and formatting nits.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

- Eric
