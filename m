Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216023;
	b=rEWIO7+E5uppUDe1lhJZul+hZI165sxAP2+g7cLBcgwCSvS7ArI1n8RB9RK/oeF7t8g2
	 Zk0dV7WM8zt4JpPcUCYvBLPRLtDLVmeCa0XWJqw25uEoscN3SLnk0tbl4iMZzEOLhtcBH
	 rYZnF3l4IRcyrSfXWur/14dEPZL4RqfqwtsVSO8HRt8pxBtifVl8/L1ikk0V2QFThQpk0
	 Bk7Mph22jgCC6vqV7zphHXM3+yRmClfN2H2YXE9JaqO1kRw0UPrlag51gaD+Ou0CFMLm8
	 s5d+VmxN+GV91vYJhVjl86obetjUY7IIhf1iodqxBmetNTLckRRYVC2yURn8aaewKkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gns7bGrp0ym2dCGwI1awrfWv7TnCSmAzdRdl+DB1Ymk=;
	b=HR93AblQ/AZ9A9oEypkWwt/awBKgIz8AHh1+ji+iGb2YRFwLQ6NQwjR260aTzL1wjsLw
	 EN/fVVilXMR+qqP4XeW2SVn9NMK1+WjDL+S3jqR4Fd9uitJKibLJFWUdXKJUOPkDDr0jM
	 TCjZYcWB8L+Cfd/dXaJ4VHsCXabqzv9OaDGGwKjyDWuDso+RtEuepJqYQV/jASgKBmcPK
	 8nO6cS2nqL2iR2FVH4dF29inv62KuRY8pK2JX5NhKiYp25Gq0T954Ke8Mhe9elu5yGtQp
	 Zzij9H0Vo1K5LwqeBBAoOmgVJmG+YJINDqCFxRODMgyeefzwpYMeaN7S0aFAmT8wt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYamrHOl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7439606A31D;
	Mon, 14 Dec 2026 02:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYamrHOl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C101F00936;
	Mon, 14 Dec 2026 02:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216023;
	bh=gns7bGrp0ym2dCGwI1awrfWv7TnCSmAzdRdl+DB1Ymk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IYamrHOl8y42JO9RiTVPCCt+OlYOxyLHhGQQ5sVrips79p1Q2q5zWKHr0OOQX/PE3
	 sKblRXiufJoe0pzB3jQe+0QWzxUeT5V3wkQvGOtZ5wRBsMzjmba/lVC/ZWBbfUFyd7
	 FD8ImUG1FqNgdd+swBelcOWlb9/lA0W9Oi4FxSPyMNWmXiOMrZk0iXQzwe3Tqgp/Gb
	 iynwZEy8nGEHum357J38N1SzDA7aAlFOg2VNfDVd3T+ibximNvxowaRCE24qTahQR3
	 oEjkWv1jPiUUQBHxefnmog2N4mPPtQjqsstixhvXCbHzSeRRZyA/S+AERU4a3A8Q+G
	 dpYXDkUOVUcpA==
Message-ID: <sashiko-outbox-267688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] blk-crypto: Use RCU and hlist_nulls for keyslot
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, "Jens Axboe" <axboe@kernel.dk>
Cc: linux-fscrypt@vger.kernel.org, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214022608.72385-2-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-2-ebiggers@kernel.org>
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
Date: Mon, 14 Dec 2026 02:40:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] blk-crypto: hardware keyslot not evicted on keyslot_program()
  failure
- [Medium] blk-crypto: false sharing between hot lookup fields and locks
  in profile
--

commit 55beb93f936a3c43daae682b5cad1e708056631b
Author: Eric Biggers <ebiggers@kernel.org>

blk-crypto: Use RCU and hlist_nulls for keyslot lookups

This commit converts blk-crypto keyslot lookups to be lockless using RCU
and hlist_nulls, and replaces profile->lock with a mutex for serializing
driver callbacks and hash table updates.

> diff --git a/block/blk-crypto-profile.c b/block/blk-crypto-profile.c
> index 53126c091b0be..acf392d9a3373 100644
> --- a/block/blk-crypto-profile.c
> +++ b/block/blk-crypto-profile.c

[ ... ]

> @@ -277,10 +324,22 @@ blk_status_t blk_crypto_get_keyslot(struct blk_cryp=
to_profile *profile,
>  		}
> =20
>  		/*
> -		 * If we're here, that means there wasn't a slot that was
> -		 * already programmed with the key. So try to program it.
> +		 * No slot has this key programmed.  Pop an idle slot and unlink
> +		 * it from the hash table before calling keyslot_program().
>  		 */
> -		if (!list_empty(&profile->idle_slots))
> +		spin_lock_irqsave(&profile->idle_slots_lock, flags);
> +		slot =3D list_first_entry_or_null(&profile->idle_slots,
> +						struct blk_crypto_keyslot,
> +						idle_slot_node);
> +		if (slot) {
> +			list_del(&slot->idle_slot_node);
> +			if (slot->key) {
> +				WRITE_ONCE(slot->key, NULL);
> +				hlist_nulls_del_rcu(&slot->hash_node);
> +			}
> +		}
> +		spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
> +		if (slot)
>  			break;
> =20
>  		blk_crypto_hw_exit(profile);
> @@ -288,27 +347,30 @@ blk_status_t blk_crypto_get_keyslot(struct blk_cryp=
to_profile *profile,
>  			   !list_empty(&profile->idle_slots));
>  	}
> =20
> -	slot =3D list_first_entry(&profile->idle_slots, struct blk_crypto_keysl=
ot,
> -				idle_slot_node);
>  	slot_idx =3D blk_crypto_keyslot_index(slot);
> =20
>  	err =3D profile->ll_ops.keyslot_program(profile, key, slot_idx);
>  	if (err) {
> -		wake_up(&profile->idle_slots_wait_queue);
> +		spin_lock_irqsave(&profile->idle_slots_lock, flags);
> +		list_add(&slot->idle_slot_node, &profile->idle_slots);
> +		spin_unlock_irqrestore(&profile->idle_slots_lock, flags);
>  		blk_crypto_hw_exit(profile);
> +		wake_up(&profile->idle_slots_wait_queue);
>  		return errno_to_blk_status(err);
>  	}

[Severity: Medium]
Can this leave a displaced key resident in hardware after
blk_crypto_evict_key() returns success?

When a recycled idle slot is unlinked and cleared before
keyslot_program(), a driver that fails without wiping the slot (such as
qcom_ice_program_key() failing in qcom_scm_ice_set_key()) leaves the
previous key in hardware.

Because the slot is returned to idle_slots with slot->key set to NULL, a
later __blk_crypto_evict_key() for the displaced key will not find it in
slot_hashtable and will return 0 without calling keyslot_evict(), breaking
hardware key zeroization until that slot is overwritten or reset.

Calling profile->ll_ops.keyslot_evict() on the failure path would close
this gap, though blk_crypto_fallback_evict_keyslot() would need to handle
an already-evicted slot since blk_crypto_fallback_keyslot_program()
already evicts on error.

[ ... ]

> diff --git a/include/linux/blk-crypto-profile.h b/include/linux/blk-crypt=
o-profile.h
> index 4f39e9cd75766..13434e88b72f2 100644
> --- a/include/linux/blk-crypto-profile.h
> +++ b/include/linux/blk-crypto-profile.h

[ ... ]

> @@ -169,10 +171,10 @@ struct blk_crypto_profile {
> =20
>  	/*
>  	 * Serializes all calls to functions in @ll_ops as well as all changes
> -	 * to @slot_hashtable.  This can also be taken in read mode to look up
> -	 * keyslots while ensuring that they can't be changed concurrently.
> +	 * to @slot_hashtable (which also take @idle_slots_lock).  Lookups in
> +	 * @slot_hashtable are lockless under RCU.
>  	 */
> -	struct rw_semaphore lock;
> +	struct mutex lock;
>  	struct lock_class_key lockdep_key;
> =20
>  	/* List of idle slots, with least recently used slot at front */
> @@ -183,9 +185,10 @@ struct blk_crypto_profile {
>  	/*
>  	 * Hash table which maps struct *blk_crypto_key to keyslots, so that we
>  	 * can find a key's keyslot in O(1) time rather than O(num_slots).
> -	 * Protected by 'lock'.
> +	 * Updates are protected by both 'lock' and 'idle_slots_lock'.  Lookups
> +	 * are lockless under RCU using hlist_nulls.
>  	 */
> -	struct hlist_head *slot_hashtable;
> +	struct hlist_nulls_head *slot_hashtable;
>  	unsigned int log_slot_ht_size;
> =20
>  	/* Per-keyslot data */

[Severity: Medium]
Does shrinking profile->lock from an rw_semaphore to a mutex introduce
cacheline false sharing between the hot lookup fields and the locks?

On 64-bit SMP without lock debugging, this shifts trailing fields down by
8 bytes, pulling idle_slots_wait_queue.lock into the same cacheline as
num_slots and lock, and pulling slots into the same cacheline as
idle_slots, idle_slots_lock, slot_hashtable, and log_slot_ht_size.

Every 1 -> 0 reference transition in blk_crypto_put_keyslot() dirties
idle_slots, idle_slots_lock, and idle_slots_wait_queue.lock (via
wake_up()), invalidating those cachelines for concurrent active-key RCU
readers in blk_crypto_find_and_grab_keyslot() and blk_crypto_keyslot_index(=
).

Grouping the read-only lookup fields (num_slots, slot_hashtable,
log_slot_ht_size, slots) into a separate cacheline from the locks and
idle_slots would avoid cross-CPU cacheline bouncing on the lockless fast
path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-1-ebiggers@kernel.org?part=3D1
