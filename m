Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216364;
	b=4exbwwbTCnb91oQ/tBz56HMd7v3dbSYFdAzUVNEx01bXXReEbtA1RUeDFq27qbVPBBpm
	 qPYWZtoW5QBGXjRaVUg6vSd6A/Hup013gne6sv23NS9i9KmAfVo0AAo2JG3+TAaUgS++B
	 BPk8nW+D2OCybE+rquQZVDYO3lFMAN7fQtITLVxNpvQg71J9a/5L1WVE5K+qSzNzJgvTZ
	 zr9j/2cr42Wwmf4qT+KdSgjHJ8qngXHsUEBfJqcPFdMSMJgIbotA0FwJFk3csAb4V17sp
	 nxGOpkPxnA01ki4bN5TCFxP3fPJaxCiAeVAKz8sTf08bJLu0tWgWeRoGInD7IE5ZhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n4acXarVOkyfpBIhCBJ5XDLDP7Vk44xs2zFHf9PKuPA=;
	b=vRZUGGCI67dmlcExQKofa3VQPJdz90xUP46oheKw2g3b6bead24Po3UUqn2b+AZjCePM
	 /bVH/GC7oMk2UBTGpWT2r+1AyHDXQ/Qd6fYqstOnmzEkbZ9M92AIe4MldLgAkZfbhOKo6
	 wcd6TqkMAU+yV5Q/o7U/ip2DUsI2yIG6x7oEKvqu+TZVBj1IcCFpfFQc5UVLl6mBVqqqH
	 WpIgeZUgmwM6LDxCC8Tlg8bq6CpKYwfldREOY+m7XIzQ5S0B4orwTMLyctN7U4E36TNTZ
	 TWZhWBtdtMEBvBXqhO1K5qsyYtvEsqhQRsfpTr5ConsKPGbBAi6SE9lsB6q9k/LyrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKjN7cAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0035C606A31D;
	Mon, 14 Dec 2026 02:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKjN7cAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612A21F00936;
	Mon, 14 Dec 2026 02:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216363;
	bh=n4acXarVOkyfpBIhCBJ5XDLDP7Vk44xs2zFHf9PKuPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EKjN7cANj2EBGmTkCN93L02dhuMNSUyfLkCx0doyc9UIDxrW5PU0x/gb3+7VO5mqb
	 PqUNeHWe3XxotR549huEDhxTIM3CrBbb/svuydGb7WyIgc6biNmN5rqz4VE3foRTrx
	 P8a5M3zhuuKQsfm5A4ERZIDQ1q3Lul4pI8OEBwPJPe1t/J8D19VMVA00+q97vzpwcn
	 AyvtlBAtoUjvMvxdKl9jSSEsXgYMN6gn2Rucp08F6DO84aDLMKoRRLtLHx5Jqgic9q
	 uatcSmLM9HlAGpf1jskT8m1S9cGKaGSBao7s2DFgIJ5A4oCE2AgUpOaOFY7y66O1iV
	 ywwkgp1u82BWg==
Message-ID: <sashiko-outbox-267699@kernel.org>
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
Date: Mon, 14 Dec 2026 02:46:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] blk-crypto-fallback: unbounded inline decryption bursts in
  BLOCK_SOFTIRQ
- [Medium] blk-crypto-fallback: inline decrypt under spin_lock_irqsave
  on PREEMPT_RT
- [Low] blk-crypto-fallback: outdated workqueue-only note in
  inline-encryption.rst
--

commit 49f28f715e6b80480dbae0d29be8808bc46e7032
Author: Eric Biggers <ebiggers@kernel.org>

blk-crypto-fallback: Selectively avoid the kworker for decryption

This commit changes blk_crypto_fallback_decrypt_endio() to decrypt small
read bios inline or via system_bh_wq instead of always deferring them to
blk_crypto_wq.

> diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
> index 604661536f62d..27f6abb78836d 100644
> --- a/block/blk-crypto-fallback.c
> +++ b/block/blk-crypto-fallback.c

[ ... ]

> @@ -438,31 +467,130 @@ static void blk_crypto_fallback_decrypt_bio(struct=
 work_struct *work)

[ ... ]

>  /**
> - * blk_crypto_fallback_decrypt_endio - queue bio for fallback decryption
> + * blk_crypto_fallback_decrypt_endio - decrypt bio or queue for decrypti=
on
>   *
> - * @bio: the bio to queue
> + * @bio: the bio to decrypt
>   *
> - * Restore bi_private and bi_end_io, and queue the bio for decryption in=
to a
> - * workqueue, since this function will be called from an atomic context.
> + * Restore bi_private and bi_end_io, then decrypt the bio (either inline=
 or
> + * deferred to a softirq or a kworker, depending on various conditions).
>   */

[Severity: Low]
Should Documentation/block/inline-encryption.rst be updated as well?  The
blk-crypto-fallback section still states "Decryption happens from a
workqueue, as it may sleep.", which no longer matches the new inline and
softirq decryption paths.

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
Can high queue-depth bursts of small reads completing in BLOCK_SOFTIRQ
decrypt unboundedly inline on one CPU?

Unlike system_bh_wq, this branch has no per-CPU byte cap, and
blk_complete_reqs() drains all pending completions in an unbounded loop.  If
no runnable task on the completing CPU sets TIF_NEED_RESCHED (for example,
when the submitter runs on another CPU), need_resched() stays false.

On a single-hardware-queue device, a full burst of <=3D 16 KiB reads is then
decrypted serially on one CPU instead of spilling to blk_crypto_wq, reducing
multi-CPU decryption throughput and delaying other softirqs on that CPU.

[Severity: Medium]
Will this run inline decryption while holding a driver queue lock on
CONFIG_PREEMPT_RT?

On CONFIG_PREEMPT_RT, virtblk_done() runs in a threaded IRQ (in_hardirq() is
false) holding spin_lock_irqsave(&vblk->vqs[qid].lock, flags), which leaves
irqs_disabled() false.  Since blk_mq_complete_need_ipi() returns false under
force_irqthreads(), completions run synchronously inside that lock.

Consecutive <=3D 16 KiB completions then run software decryption with
vblk->vqs[qid].lock held and virtqueue callbacks disabled, blocking
concurrent submissions in virtio_queue_rq() and delaying stopped-queue
restarts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-1-ebiggers@kernel.org?part=3D4
