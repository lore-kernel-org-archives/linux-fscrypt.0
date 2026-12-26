Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798254959;
	b=n0uZZbuq12NEeEtMEUFxivDXfFRPenDx+eIXPXdEdfg5bzfmBS14/ZC+0ju3rGSCRlq7
	 hczss1M3xd46HzR+mCrDluia8tS6yEkjEkN3rBM4AlAEbPz/c7b72eqQlc41cEZV7r67s
	 TSn6yuWpK+fQeAoqz4nO+gcgUc4cH6o3/Y9FAYazCdbRgNKSRgIbRYjNP2jN+M8TpQ36g
	 8t+UNtiYb+PaZy7kLeyHLTH/IjMuuUzkxK0nhmvtE308yl5zbEXdfg4x/+GCU7Y5kjhNm
	 BUyu8gB3Ld404EVn1ercuz1oEkf8Y6no7B+2JeKOydREYjH4MjhAEVzbhbZXUsth4gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254959;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=;
	b=LoPnAxkVFVbcYw56kjxF33ogCGViQ9vrsB257utkN3A61RFra4wBR1EUa6SN6mqmT2IY
	 z9ZJcXPomS2ZZyZ+9d4VreRexh4TZO5wg2ir456WsW4K/qZtNJPNozj/ojOfIsNAy9h4a
	 +fzT1Fu6ucbDDuhs3Nu6HwKCnXc+mQqTmYkoG1y26S4z+q/wppR35w/bSj5ieX4yKFBfA
	 64klIB98YQm3tn0ZMIIkZ2cMR/2M06VS5fA7BNTLElg0ewlqicBHJ3Y2vooU4Ti/4S5Y4
	 AZSd7HUYb0etHheCcXUZB8ANsPTJi21gCB+MCnOieAKfF/m8TVx6MpjzcgIhtV5K5tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=iNkkcVCC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9191606A326;
	Sat, 26 Dec 2026 03:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9191606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=iNkkcVCC
ARC-Seal: i=1; a=rsa-sha256; t=1798254942; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WiZwi+XAK+FYqaJNtqWKPI9vpAS++ow5H9moWASvYGedVXRV/hmiLfN1mz2zgW03s9vm2cRyHS6AF+He25X+QMphh6xJyEATAP9nCT2XMObnkcz2hvQ6HH3dnwfhlJxGFno28EQzvwKdqaHpfWprxbMonKRo5L4P26+0f1qOLqA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798254942; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=; 
	b=AA2VhzNx76M4mw28w3BJSnCJCazXXLYFdLpS1wFl2WX+54w2CDc5Xms2aOjyzwtLn3UCL5x5KIHxBRrhhhwYC8hzIOgRzWptXkDXON8P0MrLwFDrV2jkZYs73ll7haYodYaCWXluMRUT8NloHd1ci+VMIDNFTYSgmwAmO6srzvU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=iNkkcVCCt6knvmoMkS/NOawjWyyzaDBqFXaMLqMzwVaJ8RclLc3FNIwNgfxlzpqrwTTlzT8mSEnvX5gcYsveKJTUvnMmAjV7TuWoLMKAXg2JsudwGdFgZVmwpfs5FYrr+E5TE94/p8Jy77E46wPoXws7sQVqImsknzjKeePP4EU=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798254940850404.1285651293865;
	Fri, 25 Dec 2026 19:15:40 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH 0/5] blk-crypto: Avoid kworker overhead and optimize keyslot lookups
Date: Fri, 25 Dec 2026 19:15:31 -0800
Message-ID: <20261226031532.71214-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On Sun, Dec 13, 2026 at 06:26:03PM -0800, Eric Biggers wrote:
> Benchmarks show large improvements with random reads, especially under
> CPU load.

I tested this series in KVM guests on x86_64 and arm64, with AES-XTS and
also Adiantum.

On x86_64 I see large gains too. With busy CPUs, 4K random reads at QD=1
on virtio-blk got over 700% more IOPS with either cipher.

arm64 is less clear. Some cases gained, but p99 for those busy reads got
worse with AES-XTS. My arm64 guest was nested inside another VM and ran
with preempt=full while the x86_64 one used preempt=lazy, so the
difference may not be the architecture FWIW.

The clearest slowdowns were on x86_64, in both boots. XTS 4K QD=8 on
idle virtio-blk lost 13% to 22% and Adiantum 16K QD=1 on busy null_blk
lost about 15%.

KASAN and lockdep reported nothing, the data read back fine and the
KUnit tests passed on arm64.

I am giving this tag for all patches:
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>

Thanks
Laveesh
