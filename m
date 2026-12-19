Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662357;
	b=jXJSuaGaSFxukEQiznADMt7Crw/MN2Rs8V7Ecwe/EbI+H/mAe02wyZzrgIS29rc8ujbY
	 TxKrBdvItqVrq8vZG44OvcKuTILTGRO7KJJ96RZJn0k3KgSJtqqXAGi7v8aYJ780YQx5E
	 Ab7i7TInTjYECUQh7aB8z+MMCQMb/kzh4QLEy1vx48vMkPOjNX/z/93mXugjBCa9s6Gl0
	 T5b9u7woXGw6OC5eacZAWIkcpgrgsXrI07loOR3VswkNjs32wlfQ7z3ZOC96R75ctV4OK
	 hpSywtl+CEzmiAgNeZ77gDDm6Xjk1ABn++eRPIJUbnBpimhQ2e/UOdLz4KCyxvrIArg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
	b=HOeQ0R21sDeFpJcCqK4Ex0jGSfZ09xO6xUVlLW/IoWEGN1ssWcGifvkhPoBHU3oq3rS1
	 RNbQpDxOK/t87EJXCNCDkd+iaFHQCcjTodruGQY3IVxaRkA3pl/BYvb7qbG69PC+xsbid
	 3Lk9LkdqgV+pnA756fn4hzvHZvlVW9iQNb3Gd91+yUsocoCys/RCTDQPA4X76QXrwdwqc
	 PBvXRAOsvp7dqKQLr8Kw0YgDNGECsg6tqhUrubRUEtnVFZCGnWYJq5puxBjucsCixF0Mn
	 UC17HkvHLe4+Kr/uXdzp8t3XvEQd1/yqc6LUSHi/LtExjn8vbSxlB2a5z3V+Z1uy28Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="m3IiV/Fh";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF32606A331
	for <linux-fscrypt@vger.kernel.org>; Sat, 19 Dec 2026 06:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF32606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m3IiV/Fh
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so20461725e9.0
        for <linux-fscrypt@vger.kernel.org>; Fri, 18 Dec 2026 22:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662355; x=1798267155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=m3IiV/Fh8CCb1B45yw6P7m/B7Osn3GKB3ESf2oNBsUNrJydzu9bYmnHchMrokz1EBv
         PMsupI43LFML9uhtDnspUz3RJS2AMZRAcC1r8Ynr9nINeyO0SXqfReEJSe4c2oxaTG7q
         VhhKBRKc7R23FG/CQF++OrG2SjvSnv58PJ9TjfrzKhiDb6HxpOX3NWPygjq9jOdfm7zO
         9HP9btTD/Ndxje85wwvYjRFFP46t9gV2y7UGfU7cu82/15kYuoLwReCVAYiJRgusLP9x
         q7g3OuOlE9JFFgZPXlYtqHkFcmevNF128oCAl2Bn1c6DEesS9axmmkUNsL8gP7IVFGh1
         QDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662355; x=1798267155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=1xvfvFlXg4PLdzisin6dGx7B37T/NHFnLnJkf5g6u/vyd4cWGYqhDn3JckHLscW7Xd
         c0MTxh/upM4V6vjwCPbFgJk+E8idETc4PpPwGShrW1kn9mPu2nSU9k5bSxhMpNa8xDTL
         ZeoKoLFjCEhio38DwyCZ3N9E0rZ7ImiEia3KizJrHPdcbUirDuKLj7tjjW5Gbu6mFtwm
         jfhkUFJI8Ekrlz145J1pXRXHxkVMp239peuXX8F+RCJfX48SIT0RhEidgescULkc5szp
         O6wUqhxeM7D+5n4042IRsfN8njTAPefcpAiNjUIBy5q7r4Xo9EN+SRC5lWqLFMxpRcVP
         DT5g==
X-Forwarded-Encrypted: i=1; AL+hErEQO6KGUsntggx3adNS3o4XEe1JPq4eEo6IzwFJ9Xadyw2MirgxT5b2jUnvbty2NRU3BeasGWlkG1D+eUQS@vger.kernel.org
X-Gm-Message-State: AB4q+uG+fOACB6Z3W0hWn6WfC1XL018TKnqBECQLI93oubK4jngkBZST
	d/4MoGPZn0r9N9e/4dU00KGGZNqUgexjCNWGrwnQA2qsol6Y2ms/78Bg7Z/b0TZUvTQ=
X-Gm-Gg: AZFdTZdUHxhxM5dIPPawuGR1JWKjsBZBdZWw0LTBPUJTBul26bQiHRMK6+kX2WrPWKf
	ssSg/x3rGJ2cnqoAUBIKRypBTS1GrDD3M//pQBt2fIVLD1jg2v/4FengJ35Co22n0TBppNPVTAU
	1hXcpOc4VEtm4g6VgevcT8Fl7ro1JIJHS110kN3nR0ePTH9qcIMSGyO6zhnslBkSUtPuEqbVssT
	4pK2JwN+gN8erwNLLMLlz0vXLcSjaHUea3/jL4+Z0eLuxxP7WEYZGAhA4/olz12zwntMJIpjGuJ
	mxZQSyTTs7vqTUbfoL01X2p/akVpYcZUgOWNKaEhy5WIDapuxdhXFY/3q7DGHFW+efWvohrNdF1
	KA/DjboMxrycslBEf47ta+++X+yZjpC198Jl68K5oFonMWnHo8eDP8PZ3mBam2hF4y7YGf5KO16
	PNtVrlYbOuM1WWFT7r+eT2Rt6OFwTPQFP8plFUhVQKguFzmhEkgCCV5UjKVbeW/ZILJKp63UIPg
	5/DmNk6tH8OxsPa2Q7joRqeHcbkQQYpwAiko2JqSrgok38rWPE5z7AohSdO4Yph2osN2q9BZqkp
	I676hdNyALQSKZMcxvzI5anaGg2Xp+MUcBm7twkkk/MG34dCSIKIwOAMz4U9tnkXOHCYe8yD3GF
	XFzi5ctXj6nxWlOUR5PyTYvp2DfuA0dvMARmWGGWeyAJYuXKwx6+B/eSXX8msT0ncXPQ6Cq6ylr
	fOnHkATVP8qVnpAdow9YhMrcPxGisSeQ==
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023;
        Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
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
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Chao

On Fri, Dec 18, 2026 at 12:05:34PM +0000, Chao Yu wrote:

 > In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
 > still 0, so jumping to out_req returns 0 without calling finish_open() or
 > finish_no_open().  This triggers the VFS warning
 > "->atomic_open() left file->f_path.dentry unset!" and returns -EIO 
instead
 > of -EPERM.

Reproduced on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN) with
a vstart cluster.  The child of an encrypted directory got a different
ceph.fscrypt.auth through libcephfs (another master key identifier, an
empty one, a 1-byte one, or an unknown cfa_version), then an uncached
open() from the kernel client.  The same happens with -ENOMEM injected
(failslab) into fscrypt_get_encryption_info() of the child.

Without the patch, every one of these gives:

   ceph: [...]: Inconsistent encryption context (parent ... child ...)
   ceph: ->atomic_open() left file->f_path.dentry unset!
   WARNING: fs/namei.c:4399 at atomic_open+0x32c/0x510

and open() fails with EIO.  The fscrypt.auth cases fail like this for
both a regular file and a directory.

With the patch, open() fails with EPERM and there is no WARNING. There
was no KASAN report in any run.
.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

