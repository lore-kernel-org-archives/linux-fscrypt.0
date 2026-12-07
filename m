Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608135;
	b=ny9L/aP1ypNjNboCpHYwLTU78UDv7/LBkTuL8hFyrj4PZkTTNlrSvr/njALAw8HYsZRG
	 x7ER81Kbgx4Z6yOvWa0O3IJtW8o8Z/sCflj6XU+DFu8COb8oOoR9g0znG9JTO6IepR2N1
	 An9BA+YMe6DVTS2jZDMd8nqO1nH1+/Hz8TGdKxqvo7tDkuICyTDGb/zCLu0b4oElB4/Kv
	 wtE0849Shcco0IPKPz5wAbQiRiBiA2od73mC6InAxA9+HNLC2nk2LXb3WXjRkz7bnuBr4
	 4rF2kXB0DEkxaZek5/D5qE16LhcZJA8sLSWJ52C1YOacFSVSM3pEw9e6sRu/1s5KJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=75pOhyfq9vZpx9ykCdYBI5yIzNVebv4KGGXREltjmVA=;
	b=nSBm7+Cmxg/RVahJqbKISM1ApLiXd4nFQMuhPZvfQWSwrmxL5RhJZjQSO87flpFqZAeB
	 E941CSlMVNLCD9Xg2t9U4cIx4y2bBH0xgWTbOt8GorCZ6sdr/HLnFrHvc6hhYIDTI4Ar5
	 MlKB/dlDPAqvDGZ70fI4Qkg8HpOlOBMsAThb9Q/PeYbQO8wf51elpLuYVy6yr5Gb/xP4t
	 1MIEpejJ3ZDL7PdgKpU/e5XkyqZjvrmQLYMEfdoFtKCNHAp9utildbds8QDKm+DC6erBv
	 0gHlVjQ6ZQgGJLGN72C/AlKN3CSM/S6lJ1ePLiEIwqJrEW0DoZ4hh5El1xyMjHZvyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoiWc5Rv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F39B606A68C;
	Mon,  7 Dec 2026 01:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoiWc5Rv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0CE61F00A14;
	Mon,  7 Dec 2026 01:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608134;
	bh=75pOhyfq9vZpx9ykCdYBI5yIzNVebv4KGGXREltjmVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QoiWc5RvxYy2/XNYtKfssHvFo8/m5Np9gUNcSyYKVGFtnZPlpEHyYObk+Cs/l89MF
	 AHL124Dnb53JK2Ph0wVH1m8twoUXBAHXmDqUTocsn+1wpuBgKSL22MptfAgP7PbmMU
	 4xWQObftjcr+qGEyFt72fTKIXsEsKVaIGhTeLDPMOzVCRm6ncP1qxMda3uKX2BwV5C
	 GaVr+M84Sdc1GPw0KJMwpAkboF2v7R0TpO8WcVQCvZkh+Rg8BLSTH+6kiqIeGfgoap
	 QZfIYtgOi6RmtEqBkKfJ09Q6M4HXNlpWetsVP7z4prsDxdY5xrlJ817CnqcJNiKZZP
	 BPTG6pub9Gknw==
Message-ID: <sashiko-outbox-253099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fscrypt: Don't allow test_dummy_encryption to create v1
 casefolded dirs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207014039.68041-1-ebiggers@kernel.org>
References: <20261207014039.68041-1-ebiggers@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:48:54 +0000
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fscrypt: inaccurate Fixes trailer cites aa408f835d02 instead of
  ac4acb1f4b2b
--

commit 1a2c6947a0303b670f726968db11bab36722a944
Author: Eric Biggers <ebiggers@kernel.org>

> fscrypt: Don't allow test_dummy_encryption to create v1 casefolded dirs
>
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
> However, the "test_dummy_encryption=3Dv1" mount option bypasses the above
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
> Fixes: aa408f835d02 ("fscrypt: derive dirhash key for casefolded director=
ies")
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

[Severity: Low]
Should the Fixes tag cite ac4acb1f4b2b ("fscrypt: handle
test_dummy_encryption in more logical way") instead of aa408f835d02
("fscrypt: derive dirhash key for casefolded directories")?

Before ac4acb1f4b2b ("fscrypt: handle test_dummy_encryption in more logical
way"), creating a subdirectory in an unencrypted casefolded directory under
test_dummy_encryption=3Dv1 called fscrypt_get_encryption_info() on the pare=
nt
directory, which ran fscrypt_supported_policy() and returned -EINVAL.

That commit switched fscrypt_prepare_new_inode() to
fscrypt_policy_to_inherit(), returning the dummy policy directly without
that validation.  Updating the Fixes tag avoids misguiding stable backports
toward older kernels that do not have this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207014039.6804=
1-1-ebiggers@kernel.org?part=3D1
