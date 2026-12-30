Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619253;
	b=2I51RImk7UyEbZ6gWv+GeguNhmd2nCngLWwcursFvF+aamQyA7AkPGX8Hzy3V2g1fsUs
	 EV2wRkjHsWXZ31qSKVvoRMLUP8Udr1vskctaN4/NkFhzPgY51syqz+Bwa79MNnuG7LkH7
	 9lVDbZBPA8vDfcX0M1Whkwwq6VJzL6S1DQqFm5qzsb9F0iOBcPpIRH/Y7tN6yNPY6frGj
	 ynqs1v0ydX5PcDyY6se1iGlVpikxgSkZ3syPy2/8EXF39PxiMlP6tuG0RZVsbMXk3x/n8
	 dTWJsWSb60T3DVLGvsHTc2IMzGXCssqZ8tSuhIMWYIyegoLRLrm0OebQj+ZVNehqWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619253;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QPY8k3Eox2tBF6UgQKPTZ43bs9HVBuUZub8/U5f6600=;
	b=pyaVNmSoja+KQ7FfGL5jQlKXjCqM1ZdusqxE7JAFd34aPxWeAIo6EQN5C2axDqtrTa/L
	 KGFuoloa2mpkQmpyFeGS0p4lkuDbEXJWHflMeT2lhog/Kafs4/Zn7/nCc/y98jpq1IsHs
	 OnI6sjJFYGBEn5us3HlJqkowCT4k8NDC68CZMxcueGJzMbdPubLtR92RbejB9ugvJJHZW
	 0NVpvmqv4gyNT+/q/dwdL5kEWzBUiXPo5EeEuTPJy1xrnDnDRaA1qA+Y1/083uCpei4Np
	 npI7uRztJcNjFc0dPksQq+R9L/Ej7s5NlncjNQ/GcOJoPQ7KbIwcBS5sWUrfy6XwSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaVw4QAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F492606A31F;
	Wed, 30 Dec 2026 08:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaVw4QAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C738D1F000D9;
	Wed, 30 Dec 2026 08:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619253;
	bh=QPY8k3Eox2tBF6UgQKPTZ43bs9HVBuUZub8/U5f6600=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=NaVw4QAxgUycd1F3x1C8XG9agcIIbQ7vpzopQhg+TVx8QwUNBrOu1mmDo61mgQ9yE
	 TRuemnCk2Y6GBakSDqzslJHVF1zy/0WPbbTRy8wicZXiLnRTCOU0m7tBYxZFfan5J8
	 FBJ2TTaN3dboCASJxHAGrCaaUVUB3gm4IxKB/3Bgi9h5KSvt/Kf6XMjzSBLTX4+oKI
	 jqlrXKrQ3IgBXpIHzuo6iqYeGWKxQCik4jqG0VVnPNTfMAcdig2KiO5m6eWVJXla54
	 Roe3hmLCHq+JljLTl5iZgAeoAI7kB9/r+MtcCCoTm3vrv1Ljx5Ai/7XX73FWk1pxNn
	 fy6Qd9ZelkQXA==
Message-ID: <f4a06c73-533e-4ebb-b3cb-55c6e094e6e2@kernel.org>
Date: Wed, 30 Dec 2026 16:27:28 +0800
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-mtd@lists.infradead.org, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] fscrypt: don't report errors as policy violation in
 permitted context check
To: Xiubo Li <xiubo.li@clyso.com>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
 <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
 <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
 <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/21/26 21:08, Xiubo Li wrote:
> On Mon, Dec 21, 2026 at 08:15:07PM +0800, Chao Yu wrote:
>> Seems even w/o patch 2/2, previously, open() may return ENOBUFS when dentry
>> cache exists, then after patch 2/2, it becomes more consistent for all error
>> paths now.
> 
> Yes.  -ENOBUFS has been there since 2d332d5bc424 ("ceph: fscrypt_auth
> handling for ceph"), it is not something this series adds.  2/2 only
> lets it reach the first open(), link() and rename() too.
> 
> One small note: the cached open() gives -ENOBUFS for regular files
> only.  ceph_open() calls fscrypt_file_open() only for S_ISREG, so a
> cached open() of a directory with a broken context still succeeds.
> That is the separate ceph issue from the end of my last mail.
> 
>> For the log, we can return -EPERM from ceph_crypt_get_context() to keep caller
>> to print "Inconsistent encryption context" message, or maybe we can print more
>> details in below error path inside ceph_crypt_get_context()? Do you have any
>> suggestion on this? :)
> 
> I would do neither, and leave ceph_crypt_get_context() alone in this
> series.

I see.

> 
> -EPERM from ->get_context() does not look right to me:
> 
> - ->get_context() is not only called for the permitted context check.
>   Every fscrypt_get_encryption_info() caller gets its return value, so
>   open() and truncate (through fscrypt_require_key()), readdir() and
>   so on would fail with -EPERM, with no "Inconsistent encryption
>   context" message there.
> 
> - After 2/2, -EPERM from fscrypt_check_permitted_context() means "the
>   two policies differ".  If a filesystem returns -EPERM for a context
>   it cannot read, the two cases are mixed again, only one level down,
>   and link/rename map it back to -EXDEV.
> 
> The ceph case is the same question as the ext4 one in 2): the inode is
> marked encrypted, but there is no context that can be read.  ext4
> reports it as -ENODATA, ceph as -ENOBUFS.  The MDS stores fscrypt_auth
> as an opaque blob and does not check it, so for ceph this is the
> "somebody else wrote a bad context" case as well.  I think both should
> get the same answer.  If Eric wants them to stay a policy violation,
> the place for that is fscrypt_check_permitted_context(), which can map
> the ->get_context() error for every filesystem, not ceph's
> ->get_context().  If the error is returned as is, as Eric suggested to
> you before, that is fine for ceph too.
> 
> For the log, I don't think ceph needs more. fscrypt_get_encryption_info() already prints
> 
>   fscrypt (ceph, inode ...): Error -105 getting encryption context
> 
> which has the inode and the reason, and it is rate limited.  Losing the
> "Inconsistent encryption context" line for this case is OK, since that
> message is now for a real policy mismatch only.
> 
> -ENOBUFS itself is an odd errno to return to userspace, I agree, but
> that is for ceph to sort out and not for a fix that goes to fs/crypto.
> If we change it, I will send it as a separate ceph patch.

Yes, it makes sense.

> 
> 
>> Either way, I'll update the commit message table to not imply only
>> transient errors will be propagated.
> 
> Thanks.  Maybe name the two cases there, a missing context (-ENODATA,
> seen on ext4) and a context that ceph cannot parse (-ENOBUFS), so the
> errno change is easy to find later.

Sure, I'll explicitly list both cases (-ENODATA for missing context and
-ENOBUFS for unparseable ceph context) in the commit message table and
send v2 soon.

Thanks for the thorough testing and feedback!

Thanks,

> 
> Thanks,
> - Xiubo

