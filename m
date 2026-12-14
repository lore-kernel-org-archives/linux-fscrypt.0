Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215258;
	b=bcpl0Te17A2gBMrF64m5FqZtGSTO8h8cHZoyTGCwDrzIFBHQV0xTvYJYvaIbWMCNNz68
	 jkvmLDJzR2h9k0EOWRReS663fXDFSpKMRSJrVPWP13tf9aQEEjaMIC/Hg7SjhMcqEKEYh
	 4JzAIPlFBraoNF5ZPSXuXC3pBVojnAdN+MeRekX1mgqnGtCO70QoZKx2WG3qbuoNbSQdg
	 itO7TDH7ETZ4x9vTvChXq5mO72FGuKzTJO8mNjg3KriRy1tCZGOlbhDehWrqtjXZQ15t1
	 rOCJlky4g1vPZCphSVDWRfmSKceR8qokoy948p2d3mGwEMOV7bCnayyR7c+e4F6HmNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p8Hy3qHtiL7QT5C0wTQp/3yeopICtDojnlcpBvGx9eE=;
	b=XtoRgRu+jGbImpD4ksRqnRko4JyVOSP2JybrpoNhhoNVV071nVVewCPWKyG+E12qWuko
	 Vo/RFkief7gdoLGSo6IjcQEmwawGCN9ajl/nET7W2iAnROzovYcEQFaoDAEJN4Tjpz2Zh
	 NSXcMaeWh45KU+PTAPSe2nf0c4NrJVZmNTyOlA62DxtgSNjbFPLXoCJ44vSdJWu4pKVDF
	 TlxHAGpcQ4Dwr9ZsHsT8LXx2hWG4Rtr8LXS4DEhNPLCBz0kg4gkU9bymJeN84xWXYxApy
	 9ew/PSU0BkkKGJUQWOm8eV2fjdiDCU+2zZS3MD4Pbz05sP67ZI5knUYAF0XowikHqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaSt2JYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60CC606A31D;
	Mon, 14 Dec 2026 02:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaSt2JYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD2A1F00936;
	Mon, 14 Dec 2026 02:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215258;
	bh=p8Hy3qHtiL7QT5C0wTQp/3yeopICtDojnlcpBvGx9eE=;
	h=From:To:Cc:Subject:Date;
	b=OaSt2JYn+W49+agL9H4KisvoJhrwUEKMzToVktAxBf8go3onwqz20gbKw4Q54IDyw
	 rJUN5UCGK/TXFA9dcMZs8NsDTAIhHBopDBkGZvIM5jfLyd5WnlZcMSGOCAu3hNadq1
	 NxFuIgHJKra6Rt8BEcsFLl8Fl751IHHLsuzMHE06KD/DJnLPN85OOVDGA20q3Av2aF
	 MCuGQ6hb5xAPM7D7vz1FhZM9JdYwT1p2lxEAiwtJ7WWmmQStsfrAxn/jwz445xm6kx
	 L8zwpqI0sN0IgpulM09rCBUMBEXZXgSP3MMQiP71vXhUrBVkbY+eiLY9N7VnBKiQOE
	 QLe1FfB1Z5TfA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/5] blk-crypto: Avoid kworker overhead and optimize keyslot lookups
Date: Sun, 13 Dec 2026 18:26:03 -0800
Message-ID: <20261214022608.72385-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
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

Currently, blk-crypto-fallback queues every completed READ bio to an
unbound workqueue for decryption.  This is the path now taken by
fscrypt's file contents encryption on systems without inline encryption
hardware.  (The now-removed filesystem-layer file contents decryption
code in fs/crypto/ used exactly the same approach too.)

For small reads on fast storage, waking a kworker and switching contexts
dominates the cost of decryption itself on nearly all modern systems.
It can also wake idle CPUs via IPIs and cause large scheduling delays
when CPUs are busy.

Separately, every blk-crypto keyslot lookup acquires a global
rw_semaphore, both with and without inline encryption hardware present.

This series addresses both bottlenecks.

First, patch 1 makes blk-crypto keyslot lookups lockless, benefiting
both hardware inline encryption and blk-crypto-fallback.  It also
enables the atomic-context lookups needed by patch 4.

Second, patches 2-4 decrypt small bios inline or in softirq context
instead of always punting to a kworker.  Strict size limits and
need_resched() checks keep the impact on scheduling latency minimal, as
confirmed by cyclictest.  Large reads, high queue-depth bursts, bios
deferred for need_resched(), and keyslot misses still fall back to the
kworker.

Patch 5 adds a KUnit test for the blk-crypto keyslot management.

Benchmarks show large improvements with random reads, especially under
CPU load.  On ext4 with fscrypt AES-256-XTS in a 4-vCPU KVM guest on an
AMD Ryzen 9 9950X using fio with --direct=1:

- 4K random read QD=1:
  - virtio-blk on tmpfs (hardirq -> BH):   +29% IOPS, p99 30.3 -> 23.4 us
  - null_blk irqmode=2 (hardirq -> BH):    +42% IOPS, p99 23.4 -> 16.8 us
  - null_blk irqmode=1 (inline softirq): +1201% IOPS, p99 18.3 -> 1.32 us

- 4K random read QD=1 under CPU load (1 CPU-bound task per vCPU):
  - virtio-blk on tmpfs: +5562% IOPS, p99 2114 -> 28.8 us (-99%)
  - null_blk irqmode=2:   +144% IOPS, p99 2114 -> 17.3 us (-99%)

- 4K random read 4-thread QD=16:
  - virtio-blk on tmpfs: +8% IOPS, p99 317 -> 251 us
  - null_blk irqmode=1:  +45% IOPS (1.89M -> 2.74M), p99 59.6 -> 36.6 us

- 128K sequential read QD=16:
  - Unchanged: 7.7 GiB/s on virtio-blk, 9.7 GiB/s on null_blk irqmode=1.

See patch 4 for the full benchmark results.

Eric Biggers (5):
  blk-crypto: Use RCU and hlist_nulls for keyslot lookups
  blk-crypto: Add blk_crypto_try_get_keyslot()
  blk-crypto-fallback: Pass flags=0 to skcipher_request_set_callback()
  blk-crypto-fallback: Selectively avoid the kworker for decryption
  blk-crypto: Add KUnit tests for keyslot management

 block/.kunitconfig                 |   3 +
 block/Kconfig                      |  12 +
 block/Makefile                     |   1 +
 block/blk-crypto-fallback.c        | 168 ++++++--
 block/blk-crypto-internal.h        |   4 +
 block/blk-crypto-profile.c         | 227 ++++++++---
 block/blk-crypto-profile_kunit.c   | 611 +++++++++++++++++++++++++++++
 include/linux/blk-crypto-profile.h |  13 +-
 8 files changed, 949 insertions(+), 90 deletions(-)
 create mode 100644 block/.kunitconfig
 create mode 100644 block/blk-crypto-profile_kunit.c


base-commit: c75841263e0cb922c363806750f22f962f2aa123
-- 
2.98.0.rc0.2.g460126620f

