Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525649;
	b=q7XRtOkvOAC5acDkKPBziLoF4+Mrj82P5hfC41r3pESG2bJZt/xgCky9mQtZsBlys+Fw
	 BraFljZg3Vv5exFweBIsBUo3O9nwCYd6QDfDCl9vszPwOCdxq1V4vEM/qS/TT/LjEMeN+
	 y7GayDWmS4IhetON2mlWiDKGKphkmqBmRJcoFM1kGLyz4uK7OyKqLoWFmRE4QiWhnRihc
	 gtpvoqZe/EE7GPF1BP0kmTzIffbHNZ6qSVYndbWTYJnD4D3oIqmUNhZbBoUN2L3E3OvxU
	 n4pHqsNWQpRM2Xd9MffY7mMVicLQ/i5Nk04fpb6g4Bcol/h56QX8UoEOtK4ROnn5lJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525649;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LWewYG5BRV1ewoaff+X0um5CUKg2mv7GHBPIEJrS7Nw=;
	b=ag7J3W61vgyx8/UtW1a2px8x4NrumqDSEil6Z61zmqAxKi/3QGAPHZGUMeNYHDlgm6/1
	 oVtCOeEo1vKSslZ8DUljZzHGKD91BJg2Ifp9eWK8a9I5PlytP3ekMr9XDmdrkKpoMJjCp
	 yw2uv2eYQWtX14kn0Ok8ZcZMKQxI2gIDJShez+qAFLOqidpUzZydsHhkPEnMc8QT/TG/G
	 Ii7S7wTBiPcoS1MUAoOxRh0mR9C8xPyLQg6VlfuzFATMReKGOS99s4nchk4qnE/VOBwP2
	 f6zgvwkcQ6En/jGPscZKhnXBDcdChl/6X8PzmsIqI3DbszRaKc56XZb7v0gaIJJCQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFYV1Ahp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35018606A31F
	for <linux-fscrypt@vger.kernel.org>; Sun,  6 Dec 2026 02:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFYV1Ahp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E1C1F0093B
	for <linux-fscrypt@vger.kernel.org>; Sun,  6 Dec 2026 02:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525648;
	bh=LWewYG5BRV1ewoaff+X0um5CUKg2mv7GHBPIEJrS7Nw=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=CFYV1Ahp18sToT/YHQQ2UgpNNL8Hjda2TQsHp6uXJOZuNQeSiWywMGViMzQY+M9Bc
	 I/lcqwLNpWcoc9zLaiDjqlNXUwNxSNu1x7Jt+BSWNzE4Jx3DOYexS4TTEE1ZMY25UE
	 CeWj9CXMXRyALjAIxGSozqM67vw64r3LKNXBha2lF3e903tFBlWeaWsH7fhd/vOwQ3
	 X5Pgj+DGaNbZ9XG10qMtDOgvAHZVfd92zKoNEcDT8/0S0BhcakhzHfeqXnsdlep7tk
	 PzXQIIZz70Eh6lIEzE6tgb2+0arp9yBrE5zGKBg2lrDskTMjIG329DCrK3dY01AjL1
	 +cFgGOQ5EHSog==
Date: Sat, 5 Dec 2026 18:54:06 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Subject: Re: [PATCH] fscrypt: Remove extra newlines from log messages
Message-ID: <20261206025406.GA367854@quark>
References: <20261204085058.51420-1-ebiggers@kernel.org>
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
In-Reply-To: <20261204085058.51420-1-ebiggers@kernel.org>

On Fri, Dec 04, 2026 at 12:50:58AM -0800, Eric Biggers wrote:
> The calls to fscrypt_warn() in fscrypt_derive_sw_secret() pass a format
> string ending with a newline.  Since fscrypt_msg() already appends a
> newline, this causes extra blank lines in the kernel log.  Remove them.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  fs/crypto/block.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

- Eric
