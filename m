Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703010;
	b=UjSyECfn7Ojle82PdzjCwBx7qhBJv++pLphSj9CogyKgZ3skBUEYSdIQWouB/XHtvA7H
	 cBq9RSv9qF+GxgxOO974+MzBoNcKeXTB0sltIZ5yz5MCZUkVIguJxrIZPSjO+iAoKEc6h
	 4E9BTJVjILA3mfQUpRWnu0bRS3oPBi1YHMAeUHW4nouCm/Rt2/tt8qXHavetL7CrzBopt
	 nBmoe2YQUjVNgOKLpgXgNMtCCaZY4pQmkfcTZ3SUn948rHql4zXsWaUttvSDZpgA2fL8s
	 iSkDDnbN2NmPuBXhRvfDTVY4Fur2RZSac8dP9RQG1QwsqV0yM52w4RQBVQyXygi0BdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ArBaHjUQhr6Xs/qeOFYqsUogX0O5Zz1fEYis5MYkySA=;
	b=PoaJBx7YOGaiO0ycd1H8G8Zyu2+nxQ4tTHqqdRPPv9CjwlDzC9EK9eI4KvrH4n91qKLM
	 1r5yGx3rXcWYsm+TLMjV7aA4EgPFwS3Xefv8UgQdPAGLn0JaMEBnUXUCp3AAPE8hOTYXb
	 5suvZQnbC4CM/dNLjML2WFz1vEn2yPZUKfhoIWuMSuYBcqwVE638qpEySAVeK3QdtC8+q
	 cetei5GLRwzYMgIZ9b/Cac9C9zETGKeEYWoy/e5rmwEpF2U6RThY9C+SVgvBkmJHAyYlp
	 fhFQZ26UU4SMMGP33eQVt0d/rMjlSBdaknCqejlvWGMBYCfymf8cUKviGViZ/s2LRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8Ynz1Dz;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C8D606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 04:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8Ynz1Dz
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so885065a91.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 20:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703010; x=1797307810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ArBaHjUQhr6Xs/qeOFYqsUogX0O5Zz1fEYis5MYkySA=;
        b=k8Ynz1DzD3n1FayNkl1vL7HTyzvFIQQNx7UY4QOnRX7bFc7GPYhws5fCSKGCDFmd3L
         Rr/4qvKXIpxEsLc9iBaHU8eYMPZYDHFVcfc3gL2qQtzhx3vG8x2OQ2KWAM7zQFREK19b
         E+bSkSK5PuLHsewRBZWlalBNMicC3p5pyz3IUVi4qgMXiQKCcuVjbMYIMb4glg+wB821
         6R7X1NenwxgarnwM+kNWoK/eTvTgUnZnXs3DQflhzNtPglpy54z4uLKcPK80irur9m9A
         kanWwAQohvc5ZgPEO/ZKMyQjSJBEw3tf96Nvp6ofFJNjqP3fLSvpxGpPY1CNqTX9Op74
         JOUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703010; x=1797307810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ArBaHjUQhr6Xs/qeOFYqsUogX0O5Zz1fEYis5MYkySA=;
        b=lOjltcSrEZFh+ZI32MCcmoAfA6lao6O7edWOg4nO3SQMnJ5JEnwrUflLkkxII8yklA
         /IPH3huewy5+T9L4XJjp6t/cqont09xb9ySYp7RpCSBGnbaZqukefWzy5QCJkKtW60ON
         cMDX2qN8pzUSd1ojYevEfu5DJffyyiPXPXZJ0tSYinWC2xoxEmII99WkKxhkj1VkEDff
         6rA8pff89Wy8NM1+pQYHgo0ZQJt8D5cAsFGPP46aeZwUfksTZ0yvsWcihSDHAwzZjpjq
         7Fi2v2W7IITX4pPmZ0G11nS6cyxIByTGPSPgSFQ29fDJ5RiaI7DdDEbO8vGhvqgkqQyZ
         O7Tg==
X-Gm-Message-State: AB4q+uE9FC+tdOI1Vw2MGwPZRPo9UEQ+DpJifbNmG6lb2n2fSEJUbYuN
	HEKu1ShGKkCf9zwNDmF7myiSDa0aa+9e7lV66vozgnHLIuGX0APDOhSS
X-Gm-Gg: AZFdTZdjZHyjnU4Wq9JmcN/WVqbXZJ6mVrPsWl+qy2hpxgtInpKa3qQ9JxDpTs3Jqs3
	zLbsbvdsPfdPUPh4BPy/3tQHZHgFX/2gyaFt0fiXnsYBffTzJKCDKfB9YUR6MYxnnDvPD3D9Cl4
	hALlEX6hDS1gfGD1LIhowjtNTczBYru2eg4sx2JxukMTDKeo8TRwGwOiLYgT0X9Kep9sanFhqta
	IgIBNDHm/gt+M4PhHD2PzKm+ImpMX4l6UdPokwHsMTF9Be0n5LrCuHFRAHcl8l5OKdLtxQPDL0I
	G04wlITDCmAuW7DsGSJ+RxqZBNGIZr8PvjaX5apy7pWjsKzWyOVmPLJgWkuGwq+oQsFJuAg6Yjc
	rsG/IKh8cy3AuZAilYFLnsWkwwSgqwMEdhG1H1h1rvgq9a7y2csgMY+7fCJXRLsfOAHtabvObY9
	2WUpEORO0a8t6l4R2+mQyn8zrxFwoGasJSAfP1VNj6mPqoKbd5lkqkSp854rzzqI8rKzlCvgXCf
	AZJA9zY/gbo9dS1Dyt835/ZjdJqmY4KljZbeorqqH1in7jR4nKD/crIF9UdQPHiGXdfZ4Wqw7eu
	Ft9LGHxFALQVmp4EgeQTv53ELZtTtw47/DPzoBzNjZ+jUgz1C0nvHMzbZlMyD2HBa7d/nGEuWZe
	8O/BGQ9UOsKwkotV/6zWQpIf983tuRLuLdyf0PGCJV1ZBz+lVPE59t7kHBP7L+lhxdl0p7OUc/p
	20zGrgtQWQEcbPWvVSaZwZnyA=
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr9724087a91.40.1796703009235;
        Mon, 07 Dec 2026 20:10:09 -0800 (PST)
Received: from [127.0.1.1] (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm770897a91.2.2026.12.07.20.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:10:08 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: Re: [PATCH v4 0/3] btrfs: qgroup: various fixes to complex multi-level qgroup corner cases
Date: Tue,  8 Dec 2026 12:10:06 +0800
Message-Id: <20261208041006.229427-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796692866.git.wqu@suse.com>
References: <cover.1796692866.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Qu,

Thank you for the v4 updates! I applied all three patches from the v4
series onto mainline v7.4-rc6 (292ac9b69) and ran the full 12-case
QEMU + KASAN regression matrix on clean mkfs.btrfs loopback images:

- Original rfer != excl reservation leak and underflow cases
  (top-down hierarchy setup for the leak case)
- Top-down diamond DAG (0/5 -> {1/1, 1/2} -> 2/1) rsv add/del,
  excl add/del, and level-skip shortcut (0/5 -> 2/1)
- Combined shared-extent (rfer != excl) + top-down diamond DAG rsv
  add/del
- Non-leaf childful assign and remove rejection (-EINVAL in full
  accounting mode)
- Childful assign and remove allowed under simple quota mode (squota)
- Stale childless qgroup removal under INCONSISTENT / NO_ACCOUNTING
  (where v2 previously hit WARN_ON and u64 underflow on 2/1, v4 now
  completes cleanly across unmount/remount with zero WARN_ON or wrap)

All 12 tests passed with zero kernel WARNINGs, zero KASAN issues, zero
unreleased reserved-space leaks, and zero underflows.

For the whole v4 series, please feel free to include:
Tested-by: Yifan Deng <cucdylandeng@gmail.com>

Best regards,
Yifan Deng
