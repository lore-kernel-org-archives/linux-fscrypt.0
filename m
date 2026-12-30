Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663394;
	b=ojJvIa0zPS7zkOMN5evu1ua9zVjIcRNZcFfsP7BwUERlcdBi5MUCsU9tiysLHLDeKX2c
	 O0ZTLWB5Wo32J94qSKH4x7KlHoY08DU+zdrArULKto7gnLoBAI3KA6Er/Vztt4tKKXpZd
	 hgMg5s6Tn6XbhEU/HLHACgX5STV5aBh1YO6rYcZ9ESal2R9/VMmiUpNq1naZbQC1uMNNM
	 TskAX182oyk8coRnvu8VUIsq9qLUq/Bl078jATC6bWy/QAmLMCSAIvnpr0mFPxdMQ2XNn
	 ZtrblIR8QrL/pBACbaLXCCC4qDaHDt/k4TLot74EQ8P11kV1BumAPdg9RLwxEPH4jNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663394;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zV6LwmCqK3VuRppmQR1NFFMSaz7ho4M5BDRa5qDKK58=;
	b=nwMojJN4m7ji5V4UkEZPBGMkysbY4SFuzy653JdS+UddN1NUMMWLpv5rzMk8hvEpeR7x
	 8kTOgaRq+LwuHBd/ABfe03aG0kgY/It+LVEepuI9IUrXjhO8ZwA9qgVolCk0qQGcXoOe7
	 m+PSOomrG75wCwFu9xkPJ/hHj0USqS+0ieYX2wfBW9cJZ7GoZbF1/y2CaKoo4CMrEuTuI
	 5hKdsqHYiEo86qYB0/qtd7eFdFIuIBcy2XFhZylruXPDAAy3X4EfkRLGkpc/25v4cNoxg
	 +QlSE4bmDE80OOu+xMhE2Qt3J43LUvxuUuQXUXfFfyjcZTaSa/OPLQu7b5ia4AtJXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKnSuTNJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764E8606A31F;
	Wed, 30 Dec 2026 20:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKnSuTNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60621F000DA;
	Wed, 30 Dec 2026 20:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663394;
	bh=zV6LwmCqK3VuRppmQR1NFFMSaz7ho4M5BDRa5qDKK58=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bKnSuTNJQA4s00kdf4uP3TPIWnXnaj+4OnVtMe70FBxzJve7wl5FjZLTGjQ3JTTj9
	 ng4+8C6GGECyQSRo3hehvD/7di96FE56J4fNiOKmgVamCVfuaCZUQ8FBa7VwIc2VF9
	 id5Zh2YdFdzKkPCeYEJXGRjmc0l5QtqNqGVGsxpmH5NO8cZS0CoV7sn2svxb6V+v8h
	 HILIc9d2F1w0jJBg5Rb4KVwXcL3pKJkJA9mXqTxSBAO/LQZcBDkuWLqBOTSVINPfg8
	 Uet+k7JSTm0isdoVwNM6bu+ujJGWnWNPwbiuS790/lYUZ7UltDnfMXroSR4xNHay2W
	 KNSY8EIglg++g==
Date: Wed, 30 Dec 2026 12:43:12 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: linux-fscrypt@vger.kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
	Xiubo Li <xiubo.li@clyso.com>, linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-mtd@lists.infradead.org, ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] fscrypt: don't report errors as policy violation
 in permitted context check
Message-ID: <20261230204312.GB2538@quark>
References: <20261230084051.3372853-3-chao@kernel.org>
 <20261230084051.3372853-4-chao@kernel.org>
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
In-Reply-To: <20261230084051.3372853-4-chao@kernel.org>

On Wed, Dec 30, 2026 at 08:40:53AM +0000, Chao Yu wrote:
> From: Chao Yu <chao@kernel.org>

These two patches have no base-commit, and they don't apply to mainline
or linux-next.  There's also no cover letter.  So while I'd like to
apply these to fscrypt/for-current once they're ready, I can't really do
anything with them yet.

- Eric
