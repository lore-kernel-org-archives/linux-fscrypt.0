Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314341;
	b=hDkAZhHZ7c3XDpfUxOpvCKUBuZHa9J19GBX/B9hRyuKDTyHrykjEYUE6LbdNj6sETfz0
	 2q5cbrLLp0Yeh4iahqXIpcyHG41p6cP0RRX4Mh/IlyeU6r6a8IuDb7BINORDprvNqwK36
	 o701F0lTTmsbVvjIv7YKXlJrMpAWFH/DRvETGf6wXMd8nhwBX2Qil5u8D9bN4lrvEbPXP
	 q9pu5nCbpRGkLg6hJButCvop0bRn2pcTfiz5shXcPFPE7SyYfqKtJ2aDJkYM30CjF7yXH
	 tFzUgAIIw1Bir4nFJGAgxKR5G4+aBg/7Hlv4FDFqm9UHSKEVjw0hVMw960O01VpEStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/glXI4k7S6UWfNmV56p2VcwW3R+hwq0rQtKhFLnownY=;
	b=11XAupFqbu0vZ3OGayH2FOq57QbG+53IWkm4CgVMZkJfrqMJEiay3xLXgyKO3IUEQAKK
	 I97RBqmZOgwVP8D4YqQwf45CgLhE6zgc+juLAq2ZoAGrk4J8Q2qPJsxOrEiqgJADm7HS9
	 eszuc2HCMlfl69vR6CzHjHgcnMxbPJuEDOTmMs4/7+PQn4F9IOVCG/Njxr+rxm43/PuLJ
	 KyEgFSzhdtNNctzHRwBSyYMctuasmRaJm/J4R+YdpyIS+kNP3Fe2x9V0BZ/Uip19VJCCl
	 XptTLnhMikFc4ClnPwdO6Rjy0+FT9T96RvpB2YThGyivrTcbJlinjbf+MBDfjSfxbHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ch4h4ZXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDB2606A31D;
	Tue, 15 Dec 2026 05:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ch4h4ZXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9385C1F00936;
	Tue, 15 Dec 2026 05:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314340;
	bh=/glXI4k7S6UWfNmV56p2VcwW3R+hwq0rQtKhFLnownY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ch4h4ZXQBmBo/ouVDDIsYCMQB7eZUB9AaIYI64AuuJee072KoRXSDQb5TAB2ildGp
	 sOMPkWkBDXO4zvWhwjAEpIL/cA47dvZzM9DO5M7nzc4pufyNInaNRUTwIU9Qpd5FSE
	 WpdsESz/RDFCL6EtOFnOfvoOnpx2JZqsnm6wA7MFQwkiijC79I0xGNfVSJZKEyMaJT
	 9I5q1EgOUv3C5MSAbyB2cUSdH83H6PkXU9l+1cKOD6133OQ231huTJlkaeqrf9TRGu
	 NRcnqVXrvkKqCrxjG4oM9o3PMJQo+DWDVb0YHPNTyYC0gQY2OUIy40HvOcPkmbaExE
	 o+EsjJheT3mcA==
Date: Mon, 14 Dec 2026 21:58:59 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jens Axboe <axboe@kernel.dk>, linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH 1/5] blk-crypto: Use RCU and hlist_nulls for keyslot
 lookups
Message-ID: <20261215055859.GE2830@sol>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-2-ebiggers@kernel.org>
 <sashiko-outbox-267691@kernel.org>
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
In-Reply-To: <sashiko-outbox-267691@kernel.org>

On Mon, Dec 14, 2026 at 02:41:36AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this leave a stale key in hardware when keyslot_program() fails on a
> recycled slot?
> 
> Previously, slot->key stayed in slot_hashtable on failure so a later
> blk_crypto_evict_key() still found the slot and called keyslot_evict().
> Now slot->key is cleared and unhashed beforehand, so
> __blk_crypto_evict_key() returns 0 without evicting the old key.
> 
> Hardware drivers do not wipe the slot on error; for example,
> qcom_ice_program_wrapped_key() returns on qcom_scm_ice_set_key() failure
> without calling qcom_scm_ice_invalidate_key().  That leaves stale key
> material in hardware, breaking the blk_crypto_evict_key() guarantee.
> 
> Requiring keyslot_program() implementations to wipe the slot on failure,
> or calling keyslot_evict() for the previous key when programming fails
> (accounting for blk_crypto_fallback already evicting on error), would
> preserve the eviction guarantee.

We currently don't define the behavior in this case.  But calling
keyslot_evict() makes sense, just in case it actually has an effect.

> >  	/* List of idle slots, with least recently used slot at front */
> > @@ -183,9 +185,10 @@ struct blk_crypto_profile {
> >  	/*
> >  	 * Hash table which maps struct *blk_crypto_key to keyslots, so that we
> >  	 * can find a key's keyslot in O(1) time rather than O(num_slots).
> > -	 * Protected by 'lock'.
> > +	 * Updates are protected by both 'lock' and 'idle_slots_lock'.  Lookups
> > +	 * are lockless under RCU using hlist_nulls.
> >  	 */
> > -	struct hlist_head *slot_hashtable;
> > +	struct hlist_nulls_head *slot_hashtable;
> >  	unsigned int log_slot_ht_size;
> >  
> >  	/* Per-keyslot data */
> 
> [Severity: Medium]
> Does shrinking lock from struct rw_semaphore to struct mutex introduce
> cacheline false sharing with the read-mostly lookup fields?
> 
> On 64-bit SMP, the 8-byte smaller mutex shifts idle_slots_wait_queue.lock
> into the same 64-byte cacheline as num_slots.  blk_crypto_put_keyslot()
> unconditionally calls wake_up() on every 1->0 transition, acquiring
> wq_head->lock even with no waiters and bouncing num_slots across CPUs.
> 
> The shift also pulls slots (read on every encrypted I/O via
> blk_crypto_keyslot_index()) into the same cacheline as idle_slots,
> idle_slots_lock, slot_hashtable, and log_slot_ht_size.  On multi-core
> workloads with concurrent 0<->1 transitions, both lookup cachelines bounce.
> 
> Grouping num_slots, slot_hashtable, log_slot_ht_size, and slots together
> and separating them from the mutable locks, waitqueue, and idle_slots list
> would avoid this false sharing.

I'll optimize the struct layout as requested.

- Eric
