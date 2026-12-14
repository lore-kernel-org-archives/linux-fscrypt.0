Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216097;
	b=qiHrPnMqfQ/23FPdKjur+lYatvsvF96bCMXtaOlMJ6/pcCzK09D8sYhkvH5LwuG3RLJE
	 taJoL4iGfH0ZDyzT0je+e0PXBH96UDMYMzdwh9M6EgQ01x7t9MgLXybS9L8EIfcALu34R
	 bwqyiV5znwgQzQcHsJqi4xx0drquLY61aSp3oUfika/g4thzixLjsXmcRfpfJDG7+9fb5
	 s0QFPnHDU5vR/THkC38WZCYk7ZD/WqgM4G7DJPthMGlpQCrk+TmTqtX+Bg9EmBnyP9eah
	 L6Fy+fo1GFMZnkqyW6a+6HlX8ZMhKTd0oN3qim+dDBuasQNmMSw6oxmxLqSf+82rn3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6RovxjTB1458tFefWSWz5gBG4FEsUJa0GangR4JN/x4=;
	b=yK10IMdG/lr+paHjMzPNmsTJXCi3mKTEIQq7s2L2Fpw395Q/olOPtR3Ru5zOkzC06LS1
	 uHMxfG0/cPeVXYcexKSoKYkbDs3QbvMaiU2APn0YWdEOc+Db+QhmMbKl04cquqwR2Sygc
	 YbGRc4kJLd0xSw36zhvLNBenlpY0WiTHeyJbQ5L+SvWrmireCePDDcfTtKnUAy+bigKfj
	 gjFJWY0EfKdjO0EO7wR9Z/jGusZPvBu/gq4kIb2qjL+01svQRF/uHfuIjsFXOuqFXszQo
	 9qHHGtlQz/nsPbfhO9fQpgAahWYBSZBMOID7oFPtnxEp0X0q6fAtctBkKmlVPUKx6yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc1EegKP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D163606A31D;
	Mon, 14 Dec 2026 02:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc1EegKP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292121F01564;
	Mon, 14 Dec 2026 02:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216097;
	bh=6RovxjTB1458tFefWSWz5gBG4FEsUJa0GangR4JN/x4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bc1EegKP4aVc0fBFpJ5ESwMD8xq0EkPpOYxmn0PRFcm2w0XjHOiTP/ohcEVSJpHcZ
	 F85ZL1MyQieADuWrVyZhZCLS6Wv70dqO7w6eD7EXIWGcOQaoVUjDTsmrFeR3Po+QIQ
	 +tbRqTuQLOAXUQZZd2fYuZApTqRXVbsiJe1ul8zTv65MuzR1VW2owQ2cv1VyINBhi6
	 cwHketzOBXPmKOROUF29ghMb1U0RekoLylAbvqLUlvCq+d3aI41W1XkrL1eJX7l5uX
	 2Rv59QKS2sqleUsoXJDJBlGBvwkk7LzlT9xl1U4r/ljdUfOc1b1eMpXVJ7yM8lb9rB
	 rzdhe4qnouPqg==
Message-ID: <sashiko-outbox-267691@kernel.org>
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
Date: Mon, 14 Dec 2026 02:41:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] blk-crypto: stale hardware key left un-evicted on
  keyslot_program() failure
- [Medium] blk-crypto: cacheline false sharing in struct
  blk_crypto_profile
--

commit 198a9557155ec5a7e41b1ea8fca312c542864c5b
Author: Eric Biggers <ebiggers@kernel.org>

blk-crypto: Use RCU and hlist_nulls for keyslot lookups

This commit makes keyslot lookups lockless using RCU and hlist_nulls,
converting profile->lock into a mutex for driver callbacks and hash table
updates, and unlinking recycled keyslots before calling keyslot_program().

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
Can this leave a stale key in hardware when keyslot_program() fails on a
recycled slot?

Previously, slot->key stayed in slot_hashtable on failure so a later
blk_crypto_evict_key() still found the slot and called keyslot_evict().
Now slot->key is cleared and unhashed beforehand, so
__blk_crypto_evict_key() returns 0 without evicting the old key.

Hardware drivers do not wipe the slot on error; for example,
qcom_ice_program_wrapped_key() returns on qcom_scm_ice_set_key() failure
without calling qcom_scm_ice_invalidate_key().  That leaves stale key
material in hardware, breaking the blk_crypto_evict_key() guarantee.

Requiring keyslot_program() implementations to wipe the slot on failure,
or calling keyslot_evict() for the previous key when programming fails
(accounting for blk_crypto_fallback already evicting on error), would
preserve the eviction guarantee.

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
Does shrinking lock from struct rw_semaphore to struct mutex introduce
cacheline false sharing with the read-mostly lookup fields?

On 64-bit SMP, the 8-byte smaller mutex shifts idle_slots_wait_queue.lock
into the same 64-byte cacheline as num_slots.  blk_crypto_put_keyslot()
unconditionally calls wake_up() on every 1->0 transition, acquiring
wq_head->lock even with no waiters and bouncing num_slots across CPUs.

The shift also pulls slots (read on every encrypted I/O via
blk_crypto_keyslot_index()) into the same cacheline as idle_slots,
idle_slots_lock, slot_hashtable, and log_slot_ht_size.  On multi-core
workloads with concurrent 0<->1 transitions, both lookup cachelines bounce.

Grouping num_slots, slot_hashtable, log_slot_ht_size, and slots together
and separating them from the mutable locks, waitqueue, and idle_slots list
would avoid this false sharing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-2-ebiggers@kernel.org?part=3D1
