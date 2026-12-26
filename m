Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798254969;
	b=iDIQecBKIP1hJW4wp7AzQ66BOC2RH5ZRiZPus0cN29l4rFWWU9wUUqG10liexkUM8K7s
	 2cv6Y3PfMgvaoEIMErZVM6uCWQsYaH0EBZ6AfHYhwCtkdk+mfQpMWkGhVbI4hgDVaAdnW
	 vUENBMIa1i5HGSTPOvnW6AaeiRjpEhkMFJRmh7se7ZPApTRovsp7CT1dREtn6vFvuLLo3
	 SusRg/NASsQA/norFX0PwFHZaXDISGuEJ/YCB+IUedlnbQgk7oBV+Ay8WQKKFPW+Lm2w+
	 gseEvvlenBvrnti/rAhpfXw+uK1ApOe6Wj2YUMUtDNFhgGXKB2PHNMKzLZ08ISiVqzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254969;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=;
	b=OEpMa516n+pBvyRjpW7M28VSco+OlmCJqJRaN42vGzdGywKaGF53owi0BXUuN23UO5vp
	 yQzGxK/x/IPOzEFYOhOZxG/Jf+yTwaYwfHInLUpIrMo3iuOKvroekuS+T3zka11bbFy/c
	 TrZIAYR9HOViz3CFfENACDdgEb+I1hoa0T7Qzqbt+N6VjCUC0jaulxFscai/uCqwhKT8i
	 aA+GEf/u3Ic/9CloXk6IhGo2cG48E474Ys5sSyJqI2Jhpm0jBmqewil2+kGG7hZ846S/M
	 5Xkpt332qtfb3C0d7T0nKEx6tCLcjcWetdemQBlRMRNtbhh3TkKLpjWw7l2Gx8GvUpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=i9oqtLyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B951606A31F;
	Sat, 26 Dec 2026 03:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B951606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=i9oqtLyr
ARC-Seal: i=1; a=rsa-sha256; t=1798254944; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UsdxY0ZquPm1ZccPem1LbzjzYkCvwN9wmOMqUx8U4aJ0S5+cGaekbjELkOwzRjat03+bWwBhqSN9jqSgC8DPJpRjKhYTjSfZ+hKo8RBbUFmj38stFE8+gRB2GR3C8lqKqEAeZZOqdGZxJ9H59951urnyvJ+rfDNL9MeUSqW1WKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798254944; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=; 
	b=A382H6baN3Nz2m8K+C65ZMoz5Nzqx52KzINpClF7fdX/B+NYxaEpKWd7qnCo65a5fRy2e+Ug9iC2fGFoHHtfx7WbhEriGq76m9bCioSKgWX+D1JuPnedgij5Ce7A2MHsTD9QiB1tAlOYPQe5kYf5yxx9jhl01IDIWgpBjlHTn4w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=i9oqtLyrQjUBaMTvzZraB8Tpd6X3TcY2kexBMKsSBIO9h7VAHZX1xSCfWOvhVwSmz7F9AMYCQQRHlzbXIRdpUtMz+GuSjWTnALUvzPDEDz1cPNS6LXYUx6emobdE83MyKDxcEQmtsnXMG7nZiOqAr7UfjksVw+LxLm7417jEknE=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798254941530248.31070176514322;
	Fri, 25 Dec 2026 19:15:41 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	linux-fscrypt@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH 1/5] blk-crypto: Use RCU and hlist_nulls for keyslot lookups
Date: Fri, 25 Dec 2026 19:15:32 -0800
Message-ID: <20261226031532.71214-2-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214022608.72385-2-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org> <20261214022608.72385-2-ebiggers@kernel.org>
X-Mailing-List: linux-fscrypt@vger.kernel.org
List-Id: <linux-fscrypt.vger.kernel.org>
List-Post: <mailto:linux-fscrypt@vger.kernel.org>
List-Help: <mailto:linux-fscrypt+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fscrypt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fscrypt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fscrypt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On Sun, Dec 13, 2026 at 06:26:04PM -0800, Eric Biggers wrote:
> If keyslot_program() fails, the slot is
> returned to the front of idle_slots with no key mapped rather than
> keeping the previous mapping as the code did before.  This is harmless
> (and arguably safer, since the slot's hardware state after a failed
> programming attempt is indeterminate anyway), as the old key will simply
> be reprogrammed if needed again.

This also fixes a crash. I ran these steps on arm64 with dm-inlinecrypt
and blk_crypto_fallback.num_keyslots=1:

  1. Write with a normal key.
  2. Write to a second device whose key has identical XTS halves. It
     fails as expected.
  3. Write with the normal key again, on the first device.

On mainline 86d355d34e65, step 3 crashes with a NULL pointer dereference
in crypto_skcipher_encrypt(). With only this patch applied on top, it
works.

IMO this merits a call out in the commit message.

Thanks
Laveesh
