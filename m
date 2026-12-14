Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215261;
	b=eH+UsPTRMaW254Cr4/g6NKn6iAf8OnV2LGdqiaNgTCiocHXA7aXopxi4ffocwhnfb/uQ
	 8Fu3irqjISrNhR1dfx38NJvAUFXFGcWLuxXNVMBwe/av+yXsbkcroUDcNciXCWVM2m1Og
	 5Obk79zuPUOrYl0Vz0EUza1732NbWW7JBWbKZgbuAB4OFZ0UQd3WgvJ09SqL9izQBxrn4
	 A3Ipypli3esdHbCDmhG2uItLjsXllAkouhcqWhG92TwF/aqMSnstjDkWJ7XdF5Mtq9Ji3
	 TEfxjuefilVaVuIIChHe8TkuWsoHmA9Cpwm935oC8oVcCvxGpm8exc9XWpeXrhtkc/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1J6nan3oM1NMEuVrac7BPd3QMctmrI0bEGRprcJ643Q=;
	b=BfwN99BN+yYjEddrLcnChZVNrafgbVrXYy0O7l4KJeob7AcQQq0Urlly8pIA2KUtHu8n
	 gJ+x6g9RmPrm9p+Xfnt3Fb8SroN8r22mTNIr1LWI1G6D80TGRJaZ/639zp/VYa+9zyEn6
	 Nw4Tu32wgqN0JMDlbiV9PSiy+1/lMWx9Oy9IcKfbI2nNT7YX3r2zy8/xpKM0WZAJq+wEV
	 9bI9dXfUfhvJVwN2Ry29Ztdr70LePF6MbYhyy0ufGSRaGP2iI3yYItrsnI83k5Nc7CjBO
	 wcJ/6ZSLgShq8cPaEnfzg/62XEniX3uiGD/nmN2rcnSRy9aLWyMuH8Xnp8UXitPaj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOXPhdeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05445606A32C;
	Mon, 14 Dec 2026 02:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOXPhdeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6315A1F00936;
	Mon, 14 Dec 2026 02:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215260;
	bh=1J6nan3oM1NMEuVrac7BPd3QMctmrI0bEGRprcJ643Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOXPhdeM9tVhTxkV0GPrjg06re5OB2LlzRjRwoi/MZBlkkd1rOtQRTr95Ec5H3Jpw
	 OGN+JqRkbB92NWb683JTAwzcCND+wbetBnBR3IXHIfdH1ZiW2Qn/+Jy5Nh4mKcT5NK
	 jMycrDgMM8B05PQ8MvNZu2uLbs71oY5HUEtJYzD58QtW2vIhif65HxKXUL0wl5F92A
	 Iha1qdkvnwiqdnByhnTpkCBblKxG9ZkhWxjSTxUwerj+N6zQyjQly/dgFk9dK7jgnr
	 YLd9EeM+ACaknhp1nyavlupL3gNNonkJkdk101nJhz8ajFaScZt/oPqRxy4ypBorME
	 WCAUy3uEd8Tkw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 1/5] blk-crypto: Use RCU and hlist_nulls for keyslot lookups
Date: Sun, 13 Dec 2026 18:26:04 -0800
Message-ID: <20261214022608.72385-2-ebiggers@kernel.org>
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

Currently, blk_crypto_get_keyslot() acquires profile->lock in read mode
on every encrypted request or bio.

This causes a global rw_semaphore cache line to bounce across CPUs on
multi-core workloads and stalls all keyslot lookups whenever another key
is being programmed.  This applies to both hardware inline encryption
and blk-crypto-fallback.  It also forces blk-crypto-fallback to always
punt decryption to a kworker.

Make keyslot lookups lockless using RCU and hlist_nulls, and turn
profile->lock into a plain mutex used in process context to serialize
sleeping driver callbacks and hash table updates.

hlist_nulls works very well here since a profile's keyslots live in a
preallocated fixed array and are never freed while the profile is alive.
It lets readers detect and restart around concurrent reprogramming
without requiring synchronize_rcu() whenever a key is programmed.

On the common hot path where a keyslot is already active, a reader now
just traverses the bucket under rcu_read_lock(), increments slot_refs
with atomic_inc_not_zero(), and re-verifies slot->key.

Idle-slot hits and hash table updates synchronize on idle_slots_lock.
Note that idle_slots_lock can still be a bottleneck with per-file keys
when individual keys frequently transition between 0 and 1 references;
addressing that is beyond the scope of this commit.

Since lockless readers can no longer be blocked during reprogramming,
unlink a recycled slot from the hash table and clear its key before
calling keyslot_program().  If keyslot_program() fails, the slot is
returned to the front of idle_slots with no key mapped rather than
keeping the previous mapping as the code did before.  This is harmless
(and arguably safer, since the slot's hardware state after a failed
programming attempt is indeterminate anyway), as the old key will simply
be reprogrammed if needed again.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/blk-crypto-profile.c         | 206 ++++++++++++++++++++---------
 include/linux/blk-crypto-profile.h |  13 +-
 2 files changed, 151 insertions(+), 68 deletions(-)

diff --git a/block/blk-crypto-profile.c b/block/blk-crypto-profile.c
index 53126c091b0be..acf392d9a3373 100644
--- a/block/blk-crypto-profile.c
+++ b/block/blk-crypto-profile.c
@@ -29,6 +29,8 @@
 #include <linux/atomic.h>
 #include <linux/mutex.h>
 #include <linux/pm_runtime.h>
+#include <linux/rculist_nulls.h>
+#include <linux/rcupdate.h>
 #include <linux/wait.h>
 #include <linux/blkdev.h>
 #include <linux/blk-integrity.h>
@@ -37,7 +39,7 @@
 struct blk_crypto_keyslot {
 	atomic_t slot_refs;
 	struct list_head idle_slot_node;
-	struct hlist_node hash_node;
+	struct hlist_nulls_node hash_node;
 	const struct blk_crypto_key *key;
 	struct blk_crypto_profile *profile;
 };
@@ -52,13 +54,13 @@ static inline void blk_crypto_hw_enter(struct blk_crypto_profile *profile)
 	 */
 	if (profile->dev)
 		pm_runtime_get_sync(profile->dev);
-	down_write(&profile->lock);
+	mutex_lock(&profile->lock);
 }
 
 static inline void blk_crypto_hw_exit(struct blk_crypto_profile *profile)
 	__releases(&profile->lock)
 {
-	up_write(&profile->lock);
+	mutex_unlock(&profile->lock);
 	if (profile->dev)
 		pm_runtime_put_sync(profile->dev);
 }
@@ -88,7 +90,7 @@ int blk_crypto_profile_init(struct blk_crypto_profile *profile,
 	 * false-positive lockdep reports.
 	 */
 	lockdep_register_key(&profile->lockdep_key);
-	__init_rwsem(&profile->lock, "&profile->lock", &profile->lockdep_key);
+	__mutex_init(&profile->lock, "&profile->lock", &profile->lockdep_key);
 
 	if (num_slots == 0)
 		return 0;
@@ -126,7 +128,7 @@ int blk_crypto_profile_init(struct blk_crypto_profile *profile,
 	if (!profile->slot_hashtable)
 		goto err_destroy;
 	for (i = 0; i < slot_hashtable_size; i++)
-		INIT_HLIST_HEAD(&profile->slot_hashtable[i]);
+		INIT_HLIST_NULLS_HEAD(&profile->slot_hashtable[i], i);
 
 	return 0;
 
@@ -167,34 +169,31 @@ int devm_blk_crypto_profile_init(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(devm_blk_crypto_profile_init);
 
-static inline struct hlist_head *
-blk_crypto_hash_bucket_for_key(struct blk_crypto_profile *profile,
-			       const struct blk_crypto_key *key)
-{
-	return &profile->slot_hashtable[
-			hash_ptr(key, profile->log_slot_ht_size)];
-}
-
-static void
-blk_crypto_remove_slot_from_lru_list(struct blk_crypto_keyslot *slot)
+static inline unsigned int
+blk_crypto_hash_bucket_idx(const struct blk_crypto_profile *profile,
+			   const struct blk_crypto_key *key)
 {
-	struct blk_crypto_profile *profile = slot->profile;
-	unsigned long flags;
-
-	spin_lock_irqsave(&profile->idle_slots_lock, flags);
-	list_del(&slot->idle_slot_node);
-	spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
+	return hash_ptr(key, profile->log_slot_ht_size);
 }
 
+/*
+ * Find the keyslot for @key.  Caller must hold both profile->lock and
+ * profile->idle_slots_lock.
+ */
 static struct blk_crypto_keyslot *
 blk_crypto_find_keyslot(struct blk_crypto_profile *profile,
 			const struct blk_crypto_key *key)
 {
-	const struct hlist_head *head =
-		blk_crypto_hash_bucket_for_key(profile, key);
+	struct hlist_nulls_head *head =
+		&profile->slot_hashtable[blk_crypto_hash_bucket_idx(profile,
+								    key)];
+	struct hlist_nulls_node *node;
 	struct blk_crypto_keyslot *slotp;
 
-	hlist_for_each_entry(slotp, head, hash_node) {
+	lockdep_assert_held(&profile->lock);
+	lockdep_assert_held(&profile->idle_slots_lock);
+
+	hlist_nulls_for_each_entry(slotp, node, head, hash_node) {
 		if (slotp->key == key)
 			return slotp;
 	}
@@ -205,16 +204,64 @@ static struct blk_crypto_keyslot *
 blk_crypto_find_and_grab_keyslot(struct blk_crypto_profile *profile,
 				 const struct blk_crypto_key *key)
 {
+	unsigned int bucket = blk_crypto_hash_bucket_idx(profile, key);
+	struct hlist_nulls_head *head = &profile->slot_hashtable[bucket];
+	struct hlist_nulls_node *node;
 	struct blk_crypto_keyslot *slot;
 
-	slot = blk_crypto_find_keyslot(profile, key);
-	if (!slot)
-		return NULL;
-	if (atomic_inc_return(&slot->slot_refs) == 1) {
-		/* Took first reference to this slot; remove it from LRU list */
-		blk_crypto_remove_slot_from_lru_list(slot);
+	rcu_read_lock();
+restart:
+	hlist_nulls_for_each_entry_rcu(slot, node, head, hash_node) {
+		unsigned long flags;
+
+		if (READ_ONCE(slot->key) != key)
+			continue;
+
+		/* Fast path: slot is already active (slot_refs > 0). */
+		if (atomic_inc_not_zero(&slot->slot_refs)) {
+			/*
+			 * Re-verify slot->key after incrementing slot_refs to
+			 * guard against the slot having been reprogrammed to a
+			 * different key.  atomic_inc_not_zero() provides a full
+			 * memory barrier, pairing with atomic_set_release() on
+			 * publication.
+			 */
+			if (likely(READ_ONCE(slot->key) == key)) {
+				rcu_read_unlock();
+				return slot;
+			}
+			blk_crypto_put_keyslot(slot);
+			goto restart;
+		}
+
+		/*
+		 * Slow path: slot was idle (slot_refs == 0), or is being
+		 * evicted/reprogrammed.  Take idle_slots_lock to safely
+		 * re-verify slot->key, transition slot_refs from 0 -> 1, and
+		 * remove it from idle_slots.
+		 */
+		spin_lock_irqsave(&profile->idle_slots_lock, flags);
+		if (slot->key == key) {
+			if (atomic_inc_return(&slot->slot_refs) == 1)
+				list_del(&slot->idle_slot_node);
+			spin_unlock_irqrestore(&profile->idle_slots_lock,
+					       flags);
+			rcu_read_unlock();
+			return slot;
+		}
+		spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
+		goto restart;
 	}
-	return slot;
+
+	/*
+	 * If the nulls value doesn't match our bucket, a slot we were visiting
+	 * was moved to a different bucket concurrently; restart the lookup.
+	 */
+	if (get_nulls_value(node) != bucket)
+		goto restart;
+
+	rcu_read_unlock();
+	return NULL;
 }
 
 /**
@@ -241,7 +288,7 @@ EXPORT_SYMBOL_GPL(blk_crypto_keyslot_index);
  * the specified key.  If the key is already in a slot, this reuses it;
  * otherwise this waits for a slot to become idle and programs the key into it.
  *
- * Context: Process context. Takes and releases profile->lock.
+ * Context: Process context. May take and release profile->lock.
  * Return: BLK_STS_OK on success, meaning that either a keyslot was allocated or
  *	   one wasn't needed; or a blk_status_t error on failure.
  */
@@ -250,6 +297,8 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 				    struct blk_crypto_keyslot **slot_ptr)
 {
 	struct blk_crypto_keyslot *slot;
+	unsigned long flags;
+	unsigned int bucket;
 	int slot_idx;
 	int err;
 
@@ -262,9 +311,7 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 	if (profile->num_slots == 0)
 		return BLK_STS_OK;
 
-	down_read(&profile->lock);
 	slot = blk_crypto_find_and_grab_keyslot(profile, key);
-	up_read(&profile->lock);
 	if (slot)
 		goto success;
 
@@ -277,10 +324,22 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 		}
 
 		/*
-		 * If we're here, that means there wasn't a slot that was
-		 * already programmed with the key. So try to program it.
+		 * No slot has this key programmed.  Pop an idle slot and unlink
+		 * it from the hash table before calling keyslot_program().
 		 */
-		if (!list_empty(&profile->idle_slots))
+		spin_lock_irqsave(&profile->idle_slots_lock, flags);
+		slot = list_first_entry_or_null(&profile->idle_slots,
+						struct blk_crypto_keyslot,
+						idle_slot_node);
+		if (slot) {
+			list_del(&slot->idle_slot_node);
+			if (slot->key) {
+				WRITE_ONCE(slot->key, NULL);
+				hlist_nulls_del_rcu(&slot->hash_node);
+			}
+		}
+		spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
+		if (slot)
 			break;
 
 		blk_crypto_hw_exit(profile);
@@ -288,27 +347,30 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 			   !list_empty(&profile->idle_slots));
 	}
 
-	slot = list_first_entry(&profile->idle_slots, struct blk_crypto_keyslot,
-				idle_slot_node);
 	slot_idx = blk_crypto_keyslot_index(slot);
 
 	err = profile->ll_ops.keyslot_program(profile, key, slot_idx);
 	if (err) {
-		wake_up(&profile->idle_slots_wait_queue);
+		spin_lock_irqsave(&profile->idle_slots_lock, flags);
+		list_add(&slot->idle_slot_node, &profile->idle_slots);
+		spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
 		blk_crypto_hw_exit(profile);
+		wake_up(&profile->idle_slots_wait_queue);
 		return errno_to_blk_status(err);
 	}
 
-	/* Move this slot to the hash list for the new key. */
-	if (slot->key)
-		hlist_del(&slot->hash_node);
-	slot->key = key;
-	hlist_add_head(&slot->hash_node,
-		       blk_crypto_hash_bucket_for_key(profile, key));
-
-	atomic_set(&slot->slot_refs, 1);
-
-	blk_crypto_remove_slot_from_lru_list(slot);
+	/* Publish this slot in the hash list for the new key. */
+	bucket = blk_crypto_hash_bucket_idx(profile, key);
+	spin_lock_irqsave(&profile->idle_slots_lock, flags);
+	WRITE_ONCE(slot->key, key);
+	/*
+	 * Ensure slot->key is visible before slot_refs becomes non-zero and
+	 * before the slot is published in the hash table.
+	 */
+	atomic_set_release(&slot->slot_refs, 1);
+	hlist_nulls_add_head_rcu(&slot->hash_node,
+				 &profile->slot_hashtable[bucket]);
+	spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
 
 	blk_crypto_hw_exit(profile);
 success:
@@ -344,6 +406,8 @@ int __blk_crypto_evict_key(struct blk_crypto_profile *profile,
 			   const struct blk_crypto_key *key)
 {
 	struct blk_crypto_keyslot *slot;
+	unsigned long flags;
+	bool busy;
 	int err;
 
 	if (profile->num_slots == 0) {
@@ -357,8 +421,10 @@ int __blk_crypto_evict_key(struct blk_crypto_profile *profile,
 	}
 
 	blk_crypto_hw_enter(profile);
+	spin_lock_irqsave(&profile->idle_slots_lock, flags);
 	slot = blk_crypto_find_keyslot(profile, key);
 	if (!slot) {
+		spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
 		/*
 		 * Not an error, since a key not in use by I/O is not guaranteed
 		 * to be in a keyslot.  There can be more keys than keyslots.
@@ -367,20 +433,33 @@ int __blk_crypto_evict_key(struct blk_crypto_profile *profile,
 		goto out;
 	}
 
-	if (WARN_ON_ONCE(atomic_read(&slot->slot_refs) != 0)) {
-		/* BUG: key is still in use by I/O */
-		err = -EBUSY;
-		goto out_remove;
-	}
-	err = profile->ll_ops.keyslot_evict(profile, key,
-					    blk_crypto_keyslot_index(slot));
-out_remove:
 	/*
 	 * Callers free the key even on error, so unlink the key from the hash
-	 * table and clear slot->key even on error.
+	 * table and clear slot->key before calling keyslot_evict().
 	 */
-	hlist_del(&slot->hash_node);
-	slot->key = NULL;
+	WRITE_ONCE(slot->key, NULL);
+	hlist_nulls_del_rcu(&slot->hash_node);
+	busy = atomic_read(&slot->slot_refs) != 0;
+	spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
+
+	if (busy) {
+		/*
+		 * A concurrent lockless reader may have speculatively
+		 * incremented slot_refs before seeing the key change.  Wait for
+		 * it to drop its reference before treating the slot as busy.
+		 * This race is rare, so calling synchronize_rcu() while holding
+		 * profile->lock is acceptable.
+		 */
+		synchronize_rcu();
+		busy = WARN_ON_ONCE(atomic_read(&slot->slot_refs) != 0);
+		if (busy) {
+			/* BUG: key is still in use by I/O */
+			err = -EBUSY;
+			goto out;
+		}
+	}
+	err = profile->ll_ops.keyslot_evict(profile, key,
+					    blk_crypto_keyslot_index(slot));
 out:
 	blk_crypto_hw_exit(profile);
 	return err;
@@ -403,7 +482,7 @@ void blk_crypto_reprogram_all_keys(struct blk_crypto_profile *profile)
 		return;
 
 	/* This is for device initialization, so don't resume the device */
-	down_write(&profile->lock);
+	mutex_lock(&profile->lock);
 	for (slot = 0; slot < profile->num_slots; slot++) {
 		const struct blk_crypto_key *key = profile->slots[slot].key;
 		int err;
@@ -414,7 +493,7 @@ void blk_crypto_reprogram_all_keys(struct blk_crypto_profile *profile)
 		err = profile->ll_ops.keyslot_program(profile, key, slot);
 		WARN_ON(err);
 	}
-	up_write(&profile->lock);
+	mutex_unlock(&profile->lock);
 }
 EXPORT_SYMBOL_GPL(blk_crypto_reprogram_all_keys);
 
@@ -422,6 +501,7 @@ void blk_crypto_profile_destroy(struct blk_crypto_profile *profile)
 {
 	if (!profile)
 		return;
+	mutex_destroy(&profile->lock);
 	lockdep_unregister_key(&profile->lockdep_key);
 	kvfree(profile->slot_hashtable);
 	kvfree_sensitive(profile->slots,
diff --git a/include/linux/blk-crypto-profile.h b/include/linux/blk-crypto-profile.h
index 4f39e9cd75766..13434e88b72f2 100644
--- a/include/linux/blk-crypto-profile.h
+++ b/include/linux/blk-crypto-profile.h
@@ -8,6 +8,8 @@
 
 #include <linux/bio.h>
 #include <linux/blk-crypto.h>
+#include <linux/list_nulls.h>
+#include <linux/mutex.h>
 
 struct blk_crypto_profile;
 
@@ -169,10 +171,10 @@ struct blk_crypto_profile {
 
 	/*
 	 * Serializes all calls to functions in @ll_ops as well as all changes
-	 * to @slot_hashtable.  This can also be taken in read mode to look up
-	 * keyslots while ensuring that they can't be changed concurrently.
+	 * to @slot_hashtable (which also take @idle_slots_lock).  Lookups in
+	 * @slot_hashtable are lockless under RCU.
 	 */
-	struct rw_semaphore lock;
+	struct mutex lock;
 	struct lock_class_key lockdep_key;
 
 	/* List of idle slots, with least recently used slot at front */
@@ -183,9 +185,10 @@ struct blk_crypto_profile {
 	/*
 	 * Hash table which maps struct *blk_crypto_key to keyslots, so that we
 	 * can find a key's keyslot in O(1) time rather than O(num_slots).
-	 * Protected by 'lock'.
+	 * Updates are protected by both 'lock' and 'idle_slots_lock'.  Lookups
+	 * are lockless under RCU using hlist_nulls.
 	 */
-	struct hlist_head *slot_hashtable;
+	struct hlist_nulls_head *slot_hashtable;
 	unsigned int log_slot_ht_size;
 
 	/* Per-keyslot data */
-- 
2.98.0.rc0.2.g460126620f

