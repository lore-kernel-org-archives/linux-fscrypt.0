Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026695;
	b=P5c9UIsZgfpXIwMkwpbOyEXbI+Xu4QrvKO9rzWaWxW8roXrweVUNsGe8oxRPI+uBczM9
	 KRZyNU2YwoNIOXKNCk2nH2fTUMo19JbWH1if9cPDQ8pkcNgHluaf/4f9lmTOpzzlcCbHU
	 PQOUmGA7hyhGHjF9ZtTSCGiyaHedGjteNLkbqHUXS34ucIWxcwHXNxG2ycRlU+ALbVa4K
	 jIB96aIlShYQLK90nztYiMzWYZM8TwJ+s1TPeFBVWTpUrBzawpFyRVxdWssxWiANOJ2rQ
	 VHqyESmU+WnmvapTMcQ3gnCtOwLuR9+5D9rY/GaSTvmupnCwSmm4fh13ad0mLdpS7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026695;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=x9+oifTQQY5GH7XKqtsMS6PIMwNMxcJ6amkxuAWPTGZn+4g7hmOdP1qyTVpxC+U88Zrn
	 MaNEdcTxs/JadKUDMKifZeiqJR6sYOWdodjuFztQ2o1Eo7QRuC9NFwCDXIF376IelNeL4
	 7ZetH7+r8xzKIzhnDLq/pCc1DmSGaCxwYTZ4D9gf8NbZAh8u35E4ObN78pzorWC4tXuph
	 pTqTFJH77DEyOc2XTiaw1GoFzpYTdK6VjmDuSrE1dCGZnc/fMZ4FGzsrzPKga4bT0eaJQ
	 vqfe0EDdTArdIbcg+g1l+/TTjR6BL8o2tHGfy9P28Qq5k0/gjwaaJpgEj8RMW6soijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B633C606A31C;
	Mon, 30 Nov 2026 08:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B633C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 10B7F68BEB; Mon, 30 Nov 2026 09:18:10 +0100 (CET)
Date: Mon, 30 Nov 2026 09:18:09 +0100
From: Christoph Hellwig <hch@lst.de>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Jens Axboe <axboe@kernel.dk>, Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y. Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	syzbot+20d60aafd9a0d1f2a380@syzkaller.appspotmail.com,
	linux-block@vger.kernel.org, linux-fscrypt@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] blk-crypto: use a NOIO scope while holding
 profile->lock
Message-ID: <20261130081809.GA8567@lst.de>
References: <20261125081417.77674-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261125081417.77674-1-laveeshb@laveeshbansal.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

