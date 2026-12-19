Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657438;
	b=1l4pxGWKdZsA35EUu7hEy1aQ9PEqzwfjOW0DtCYq+gggJvtANryBV5Huj6HutPZgq9RT
	 9Q8X1ATpz90ymDA5xmxkx8QQw/bzBfzpxL1sUospkk2vZvojq67/27X7Kh3UG5DeYzKqq
	 nUzRLmn4lc+hxdluIQqbT96z3B61HPxwAdKDfRkyqjRbHnGsVYhU+IuFTe6xWaRC+BV+l
	 0UeF/WYVfgktzNwRo363dV8cj6PBgKdIVWqIoDDe/KtPyY993h3IIxp2OKxhPrW5V5U2m
	 q+lSQXIIQkd7FdWW5A80nq43wYcColS6JKlUoirRfmbPA0LeYNjUjmkIhrS5/J5xJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657438;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ohx5Nz5zaNe4xFMvsAMXMtEbedXGf18/DHiJMTzTsu4=;
	b=vIjJ/0Q4XZFBPeoFsjErDF/weu5qqQcuwqcDzmal05YF+LEG7gYSvzlHZdffcRiOKXSx
	 8Af1FpCb57FV/LrFXGJm+CS2Rk1klLUUxxnAytNg3+3QrymUpfGlGdjC6KqztI4Ygt33k
	 +slnTUl1qDBZggL248uDHmtjwnXNLb7PSf1/AG5DFaj3oRjWW5iF4R94rUzkl8LYvOi/y
	 3I2pXbAQHg2Z9XGchN7x9boD79FcTCvHN6eOc3VpGFcKFGxprmuJUXEm+8BeSafpN74ux
	 /EHuE9x25s76a8yR5JQpohVVk7t6rBUpajjJKsm6KgrBdrUaaUjnM/ZzcQsiLvf0k5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJecKyRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D5C606A32D
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 05:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJecKyRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7051F000D9;
	Sat, 19 Dec 2026 05:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657438;
	bh=Ohx5Nz5zaNe4xFMvsAMXMtEbedXGf18/DHiJMTzTsu4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LJecKyRyiLOPi3kl4kbozg4jWfKt8Ml8SA/YqfiErxZm7DFUOo6Xqdr68fyPn13d9
	 WSMb4iwqYaYG6cL+e8UdruaX+4iQWGaUhHP2V86IyR38cLVhbdoygm1fO6dN2e3Cji
	 WdOUY6CptrCLaNWgjMAJwX2+grNPY//B6Tcsoen9/lxWHyAXlZvMPcV4loqlUH+z4d
	 Oq5jsQu+DCHjp1nWf70Sas4EO3Z5gPAsZGdorZ+kX2O7yVWwn/6wUpLFCCF5YuTk3I
	 HldyaiIR/MmzgTQpO+ffgXVJkIAeTtMikWVdWYlTyBSfY0ZeKJpP+P0uFM/W9qdHL6
	 PFAYWdNYCMvEg==
Date: Fri, 18 Dec 2026 21:17:17 -0800
From: Kees Cook <kees@kernel.org>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: Re: [PATCH v3 4/4] btrfs: dev-replace: properly cleanup replace_task
Message-ID: <1797516113.128322260eb59c86@kernel.org>
References: <cover.1787545216.git.wqu@suse.com>
 <9643263705371fae65db79947303e839e6c7778a.1787545216.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9643263705371fae65db79947303e839e6c7778a.1787545216.git.wqu@suse.com>

On Mon, Aug 24, 2026 at 02:04:08PM +0930, Qu Wenruo wrote:
> There are several involved error paths, that we can error out without
> resetting replace_task back to NULL:

An LLM found this one for me, too, and I only saw your series afterwards.
On linux-next, a canceled replace and then a second one give this, and the
machine hangs (with a delay in btrfs_map_block() to widen the race):

  WARNING: bad unlock balance detected!
  DEBUG_RWSEMS_WARN_ON(tmp < 0): count = 0xffffffffffffff00, ...

With your patches 1, 2 and 4, that's gone, and the second replace
finishes. 3/4 doesn't apply to linux-next any more, and I found no v4.
Are you still working on it?

-Kees

-- 
Kees Cook
