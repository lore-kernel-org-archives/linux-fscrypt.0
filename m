Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305681;
	b=w7CyaD/Hp8bcdT/S9s3yPM/OADFnjbgeGc8QitYiTEHOsKgqHBlU+/eFPYIx7Inva6dR
	 VyhHzljUygvrT4TLTAGRspt7/RgblnopIOmwfCz9lOVAT1AunZIVf6rrEf1ncBk8FvVyP
	 qRdeb+uku/au/SaiJr4ZbdLqrCQ7yCcdEIsiZ7lM/3aNKWvS1q23jfvVOWyj3/5HWde5f
	 R1hoq2NxfXzuQqov/2xzmUo0ERp6+yKp5Fvaa3xuWKV8RwFVz1lDnzR0ajimeKmt9w+Iy
	 bddx1pp55Gqv2w5+ms7KFFsOkHXOkxlVTJdyOWNWWHNoOpIzqJqMV+s3pCSMGqaM6Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5BdsbdT1mKvdBwfTUM2Gq5WJStjN0ORHXPM5lXyWwKc=;
	b=eqCk9s07u461770Cu+CmE73UAquHvONgHJvB2r08lFAqKk4Ohmh91q5vMQVyBz0He6qg
	 nrb4Ml9wYmxK+jJ6Nb9V1A+lNcv+Vjwy0VhRuDPepH0m3CGETIMMBcjVnLcUBDYL1BqYF
	 krn3wzLH3E+Gf2sXZT/iQtOXoz3Fm7x8ANRd1taryjWX1tjeVbzdHfDRuBUdINC70+LWu
	 IeKdCeWAktKLQbCwhSm6i6rfH6WrPllbw0jHATEyM7dZi60g+vAkqw09fgjFRIM/RtbPu
	 D6Rbm7KLWxemFFTz/66P3lVoRdfVHQNYtZt7Zvl7ikaEvAgQhJmasXJp7mtP2kqvrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qlw4YTK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFB3606A330;
	Thu,  3 Dec 2026 13:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qlw4YTK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 016701F00896;
	Thu,  3 Dec 2026 13:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305680;
	bh=5BdsbdT1mKvdBwfTUM2Gq5WJStjN0ORHXPM5lXyWwKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qlw4YTK561afCgp328CU3NZtspSqJhnekGCpaldwuTqAseOq16yNYzMmq6lL7wMA7
	 uhjiZt04LwxAVz36Q6eWf3+24tzgoLbSePAhFgMflM6PpHIR9sk1n9vlUIlkfgX+Dv
	 WB9z8OQDl8tb27m628FZ4YpmaX4IheVQFv9b5RqLJZr4lHTYcD/6hHcfbULYTtfl99
	 hSSKxFMeLssJ2p3ufjDkFEMEkpUC2SQCPBnuJrpRRCi6ya8Z3ORtQrHdWQuunjvAjW
	 MCPYAosHU6h3e2DkRUuudpih3y3ATqOUkthu7XDHDIgEUMEvyl0ttrSmb7LVqzOeie
	 BQfbCaIwsPHMw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Ada Smith <adasmithgt@gmail.com>
Subject: Re: [PATCH 6.1] fscrypt: Initialize ->ci_master_key before publication
Date: Thu,  3 Dec 2026 08:47:34 -0500
Message-ID: <2026-12-03-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202192614.1371515-1-ebiggers@kernel.org>
References: <20261202192614.1371515-1-ebiggers@kernel.org>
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

> Fix this by closing the gap: make fscrypt_setup_encryption_info()
> initialize ->ci_master_key before publication.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
