Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201399;
	b=vXBnCNSFm5fmSM45+sRoc31UH4i4XEgkfOS34svvR2V/+WuDdPHErWgwXprBYNmYILkq
	 voh9WWj4/ZZSyOehuOtrkbWZA6bFUzQGekdkR84lz/xkfi82VMNBOxpyLz7Nkh82Zqb7d
	 MNwWh0PsDES6fsT4xKckoGCkVuS9SNVUYETzlIj7UH9b3QBVQz6wZvySBJVDrydq/OTV1
	 xo3vjK6W6HLn7dSg8w/A/AdsKOaFhDOQjf1Nlx9Tjh2NiG4MfwMGOqdpH/j6uLLu0KGb/
	 oQ5vCBO9sTbbUrLXi1vAeVG4sJ5REcglixd++o166hKDxGWOR7c7KZciVJMgqmo5SpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BpLWiXdOSkjVKRGmNYXm5we+2KCglmGRWP3Cc3nYEi4=;
	b=IUE/evuomZ9CxvFeAjv1/BC+mfO0Gjbr+Qog2fvlhd+p+oo1xuvB8RBG0yAA8knrZ6Us
	 8hNKIT4Q06AYbkqBBrwF81nLmtj34c5s7/uEWYRXADtE9avWblFjKLsRhBEJzZHl2bfls
	 /aV8jA06QnEPpYQc6RL42WxQh8lHQhGwAetdz4INbUcaTyA2ukUmemsjQWlRwhFiNqfuT
	 a2W6gtL2rc2RsoWFt8gQ/KBayKd3gn7g/unhKlOdqTqCGIyMOz9+mjAjAYvMppBbfytVY
	 +HiRHGkcdLKTPaqwaScSRjOtMPlUbjD3W/e7CldgUsCtscVOtERvhYNZz4WUJWlNf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjURNkRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FA0606A682;
	Wed,  2 Dec 2026 08:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjURNkRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478871F00893;
	Wed,  2 Dec 2026 08:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201398;
	bh=BpLWiXdOSkjVKRGmNYXm5we+2KCglmGRWP3Cc3nYEi4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UjURNkRBL3TmATX6HSEy2pg9OSXPPdUKtu7jRlPz6nZgO2z3MIcmRSzQUEqQ6/RNF
	 BqDGJZCUt13NvOa6naTkkSnjiTYsMCcPx2qsz/ZStx5dlExvEPw5Bjz78wg1A8Ti9p
	 wT4/Hq849WvzGPiNG3lnLft731dBv30Ev7IeRVXy3zyciznv2FTQiTqWTy6IxZOrRT
	 iIlWrw1WK597P+VmhGnO3ZkDGVvo/EXvTDHBaJoK6+MzJbWny8wMYKMW27LaydSxYI
	 gCR8rDaHeQ9FVH6fPnMkGe7a2pWnAIkgOiSTX+jygR9tCyyJTT0nFl8czVo+oA+kPq
	 ySfKD3uISXt0Q==
Date: Wed, 2 Dec 2026 09:49:50 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, 
	Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, Mike Marshall <hubcap@omnibond.com>, 
	Martin Brandenburg <martin@omnibond.com>, devel@lists.orangefs.org, Dave Kleikamp <shaggy@kernel.org>, 
	jfs-discussion@lists.sourceforge.net, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
	linux-afs@lists.infradead.org, Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev, 
	linux-block@vger.kernel.org, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, linux-fscrypt@vger.kernel.org
Subject: Re: [PATCH v3 0/13] fs: Various I_DIRTY_* state handling fixes
Message-ID: <20261202-hinab-zeitbegrenzung-magie-9f013deca023@brauner>
References: <20261123085601.21199-1-jack@suse.cz>
 <dm257r2kyljya5gvan334iievzvfdh5pk7zjjr7r6lv5yqh7ip@tt6ti5afh7tp>
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <dm257r2kyljya5gvan334iievzvfdh5pk7zjjr7r6lv5yqh7ip@tt6ti5afh7tp>

On Tue, Dec 01, 2026 at 03:21:44PM +0100, Jan Kara wrote:
> Can you please pick up this series? Only drop patch 13/13 because that does
> more harm than good but otherwise this looks ready to go... Thanks!

Done.
