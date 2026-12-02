Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200250;
	b=TeRKja/TQnwWStheXdQuzuTnHOEMQmDVBOca5ESwpPLHbYB/yor8YkGU7eYAdHZFIPzC
	 AwP4lMlcgINPHidRS/vy5dmtnUXkWFzD6b9VvBkjjQ47hbaj0kRcQFdR3V7StDbPwMaH7
	 f1vUpqAT+5TGHIltjFRVKD5t9u14sjWpAtwnYKcTvJXTvZDWDYQq988DrhMnx2KHraufu
	 coPwcc2DUiwGbcvPwpTrQ3GbLHRf2r9aUGGdLDKQr+C+WYlAwkiIAqUiGkJyUH8eNKjey
	 26cUYVHq6UxoeteK7ZuahD1Tj02QcQFbNRL0UEmER42XdZc1MN+EWLzcJVNCfmo/c9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200250;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=f7oM8ppR7a19BnQF7ecB+QIh78AD+JTEg9GfOb6XMbw=;
	b=zMaMLXV0bb0DHf870FuJbcUChTp3IXpEHaTL+EzILQS53jNm4HLRhCkraOSxaKesMeZb
	 XwT64+1CgyCbs4h7QM0qJ2PiQCGRFdlCRf2UshHZxiLl0mIJtyzCmhG5ZZBbW0JEV7+5f
	 yl6Rfi+k2t8EZPWl2OO2JmwYfCfIHS1nfhRy6YmJ/IdJ8EMGjV+Szyn1zEhFBZb1MGGzy
	 TFMMT0iuXJF3ktpv/6vRuLNBfglQ4coeAIaMVVQGNbfk+2g0h3xrl3AzmMANLJaTiHBl7
	 ymcyuRDYC7ZFYwn0ZeBRt2pTAiKyYOtC3fhwqNWPl8DzkSAM9t1xgqwC7QbJVrN53ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8f37uJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4443606A322;
	Wed,  2 Dec 2026 08:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8f37uJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C2B1F00893;
	Wed,  2 Dec 2026 08:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200250;
	bh=f7oM8ppR7a19BnQF7ecB+QIh78AD+JTEg9GfOb6XMbw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=W8f37uJTyxw5BY2lI8U/SECWMxpRAi6ZuIc3VRfSs+otm50dEt41O7hYlChtj6bUW
	 zozPAKKXht6gJQ7XT9wWprSME08hXNeVDUD963rPS6+0kp0OknhPP3JTh46FH6U1UY
	 UUi9YsJ0B1os0tjycbBivTlRpH9t21yzs9ow9nCsSd/5QAcGW+iSWvF/Wta0RlM8jF
	 EQ6H1bGR5mg0B21uJXJCBPpPsGeYKLe4HR8U+Qv4xPrpoYeYKHNrs1awNdeSbuKc1y
	 tNyR6K2IYxl81YuEeAmNup6AasSMDfeLDrP3yZb4tM9GA7zJ7DerNl9lWO2Fb2erhz
	 nO9/eMVZgQSzA==
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, 
 Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, 
 Mike Marshall <hubcap@omnibond.com>, 
 Martin Brandenburg <martin@omnibond.com>, devel@lists.orangefs.org, 
 Dave Kleikamp <shaggy@kernel.org>, jfs-discussion@lists.sourceforge.net, 
 Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
 linux-afs@lists.infradead.org, Miklos Szeredi <miklos@szeredi.hu>, 
 fuse-devel@lists.linux.dev, linux-block@vger.kernel.org, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>, 
 Jaegeuk Kim <jaegeuk@kernel.org>, linux-fscrypt@vger.kernel.org
In-Reply-To: <20261123085601.21199-1-jack@suse.cz>
References: <20261123085601.21199-1-jack@suse.cz>
Subject: Re: [PATCH v3 0/13] fs: Various I_DIRTY_* state handling fixes
Message-Id: <20261202-korallen-unabsehbar-helft-97c2e9bd4c9c@brauner>
Date: Wed, 02 Dec 2026 09:30:42 +0100
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696

On Mon, 23 Nov 2026 10:00:35 +0100, Jan Kara wrote:
> this series is a result of my audit of I_DIRTY_* state handling fixes. Over the
> years some pointless code or code with smaller or larger bugs has accumulated
> in filesystems around handling of inode dirty state. In particular testing
> for I_DIRTY_PAGES is very subtle (and racy without holding i_lock), some places
> forget that I_DIRTY_TIME also means inode has dirty metadata etc. So this
> patch set removes direct checks of dirtiness state from filesystems and either
> change them to directly testing PAGECACHE_TAG_DIRTY or to a helper function
> which performs appropriate dirtiness check reliably. I think this has gathered
> enough feedback to enter VFS tree now.
> 
> [...]

Applied to the vfs-7.5.writeback branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.writeback branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.writeback

[01/13] bdev: Drop pointless loop from blkdev_flush_mapping()
        https://git.kernel.org/vfs/vfs/c/ad65f26a4d9d
[02/13] xfs: Drop pointless I_DIRTY_PAGES check in xfs_can_free_cowblocks()
        https://git.kernel.org/vfs/vfs/c/7fd3a7d32e05
[03/13] orangefs: Check PAGECACHE_TAG_DIRTY instead of I_DIRTY_PAGES inode state
        https://git.kernel.org/vfs/vfs/c/966cc230ee14
[04/13] fs: Provide inode_is_dirty() helper
        https://git.kernel.org/vfs/vfs/c/f0a63a136559
[05/13] jfs: Use inode_is_dirty() in jfs_fsync()
        https://git.kernel.org/vfs/vfs/c/8a9e30dfe67f
[06/13] gfs2: Avoid racy dirtiness check in gfs2_fsync()
        https://git.kernel.org/vfs/vfs/c/f39090624122
[07/13] fuse: Use inode_is_dirty() check in fuse_evict_inode()
        https://git.kernel.org/vfs/vfs/c/a28313a320a9
[08/13] fs: Provide inode_or_folios_dirty() helper
        https://git.kernel.org/vfs/vfs/c/a97fc22490cb
[09/13] gfs2: Fix dirtiness checks in gfs2_write_inode() and evict_linked_inode()
        https://git.kernel.org/vfs/vfs/c/bf75fbb61590
[10/13] afs: Use inode_or_folios_dirty() in afs_evict_inode()
        https://git.kernel.org/vfs/vfs/c/d7119953e3ad
[11/13] nfsd: Use inode_or_folios_dirty() for dirtiness check in wait_for_concurrent_writes()
        https://git.kernel.org/vfs/vfs/c/2033323e6063
[12/13] fscrypt: Use inode_or_folios_dirty() instead of explicit state check
        https://git.kernel.org/vfs/vfs/c/42d96db8d6da
[13/13] fs: Use inode_or_folios_dirty() in __inode_lru_list_add()
        https://git.kernel.org/vfs/vfs/c/ed23fd396ee9

