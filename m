Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216776;
	b=yD7v9KsvwHtqQ1fUEMt+qMAnBxJG9D9tD6TIPH0rLs0qFLAhTTgVtPJmc+4tbA3sywyr
	 GwDD994/alC+/4vYYfMLxF4GlDWYOzExqVA9TrnRaeUNiQxUZ6kpntdxUoIX4ahozBwTm
	 Qnr2XtnaXn4IpzPFyrUCvtPI61UU02UVyfN8jwQREpCG/UNY2i8ifjDnAzhsfKYFoQsKo
	 KOphYuTMJv3la70olWHOTBaLG5NowvCA9/BSDNKd6/QrfdciRlejZI9UYgRTfIkFPyQd8
	 lB8rs9B0kwnzozvf0Y2/3N+W9xRpxvAvUh4zuAvZ7pPJm7nHxbUEvUhMN6pYND8ZiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bNUscA6sUqRynVDMJHhabWKKRWm3vdRW+qnqspHXQBo=;
	b=n1GTU9VqDSULnuBwKVjeEvDr33s9rBfW+uYmLfAURFQFAzJxZNScEOuZ5x3U7BYhw2pp
	 B6GvBk3nvVdDIkY/vtBXHvIxbqrBQamUkhQgRMbAZ8fT31WcJfTp7+Zn2zjEGw3xCNxrl
	 Rvhpe1TSv7Lrg+J7UYSyT7iq38l9sGYQ0OBAUocVbXAR6mV1SspPa98YNUfkalbFtv1Uv
	 WIQqUZRCLX/qUJlHTttvWoMI1nquaX1YnUDeosKPiMisKtPGHC57quFIv3JBn5qw/fqYF
	 z3Pak9nWbJt25ETfbGfedsPIjW0oFScWSF5VLP8BKMc/gqLhECb1tBY5v/RgJcSUKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1pchjPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B537606A31D;
	Mon, 14 Dec 2026 02:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1pchjPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62881F01563;
	Mon, 14 Dec 2026 02:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216776;
	bh=bNUscA6sUqRynVDMJHhabWKKRWm3vdRW+qnqspHXQBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k1pchjPpBKgxbd6Ij2/NPdPM6/01DKSK0Am+8s4/5P8yHiAPbioS3abnjv6wWiLz7
	 0zfZgjrN/37CK0wJgw+ej1LntcbLpwRdCtNlYR0Oof4N58xx+0vedXtiEj3xGrbcbW
	 ZRsR7u7bLxyeQ7mJjhqoqdEaWpq9zXnED08P++eZfHt3hCVdWX1tBhh8fbaS/q6dD9
	 L3tmjWOYp9OvucRbdQL9CHs9NEs8tPA5vAgjU4DiISQiVwUdPJQuRy8cS81J/G61RI
	 r29Y3F12Xqyh8iVL4EboxicCDbVMJ7Pf91rAOixa7rcpdJFFcrl5c1MMRTYjhPBoTj
	 Dw/tDF9+NxnuA==
Message-ID: <sashiko-outbox-267704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH 4/5] blk-crypto-fallback: Selectively avoid
 the kworker for decryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, "Jens
 Axboe" <axboe@kernel.dk>
Cc: "Eric Biggers" <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214022608.72385-5-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-5-ebiggers@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:52:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] blk-crypto: inline BLOCK_SOFTIRQ decryption bypasses per-CPU
  byte budget
- [Medium] blk-crypto: inline decryption runs under driver spinlocks on
  PREEMPT_RT
--

commit 126d74aa0fbd5ff8336f1bc1aaf1cf30f18ec3d9
Author: Eric Biggers via Linux-f2fs-devel <linux-f2fs-devel@lists.sourcefor=
ge.net>

blk-crypto-fallback: Selectively avoid the kworker for decryption

This commit avoids offloading small read bio decryptions to blk_crypto_wq
by decrypting them inline when not in hardirq with IRQs enabled, or by
deferring bounded amounts to system_bh_wq from hardirq context.

> diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
> index 5e0dd74a23a80..31c1f60aebcfd 100644
> --- a/block/blk-crypto-fallback.c
> +++ b/block/blk-crypto-fallback.c

[ ... ]

>  static void blk_crypto_fallback_decrypt_endio(struct bio *bio)
>  {

[ ... ]

> +	if (bytes <=3D BLK_CRYPTO_BH_MAX_BYTES && !need_resched()) {
> +		int cpu;
> +		local_t *queued;
> +
> +		/*
> +		 * If not in hardirq context and hardirqs are enabled, then just
> +		 * decrypt inline.  If the block layer completes a lot of
> +		 * consecutive bios in softirq, we're still limited by
> +		 * !need_resched() above.
> +		 */
> +		if (!in_hardirq() && !irqs_disabled()) {
> +			blk_crypto_fallback_decrypt_bio_atomic(f_ctx);
> +			return;
> +		}

[Severity: Medium]
Can inline decryption in BLOCK_SOFTIRQ bypass the
BLK_CRYPTO_BH_MAX_QUEUED_BYTES cap and serialize read bursts on a single
CPU?

On single-queue devices (nr_hw_queues =3D=3D 1),
blk_mq_complete_request_remote() routes completions to BLOCK_SOFTIRQ,
where blk_complete_reqs() drains blk_cpu_done in an unbounded loop.
Every <=3D 16 KiB bio (including merged small bios) then decrypts inline.

When reader threads run on other CPUs sharing cache with the completing
CPU, waking them does not set need_resched() locally until the next tick.

Bursts of small reads then serialize on one CPU instead of spilling to
blk_crypto_wq.  Because BLOCK_SOFTIRQ runs ahead of HRTIMER_SOFTIRQ and
RCU_SOFTIRQ, uncapped inline decryption also delays lower-priority
softirqs until the batch drains or a tick arrives.

[Severity: Medium]
Does checking only !in_hardirq() && !irqs_disabled() cause inline
decryption to run while holding driver spinlocks on CONFIG_PREEMPT_RT?

On CONFIG_PREEMPT_RT, interrupts are force-threaded (in_hardirq() is
false), spin_lock_irqsave() does not disable IRQs (irqs_disabled() is
false), and blk_mq_complete_need_ipi() returns false when
force_irqthreads() is true.

In virtio_blk, virtblk_done() holds vqs[qid].lock across its completion
loop calling blk_mq_complete_request().  Every <=3D 16 KiB bio then
decrypts inline under vqs[qid].lock in an RT IRQ thread, stalling
virtio_queue_rq() submissions and delaying virtqueue_enable_cb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-2-ebiggers@kernel.org?part=3D4
