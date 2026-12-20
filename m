Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799358;
	b=FBp3bcQxzrKptFTIGptX4xPbdUJC5t/PWXJgPeZeje5rP4PC8DV9xqHLrY40Ox75OsU8
	 DxBS5A48gabHO5hBR5gQTyzKO4f/hRFRh6SXfOR1BNVXXBUTGYMfSbOO+2lPSaCEcTnIi
	 mvvfZcfNU9l/seN3DjEXgNrOOz4oI64b91eKNmTjZ5TmsWK8ZklyLlS1uMPcVanqXILo/
	 rCMHvF2vF55L0wIhs93U277CocN/EhenhWA0z6m1IWQioudsVU2F1niNdw0YSvIrpeHJt
	 l2ONMoWfJxJyO+1l31dfwIWwvv7dBj/mnLNwoOvnbhZi5/BVmdIx0wORqAa07DP2VfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799358;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=KjuZZ0mqvUD/TzjDa5Z6AyeN+5enIa5Mh4cA+Jaw+Lg=;
	b=10+/O5jML9pJSTp/3yf+T0zCpRf/yrCXXm1aiW7UihRX1iLhTtbGqnytpRzXUxZSh0pC
	 FtI9dNOUGM96fYxYDP3HJLw8aHAxAZKj5l9tXPo8QVzSUSFzob7j0gTGFot0PG5imb5nI
	 8Cf2Ow/8t76OKsUHowmpuyk+524P6Bc6IWfwBnPaZcQnUDhFU4jMSQip9b2O3DDFmo8nb
	 j2TatHRgEAShZ2I1+Jn4v8ch2OprzbRQEazUIrTNiSuiq5mWvb8AFLQR3S4XWwGLUKElH
	 ZV4MG2iqrNcIrotHpbQu/WelZMH0g/MN/gnD06/xP7TpV0kyG3yKQnE8g7InzDhjllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZkkSre3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE4D606A31A;
	Sun, 20 Dec 2026 20:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZkkSre3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9BC31F000D9;
	Sun, 20 Dec 2026 20:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799358;
	bh=KjuZZ0mqvUD/TzjDa5Z6AyeN+5enIa5Mh4cA+Jaw+Lg=;
	h=Date:From:To:Cc:Subject;
	b=dZkkSre3yBJ1Vv9Z/jezhi+hdPqwb57Zr/zWQJI8LyQPWJg2uGU6VC3JHaDx4vN8R
	 V4QOdbHbHl4eq/WH55N5o4C+z4rV0S2CxwyQWF+7x7OmwSh0kkCkVKUJDDmbPY8ri6
	 OEwYzbw970e8y1hrBoOEce0aFnjAy+2zB+DvJoX3rvpXDTztYndEzmku5rAj92ZUsf
	 fRZCh4BT7QWXPo03lOXQ2dH+Za6E2lc+t7l+nEXUPmK4E1MmRzXl5OyaWiPnY3K7NA
	 8SBoDHAaRzrv/q37zoPCCEaREsedx9FLGE1/dZdnm6e0kR4VuPl3vZqe73Uc60GibL
	 9lmNrUj9uzWOg==
Date: Sun, 20 Dec 2026 12:42:32 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fscrypt@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>, David Sterba <dsterba@suse.com>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Tal Zussman <tz2294@columbia.edu>, Thorsten Blum <blum@kernel.org>
Subject: [GIT PULL] fscrypt updates for 7.5
Message-ID: <20261220204232.GD9722@quark>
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

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/fs/fscrypt/linux.git tags/fscrypt-for-linus

for you to fetch changes up to 48dea64bd9503746bf030628c4720b777d9abf14:

  fscrypt: Defensively check oname->len in fscrypt_fname_disk_to_usr() (2026-12-06 19:15:55 -0800)

----------------------------------------------------------------

- Forbid setting an encryption policy on immutable or append-only
  directories

- Fix a bug where the key quota could be temporarily double-charged

- Fix a bug where the "test_dummy_encryption=v1" mount option could
  cause a casefolded directory to inherit a v1 encryption policy

- Many cleanups including adding defensive checks, removing unused
  code, adding a helper macro, and updating outdated comments

----------------------------------------------------------------
Eric Biggers (7):
      fscrypt: Remove extra newlines from log messages
      fscrypt: Clean up outdated and incorrect comments
      fscrypt: Defensively clear dangling crypto_buf pointer
      fscrypt: Defensively check max_len in fscrypt_prepare_symlink()
      fscrypt: Don't allow test_dummy_encryption to create v1 casefolded dirs
      fscrypt: Avoid temporarily double-charging the key quota
      fscrypt: Defensively check oname->len in fscrypt_fname_disk_to_usr()

Suyuan Wang (1):
      fscrypt: Don't set a policy on immutable or append-only directories

Tal Zussman (2):
      fscrypt: remove fscrypt_pagecache_page()
      fscrypt: remove fscrypt_is_bounce_page()

Thorsten Blum (4):
      fscrypt: Add FSTR() helper macro
      btrfs: Use FSTR() for the "default" name
      f2fs: Use FSTR() in f2fs_do_make_empty_dir()
      ubifs: Use FSTR() in ubifs_xattr_{set,get,remove}()

 Documentation/filesystems/fscrypt.rst |  2 +-
 fs/btrfs/inode.c                      |  3 +-
 fs/btrfs/ioctl.c                      |  3 +-
 fs/btrfs/super.c                      |  3 +-
 fs/crypto/block.c                     | 12 +++---
 fs/crypto/crypto.c                    | 34 ++++++----------
 fs/crypto/fname.c                     | 33 +++++++++-------
 fs/crypto/fscrypt_private.h           | 26 ++++++-------
 fs/crypto/hooks.c                     |  4 +-
 fs/crypto/keyring.c                   | 30 ++++++++------
 fs/crypto/keysetup.c                  | 30 ++++++++++----
 fs/crypto/keysetup_v1.c               |  4 +-
 fs/crypto/policy.c                    | 32 +++++++--------
 fs/f2fs/dir.c                         |  7 +---
 fs/ubifs/xattr.c                      |  6 +--
 include/linux/fscrypt.h               | 73 ++++++++++++-----------------------
 16 files changed, 140 insertions(+), 162 deletions(-)
