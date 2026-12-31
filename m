Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683351;
	b=w4Lt3xx0I3NM4ZclMj3f349Nzi3SD++juieh9V80Y5rXrNU9Q4lM8cEaxuej8ewaL9uo
	 XxMWUWPmM4p8hpdh9hYaPPmmQlXl+vN2YmaIiZ1CeOUJXQV9KUqxj0dJayC5DwXM23TZZ
	 84PO46UOd9a4Ur1kqvYpYk5/sPeLV4xebaZNV/9XwPBJLozjMlhazRkjlDVYdETDPBVzx
	 ZdxC6t72djL2WjPKhpqhbNG1uQla8OGi27uu1QLs9bArFhwgSnYBODK8eM7Eml0GKrTYF
	 imyd6py4j/ADMd9CFGmJRY9lAuC4I6lHCKx3gxhXEOV/u7QkkbfQU3b+YdBPIQRC4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683351;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L+0wMwJm+/hJy+7x8yTp2sqMeMsvK8132bE3YdKDP2A=;
	b=sbKXDayFS3oPhRG1tCnf/uCkuSFpbqRICAKuKmsBD6kHOCC1uaMdKK2ABvLlEQUQEWGv
	 fbVxYGiGOQUDSk1lK1zLrU6cgCDlGT8JEA+2sktqmRQlOIgFTvfY2oqQUMmp10gtFSWzZ
	 JIsckxq58XnhfnygVFFfKqctFRWop24M0pCdNYNjl+dZZW0GjIpePFG5Zfc6UQKreETlA
	 OYr4tgSB2YDM1F87n8AN64GEsVLMh6Ox9fqyh4qPAoRlaBw4fPb1W/PFkO6TT0CRhcv3b
	 aTlYDoq9eNL7dN+7nyYh21VV68A7aA66Nd2pM4ZxfbtzZwD2SdrTaQmnlAEaL2sH5iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL080O1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163E4606A31F;
	Thu, 31 Dec 2026 02:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL080O1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AC41F000DA;
	Thu, 31 Dec 2026 02:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683350;
	bh=L+0wMwJm+/hJy+7x8yTp2sqMeMsvK8132bE3YdKDP2A=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=ZL080O1HMIuL8YKgeFKwPzXAw/OO9ovigmN6Gzt/888MpYN7M7LtgYMfq3DAGV10J
	 vkfAq+9uPQ6/7xaZsLZq5kMTpJPptuzth2+0+Pns+xd+mb4GSTn3Qrf6MRQJtAh0Gq
	 6PD6ufqQvZW9ioA1sEOQRWU1YTkiSiSkw5cyq+VzMbwi7puyaRG64sUQ7t1OcOi3DD
	 ov2/f4ucB0raiLlkg00vQqq8WvjJVEU/+1/cro4vsVigSjCf5uBNbb5Po+O56f+bcW
	 rvXqDn1F+ymYT2OqPfr5pWlzmO+//xNyYM7OE4gQ+lNNTKXU831wor0i9KxI9YAFw7
	 Xj2Z582Ijdsow==
Message-ID: <d4ac49d9-f95a-45ce-8611-bb21d5be5bf5@kernel.org>
Date: Thu, 31 Dec 2026 10:15:47 +0800
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, linux-fscrypt@vger.kernel.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, Xiubo Li <xiubo.li@clyso.com>,
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-mtd@lists.infradead.org, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] fscrypt: don't report errors as policy violation
 in permitted context check
To: Eric Biggers <ebiggers@kernel.org>
References: <20261230084051.3372853-3-chao@kernel.org>
 <20261230084051.3372853-4-chao@kernel.org> <20261230204312.GB2538@quark>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261230204312.GB2538@quark>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 04:43, Eric Biggers wrote:
> These two patches have no base-commit, and they don't apply to mainline
> or linux-next.  There's also no cover letter.  So while I'd like to
> apply these to fscrypt/for-current once they're ready, I can't really do
> anything with them yet.

Updated in v3, please help to take a look.

Thanks,

