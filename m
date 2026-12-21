Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855312;
	b=GSmxLgtMeiyR+aMgLnrTM0O08osZt+obdG9mGutlcLimWmM5Ia7DEvvRcQh/u7k3vVta
	 +Ai8ipSlr5glBAJx4sOoAF7VqJiIoAz6Xeie0YFDaQPg7OqY8GpBNf93yEV7bFeLEr+/G
	 R7cNJ51UYq6J10+xr5bSNLGUeRGfpCkjMAQN7TzNczNU9vvOjvXULw284ubTGUu4RLoaK
	 hh/Q909mhxHgyC4wJABqApbIfCdglYgu2chpQU1jkfCh39xX5g6tXSKQG+tvgcIe68XiD
	 a974Fn7ubYaZn0s1oSnns2kEcI6tIl8/8FeTq86q/WujiqHI4Rtag7kSzNlZRKkc7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855312;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0NX4w+P5ti196O9AqHruYkRA3EFZcNiTaQCAQ3xDmqQ=;
	b=ZdtMUBe65FObTv+fCL8LdJyABGm295tu8jtn7UqrZfVQ6xDqUw6aMsDe3uEDWCHK8oMR
	 hXKgNIlqaTLmjmwtExkQqqUbduFEowsApMZ4ApSw9UIw19tXsuamBadNGSwo5N8tKIwvR
	 YdlqY7qhj1fR2kqbSYRr3cB2U73sajRwWt1Uh+l4xaUW+sxw3OM/N+jv+/NIca3K+nyVp
	 2hp7WLeBbQw/oS8NnDXhQ60kIrbb77GfB6VGYyE2T34TIJH6KEfOOtEEdmSV3kvpOfI76
	 Z+TcDNzJvFXt3cuheQH8jyWvjVQISMo03JFjMgte3cs0Y1509cXmDXqxJc0TdQ9nOcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWDzBlwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A5A606A332;
	Mon, 21 Dec 2026 12:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWDzBlwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEE5A1F000D9;
	Mon, 21 Dec 2026 12:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855312;
	bh=0NX4w+P5ti196O9AqHruYkRA3EFZcNiTaQCAQ3xDmqQ=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=OWDzBlwyZPtg3P3yfd3+kVs4fF5R7KY1qbXJBERVmyrUP7BhiK1I1paVK1HAOIu0h
	 kQ0TjgX7ZtetoWr9uO0v4TnzUORh79+/a4r93ioKEm5TJQ3K25g+mH+le+MjvXFzw8
	 Rq3+EwTOjaW91D4FzUitS7bAQzn7KrDMZCWusL7EciVmvpYSwAowe+rDp8VQHtjpjI
	 JZKFvr0j6l+a6ksG46oDBAoyjYlH3ZVlVPLVOUr9SejHxvccImvfuJcucHRxbzsV0T
	 xCEkiTod6p+MAwagXrtN2MQ721vgf6VpPbe5LfP1GgQcAw2ufHgz7UVlMKkrfqSS/o
	 eQm6iZozqaxRQ==
Message-ID: <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Date: Mon, 21 Dec 2026 20:15:07 +0800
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
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xiubo,

Thanks for the review.

On 12/19/26 14:41, Xiubo Li wrote:
> On Fri, Dec 18, 2026 at 12:05:35PM +0000, Chao Yu wrote:
>> Let's introduce fscrypt_check_permitted_context() which returns 0 if
>> permitted, -EPERM if forbidden, or another -errno code on error, and
>> convert all callers to it, so that they only warn on and report a real
>> policy violation, and propagate the real error otherwise.
> 
> I tested this on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN),
> with a full kernel built with and without the series.  The test
> injected -ENOMEM with failslab, limited to stacks through
> fscrypt_get_encryption_info():
> 
>   ceph open, uncached child:  before 1/2: EIO + WARNING
>                               1/2 only:   EPERM
>                               1/2 + 2/2:  ENOMEM
>   ceph rename into subdir:    EXDEV -> ENOMEM
>   ext4/f2fs lookup of subdir: EPERM + "Inconsistent encryption
>                               contexts" -> ENOMEM, no warning
>   ext4/f2fs rename and link:  EXDEV -> ENOMEM
> 
> A real policy mismatch (another key, or an unencrypted child) still
> gives EPERM on open and EXDEV on link/rename, on ceph.  There was no
> KASAN report in any run.  fs/{crypto,ceph,ext4,f2fs,ubifs} also build
> with W=1 and no new warnings, with UBIFS enabled and with
> CONFIG_FS_ENCRYPTION=n.
> 
> Two other changes are not in the table in the commit message:
> 
> 1) ceph: if the MDS sends an fscrypt_auth that ceph_crypt_get_context()
>    cannot parse, it returns -ENOBUFS.  I set such a value from libcephfs:
>    1 byte long in one test, an unknown cfa_version in the other.  On the
>    first open(), link() and rename(), the error changes:
> 
>      open:         EPERM -> ENOBUFS
>      link/rename:  EXDEV -> ENOBUFS
> 
>    The "Inconsistent encryption context" message is gone; only
>    "fscrypt (ceph, inode ...): Error -105 getting encryption context"
>    is left.  To be fair, a second open() of the same file already
>    failed with ENOBUFS before this patch, through
>    fscrypt_file_open() -> fscrypt_require_key().  Is ENOBUFS what we
>    want to return to userspace for a broken context?

Seems even w/o patch 2/2, previously, open() may return ENOBUFS when dentry
cache exists, then after patch 2/2, it becomes more consistent for all error
paths now.

openat()
  -> path_openat()
    -> vfs_open()
      -> ceph_open()                              [fs/ceph/file.c:386]
        -> fscrypt_file_open()                    [fs/crypto/hooks.c:47]
          -> fscrypt_require_key()                [fs/crypto/keysetup.c]
            -> fscrypt_get_encryption_info(inode, false)
              -> ceph_crypt_get_context()         [fs/ceph/crypto.c] => -ENOBUFS

And ENOBUFS comes directly from ceph_crypt_get_context(), fscrypt_require_key()
and fscrypt_get_encryption_info() just propagate it to caller, I guess if it's
not appropriate to indicate the error ceph suffers in ceph_crypt_get_context(),
yeah, we can change it.

For the log, we can return -EPERM from ceph_crypt_get_context() to keep caller
to print "Inconsistent encryption context" message, or maybe we can print more
details in below error path inside ceph_crypt_get_context()? Do you have any
suggestion on this? :)

static int ceph_crypt_get_context(struct inode *inode, void *ctx, size_t len)
{
	struct ceph_inode_info *ci = ceph_inode(inode);
	struct ceph_fscrypt_auth *cfa = (struct ceph_fscrypt_auth *)ci->fscrypt_auth;
	u32 ctxlen;

	/* Non existent or too short? */
	if (!cfa || (ci->fscrypt_auth_len < (offsetof(struct ceph_fscrypt_auth, cfa_blob) + 1)))
		return -ENOBUFS;

	/* Some format we don't recognize? */
	if (le32_to_cpu(cfa->cfa_version) != CEPH_FSCRYPT_AUTH_VERSION)
		return -ENOBUFS;

	ctxlen = le32_to_cpu(cfa->cfa_blob_len);
	if (ctxlen > ci->fscrypt_auth_len -
		     offsetof(struct ceph_fscrypt_auth, cfa_blob))
		return -ENOBUFS;

> 
> 2) ext4: I removed the encryption xattr of a subdirectory offline with
>    "debugfs -w -R 'ea_rm <ino> c'" and kept the encrypt flag. Lookup
>    now fails with ENODATA instead of EPERM, and the "Inconsistent
>    encryption contexts" warning is gone; only "Error -61 getting
>    encryption context" is left.  The kernel-doc says the lookup/open
>    check is there for "malicious offline violations".  Eric, should a
>    missing context on an inode that has the encrypt flag still be
>    treated as a violation?  Either way, the row "error getting
>    context/policy, e.g. -ENOMEM" reads as if only transient errors
>    change.

In an earlier version I mapped -ENODATA to -EPERM, and Eric suggested
returning err directly since IS_ENCRYPTED() is already true for both
inodes, making -ENODATA an unexpected error, let's see what Eric thinks.

Either way, I'll update the commit message table to not imply only
transient errors will be propagated.

> 
>> -EXPORT_SYMBOL(fscrypt_has_permitted_context);
>> +EXPORT_SYMBOL_GPL(fscrypt_check_permitted_context);
> 
> The export change is not mentioned in the commit message.
> 
>> Cc: stable@vger.kernel.org
> 
> This does not apply to v6.12 or v6.18: fs/crypto/hooks.c and
> fs/ext4/namei.c conflict there, even with 1/2 applied.  Together with
> the errno changes above, maybe it is better without Cc: stable.  1/2
> alone already fixes the ceph WARNING/EIO, and it applies to v6.12 and
> v6.18 as is.
> 
> Nit: checkpatch --strict reports 6 "Alignment should match open
> parenthesis" checks: fs/ceph/file.c:994,998, fs/crypto/hooks.c:118,125,
> fs/ext4/namei.c:1801 and fs/f2fs/namei.c:546.
> 
> Not caused by this series, but I noticed it while testing:
> ceph_atomic_open() is the only place where ceph does this check.
> ceph_lookup() does not do it (ext4, f2fs and ubifs do it in lookup).
> So for a directory with a mismatched or missing context, only the
> first uncached open() fails.  The second open() of the same directory
> succeeds, and so does stat() followed by open().  This happens without
> the series, with 1/2 alone, and with both.  Regular files are still
> refused by fscrypt_file_open().  That is a separate ceph issue.

Thanks for catching that, I will update them in v2.

Thanks,

> 
> Thanks,
> - Xiubo
> 

