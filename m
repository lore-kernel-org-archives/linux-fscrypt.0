Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707415;
	b=vQx1fPve7Dhet8iFRsF3L7pO1BDs/n/fJ1mH0HKyzi1Dm+gkXwt6wS5AMW7XjQWMI7Gw
	 nhAY3waOMpKVs9gqekgnNEdORKkioL3/7VY9vYHzLHmuOHm2PM6C1HDqRdS6U/bCHBh6U
	 DZmxsYKFdyKVyRooW3dSl0qMY3e2OKOmSw7byh45fOUqx1m1c5t/CpbQjnfiym3xyH+YX
	 /Ay/rtHLXVFW0kjhjMBt1ob4RB1xIehrxYlxHsYLmCi24AzFyDBX2NHDenh0N7Fb4qQC1
	 MefhrSOGyljM74Wr+R8nNBrgoL98m0RjKlTtm1imAJfrrhDo5bPP92Mcb/fWPSNvLRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zTg9Vn7WuOq6mPwI4pFKZxcGC+3MH1qdMEAcspeO604=;
	b=M5A1n6c83uy4JhGdV9fkobPvWlPkfCjLM1sr3FY5HxojmCMsdp8VRW2mufATlOxe4/tl
	 itKvFVqha7kWmAt469a5zVAMLE5GT0kNMky6D9Coq1H9An6XyWS0DBOrPs0SlCCJZ6Yk7
	 XsdGKzH1mUdlKmLkURzRaDkb+pg/4TnX2hY1o5qFl1mufFxtI9jkCUYwbPnGDm19DaFqy
	 xI07Dcwb73UKroMjnNujaGoG0EYE3TBt08SEIV9DpBNx6Y6CyFxF0B1cUZ4HrWbeBiVN2
	 pLQ/J9Uo1JLHsRF0v6N4YqJQE/4E7h/XYo1jDDm7uQrrdDxcXc0sPpdAmhYj50Egrnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGpfoWvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E425606A31D;
	Tue,  8 Dec 2026 05:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGpfoWvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2904C1F00936;
	Tue,  8 Dec 2026 05:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796707415;
	bh=zTg9Vn7WuOq6mPwI4pFKZxcGC+3MH1qdMEAcspeO604=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LGpfoWvDnF4aVJbs0vNvSC0NfgnMOclCqtwxQPK3E8Mo5dLeHJrYYgqSHurt3B+oG
	 isPGEeLdnqbYgADMyiJ5Zq9htOaDH3oeMKvd5obTKfoQ7/SrdgWb8UxzPcaPAiwhjQ
	 jODOsRQCgTbQBRbAxIyXWARnwmmQG4GKXqaXw/Zq6AInGLR9SFI2quDbR/h2C/y7EZ
	 CTy/1FhdN4jbYQB5VGwELJI9DbXP7oMadgT+buhkNSF4onGXV28D327tXAmUIEbtXH
	 2nP0QGx9eHTfqjmkzIKiOIs/l0D7Td46e9Vj+K57v80kfseGgCp9ty7VxR6TDBBTbH
	 J2E86o8iO+vEw==
Date: Mon, 7 Dec 2026 21:23:33 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH] fscrypt: Don't allow test_dummy_encryption to create v1
 casefolded dirs
Message-ID: <20261208052333.GB33613@sol>
References: <20261207014039.68041-1-ebiggers@kernel.org>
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
In-Reply-To: <20261207014039.68041-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 05:40:39PM -0800, Eric Biggers wrote:
> Directories that are encrypted with a v1 encryption policy cannot be
> casefolded.
> 
> Normally, that's already enforced:
> 
> - FS_IOC_SET_ENCRYPTION_POLICY fails if it's used to try to set a v1
>   encryption policy on a casefolded directory.
> 
> - FS_IOC_SETFLAGS fails if it's used to try to enable casefolding on a
>   directory encrypted with a v1 encryption policy.
> 
> However, the "test_dummy_encryption=v1" mount option bypasses the above
> checks.  With test_dummy_encryption, all new files, directories, and
> symlinks on the filesystem get automatically encrypted using the test
> dummy policy.  If a subdirectory is created in a pre-existing
> unencrypted casefolded directory, the resulting subdirectory inherits
> both the casefolded flag and the test dummy v1 policy.
> 
> That makes the 'WARN_ON_ONCE(!ci->ci_dirhash_key_initialized);' in
> fscrypt_fname_siphash() reachable.  (SipHash is also done with an
> all-zeroes key instead of a key derived from the test dummy key.)
> 
> Of course, this only matters if the test_dummy_encryption mount option
> is used.  That option is only for testing and isn't used in production.
> 
> Nevertheless, fix it by rejecting this combination in
> fscrypt_prepare_new_inode().
> 
> Fixes: aa408f835d02 ("fscrypt: derive dirhash key for casefolded directories")
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
>
> ---
>  fs/crypto/keysetup.c | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

Reviews/acks appreciated!

- Eric
