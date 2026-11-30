Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014680;
	b=0Gg/6X2NRteQw9Gtnf1578m8ACHzKDbLAkCB4Mch/KP1T9ifyIOfSnHloszizENas+mk
	 qOUxGyh1qKmlFeuP4H3hPAQC90YljmLNV6qLbz6X09e37hoDtWvaAAqsAEwdsiQQQHmpJ
	 5qLl+8iOoHQKOC/3myl30sRskjZFULe96gyfdhSJyt1ucbqmkajpIiRtSjDb0KyvgkgVC
	 OSvNgCyAdETvelFaKauSgVUMklnuRnd3VwKsjjmi6AczRG5kKbZXGhg43pe4YywQ5H4OQ
	 a3xKSCNNniDRC2u9uGlOCQq3phDtvfrVyzj3TTnpT7DrhWWwSU+pVPGRpF5RMHugtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014680;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3ALtUFQqav8re3a7BmbJ5C+5Au9tSI8FmoXDPwVs1pc=;
	b=fL9QKPv0X0gRXXN2t3GiaYBLMrur1XmzzfcPIH0i9uCT/AW5QSF5Ktga1O6yxB0nEu6K
	 omb0SVCFUklaisANkAJOEXG2uo8/9qr5MqiId8k58+FSP891fWxaBsFvOdwAF54IdBDRT
	 ESD6/H1EidCUBBoHZGoVXnEYZhZd7afPiPjEJrhRnDNvHqkvbvDj9i3irmFHr3kBGGIdo
	 SE8KWBgqoLcpgb+7EgEtc3tFXl4bY4WI+MofY7XL3B6o7ZjjVEyTTwMahDSWUw8ajlUkg
	 h969PjijgVaaeYsz+1k3qiILL5PEmtimYkbUiMkI0pJzQ0+Bca7kId3Uxr6rE/RtVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6mvRCLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96625606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 04:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6mvRCLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E251F0089B;
	Mon, 30 Nov 2026 04:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796014680;
	bh=3ALtUFQqav8re3a7BmbJ5C+5Au9tSI8FmoXDPwVs1pc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=i6mvRCLg7jIbBzZdz/kPZGYNtDV390SGGfF7gwHBEfJ6d/68eKhUVl0KDAHCatxht
	 0dQUQUArXnrDD8N/jV3GjtIhvOO1oDyFg1VBVzhEKPuyarf1zkjl1u9y8OIsfbQiv/
	 5RwOexkYIycGFxLith1jYJ51k1lrxDYJpmuK0RsaKzUfsKn05M+qXNdI+XBRlgM8uw
	 2VIrEuo0p74AZJspwwjQ7kfcdSeXvV5nFponZogwDEKG7vuOnlbBClKX84l4KHFOIE
	 k+72X5SB1lTkQNGHNhr09KMcZ3vk2PyQj1rKJz86yrGGYxY95i+Dt0Nrm8KBQxzqld
	 vQPsIjtK7vgJA==
Message-ID: <1a5f6d0d-b5d7-40a2-ab5c-48e53e90b5b7@kernel.org>
Date: Mon, 30 Nov 2026 13:57:57 +0900
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] btrfs: zoned: allocate a new block-group per file
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org
Cc: Naohiro Aota <naohiro.aota@wdc.com>, Boris Burkov <boris@bur.io>,
 Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
 Josef Bacik <josef@toxicpanda.com>, Christoph Hellwig <hch@lst.de>,
 Hans Holmberg <Hans.Holmberg@wdc.com>,
 Wilfred Mallawa <wilfred.opensource@gmail.com>, Qu Wenruo <wqu@suse.com>
References: <20261127150601.803290-1-johannes.thumshirn@wdc.com>
 <20261127150601.803290-4-johannes.thumshirn@wdc.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127150601.803290-4-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/28/26 00:05, Johannes Thumshirn wrote:
> On zoned filesystems all data writers share the first active block-group
> with free space, so extents of parallel writers interleave. This is
> causing high fragmentation in the filesystem, that also potentially
> increases the need for garbage collection.
> 
> If the allocation hint doesn't hit an active block-group with enough
> space, e.g. for a new file or after its block-group filled up, and an
> active zone can be spared, allocate from an empty block-group instead.
> If no zone can be spared, spread allocations round-robin over the active
> block-groups. Never finish a zone for this.
> 
> On an expample null_blk device with 64M zones, max 12 active zones this
> results in:
> 
> Test                          files/zone   extents/file
> 5 parallel O_DIRECT writers   5.0 -> 1.09  966 -> 74
> 4 files appended round-robin  4.0 -> 1.0   192 -> 3
> 
> Buffered parallel writers improve less (4.45 -> 3.09 files per zone):
> block-groups with a leftover smaller than the next allocation keep their
> active zone.
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Looks good, modulo the nit below.
With that corrected,

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

> +	if (ffe_ctl->want_new_bg) {
> +		if (btrfs_can_spare_active_zone(fs_info, ffe_ctl->flags))
> +			return 0;
> +		else

Drop the else please.

> +			return 1;
> +	}
> +


-- 
Damien Le Moal
Western Digital Research
