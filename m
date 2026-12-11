Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003582;
	b=2Tjkc7iKzKUvz3xm3gHC73PO+mpOOIM7hQ13Sgg/xI5xh/YBE3gDbr3zAlOOa5tDwQos
	 ubb+7itXwIKd7NqDPMJecADqt+p3bNn99iYHoEIlzhqnw/A4I+1N6k3KGrPerdtzZfuJm
	 y3K7OQGDoYXf7K/U5GRHUN+aLzV/dXEfwDZ/qLMFolUACDNhtFTmZ7nBlJiZ5q4MlD/tG
	 cCJx9+oKmbzt5GsK9W475tA7VFp1MoS9WfyOXMOV3BG655sJXKE5bg+/LVpVGsBFKDaRG
	 SQBZUYgSv6xjTmoGsYdv7Z9j/SIBoaGu0jcEMCqk77fB0PXdliLiHKrydh0R8N6e9Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
	b=iBoul+GM+LUhEn8SOo6EMm/STiAJojzvSLLEWBlfAPInW/tIH9NLvUJRCTjTqP0MPxU5
	 RbQTHBZwWBq1f4eXuXvVfEMCIKFSTpARfFkzQNG73UotgFlMu9E3Ht9boEPdXpBWKUV3R
	 rX1tcd4mXUO97zf9dvNqZHbAAtktDe37KQ23EU1LrALz6853roRoxY9x79FGBq6UBZNA+
	 0owTFRBiSVo1qHefg47RPbQkkrvuC/t25/ueIIaidxSnu+pvPXDfiX0tiHnqW44ReN6qx
	 /6MY6vScD3A0O5A686Tqpw2nY8KZkU2ntKG+MecyXBmiLgWGaaPPMzkun6pOK1gdtnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="VS0X/ZZe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD66606A31A
	for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VS0X/ZZe
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso860343f8f.3
        for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003580; cv=none;
        d=google.com; s=arc-20260327;
        b=L0fvdg2+T+Nva3Ynobm/nJ5XGUNgG7A40Et5iWahbgx5lcTavlCsRYUdy0bH0f2fYz
         tGTYby45oioTmBKeNM+Qu5brRQk7x7wj0jUnUabWsZKBFTVl0fVvPXzSX8TrUjcuWMHL
         V5/C8xs1zX3NaH/nvqPCoWaU/aftGZi8CbLLeZshjAbDKMnzkzJFkC83jwhE3gedz/ZC
         dkmOv9wo4TmnfQQvJL6xbH12ry44AOVOJgdzN7c6Ol/598+iejGvLK1FaCeuz+pW48Hb
         yagqvxA8NlXZlWxDVcK24LWa9iE+L1mMnAp59slkSVhUz0Z/pqzWJq5dkBoYsLOeHM2D
         c6Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
        fh=xrRfIrGwcni3hR5nP12gyWFRY6IYx9alODnlDjeQFpU=;
        b=qNaswcHyrndhPi3opQl0fN9TJkXI7FRhg3A8nWI0Ex/sW8InZ4tHxMSHRtSfTep3Ls
         JK8Xdg6RyO5InUfx5iNnp2jSPw2Zx26WuxxiYK5LHqfeBeJYqD8YOtp+gnB9rkTpor7u
         C2sd/cCmcvI1+ST0UzyHJUN+Yt8BH+aABfsf9WPMlqRo1Uwrvq+URsmjQdZOD+5Q4+B9
         IT/LvpM/NbdFevDpSYNEffGNSv9fY+knIkmtIYf0KALiOuRzJ0g+Cvkwl4HH8tNCbtKS
         nPl+PxT2l7/Y2aG/EtLHcyQVCji6Sf3FP99WThCxiyutsHRiGWwuw9h3llGEELofR4V3
         l2tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003580; x=1797608380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
        b=VS0X/ZZeBMfuEAxbjar7lryUPEf6t7hlsR0UWsu4EEIxyqV/5kgdwV6sHhKkBcv6p3
         mcKrpP/gZTVS3vA5fwC2l/ANft+aQdmbQdzcZQXK7RwYjOEiwTj4zfzRTfHRREVfCB3N
         k8bblz65pxTCtHLRQY38s5Vpv8lccz5roy+H3GxnIXsWDNXY4sedT034UmZDPmS3vxZR
         NaIluUWh30rEdZIdrY7znoL+weCJXpDMjlSJgC73rWHctWHKxzJiPf6RhgFD5TkAkwjn
         8afiSqa9hq0VRjM9u94295UgC8atbmZ7Yaecht2andsmyxneWm/3M+rvC9w9qrly/VJy
         z0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003580; x=1797608380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
        b=GwhdrJMIgZcr5ATZ3aQe1oU+jCT+Ui2wIni7LUYjMO05VVdH2ZN5ODTo4dQxO9bMSu
         wevB3LkZln5WEk/gCw9QpFHFrKBy/N3lo/IFuAq5qyz8J6xoIJ0w/UHvsSu0jCdJnkEQ
         EZZs2lKalg7eTu6qJlKyROvuX3/YJTvRbMgRkUkznfXCH6/6btUIZ8oDE3G91k//djoJ
         EF51OwKyaAsCrqYGw+X1jggdlL87Xws1QlPtTFS1vAQe0Jl+7nEZa5MHqy5+jf2UylmH
         sbTjh9u4ZYzhYwFKpCi4F00YTxdDDAgHLtuwzkMUJvOzI/fXovT/p4ZzJZJF1pr4/kiu
         23HA==
X-Forwarded-Encrypted: i=1; AL+hErG2S2u321VYL8imrRVehkhvqjJivecH3lbqhutpmCSHo54FaW8VrZ5XGdFigDpfMIf3MSirWEk2bxV86QSq@vger.kernel.org
X-Gm-Message-State: AB4q+uHODxKsGTT8bzq7/4FDxCFKRRckNXhpOGe/qEKHFgS0iQGmv1iT
	vjcpExVA4uE4NberXxPCKOaUBywbGmMPfI1Jj6xysFei7Lx63A3k8NcHB4GMc5SoZPS4MFIKB2T
	4yhCJh0+AmOSyCa+4jzNuXmAtnEhkjkgIsliZ37Es9TA9lv1qdDHsa9c=
X-Gm-Gg: AZFdTZcnK5S62W2MRCfS537+XHXbvLzkdvCBOBCS6JVVvK1TUjDKHW6zDd22U8U/35g
	9joVaXEE6a8jMuUvA/WBQbCs9wLN5KZAJhMZthyg35bpToMi4GWkpypND4izxq8IpjGHcR5Qyai
	0JQ5my3mZWH7GVNNy1INzd+kjwsmxfxCvr4z4/Qq4ngFkDmtptJgtzdIKFK49EWMcvAb4xnR74O
	9jtfOhKKNultvUhBCGzia1X+/xOLZPqQCThJVDx22Uf1/33Md24diVV4j+Kd/dMKJ+7wChvH24R
	ABNsD5HUZhRHlJCQdp43nFvTGH74h61k65yd57srw7JPApdyhJi+BGESzfa7whKXOgFrGBrqo17
	KcTWWwMubSrr4Mdyzg2JBIslUpuPIgmVKlMjpRblTf+77WdqIGLn42euoR7xrpcVt2aoiKrsaiV
	I2bOWFJMHZH8bQ554ULVDT5CIk3bfZK+QPwneE751I2gKnNZr8TqtxAzo=
X-Received: by 2002:a05:6000:2912:b0:4a9:dcdb:2e11 with SMTP id
 ffacd0b85a97d-4e33ec5962dmr6337665f8f.41.1797003580052; Fri, 11 Dec 2026
 07:39:40 -0800 (PST)
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211124133.758578-1-neelx@suse.com> <sashiko-outbox-263436@kernel.org>
In-Reply-To: <sashiko-outbox-263436@kernel.org>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qYZCJ6p4hi4LN9a_maeNCA7SbeQorjNWMkAoDeOKOzZdHSvmAnL2GGpvo
Message-ID: <CAPjX3FdO2hhk9uhFb953mQJDZuBv8B1UrYXpbr_A3iofkN0iQw@mail.gmail.com>
Subject: Re: [PATCH] fscrypt: Don't limit filesystem to 8 devices
To: sashiko-reviews@lists.linux.dev
Cc: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 at 13:50, <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] fscrypt: missing struct blk_crypto_key forward declaration
>   breaks builds
> - [Low] fscrypt: for_devices() lacks locking/no-fail docs and leaks
>   internal args
> --
>
> commit 39c25c3b529cd96bc5fe2a07deddb3c379449768
> Author: Daniel Vacek <neelx@suse.com>
>
> fscrypt: Don't limit filesystem to 8 devices
>
> This commit replaces fscrypt_operations.get_devices() and its 8-device
> stack array with a for_devices() iterator callback so filesystems can
> walk their own block devices when setting up or evicting inline
> encryption keys.
>
> > diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> > index ecf825cafa6a7..815fcef509148 100644
> > --- a/include/linux/fscrypt.h
> > +++ b/include/linux/fscrypt.h
> > @@ -52,11 +52,12 @@ struct fscrypt_name {
> >  /* Maximum value for the third parameter of fscrypt_operations.set_con=
text(). */
> >  #define FSCRYPT_SET_CONTEXT_MAX_SIZE 40
> >
> > -/* Maximum supported number of block devices per filesystem */
> > -#define FSCRYPT_MAX_DEVICES  8
> > -
> >  #ifdef CONFIG_FS_ENCRYPTION
> >
> > +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> > +                                    const struct blk_crypto_key *blk_k=
ey,
> > +                                    void *mode);
> > +
> >  /* Crypto operations for filesystems */
> >  struct fscrypt_operations {
>
> [Severity: High]
> Does this break the build when linux/blk-crypto.h has not been included
> first?

My bad I was building on v7.4-rc3 with additional patches on top of it.

> include/linux/fscrypt.h does not include linux/blk-crypto.h or
> forward-declare struct blk_crypto_key, so using it in the parameter
> lists of fscrypt_device_key_func and for_devices() creates distinct
> prototype-scoped types.
>
> Because fs/f2fs/super.c never includes linux/blk-crypto.h,
> f2fs_for_devices() declares a third incompatible struct blk_crypto_key
> tag and fails to compile on the device_key_func() calls and the
> .for_devices assignment.
>
> Adding a file-scope struct blk_crypto_key forward declaration, or
> passing a single opaque void *data pointer instead of blk_key and mode,
> would fix this.

I was already considering opaque void *args to address such an issue.
I'll change it in v2.

> [ ... ]
>
> > @@ -181,20 +182,20 @@ struct fscrypt_operations {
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
> > +      * a device.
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
> > +             const struct blk_crypto_key *blk_key,
> > +             void *mode,
> > +             fscrypt_device_key_func device_key_func);
> >  };
>
> [Severity: Low]
> Should the comment on for_devices() document its locking, no-fail, and
> error-propagation contracts for future multi-device filesystems?
>
> Both callbacks passed by fs/crypto/block.c can sleep
> (blk_crypto_start_using_key() acquires tfms_init_lock and allocates, and
> blk_crypto_evict_key() calls blk_crypto_hw_enter()), so for_devices()
> cannot hold spinlocks or rcu_read_lock() across device_key_func().
>
> fscrypt_destroy_inline_crypt_key() ignores the return value of
> fscrypt_for_devices() and immediately frees blk_key.  for_devices() must
> not fail or skip devices on its own during eviction (including under
> reclaim), or blk_key will be freed while still in use.

This matches the former behavior. No changes here. This patch does not
address such scenarios.
We can take on this later.

> The comment should also note that for_devices() must stop and return the
> first non-zero error from device_key_func().  Replacing blk_key and the
> internal void *mode (NULL during eviction) with a single opaque
> void *data pointer would also keep fs/crypto internals out of the
> callback signature.

Already done for v2.

Thanks,

--nX

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211124133.75=
8578-1-neelx@suse.com?part=3D1
