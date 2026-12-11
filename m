Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008310;
	b=UUfaPWF43rkhFXmgB6+5kvp8AyRdGD85Uw5TxkMnmE5ebw9HNno1RySS+6Ab9BeOOVl6
	 iOgj3jJMzT3n8VS4qvV7oYSEky4Ca1cgJG9zcoU3duPQ/jbp60peb6QtNgErsdJBfPo4/
	 9JaIwnfznmtCaLY+A9/Yk8cuRiy+zKcDz90Vlnxc8Rht2udGCZcnkAa28cf8w1Wx1OQDw
	 RGgCaLfTr4xe2QVWgT1PLlALKsuk3ekSSm48kTpEhj4WHnXXu8ZgKOuY/65gx5xDePmsS
	 tcFVESYtHP6EESSyW5oJQFLmANM266Y/UBBJo7BJn5C2HTi2xH6uNftPZxDDK5XUIvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
	b=kkHsn1hVMD0FRI1xWHHk73V47l1/sVLSURWQCsEikXOg+K3DlQNv98divzuvp4xgl8P3
	 Y6PsUcvu47DScTXCSeRJC10w6wj7TcuqMMdOc/EicWsuaPKHW0R0NdWzdcbmM3VeJyIH0
	 h6dFSoIO09IGbwCgAV201jcUjsrEwgzQL9bvvmZdljIE+5cggT32OhAYC4JKoCsCNADqU
	 JOAVZVxwueIF5rgZc9pcd2vySRbCnlZ/zpSvqvR1a1CxgSZhM5xq7YAgP77TdtA+NZe8w
	 HaTJUJ748QDcqYoUo4hgarA/18uR18a1YcZjpq/PRZ3zMJ2onQFerfqgZ9nYGaE2PYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GOiU4C47;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198C7606A325
	for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 16:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GOiU4C47
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8914575e9.1
        for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 08:58:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008308; cv=none;
        d=google.com; s=arc-20260327;
        b=c9iOgrPEZDZmHmJz9PRxUoB/ubqFkvd7+POoGlSed90RrSDRuTlF17RN0sDOTmfh3m
         HTXCSRPF+l7LRvagrb4YaQRExlO4fTAiU78M1HfN7xuiMiQ7ovLTIIQXwoXt44N0s+US
         rGDjyJ5PIpS5qmR0x1TP+85+68l2IfEhCcrbM/4hT2rHGfP1aJuLVWHEGGr3thGIVbOT
         h+U5mdooU1JeXx4n5AoMbcF91ZA3fhdjpVDmV5WQ8bji0OdimiamDKhWnJoLUU7pA3t0
         KRiFoCt1GqOVPg373cbQ57S8vUgvAcl+EfX7KTFE/NtKT2XLCJtpqrnIZbnz3VYT+ZnU
         69RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
        fh=cVz8f9iQbHb4CEs+yKlK2dsQJ05dyvDfPnHcKE93PIY=;
        b=bNrGTmIXPf4VnbuRxxPIcymkTUiOBXTpddfSiqf9ah2O6UotOy4mP1wbHpB1dufUHx
         JrKV29ucyglmori04HHx8uD+BJc0RSYQfTDsrz/+HxmI+/XoEQKoL3KHv497pq9NTGYn
         c0XrQduYb5iOXXK6BWOLSUsqhdjEDvFjC1fWYadASlQzB3JsWCBLLZEBEoQCAi5X8R8d
         QcG/C/B8ON8/RFFcYHT9mg0ubb1Igf1rGarQ4AavKjjgA60Q7rltrTqC5mpn3F4MkTgL
         lCzwcRIhyK+3/D8kevFaUOdT9vB3ikSpmwXt48PUAhfhZ1iKXtXFmnBS4mj2lUCYgeZu
         p68w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797008308; x=1797613108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
        b=GOiU4C47tf9WQ7dOuA2HcN6UenH9As4k3WlDgTjM7Hx3iAAcUQPV1jjd8cFFDJeT67
         SVVMav1B4Tfyb7re0JwO12DPakaDZXJlw/T9Tq8G9uft6LhAnJ2Azr7C2rb//0Hqs14u
         D/1Qee8XcyOBDJOGHBaKCPui+kQ2DVMCcZcXXJGLYZwSRLAciNYsfsUlmBnbxa75xl1w
         JEdg3IiBBz6Ie9TOJNsVnvLMMchssFZQWfXd1lcilxr75cGcMacQk0sw/4HhqLNcOIAj
         GSqKT211UdIfEqoDQGzT1bVFQHTmIp7GNMj+Y0PJEysiOpGOMCwcGl08fzakTSOBXYvA
         0UmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008308; x=1797613108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
        b=iJUJNmR8dICYbxR2Xw+TDrOSm/VHL5FAhscm1yBEkGM/QhRYmPTpz1KJOqUYZ+kGB5
         m5zeCVgh2+8L4AJm5eD7RRBS7CNWq6cVbLG2wrzBnuXt1i8kTFApvO87ONziF/P3z35z
         WskmDAJuc8F3Q4qm99urEzuk+q4m/4cZd59wI1+qV0NimR0ap+O0JN+0VdJ06+kFF0NB
         3b5KapnE85BOb2a5SwOyW1N0xOf4Yw8608Mrkj6Ulff3eFZL1z+vBFkkNiKObmWo5lTi
         ToSnAkNCZVZ5wTth5eGpEtcrauVI5CfmAtisPbGkB2g50y1obgQ0V4PtUC9gEE0WSMZn
         g65w==
X-Forwarded-Encrypted: i=1; AL+hErFLd0e7RAG0Ybh9oZ8kbTbT+AyVX5HL/iEQJ7WmcRlpSe/+xrTCouJse0XYY1PJfF2mfzFsv2FZSHEZ+8IB@vger.kernel.org
X-Gm-Message-State: APuU4Z/o+gqAU527ksAuymESSW8ewrIh3Jtn+lHanrQIsnignSjvGBfK
	/FYgw/mn5gWuXddWEm0Drz/I25YD3q4/qAGnLGw+9lUNRJR2+2V2CgeYkCrb6fIIoCtml/RK4gQ
	LTl5JM8Xmh3T/ZX74rRTxl74KnpD2xZxpgJLWvsjtYw==
X-Gm-Gg: AZFdTZd8FHomuOnmi0Rs1hIvqqOCJgy2kpNlj1ijFAe8xqzStTIDKkujpzQot3Rmwec
	v4HPdWFcCgAILgRmiAZdL/o0GFEJi5F/cfbjAFjkr1viQPn7QdSWDs17ma6gc5px3xurxK6bs0X
	8X/nSxiBnoL4nQy4W0b7vmlCGp+WKxaHATXlS6RsNd2skpkOxe8tmRJ8ab2PkUXim+MH07j6tfi
	uIfoJVX36e1Vzl/84lF3juOvUrIf/hNLXYS7yipY8twpb7ik8SvW39h33a1fd7c8CxTlMf94apQ
	9mOZaf0xN4bJo4ReeozLEf3dHxRZxKBtqV/nScyzoyBCuIu3mjTiEsXzZxl80ydGdw8jeUjWnw9
	oeGD0T75K4f0Xby+GIINeLGxfZiWMoko97EAG4fIMuaUZA8iewBSUZfLZmMuDDaSYby+gPvq8Tt
	fzvAktRkaiKjNewg2AqWzzwZeibN+aw8KjF2YnQ7a1pXjXsoYTyFKbTRbXDdnXMXacSWZHiyupZ
	QCm
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id
 5b1f17b1804b1-4bc27ba7409mr63067135e9.31.1797008308478; Fri, 11 Dec 2026
 08:58:28 -0800 (PST)
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211154059.778777-1-neelx@suse.com> <sashiko-outbox-263882@kernel.org>
In-Reply-To: <sashiko-outbox-263882@kernel.org>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 17:58:17 +0100
X-Gm-Features: Aa3M54oLuw1xNZ6dB_hOSfhWhN3xMPGu4robKI9HHeaPUEgu8H3Ar7mhEy-c_M8
Message-ID: <CAPjX3FcQpHJyExzd2u=yiArTH4vPrcUZHAEa=NbXMmdpK0y1eQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
To: sashiko-reviews@lists.linux.dev
Cc: Daniel Vacek via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, 
	Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 at 16:55, <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] fscrypt: for_devices() mixes fs_reclaim eviction with
>   GFP_KERNEL key setup
> - [Low] fscrypt: undocumented infallibility and reclaim constraints on
>   for_devices()
> --
>
> commit 1ba776c87d8660d07bb6f9b931c8419402d9906e
> Author: Daniel Vacek via Linux-f2fs-devel <linux-f2fs-devel@lists.sourcef=
orge.net>
>
> fscrypt: Don't limit filesystem to 8 devices
>
> This commit replaces the fscrypt_operations.get_devices() callback and it=
s
> fixed 8-device stack array with a for_devices() iterator callback impleme=
nted
> by multi-device filesystems.
>
> > diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> > index 67df7cdbacaae..f953d859e3cff 100644
> > --- a/fs/crypto/block.c
> > +++ b/fs/crypto/block.c
>
> [ ... ]
>
> > @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscryp=
t_prepared_key *prep_key,
> >       }
> >
> >       /* Start using blk-crypto on all the filesystem's block devices. =
*/
> > -     num_devs =3D fscrypt_get_devices(sb, devs);
> > -     for (i =3D 0; i < num_devs; i++) {
> > -             err =3D blk_crypto_start_using_key(devs[i], blk_key);
> > -             if (err)
> > -                     break;
> > -             fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> > -     }
> > +     args.blk_key    =3D blk_key;
> > +     args.mode       =3D mode;
> > +     err =3D fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
> >       if (err) {
> >               if (err =3D=3D -EOPNOTSUPP && is_hw_wrapped)
> >                       fscrypt_err(
>
> [ ... ]
>
> > @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_=
block *sb,
> >        * Evict the key from all the filesystem's block devices.
> >        * This *must* be done before the key is freed.
> >        */
> > -     num_devs =3D fscrypt_get_devices(sb, devs);
> > -     for (i =3D 0; i < num_devs; i++)
> > -             blk_crypto_evict_key(devs[i], blk_key);
> > +     fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
> >
> >       kfree_sensitive(blk_key);
> >  }
>
> [Severity: Medium]
> Can a dynamic multi-device filesystem like btrfs implement for_devices()
> without an fs_reclaim deadlock?
>
> fscrypt_for_devices() calls device_key_func() from both key setup and key
> eviction.  During eviction, blk_crypto_evict_key() sleeps in
> blk_crypto_hw_enter(), so for_devices() cannot hold rcu_read_lock() or a
> spinlock, nor can it allocate a device snapshot under direct reclaim.
>
> If for_devices() holds a sleeping lock such as btrfs's device_list_mutex,
> key setup establishes device_list_mutex -> tfms_init_lock -> fs_reclaim v=
ia
> GFP_KERNEL allocations in blk_crypto_fallback_start_using_mode(), inverti=
ng
> the lock order with inode eviction:
>
> CPU0                            CPU1
> ----                            ----
> lock(&device_list_mutex)
>                                 fs_reclaim_acquire()
>                                 lock(&device_list_mutex)
> lock(&tfms_init_lock)
> fs_reclaim_acquire()
>
>  *** DEADLOCK ***
>
> CPU0: fscrypt_prepare_inline_crypt_key() -> for_devices()
>       -> blk_crypto_fallback_start_using_mode()
> CPU1: evict_inode() -> fscrypt_destroy_inline_crypt_key()
>       -> for_devices()
>
> Wrapping for_devices() in memalloc_nofs_save() does not break this cycle
> because other filesystems acquire global tfms_init_lock without it.

Perhaps this can be solved in btrfs wrapping device_list_mutex in
memalloc_nofs_save()?

> In addition, iterating devices only at key setup and destruction does not
> handle online device add or remove, so a newly added device misses
> blk_crypto_start_using_key() and a removed device misses
> blk_crypto_evict_key() before blk_key is freed.

Yes. This will need an extra handling.

> [ ... ]
>
> > diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> > index ecf825cafa6a7..004d924f8e5df 100644
> > --- a/include/linux/fscrypt.h
> > +++ b/include/linux/fscrypt.h
>
> [ ... ]
>
> > @@ -181,20 +181,22 @@ struct fscrypt_operations {
> >       bool (*has_stable_inodes)(struct super_block *sb);
> >
> >       /*
> > -      * Retrieve the list of block devices to which the filesystem may=
 write
> > -      * encrypted file contents.
> > -      *
> > -      * This writes the block_device pointers to @devs and returns the=
 count
> > -      * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> > +      * Walk the list of block devices to which the filesystem may wri=
te
> > +      * encrypted file contents and call the given function on each su=
ch
> > +      * a device.  The given device_key_func() may possibly sleep so a=
ny
> > +      * for_devices() implementation should call it from preemptible c=
ontext.
> > +      * for_devices() should also return and pass with the first error
> > +      * from the device_key_func().
> >        *
> >        * If the filesystem is block-based and can use multiple block de=
vices
> >        * (other than block devices that aren't used for encrypted file
> >        * contents, such as external journal devices), then it must impl=
ement
> >        * this function.  Otherwise it's not needed.
> >        */
> > -     unsigned int (*get_devices)(
> > +     int (*for_devices)(
> >               struct super_block *sb,
> > -             struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> > +             fscrypt_device_key_func device_key_func,
> > +             const void *args);
> >  };
>
> [Severity: Low]
> Should the for_devices() comment state that it must be infallible and
> reclaim-safe?

Yep. Agreed.

--nX

> Commit 6fe4e4b8259e ("fscrypt: Avoid dynamic allocation in
> fscrypt_get_devices()") made device enumeration infallible to prevent
> use-after-free bugs on key eviction.  Returning int makes for_devices() l=
ook
> fallible, while fscrypt_destroy_inline_crypt_key() ignores its return val=
ue.
>
> If a future for_devices() implementation fails on its own (for example on=
 an
> allocation), blk_crypto_evict_key() will be skipped on remaining devices
> before kfree_sensitive(blk_key), causing a use-after-free in blk-crypto.
>
> Documenting that for_devices() must never fail itself, runs under direct
> reclaim during eviction, and invokes GFP_KERNEL allocations during setup
> (plus checking the return value with WARN_ON_ONCE() in
> fscrypt_destroy_inline_crypt_key()) would make the contract explicit.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154059.77=
8777-1-neelx@suse.com?part=3D1
