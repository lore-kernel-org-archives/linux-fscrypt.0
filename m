Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215261;
	b=ZdRwMlr4g95WzLw/B+ZDVSwvonCD09ojkhw+izch/HdPBlQ0Y6AIFqVbYeL33NibScXR
	 gb5pF9UzTK8mdbfT1ukyL3DhlVKjQgmQBBrg4d3DGGtwaMNBTu8GTKo0UUSfUkYHPwioF
	 sSekcuHmGX6EI3pX83jTxBsr0ImDuV32yzJKfw5zmkXlmujQbr3jODBHAVPmYwRt8agPh
	 35BXRlK2O6pu3LLN8Y+ghf8dRT6gCJ4EZ/KwcsfZs7GSAnL8CiNNwZ/VRzDjydUhseaG5
	 DIW5uCE9xxn9Z+/+RTCrXYlnzwW4c/G1N0bDGiccQeGHaXAS4mDpBdnZEyD8CvrBLoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fdBVMQH+0/L1e1AvjR5vS7uaaWZROm82zL7zxvCiDNw=;
	b=QYZdEJCgivk/R7H8ngEUq4GRBEejojuXYjaUYQF4o3oXSy7Gds5ib9SPNZ9QL3bLKNaI
	 bwFmC9NWSfw/m/aToxweNXod1gF/uxHboCRVmC8RvJZSos04+AgVLUnbJrXmSXSJKivt8
	 VJh9nsPdv+74e0+Tz02dUPVaz5bEhj2LMNSnu9IQbgqHrELLYa0FOB3aGr9kkzUwUHBuq
	 ptVqIyDy1/i+8IWgteRsc2Wf8+B6uhDlSVBbZyUL3FlBjURCCG8+9yi790urgmlXudd2e
	 dY7r3SjKboROP12AAvbz2Qb+JM6DZVvPSijibscNMsFDVkqudEpZ5FNOdE/Pr1lDk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQByXB5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5DF606A68A;
	Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQByXB5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592661F01566;
	Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215261;
	bh=fdBVMQH+0/L1e1AvjR5vS7uaaWZROm82zL7zxvCiDNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQByXB5uOMGBRqmjMcABNhm4VNtv00HJmI25WwuERFPp6Kyyjku9coY4zt4iriBPF
	 fHYUTXk67mp0LlG5RmE8iHc9WfO9twoUk9P6sGBlXg/1GCmjZSEIeSvfGSZvyCnLHV
	 FPbkaLebspMKJRInfHi48Bf7rvAPa5/DsozcHWr9lYjEfaX3tBK3o9cGMbnbJ1hHcc
	 wMSqG9l8BeCIWZ40GyzEpVkm6srBeaP+ceS/Vl+Zw1X43CObUHuzTJOAzKU0RIiT2t
	 MkjuT1Emlg+1Jk+Geu+dxxnQKk90YPnBI9nq3nS95aiEPQf0uRISQL58n9xBzcylPB
	 z9jisk5+mDmIQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 4/5] blk-crypto-fallback: Selectively avoid the kworker for decryption
Date: Sun, 13 Dec 2026 18:26:07 -0800
Message-ID: <20261214022608.72385-5-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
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

Currently, for each READ bio completed, blk-crypto-fallback queues a
decryption work item to blk_crypto_wq to be processed by a kworker.

(This is the path now taken by fscrypt's file contents decryption on all
systems without inline encryption hardware.  However, the old
filesystem-layer code used exactly the same approach with a workqueue.)

For small reads on fast storage, the kworker handoff dominates the cost
of decryption.  Waking a kworker and the extra context switch(es) cost
about 5000-30000+ cycles.  In comparison, decrypting 4 KiB with
AES-256-XTS on a CPU with AES instructions takes about 700-5000 cycles,
with newer x86_64 CPUs being near the low end of that due to VAES.

Punting to the kworker can also add substantial scheduling latency
beyond the base context-switch cost:

- The kworker is SCHED_NORMAL and can be delayed by busy CPUs,
  non-preemptible kernel sections, or real-time tasks.  If a real-time
  task is waiting for the bio, that causes priority inversion.

- Since the workqueue uses WQ_UNBOUND and it doesn't know how small the
  work item is, it may send an IPI to wake another CPU from a deep idle
  state just to decrypt 4 KiB.  (WQ_UNBOUND could be removed, but that
  would lose multi-CPU parallelism for large sequential reads.)

In contrast, decrypting inline has zero handoff overhead (possible when
the bio completion is running in softirq via BLOCK_SOFTIRQ remote
completion, or in task context via the loop driver), while a handoff
from hardirq to softirq context via system_bh_wq adds only a few hundred
cycles and no scheduling latency.

Softirqs of course take priority over all tasks, so they need to be used
very carefully.  However, for very short work items (shorter or similar
in magnitude to the scheduling overhead itself) it's the right approach
if implemented properly.  There are many precedents for this already
(networking, dm-verity, dm-crypt).

Make blk-crypto-fallback decrypt bios inline or in softirq context.
However, do it only when:

- The bio is sufficiently small;
- The scheduler doesn't want to switch away from 'current';
- *And* (if deferring to softirq) not too much data is already deferred
  to softirq on the same CPU.

For now the two numeric length limits are fixed rather than dynamically
selected and/or exposed as module parameters.  This avoids prematurely
adding a permanent UAPI that would restrict implementation changes later
(and that userspace would likely not touch anyway).

Several factors are also likely to make the optimal limits fairly stable
across systems, anyway.  Bio sizes are bimodal between random and
sequential reads (so increasing BLK_CRYPTO_BH_MAX_BYTES further doesn't
do much, and sequential reads should be parallelized across CPUs
anyway), decryption is fast on nearly all modern systems, and
BLK_CRYPTO_BH_MAX_QUEUED_BYTES serves a double duty since it also helps
limit the number of work items.

Even on CPUs without AES instructions (which are increasingly rare)
running AES-256-XTS (rather than the ~4x faster Adiantum),
need_resched() still bounds wakeup latency to at most one small bio.  So
while such increasingly rare configurations benefit less, there doesn't
seem to be a strong need to treat them specially.

Benchmark results on an AMD Ryzen 9 9950X (4-vCPU KVM guest, ext4 with
fscrypt AES-256-XTS and -o inlinecrypt, fio --direct=1; "busy" runs 1
CPU-bound background task per vCPU; latencies in parentheses are p99):

  virtio-blk on tmpfs (hardirq -> system_bh_wq):
    Workload                 Before                 After                 Change
    -----------------------  ---------------------  --------------------  ------
    4K randread QD=1         40.5k IOPS (30.3 us)   52.3k IOPS (23.4 us)    +29%
    4K randread QD=1 (busy)   581  IOPS (2114 us)   32.9k IOPS (28.8 us)  +5562%
    16K randread QD=1        37.8k IOPS (32.6 us)   47.6k IOPS (26.2 us)    +26%
    4K randread 4T QD=16     253k  IOPS (317 us)    274k  IOPS (251 us)      +8%
    128K seqread QD=16       7.71 GiB/s (268 us)    7.72 GiB/s (276 us)       0%

  null_blk (memory_backed=1, irqmode=1, softirq -> inline):
    Workload                 Before                 After                 Change
    -----------------------  ---------------------  --------------------  ------
    4K randread QD=1         69.4k IOPS (18.3 us)    903k IOPS (1.32 us)  +1201%
    4K randread QD=8         121k  IOPS (74.2 us)    812k IOPS (21.1 us)   +570%
    4K randread QD=64        123k  IOPS (545 us)     801k IOPS (96.8 us)   +553%
    16K randread QD=1        63.5k IOPS (20.1 us)    501k IOPS (2.32 us)   +688%
    4K randread 4T QD=16     1.89M IOPS (59.6 us)   2.74M IOPS (36.6 us)    +45%
    128K seqread QD=16       9.71 GiB/s (214 us)    9.69 GiB/s (218 us)       0%

  null_blk (memory_backed=1, irqmode=2, completion_nsec=1000, hardirq -> system_bh_wq):
    Workload                 Before                 After                 Change
    -----------------------  ---------------------  --------------------  ------
    4K randread QD=1         52.2k IOPS (23.4 us)   73.9k IOPS (16.8 us)    +42%
    4K randread QD=1 (busy)  15.1k IOPS (2114 us)   36.8k IOPS (17.3 us)   +144%
    16K randread QD=1        49.0k IOPS (25.2 us)   68.1k IOPS (18.3 us)    +39%
    128K seqread QD=16       4.65 GiB/s (432 us)    4.65 GiB/s (436 us)       0%

To verify that the additional use of softirq context does not
significantly impact scheduling latency, cyclictest (-m -S -p 80 -i 200
-d 0 -D 30 -h 10000) was run during the 4K randread 4T QD=16 virtio-blk
workload.  Real-time wake-up latency was essentially unchanged: p50 and
p99 stayed at 10 us and 21 us, avg increased from 9.0 us to 9.25 us,
p99.9 increased only from 24 us to 26 us, and max did not increase.
This is as expected given the strict size limits and need_resched()
checks, which ensure that once a task needs to be scheduled, at most one
in-progress small bio finishes decrypting in softirq context.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/blk-crypto-fallback.c | 160 ++++++++++++++++++++++++++++++++----
 1 file changed, 144 insertions(+), 16 deletions(-)

diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index 604661536f62d..27f6abb78836d 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -9,6 +9,7 @@
 
 #define pr_fmt(fmt) "blk-crypto-fallback: " fmt
 
+#include <asm/local.h>
 #include <crypto/skcipher.h>
 #include <linux/blk-crypto.h>
 #include <linux/blk-crypto-profile.h>
@@ -16,8 +17,11 @@
 #include <linux/crypto.h>
 #include <linux/mempool.h>
 #include <linux/module.h>
+#include <linux/percpu.h>
+#include <linux/preempt.h>
 #include <linux/random.h>
 #include <linux/scatterlist.h>
+#include <linux/sched.h>
 
 #include "blk-cgroup.h"
 #include "blk-crypto-internal.h"
@@ -37,6 +41,31 @@ module_param(num_prealloc_fallback_crypt_ctxs, uint, 0);
 MODULE_PARM_DESC(num_prealloc_crypt_fallback_ctxs,
 		 "Number of preallocated bio fallback crypto contexts for blk-crypto to use during crypto API fallback");
 
+/*
+ * Maximum size of a single bio to decrypt inline or in softirq context.  16 KiB
+ * covers single-page reads on both 4 KiB and 16 KiB page-size systems, where
+ * kworker overhead is significant, while keeping single-bio softirq latency
+ * small.
+ */
+#define BLK_CRYPTO_BH_MAX_BYTES 16384
+
+/*
+ * Maximum total bytes queued to system_bh_wq per CPU for softirq decryption.
+ * This bounds softirq latency and spills high queue-depth bursts to
+ * blk_crypto_wq so other CPUs can decrypt them in parallel.  32 KiB fits up to
+ * eight 4-KiB bios or two 16-KiB bios, keeping typical batches below
+ * BH_WORKER_RESTARTS so they get drained without the softirq being re-raised.
+ */
+#define BLK_CRYPTO_BH_MAX_QUEUED_BYTES 32768
+
+/*
+ * Per-CPU bytes currently queued to system_bh_wq for decryption.  local_t
+ * protects against same-CPU IRQ preemption without SMP atomic overhead.
+ * (Normally only the owning CPU accesses its counter, and if a CPU goes offline
+ * its queued BH work is drained before it can come back online.)
+ */
+static DEFINE_PER_CPU(local_t, blk_crypto_bh_queued_bytes);
+
 struct bio_fallback_crypt_ctx {
 	struct bio_crypt_ctx crypt_ctx;
 	/*
@@ -50,6 +79,7 @@ struct bio_fallback_crypt_ctx {
 		struct {
 			struct work_struct work;
 			struct bio *bio;
+			int bh_cpu;
 		};
 		struct {
 			void *bi_private_orig;
@@ -370,9 +400,9 @@ static void blk_crypto_fallback_encrypt_bio(struct bio *src_bio)
 	blk_crypto_put_keyslot(slot);
 }
 
-static blk_status_t __blk_crypto_fallback_decrypt_bio(struct bio *bio,
-		struct bio_crypt_ctx *bc, struct bvec_iter iter,
-		struct crypto_sync_skcipher *tfm)
+static noinline_for_stack blk_status_t __blk_crypto_fallback_decrypt_bio(
+	struct bio *bio, struct bio_crypt_ctx *bc, struct bvec_iter iter,
+	struct crypto_sync_skcipher *tfm)
 {
 	SYNC_SKCIPHER_REQUEST_ON_STACK(ciph_req, tfm);
 	u64 curr_dun[BLK_CRYPTO_DUN_ARRAY_SIZE];
@@ -412,9 +442,8 @@ static blk_status_t __blk_crypto_fallback_decrypt_bio(struct bio *bio,
 }
 
 /*
- * The crypto API fallback's main decryption routine.
- *
- * Decrypts input bio in place, and calls bio_endio on the bio.
+ * Decrypt the input bio in place, then call bio_endio.  Sleepable variant,
+ * called only in task context by a kworker.
  */
 static void blk_crypto_fallback_decrypt_bio(struct work_struct *work)
 {
@@ -428,9 +457,9 @@ static void blk_crypto_fallback_decrypt_bio(struct work_struct *work)
 	status = blk_crypto_get_keyslot(blk_crypto_fallback_profile,
 					bc->bc_key, &slot);
 	if (status == BLK_STS_OK) {
-		status = __blk_crypto_fallback_decrypt_bio(bio, bc,
-				f_ctx->crypt_iter,
-				blk_crypto_fallback_tfm(slot));
+		status = __blk_crypto_fallback_decrypt_bio(
+			bio, bc, f_ctx->crypt_iter,
+			blk_crypto_fallback_tfm(slot));
 		blk_crypto_put_keyslot(slot);
 	}
 	mempool_free(f_ctx, bio_fallback_crypt_ctx_pool);
@@ -438,31 +467,130 @@ static void blk_crypto_fallback_decrypt_bio(struct work_struct *work)
 	bio_endio_status(bio, status);
 }
 
+static inline void
+blk_crypto_fallback_queue_decrypt(struct bio_fallback_crypt_ctx *f_ctx)
+{
+	INIT_WORK(&f_ctx->work, blk_crypto_fallback_decrypt_bio);
+	queue_work(blk_crypto_wq, &f_ctx->work);
+}
+
+/*
+ * Decrypt the input bio in place, then call bio_endio.  Atomic variant, usually
+ * called in softirq context (though it can also be called in task context).
+ */
+static void
+blk_crypto_fallback_decrypt_bio_atomic(struct bio_fallback_crypt_ctx *f_ctx)
+{
+	struct bio *bio = f_ctx->bio;
+	struct bio_crypt_ctx *bc = &f_ctx->crypt_ctx;
+	struct blk_crypto_keyslot *slot;
+	blk_status_t status;
+
+	slot = blk_crypto_try_get_keyslot(blk_crypto_fallback_profile,
+					  bc->bc_key);
+	if (!slot) {
+		/* Keyslot programming may sleep, so fall back to kworker. */
+		blk_crypto_fallback_queue_decrypt(f_ctx);
+		return;
+	}
+
+	status = __blk_crypto_fallback_decrypt_bio(
+		bio, bc, f_ctx->crypt_iter, blk_crypto_fallback_tfm(slot));
+	blk_crypto_put_keyslot(slot);
+	mempool_free(f_ctx, bio_fallback_crypt_ctx_pool);
+	bio_endio_status(bio, status);
+}
+
+static void blk_crypto_fallback_decrypt_bio_bh_work(struct work_struct *work)
+{
+	struct bio_fallback_crypt_ctx *f_ctx =
+		container_of(work, struct bio_fallback_crypt_ctx, work);
+	/*
+	 * Use the bh_cpu saved at enqueue time instead of current
+	 * smp_processor_id(), as the original CPU may have been offlined.
+	 */
+	int cpu = f_ctx->bh_cpu;
+	unsigned int bytes = f_ctx->crypt_iter.bi_size;
+
+	if (need_resched())
+		blk_crypto_fallback_queue_decrypt(f_ctx);
+	else
+		blk_crypto_fallback_decrypt_bio_atomic(f_ctx);
+
+	local_sub(bytes, &per_cpu(blk_crypto_bh_queued_bytes, cpu));
+}
+
 /**
- * blk_crypto_fallback_decrypt_endio - queue bio for fallback decryption
+ * blk_crypto_fallback_decrypt_endio - decrypt bio or queue for decryption
  *
- * @bio: the bio to queue
+ * @bio: the bio to decrypt
  *
- * Restore bi_private and bi_end_io, and queue the bio for decryption into a
- * workqueue, since this function will be called from an atomic context.
+ * Restore bi_private and bi_end_io, then decrypt the bio (either inline or
+ * deferred to a softirq or a kworker, depending on various conditions).
  */
 static void blk_crypto_fallback_decrypt_endio(struct bio *bio)
 {
 	struct bio_fallback_crypt_ctx *f_ctx = bio->bi_private;
+	unsigned int bytes = f_ctx->crypt_iter.bi_size;
 
 	bio->bi_private = f_ctx->bi_private_orig;
 	bio->bi_end_io = f_ctx->bi_end_io_orig;
 
-	/* If there was an IO error, don't queue for decrypt. */
+	/* If there was an IO error, don't decrypt. */
 	if (bio->bi_status) {
 		mempool_free(f_ctx, bio_fallback_crypt_ctx_pool);
 		bio_endio(bio);
 		return;
 	}
 
-	INIT_WORK(&f_ctx->work, blk_crypto_fallback_decrypt_bio);
 	f_ctx->bio = bio;
-	queue_work(blk_crypto_wq, &f_ctx->work);
+
+	/*
+	 * For small reads on fast storage, waking a kworker typically dominates
+	 * the cost of decryption.
+	 *
+	 * Consider decrypting the bio inline or in softirq context if the bio
+	 * is small and the scheduler doesn't want to switch away from current.
+	 */
+	if (bytes <= BLK_CRYPTO_BH_MAX_BYTES && !need_resched()) {
+		int cpu;
+		local_t *queued;
+
+		/*
+		 * If not in hardirq context and hardirqs are enabled, then just
+		 * decrypt inline.  If the block layer completes a lot of
+		 * consecutive bios in softirq, we're still limited by
+		 * !need_resched() above.
+		 */
+		if (!in_hardirq() && !irqs_disabled()) {
+			blk_crypto_fallback_decrypt_bio_atomic(f_ctx);
+			return;
+		}
+		/*
+		 * Otherwise, decrypting inline would delay hardirqs.  (Also,
+		 * crypto_skcipher doesn't support hardirq context.)  Defer to
+		 * softirq context, but limit the amount deferred per CPU so
+		 * that the length of the softirq work committed to during a
+		 * hardirq burst is bounded.
+		 */
+		cpu = smp_processor_id();
+		queued = &per_cpu(blk_crypto_bh_queued_bytes, cpu);
+		if (local_read(queued) + bytes <=
+		    BLK_CRYPTO_BH_MAX_QUEUED_BYTES) {
+			local_add(bytes, queued);
+			f_ctx->bh_cpu = cpu;
+			INIT_WORK(&f_ctx->work,
+				  blk_crypto_fallback_decrypt_bio_bh_work);
+			queue_work_on(cpu, system_bh_wq, &f_ctx->work);
+			return;
+		}
+	}
+
+	/*
+	 * Fall back to decrypting in a kworker.  Use an unbound workqueue so
+	 * that large sequential reads are parallelized across CPUs.
+	 */
+	blk_crypto_fallback_queue_decrypt(f_ctx);
 }
 
 /**
-- 
2.98.0.rc0.2.g460126620f

