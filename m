Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134911;
	b=vnF6pOGozVQ61l2sttDt/p6FMi0qWAjFrQwXpRLraXzgaJiMT4ykZrgnyYnVibRzeFj2
	 1LuI7C0wwF+ff/qX+rFiLDHp4j8UtJzQ1PNwFLfUR4uqsD1nFDprJXKbILmbLf3i0HOzJ
	 xAwWl9+jgDPFAESmhzqgI6bNMHmf8/YL+jjaJ/IrosRplFc7cdrGobRqqQ08X6ayRoF21
	 yojZVPmHJ50QEiZE77qCaIKV7ip5xQPAFsqDCaBzPDdiEbXFOwovLTdP28I7dwReRpndt
	 UPHRHwxyaLp0Jh9alUki45q+ccewkelxEaQcFJ5RCXGHytq5wjas8ahUWeg8WubPDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134911;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=BKUcJS4A0xtghTRD9ykNqZSov/JmywiZBKImLMyGR20=;
	b=GCc5FXfhdLXwLrcdbRszmILm8px8fnSeCdmfPUebZze1THbSFe5Szy7Puc4PWr9I9+wn
	 lAgQ3YW8FtMWo4Kb5Xmgto0ZxUnMz+gO3mCi44RSw8wKUz5t3iRrgGzZ/ImQcSDLdVK1R
	 M+Qbyd3rbsyEEyC6YZMzJ86dTfXxv+kOrYpWAPhLq1aG/hHW5MgqOgWV8556TuRqMLcpd
	 5MqHf2Ute/0Ony9VzNR2TQE0/sI2xMvbQ3BP173Faj2v8OmsLcWGwxE4Jkzlw1AOdu/VQ
	 s0IL9dMiwPwn5rqo3AsvYRfvUK3m8ZpqujllOC67JLdrrOtyYIB1ctlOfWnSRSzwByw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cZeKa597;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=La5OGaJm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cZeKa597;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=La5OGaJm;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F48606A320;
	Tue,  1 Dec 2026 14:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cZeKa597;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=La5OGaJm;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cZeKa597;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=La5OGaJm
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 854042228D;
	Tue,  1 Dec 2026 14:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796134909; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BKUcJS4A0xtghTRD9ykNqZSov/JmywiZBKImLMyGR20=;
	b=cZeKa597oJT8SBK4Q9FVzOiksVul23pYkOP/2zH2H7Jd2TrXMF5gxYRGr0uOxZLDyLsJVY
	O/hK3wVwKgQFdGNp875EDyZa74hxQd4oHMDYTbOly/FVdcZDEdi7girVYGcQK4SX+741gn
	VfbjEy1TwCyMcn6n2IvitxFklS+pdjc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796134909;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BKUcJS4A0xtghTRD9ykNqZSov/JmywiZBKImLMyGR20=;
	b=La5OGaJm32vN60GrtwgIHPXHbB8g5DOxvHXx83rtmi5+yz9rKK5OQvTHzVkLASJQdvm7aY
	TejYR1tCRuymKsCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796134909; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BKUcJS4A0xtghTRD9ykNqZSov/JmywiZBKImLMyGR20=;
	b=cZeKa597oJT8SBK4Q9FVzOiksVul23pYkOP/2zH2H7Jd2TrXMF5gxYRGr0uOxZLDyLsJVY
	O/hK3wVwKgQFdGNp875EDyZa74hxQd4oHMDYTbOly/FVdcZDEdi7girVYGcQK4SX+741gn
	VfbjEy1TwCyMcn6n2IvitxFklS+pdjc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796134909;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BKUcJS4A0xtghTRD9ykNqZSov/JmywiZBKImLMyGR20=;
	b=La5OGaJm32vN60GrtwgIHPXHbB8g5DOxvHXx83rtmi5+yz9rKK5OQvTHzVkLASJQdvm7aY
	TejYR1tCRuymKsCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5A516134E9;
	Tue,  1 Dec 2026 14:21:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yB/iDf3XDmtRRwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:21:49 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id D212351533; Tue, 01 Dec 2026 15:21:44 +0100 (CET)
Date: Tue, 1 Dec 2026 15:21:44 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, 
	Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, Mike Marshall <hubcap@omnibond.com>, 
	Martin Brandenburg <martin@omnibond.com>, devel@lists.orangefs.org, Dave Kleikamp <shaggy@kernel.org>, 
	jfs-discussion@lists.sourceforge.net, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
	linux-afs@lists.infradead.org, Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev, 
	linux-block@vger.kernel.org, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, linux-fscrypt@vger.kernel.org, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH v3 0/13] fs: Various I_DIRTY_* state handling fixes
Message-ID: <dm257r2kyljya5gvan334iievzvfdh5pk7zjjr7r6lv5yqh7ip@tt6ti5afh7tp>
References: <20261123085601.21199-1-jack@suse.cz>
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
In-Reply-To: <20261123085601.21199-1-jack@suse.cz>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[24];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80

Hi Christian!

Can you please pick up this series? Only drop patch 13/13 because that does
more harm than good but otherwise this looks ready to go... Thanks!

								Honza

On Mon 23-11-26 10:00:35, Jan Kara wrote:
> Hello,
> 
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
> Changes since v2:
> * Added Reviewed-by tags
> * Improved commit messages
> 
> Changes since v1:
> * Fixed orangefs checking of inode dirtiness
> * Added Reviewed-by & Acked-by tags
> * Added Fixes tags
> * Made gfs2_fsync() conversion more bug-to-bug compatible
> 
> 
> 								Honza
> Previous versions:
> Link: http://lore.kernel.org/r/20261113083336.15152-1-jack@suse.cz # v1
> Link: http://lore.kernel.org/r/20261116171044.6938-1-jack@suse.cz # v2
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
