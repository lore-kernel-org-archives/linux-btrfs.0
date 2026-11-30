Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057740;
	b=UUpxevDCH75HpwzOPo/a595EPzxN1eGGJwVpfC02PiNlYRySVUSsgWOBsyYdYlkYz/Z/
	 BQlLJ0oReCHsbecT7oXNaIcST5DCVYGL+lvE+W720ECvabV/60J58dYhV0PiVCORaiek6
	 RraPjN4TAmgZV6VMs6OH/oT7LAKDp0YkUktidFwCPepdWORWItjsSNXZPykCwuHFenLGd
	 zm2j1iyZnmFg/L1RIaFsu/RJ/ugI/pQ1zgtHR83w5Yb+v0YHxQ2bEeKTXfg9MSaUbrKEk
	 gPmMOjAaHvzRwc1poSGxN9uAoUvytxcT0pndeBEqUTEQGBru6BTramFK8dw20YRBErw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057740;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=v7YxB6GEp2ZLv0cubTu4Jem2ykgsRWS0UzhNV6lqQVU=;
	b=SurxROM8v3AHdEsxKbc3Oa0DekIQwLltGxx+kZ8F8w4YOL6v0MN59P2BHAtpxQNgCkWY
	 FJXGpzweR09HmX7KvkFDjxQCX0vpe8wVTuikuhEM0hFID/JPtLqh2Po25/+rArGy9QbN1
	 l+J7h053r6bMZYLLxtg427zsHecgsYm28Qp3c5ygc1LkvY7/PMbuUn5yctFkAo/4/4hAQ
	 ExODXKJFag6Lp5CV0xhqAQXIycYTtckSBu+pC6fykFt+12cLK0Vy+lHUeortCrl9f+DYX
	 I4owvs0LKIVo0fwwKtVHdO5i80RO6ojmFvIYz0XORDcBbBCssIR4RHqoFw5CpfryOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=wP1S21YP;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CA0606A31C;
	Mon, 30 Nov 2026 16:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CA0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=wP1S21YP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796057738; x=1796316938;
	bh=v7YxB6GEp2ZLv0cubTu4Jem2ykgsRWS0UzhNV6lqQVU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=wP1S21YPgXCufq1Onbo+13/c9HtfGG3zwkVq69zLmrLUPlYRZEeMzRLgF18gHcMOX
	 ENPPLwp6tc47wBV0eJPxtUN70CoYfYQ1uNS3Xo+Bw4v5BcWvPk1hGXPjOJNLi+IhRO
	 suWuT4feDEbPP57GAdM8HaZFwPUQcKKc7q5D0ruqHXKXOCMoE93CNPoMBpHPKVGFrZ
	 DeRd2zl2e4XPz168tatrOVX5p9DmKGIWVtqQc84AP4c2lIDGpHJBh05ygDGPzRmZZ9
	 /BYLqjwqs/eruI87ruGUIn0w/kYKQi1IHEUqB+8CVWtTTHv1Bds6O+Z4SHuWI8lBId
	 MVAZqKD1Cmt3Q==
Date: Mon, 30 Nov 2026 16:55:35 +0000
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] btrfs: zoned: finish raid stripe tree zones once all data is written
Message-ID: <RqkbXAbsjLG_rUfsJsTLdaHbg5qk01Tv-Sv9V6PYHqKECManVW-L-sd42qrSDQbFfQCJJL4nUd4kN_tUw9dx5ZFivS226BIqe8ONsQHiR8w=@raidlab.org>
In-Reply-To: <3921c558-19eb-4357-93ca-6036d1e003da@wdc.com>
References: <20261129235226.459661-1-mc@raidlab.org> <20261129235226.459661-4-mc@raidlab.org> <3921c558-19eb-4357-93ca-6036d1e003da@wdc.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 03e88b219ac3f31d6d18b9d36e63ade0e161a84e
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

Johannes Thumshirn <johannes.thumshirn@wdc.com> wrote:

> Please make that multiple ASSERT()s, so we can debug which one fired.
> The new verbose ASSERT() is awesome for it:
>=20
> =09ASSERT(bg->ro);
> =09ASSERT(btrfs_is_zoned() && bg->alloc_offset + bg->fs_info->sectorsize =
+
> bg->zone_capacity, "bg->alloc_offset=3D%u, bg->fs_info->sectorsize=3D%u,
> bg->zone_capacity", bg->alloc_offset...);

Okay, I will split the asserts and add the messages to them in v3.

> Can this ever underflow? This is in the pre-existing code as well, but
> now you explicitly check if it is 0, so if we underflow it, the
> wake_up_var() will not trigger causing a hang.

No. Each delalloc reservation is subtracted exactly once, with the same
length: by btrfs_release_delalloc_bytes() when its ordered extent
finishes, or by btrfs_free_reserved_extent(..., true) when it is freed
instead. I will add an ASSERT() before both decrements in v3.

Miroslav
