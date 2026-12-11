Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003869;
	b=Qkd5jzR2JOsmlKpliz9mdEjxecMnwrYkUJIZS0iZ/cDR/Htt7hJVzFnowm2eS5RCo3dm
	 TnSVBSlEyDeEseiv4EIECE9v4hUSs53rbHuyL5DZMfXXGG+efJkpHw/97QfQ1ClXzULQL
	 s3qWFirjLxh7AzAqfhhJLmrYQUeIepaxG+B9Ey/B2F65wVc9D33stDw0jSQT2SCy8xii2
	 nl7p5x/YHA4M3xnef+gYlotjccV0WXm9P1ETz7QBtcYZd8Rta3iBFjqpI4M/nVIbexepH
	 PQks7hwX8Vcq1D7+I8cg86jEK++iDujugPZu9+4S0N6k+Buw1JPbG5cPQ3b2zQ0BmIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
	b=mgaJPcqoT1DF6g28hsFKcWaWytJcaDmMUKNoUPKQnUyBf/ryALsND8k7dqXj7c2LgXv9
	 JLqN0Br0O6KVLAxW0c5rnNmXHYZ+MxtEoH3G94GVzIZXMp6Sm5JraAJrTm6okPIBe4qKN
	 E+hF1d4G/gIfVwlfOvSIAexS1PhCgndsXmRngQanVJ82QlT30hMZtpZxlG9oH6GABM+uE
	 IHwPidqdI9LP8hn8vY31jJGLvDSfDhpvZRyJoo5bD78zwRKjG94RMgcgeXA+C9Xc4L63L
	 KxvtEYmhuiEM7LPNtzsa4ykXKpv9YxeavgEhYrxleh4q+/lrlpwO7vVEIDkwqYlDBjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VJVuGaXe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC676606A338
	for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC676606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VJVuGaXe
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so870071f8f.1
        for <linux-fscrypt@vger.kernel.org>; Fri, 11 Dec 2026 07:44:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003867; cv=none;
        d=google.com; s=arc-20260327;
        b=OGXdfZph4Md+a1Np3TTR7qbUBL6cNI/68mBrtO+qnDJUYZkNZW1KiZA6hFObMnKaox
         jPDBgD2SVFCf8IssWs5OWWBCpiAdM2Zq2lq6Ol2ybNtgL0xvHwp7kW4pdaVIcIlJltR3
         6nrwBq/eH8dtOZWLehjcaH5QeLmt4YIwEkSMo4zq2euj0fzi6lbv7oFHfp51uEDx9nOV
         gCdcA2liRN4CKBkDSP7cPySqy42FHYPo5guZSqPMvd/B9eLvGxBmDhvl1rNmHLYt9nbB
         1jzSS46jQMrbgQ3c6nPj0/ZOR3YQ1A/9mjcXqNhNkShCHq8s7jjCw0V5+GFV3/iDdm8p
         kRyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        fh=MckKVjEn20l4e7OB9XvHDbaO/TWjnj4MzXDFU07juVk=;
        b=fKLQJyehIE7Sbquu+1h5LA1WfF0hdWwbFYzAvjG/wpIcM12r4G7RjnJ9Wv/al1LPJ8
         NnzQFR9mreyJfSs48Yp3mi4ro38VeT89GSkaohQvZOTccfiVKjqNXtkdynwHdvuYGgj3
         YlrDiIGmoPCzThseryka6KCQw+U/pbptPaqdxi4FQl/y/gwRv1WUCIG5k0UFOQdVcKOG
         nwpoH66Kyd8BmVr3PA8jBDMzBalOWd5a5RpZI5slJt2cG5dDcWO7JZkC/SiTNZhnu8KV
         xZe4iCuDZnWZfhUY2shLMJm4BIy0lPmEVBkEE5ZFukvhIHqDrtBXsAlmoF1IWdMN5sJj
         5cjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003867; x=1797608667; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        b=VJVuGaXeNxgQLAZFk+hb2MJVzSnLzEHtKPqT/fBnnWqNYHdYgXB0jMUhT9joXH437A
         B3doZ8sF1fCdLdCjVGR3t2vK/nbdXMNI4kiucxY0qNtQPJFBNqvEs0PSH4QN1nDsmtDv
         EOKuRniOwQo1BKmu5lmt0soG/J+Z2euVQz5R5Z02akDPhhNpW2RajqB4jTXiT+exzuSb
         UHplZPavz4fokCohSaaxphrmkFQmlrsYFXmlABtWhVLaKyoh7cq6KPn5mbHiLOjoZcVK
         hUIBqt0yAlyKWY2Y27+LzphfzaBwA9qN1d4CJs5yNuvPcvVQfVERCICH+aU99X/gabLE
         C24w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003867; x=1797608667;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        b=PvEacFOFWBPzU9zRUmC11VzMSg5ge203Xn6SQ/ckewp0iIdP6ETRi8FFTuGq/mgWkW
         APf+h5AYMcNLrhJxKNMMTk4WjTfadcQIG7prdktVuxmthgeAqIcYOl4dEk3ar54gWzjw
         HGdZZ/7KGgMmyf8JBi2Smok8dVZH4WFFHqFLUc+4AspnXZvTneiMf0pC980jU+DyFEuJ
         o/NM46T/w9ORm7hU6lq6sS/n/7jgrsEM252FurwI1VWQ1zOkw07tzpZwUr8jlwfMJbLl
         DVGkQLMP65x6dC0DkVVNcpxREtk1DCaTMYQbP1yTx3Xks4RqoIMTFmICCLPgHra88OV+
         AENA==
X-Forwarded-Encrypted: i=1; AL+hErGYNp+R4HYToFirDznIO7uZwaO23lyVS1KoKFX1UNP+//EN8J4UVI63lxi8VEWIifbv2JbKhJG70owH2dxG@vger.kernel.org
X-Gm-Message-State: AB4q+uF71OT3G+mICb8pAN/5MaxQxnH2ALiWiEc3tFSfEmrpdwjT+yoe
	8suBkB/uKOvp2CFmMQH8UxjJigHJ/loeZmaMAE224YXoaKQlfFeH92Q7pt0FqBYa856aZ7vD8ya
	7SXDDJpTCusCpcz2QbT7NetjEmhbYGWvMEtifTIiwcg==
X-Gm-Gg: AZFdTZeGkzOTTIKZPNe2M5KfR+gxsxYj3dIhifU25iBlUBEPi0Iznli/gifzhT03nNn
	O7yl1dS6UvIhF0/qiK+MOz79wTcuI2lYZcvdcDu3+YDEevwamgbA5uiQ1foeFt0i8WNca+DATVj
	dEx/XdJBLsYXZgWtWBlCcIY+/pc+Otue4n75028HkZgMZvXxu5U1wGxvvBp+lMfTM5fNHY3+aHB
	Arwj5VP6vrUhExAoa2m9DQGdUDIwNpYf04QaYfxgdc3zxkKff1YoGl3EM6o0sZWw2+2T5egC319
	47aHomn4AY6DbRK/g1WrvqvPyG5YRVyFIPf5YuIWjt5YwXUm+/Aeenlmyp/P/npoi78X+3Bd1qI
	LXS9uKdbExkBYlDrLIs4/SitZYv5qgi1jciqTl1kRF+bDkTD/t5Gxm1B6w9DrKuRGidFcbkhaji
	P4Z/BSSoXDFsnt9qf1K5I4vsfwTy04tpTRAfztJxCpNCn4LRQnRsYCd20=
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id
 ffacd0b85a97d-4e33f316b4emr4149068f8f.46.1797003867304; Fri, 11 Dec 2026
 07:44:27 -0800 (PST)
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211154059.778777-1-neelx@suse.com>
In-Reply-To: <20261211154059.778777-1-neelx@suse.com>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 16:44:15 +0100
X-Gm-Features: Aa3M54rblrsnODLdPFHQMT99RM7RGm3goW7HTtUvKhpZubcg7Wht3t2odEW_-Xc
Message-ID: <CAPjX3FcAxmh5SNHxijBKBxcPWOozqVJ+_FBMqbV4O_=MjfWOpg@mail.gmail.com>
Subject: Re: [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
To: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 16:41, Daniel Vacek <neelx@suse.com> wrote:
> When a blk_crypto_key starts being used or is evicted, fs/crypto/ calls
> fscrypt_get_devices() to get the filesystem's list of block devices,
> then iterates over them and calls blk_crypto_start_using_key() or
> blk_crypto_evict_key() on each one.
>
> Currently, the block device pointers are placed in a fixed stack array
> of 8.  This will be a limitation for btrfs implementation which may
> use more than 8 devices.
>
> Instead, let the filesystems iterate over their block devices and call
> the given functions themselves.

v2: addressed a build issue and documentation fixes suggested by Sashiko

> Signed-off-by: Daniel Vacek <neelx@suse.com>
> ---
> To: Eric Biggers <ebiggers@kernel.org>
> To: linux-fscrypt@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-f2fs-devel@lists.sourceforge.net
> ---
>  fs/crypto/block.c       | 65 ++++++++++++++++++++++++-----------------
>  fs/f2fs/super.c         | 30 ++++++++-----------
>  include/linux/fscrypt.h | 22 +++++++-------
>  3 files changed, 63 insertions(+), 54 deletions(-)
>
> diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> index 67df7cdbacaa..f953d859e3cf 100644
> --- a/fs/crypto/block.c
> +++ b/fs/crypto/block.c
> @@ -22,16 +22,6 @@
>
>  #include "fscrypt_private.h"
>
> -static unsigned int
> -fscrypt_get_devices(struct super_block *sb,
> -                   struct block_device *devs[FSCRYPT_MAX_DEVICES])
> -{
> -       if (sb->s_cop->get_devices)
> -               return sb->s_cop->get_devices(sb, devs);
> -       devs[0] = sb->s_bdev;
> -       return 1;
> -}
> -
>  static unsigned int fscrypt_get_dun_bytes(const struct fscrypt_inode_info *ci)
>  {
>         const struct super_block *sb = ci->ci_inode->i_sb;
> @@ -75,6 +65,40 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
>         }
>  }
>
> +static int fscrypt_for_devices(struct super_block *sb,
> +                              fscrypt_device_key_func device_key_func,
> +                              const void *args)
> +{
> +       if (sb->s_cop->for_devices)
> +               return sb->s_cop->for_devices(sb, device_key_func, args);
> +       return device_key_func(sb->s_bdev, args);
> +}
> +
> +struct fscrypt_start_using_key_args {
> +       const struct blk_crypto_key *blk_key;
> +       struct fscrypt_mode *mode;
> +};
> +
> +static int fscrypt_start_using_key(struct block_device *dev,
> +                                  const void *args)
> +{
> +       const struct fscrypt_start_using_key_args *my = args;
> +       int err = blk_crypto_start_using_key(dev, my->blk_key);
> +
> +       if (err)
> +               return err;
> +
> +       fscrypt_log_blk_crypto_impl(my->mode, dev, my->blk_key);
> +       return 0;
> +}
> +
> +static int fscrypt_evict_key(struct block_device *dev,
> +                            const void *blk_key)
> +{
> +       blk_crypto_evict_key(dev, blk_key);
> +       return 0;
> +}
> +
>  int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>                                      const u8 *key_bytes, size_t key_size,
>                                      bool is_hw_wrapped,
> @@ -87,9 +111,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         enum blk_crypto_key_type key_type = is_hw_wrapped ?
>                 BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
>         struct blk_crypto_key *blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
> +       struct fscrypt_start_using_key_args args;
>         int err;
>
>         if (is_hw_wrapped && !inlinecrypt) {
> @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         }
>
>         /* Start using blk-crypto on all the filesystem's block devices. */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++) {
> -               err = blk_crypto_start_using_key(devs[i], blk_key);
> -               if (err)
> -                       break;
> -               fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> -       }
> +       args.blk_key    = blk_key;
> +       args.mode       = mode;
> +       err = fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
>         if (err) {
>                 if (err == -EOPNOTSUPP && is_hw_wrapped)
>                         fscrypt_err(
> @@ -148,9 +166,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>                                       struct fscrypt_prepared_key *prep_key)
>  {
>         struct blk_crypto_key *blk_key = prep_key->blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
>
>         if (!blk_key)
>                 return;
> @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>          * Evict the key from all the filesystem's block devices.
>          * This *must* be done before the key is freed.
>          */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++)
> -               blk_crypto_evict_key(devs[i], blk_key);
> +       fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
>
>         kfree_sensitive(blk_key);
>  }
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 1071059f2cc2..c1a1ca83a7ca 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -3853,27 +3853,21 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
>         return true;
>  }
>
> -static unsigned int
> -f2fs_get_devices(struct super_block *sb,
> -                struct block_device *devs[FSCRYPT_MAX_DEVICES])
> +static int
> +f2fs_for_devices(struct super_block *sb,
> +                fscrypt_device_key_func device_key_func,
> +                const void *args)
>  {
>         struct f2fs_sb_info *sbi = F2FS_SB(sb);
> -       int ndevs;
> -       int i;
> -
> -       static_assert(MAX_DEVICES <= FSCRYPT_MAX_DEVICES);
> +       int i, err;
>
> -       if (!f2fs_is_multi_device(sbi)) {
> -               devs[0] = sb->s_bdev;
> -               return 1;
> -       }
> -       ndevs = sbi->s_ndevs;
> -       if (WARN_ON_ONCE(ndevs > FSCRYPT_MAX_DEVICES))
> -               ndevs = FSCRYPT_MAX_DEVICES;
> +       if (!f2fs_is_multi_device(sbi))
> +               return device_key_func(sb->s_bdev, args);
>
> -       for (i = 0; i < ndevs; i++)
> -               devs[i] = FDEV(i).bdev;
> -       return ndevs;
> +       for (i = 0; i < sbi->s_ndevs; i++)
> +               if ((err = device_key_func(FDEV(i).bdev, args)))
> +                       return err;
> +       return 0;
>  }
>
>  static const struct fscrypt_operations f2fs_cryptops = {
> @@ -3888,7 +3882,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
>         .get_dummy_policy       = f2fs_get_dummy_policy,
>         .empty_dir              = f2fs_empty_dir,
>         .has_stable_inodes      = f2fs_has_stable_inodes,
> -       .get_devices            = f2fs_get_devices,
> +       .for_devices            = f2fs_for_devices,
>  };
>  #endif /* CONFIG_FS_ENCRYPTION */
>
> diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> index ecf825cafa6a..004d924f8e5d 100644
> --- a/include/linux/fscrypt.h
> +++ b/include/linux/fscrypt.h
> @@ -52,11 +52,11 @@ struct fscrypt_name {
>  /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
>  #define FSCRYPT_SET_CONTEXT_MAX_SIZE   40
>
> -/* Maximum supported number of block devices per filesystem */
> -#define FSCRYPT_MAX_DEVICES    8
> -
>  #ifdef CONFIG_FS_ENCRYPTION
>
> +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> +                                      const void *args);
> +
>  /* Crypto operations for filesystems */
>  struct fscrypt_operations {
>         /*
> @@ -181,20 +181,22 @@ struct fscrypt_operations {
>         bool (*has_stable_inodes)(struct super_block *sb);
>
>         /*
> -        * Retrieve the list of block devices to which the filesystem may write
> -        * encrypted file contents.
> -        *
> -        * This writes the block_device pointers to @devs and returns the count
> -        * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> +        * Walk the list of block devices to which the filesystem may write
> +        * encrypted file contents and call the given function on each such
> +        * a device.  The given device_key_func() may possibly sleep so any
> +        * for_devices() implementation should call it from preemptible context.
> +        * for_devices() should also return and pass with the first error
> +        * from the device_key_func().
>          *
>          * If the filesystem is block-based and can use multiple block devices
>          * (other than block devices that aren't used for encrypted file
>          * contents, such as external journal devices), then it must implement
>          * this function.  Otherwise it's not needed.
>          */
> -       unsigned int (*get_devices)(
> +       int (*for_devices)(
>                 struct super_block *sb,
> -               struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> +               fscrypt_device_key_func device_key_func,
> +               const void *args);
>  };
>
>  int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
> --
> 2.53.0
>
