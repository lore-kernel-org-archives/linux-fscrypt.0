Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315698;
	b=calO8WZAsKJddioPqQ/IQeinix74rnPNwQj+QER37KNcmsov9nfUPKxu+xWCRNCKlKvl
	 7kMse75T8aRvFf4wXRTTrl4GdXczuxlfCK1SdX+cJOi+uqM7JeNcF5FkwGHFHfOsuK9bD
	 0FLX4YGQwV0DzgwUmS2copITXOQAwUMzKHwBdt+MV+OIzacbpKf8gIFGtffK3G+nMZetm
	 o+TuQGtDhv8gEtcOLkggJMNvEBUBu7+QJibEFD7w9ombO1om3wMWKKpW9YzPNo+DnGG3O
	 wzDQXz4jdZE1vhkWZKuiOYruXWb+8iO1bmXz0xGgHRsJpJ67SeqtE5CrQkQYrBnkyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cWSYOwm9ZARVz0UtOi6W7nilpGyccIkK2Sse+uWTUCA=;
	b=1QCYl0b3RkDPCeAz6/LNYBGlDUa0QUlDnRdYYFbCpkbVawvKFRAfIuh4Lt0z3aNU+bma
	 rhYFnAtpM3RV47Me7sFG4PD0woObYwJiWEA24+CBZtvqb3rzBUowZTPzLife75XP956ot
	 Xnbf2NmEf1OVvfOT1ykHNi18NK2/SVFJCXGubR8tj4JPdJ5ES+G0jU/hnQJTbOvXUYfow
	 n3bszIp9O6P3lrMOl1gYKvPjHWfG6RbDlZeMc0PNDuLSn8k/ELAVh66sj99Uaj3lEbtfX
	 NqTdWjWGibtlE2DzhrXWkj/Asplwgc3Lw4h1bO4C+/XgXej7VatjP0EsOBCLcXuk7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGDt5cnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8E606A31D;
	Tue, 15 Dec 2026 06:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGDt5cnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96CC1F00936;
	Tue, 15 Dec 2026 06:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315697;
	bh=cWSYOwm9ZARVz0UtOi6W7nilpGyccIkK2Sse+uWTUCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TGDt5cnUjj+rCXsSE2tJop2kxARzIyIJUExLUNa5ZGDNnyVZylwpPCtkxn3bg3YEr
	 y2t7W5NNGVMMOx3+LbN5XzvY3kolGGCtjGRRtWLRI2+Bu6IAwWb1wLmhfKU9YTWQ+9
	 UaSgIKgdZoVF7kSIE6B+k2fHt96kNoTUeK5iZa0q0DietCSWIHU6LSspxVsZX7GIeV
	 /el6ion1pm1c/xaITh1WGemNKEK+8pnivTfX5J3roGhi57FPZt8JsnrLwr1qxOJCmI
	 NSXdqGA6dePtcBhcBy0Hrfx6Uc6yUCOiQ+mkZzQgTWb5Wa6WTRvflS/bPLF3HcwgPX
	 iSUrLObA4kvGg==
Date: Mon, 14 Dec 2026 22:21:36 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Eric Biggers via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	Jens Axboe <axboe@kernel.dk>, linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH 4/5] blk-crypto-fallback: Selectively avoid the kworker
 for decryption
Message-ID: <20261215062136.GG2830@sol>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-5-ebiggers@kernel.org>
 <sashiko-outbox-267699@kernel.org>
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
In-Reply-To: <sashiko-outbox-267699@kernel.org>

On Mon, Dec 14, 2026 at 02:46:02AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] blk-crypto-fallback: unbounded inline decryption bursts in
>   BLOCK_SOFTIRQ
> - [Medium] blk-crypto-fallback: inline decrypt under spin_lock_irqsave
>   on PREEMPT_RT
> - [Low] blk-crypto-fallback: outdated workqueue-only note in
>   inline-encryption.rst
> --
> 
> commit 49f28f715e6b80480dbae0d29be8808bc46e7032
> Author: Eric Biggers <ebiggers@kernel.org>
> 
> blk-crypto-fallback: Selectively avoid the kworker for decryption
> 
> This commit changes blk_crypto_fallback_decrypt_endio() to decrypt small
> read bios inline or via system_bh_wq instead of always deferring them to
> blk_crypto_wq.
> 
> > diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
> > index 604661536f62d..27f6abb78836d 100644
> > --- a/block/blk-crypto-fallback.c
> > +++ b/block/blk-crypto-fallback.c
> 
> [ ... ]
> 
> > @@ -438,31 +467,130 @@ static void blk_crypto_fallback_decrypt_bio(struct work_struct *work)
> 
> [ ... ]
> 
> >  /**
> > - * blk_crypto_fallback_decrypt_endio - queue bio for fallback decryption
> > + * blk_crypto_fallback_decrypt_endio - decrypt bio or queue for decryption
> >   *
> > - * @bio: the bio to queue
> > + * @bio: the bio to decrypt
> >   *
> > - * Restore bi_private and bi_end_io, and queue the bio for decryption into a
> > - * workqueue, since this function will be called from an atomic context.
> > + * Restore bi_private and bi_end_io, then decrypt the bio (either inline or
> > + * deferred to a softirq or a kworker, depending on various conditions).
> >   */
> 
> [Severity: Low]
> Should Documentation/block/inline-encryption.rst be updated as well?  The
> blk-crypto-fallback section still states "Decryption happens from a
> workqueue, as it may sleep.", which no longer matches the new inline and
> softirq decryption paths.

I'll update that.

> > +	if (bytes <= BLK_CRYPTO_BH_MAX_BYTES && !need_resched()) {
> > +		int cpu;
> > +		local_t *queued;
> > +
> > +		/*
> > +		 * If not in hardirq context and hardirqs are enabled, then just
> > +		 * decrypt inline.  If the block layer completes a lot of
> > +		 * consecutive bios in softirq, we're still limited by
> > +		 * !need_resched() above.
> > +		 */
> > +		if (!in_hardirq() && !irqs_disabled()) {
> > +			blk_crypto_fallback_decrypt_bio_atomic(f_ctx);
> > +			return;
> > +		}
> 
> [Severity: Medium]
> Can high queue-depth bursts of small reads completing in BLOCK_SOFTIRQ
> decrypt unboundedly inline on one CPU?
> 
> Unlike system_bh_wq, this branch has no per-CPU byte cap, and
> blk_complete_reqs() drains all pending completions in an unbounded loop.  If
> no runnable task on the completing CPU sets TIF_NEED_RESCHED (for example,
> when the submitter runs on another CPU), need_resched() stays false.
> 
> On a single-hardware-queue device, a full burst of <= 16 KiB reads is then
> decrypted serially on one CPU instead of spilling to blk_crypto_wq, reducing
> multi-CPU decryption throughput and delaying other softirqs on that CPU.

As far as I could tell there's no way to limit the max bios decrypted
inline per BLOCK_SOFTIRQ while !need_resched() without maintaining
bookkeeping information elsewhere (like in blk-mq.c itself).  blk-mq
itself has no hard limit.  This is already guarded by !need_resched() on
a per-bio basis, and this inline path will be taken primarily for
single-queue devices where decryption throughput exceeds I/O throughput.
So I think this comment is not worth trying to address.

> [Severity: Medium]
> Will this run inline decryption while holding a driver queue lock on
> CONFIG_PREEMPT_RT?
> 
> On CONFIG_PREEMPT_RT, virtblk_done() runs in a threaded IRQ (in_hardirq() is
> false) holding spin_lock_irqsave(&vblk->vqs[qid].lock, flags), which leaves
> irqs_disabled() false.  Since blk_mq_complete_need_ipi() returns false under
> force_irqthreads(), completions run synchronously inside that lock.
> 
> Consecutive <= 16 KiB completions then run software decryption with
> vblk->vqs[qid].lock held and virtqueue callbacks disabled, blocking
> concurrent submissions in virtio_queue_rq() and delaying stopped-queue
> restarts.

We can exclude PREEMPT_RT from this path if needed.

- Eric
