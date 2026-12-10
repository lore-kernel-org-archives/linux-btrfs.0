Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925877;
	b=W3xGoXCaBPfLklUTJr80m6Ya3QdfxBBlwSEFVciaFAIKqKQ1KvWXwY2elvqnt0X8zZu0
	 rhnrTxqhVuUCzRtw4maCxUfvToD1doXNk7zCsPBfexWJsICwqt/XnsepNT4U4nwLMc9kT
	 FhJVxnk/jUE4NIHp0lUzAuVNWjXzFJa8LBqQv+J8Muos6iOjnpLW04ZYmrbGX5BW/pqGi
	 +RavM3RMJHffotfMROIznoDFT+59ixrnDOB3zMQAZU6GRwG3lFtENPDKClwuV5CPggSWe
	 zPQYV7ceXMd35UwLNVymQ7YZrmRbslX2tV/AzV6LCQR8VZshSEo+SIWl4zgTF98rVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925877;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=Odpnwuv7UkF5BP2cQ2uUqAl4a/05OgZcYXt4GsxY6uE=;
	b=PtKAd1jDfaobTWVlHPFUiyGTuLYph8Au72EBZyFdXDTotzMBEEfa85CHSqw2SWYBvAkd
	 elTXTBnmi80Ok3AjQspqSXZsuDDuyN4a6aoITYCe5VdhQzW81Xy1hYbcvxm1r7Mnm3zfG
	 kqqCo6O6mdXuWx3/8e/VuxfUCIpjWu5M/mmdHhZTdO501lnfGkhjps1pzO5m/5mvvw95Y
	 VKT2b8xqxja1+k+cbC0a6r3Zas907Pho3rV21N2z5kzaU0FE4X8ULockO7QRLZtupjb71
	 IbdxaRkYkFzmZp4ssj5akgbYuPM2lduzBtsboLwNeD+Dx4klH0WV1d8g5oBcgBLtxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=ahmOnqP7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v9OhU3QI;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A26606A335
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 18:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A26606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=ahmOnqP7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v9OhU3QI
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id EB0D37A0150
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 13:04:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 13:04:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796925875; x=1797012275; bh=Odpnwuv7Uk
	F5BP2cQ2uUqAl4a/05OgZcYXt4GsxY6uE=; b=ahmOnqP7oBIFSXZL0zkaCrEkA5
	7AEQbN19ZEt0ZFphgRxQsjys3DGwHkSOkBTGOK++gvynDaCraZ/ZDyPlxs2A6zdn
	ygf5ycHorLFJWPK/qZMCDtR1NncdkJ5WgVdZF+J1MvqU8J1AbzNtEEHcaHZwjPSG
	KjAI+RXZcWsVQwOAbSbhZEirVJLOvzx+NPHT2723njju2z4BDrxu1Yg2VjgoiZVz
	FFskHvy52RJAppPf3byl8aNolkV9vaW5Kiheck/dF+mnsrTyBbblJEaXXx4HqrYR
	upvRkht7JlWEnK/Xi/leipvA7oQNXp9MK5w5vp8KOlqLGJ2dIS13w5CdY4Sw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796925875; x=1797012275; bh=Odpnwuv7UkF5BP2cQ2uUqAl4a/05OgZcYXt
	4GsxY6uE=; b=v9OhU3QIEUirky/T97wGTlc/Rwg31yrzfOKQDpKXRS10dwf4oW6
	I0rZ2VKPtdtcXWn7KJYaVDR/lE7QDKL+5cjVaEry3fBqG0mdSa5hq84nebpdERNj
	D8W+z3Kh4hqmY0ThKsaWzTK+oGCpuOMGqGsCDxNTeQjOd9p4i+RMBsOnNKUVl5gJ
	4dYkJtrGeoKi9XK5KphbiBI4tK4Z++MfG+zfWacvB6CJERpElTTb3s4t7jYvLw1A
	AFGpHsx8UGYyUqcyVUNm/xAiKm/SAWfCyDEcVD/ZoCNY7BoPOavP0H6XV3gBjkj9
	zUprNZw1Vj4MCqZ4sJQtLZft4xjWp632W3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796925875; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:TLZlzKWcZBgJIMzM6K+raxGtfxqEHuiPinqOo5jJMpwhDZ+
	VosOkCdB2D8adzcPMPNvtPWpWTkVLnR+pqC1hUVewjKiZySsQPQP9RLq9VUykc34
	tHy4PuCU2of84LyI782h5aW8JNsD4MZAXN/2pBkRqA9SBbtT7PyR+BMDrtAjmYVA
	+xN1/HsPl5ND1o5b28Sqxb8L4FyPqICIAld/aZyEBPKKkSxrPBZQnvbXfTZ65BAe
	bD++8zZXUdoBKB1o58LBydde5VP5bMMZXk6va+ez6K3MZzG9g/Fe8Ss5ndPVBALJ
	mdP34N5mK3GTRfucPndNpwfXoh8xjB7WW/9Gc6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iSmujuX/2KVASMk0RXx4EgcmbOsjULKw3sVoi+nQVOQ=:G4EOyLpv6Ce5dBfYeVv1ekbkpm+s0sc/0h7ht68hXrQ=;
X-ME-Sender: <xms:s-kaaxRaw-aji8dYQ6TBG9uPEsGTjImcGr8gm_IHe28xdaJUqwnt2g>
    <xme:s-kaa-eT_B3WvJ8WcjUNhFhFqoSwzIaVGiENWF6mhqRUYYk3rOqwPgWdf-a6CEe-P
    yJMHtmz9-8pCsruxyf52ecFVGxF9eezHio6w62FThsnLsLNtok9UGt30g>
X-ME-Received: <xmr:s-kaawreI6X2IgOE31bHLCi-CGRFpShT_gom_CvyLRt5bGp7N6MPsqzE>
X-ME-Proxy-Cause: dmFkZTG1XLw9cdZ9T7Xycp5ZPpsajj/PpFwE/1S2owvoFx8UgQNgQXj4DCPX+cOLWjEJba
    noxyby8lW7lDoOI8tFLkIZ9NRiGH00jmslc57AJfTKPP9vGe+JpxG0CLXdjy9N1f09xXpP
    Zf8EXbzVqP5+1o86m8bgypBySjv9U5AUXInzpTG0kW5awD+g0zE/G7js/zqahEYLpJrE6Y
    nIq6F7NLRFdwN8aOSAJgou8uDoieGWitXAFtQ2pyNLYs9ntfW1GjkPcfCMVyTYfeTMJcSh
    L+beT4OgpuieXyS0ZHyIFU7KO3iNIIXc4MOg/HAjP05vSisy2yucJDb/Hg5GdHeta5ZxBt
    ijYHhsDY8lMb5Q8Jm93wrDcIXDohtaJ9I4wOMsTHyyUJLeIVY5ItRJfnGdU9jw984W2NZy
    5YUq2exj4+AWOraSdilAzwuk/FjTUC61f/tkpiKDv1FQnlBVRocnTTOR0geohAbs58GXMD
    tSqrXd7UuY73AY0UMmgU3jVhfyisgCe6yywYdIMz1Oply6nnFGhXCrUGY1B0nZfn5jiAIP
    5II8kLD6HQZLOgVXa1lI7z11tyAKAiGfCAiBgadrSg9Vob4fEB3QhSoXvY18y066JabbFK
    isnYeETdEQ6YmQVReVoYH5GTq7w8UVTnx61gLO6DM0AhB3VnDDNx4GHo0bxQ
X-ME-Proxy: <xmx:s-kaa__158q88p2XQ8L2Q1EaygY9i7BjB8ompPxnP48UhWcqbvZNrw>
    <xmx:s-kaa8emUBvKL0BVU2AQBoeK5L0nTonIgrYX08r1wG4heg7cwNkPtQ>
    <xmx:s-kaa5Lr0fdQjrvMbdyhzXPvWBfCwFJUDlUir8PTaCgqvAX47sqW3w>
    <xmx:s-kaa8jvpvKtnjf07qLwh7BhuxPX5uugOfK_tz4bgix08uzEXUTOkA>
    <xmx:s-kaa_5xH7X5Rp7tV2_-_9KJFC4rzJ0wgM1BeKBPWGhCEaTTUJszh02h>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 13:04:34 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Mark Rose <markrose@markrose.ca>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: mason@kernel.org, anand.jain@oracle.com, Mark Rose <markrose@markrose.ca>
Subject: Re: [PATCH] btrfs: fix divide by zero in the round-robin read policy
In-Reply-To: <20261210044539.111503-1-markrose@markrose.ca>
References: <20261210044539.111503-1-markrose@markrose.ca>
Date: Thu, 10 Dec 2026 10:05:23 -0800
Message-ID: <87jylhxb8c.fsf@bur.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mark Rose <markrose@markrose.ca> writes:

> btrfs_read_rr() divides by rr_min_contig_read >> sectorsize_bits.
> rr_min_contig_read is a u32, but btrfs_read_policy_store() and
> open_fs_devices() assign it an s64 parsed by memparse() without a range
> check, so "round-robin:4G" (or 4294967295, which rounds up to 4G) is
> stored as 0:
>
>   # echo round-robin:4G > /sys/fs/btrfs/<fsid>/read_policy
>   # cat /sys/fs/btrfs/<fsid>/read_policy
>   pid [round-robin:0] devid:1
>
> and the next read of mirrored data oopses:
>
>   Oops: divide error: 0000 [#1] SMP NOPTI
>   RIP: 0010:find_live_mirror+0x2d6/0x310
>   Call Trace:
>    btrfs_map_block
>    btrfs_submit_chunk
>    btrfs_submit_bbio
>    submit_one_bio
>    btrfs_readahead
>
> The module parameter has a second route to the same division: it does
> not round the value up to the sector size, so booting with
> btrfs.read_policy=round-robin:1 also yields zero after the shift.
>
> Reject values above U32_MAX in the sysfs store (before rounding to the
> sector size, so that round_up() cannot overflow, and again after it),
> ignore them with a warning when they come from the module parameter,
> and treat anything below one sector as one sector in btrfs_read_rr().
>
> The round-robin policy is only available with CONFIG_BTRFS_EXPERIMENTAL.
>
> Fixes: 6d7a9154955e ("btrfs: introduce RAID1 round-robin read balancing")
> Fixes: e426286cfa6f ("btrfs: configure read policy via module parameter")
> Signed-off-by: Mark Rose <markrose@markrose.ca>
> ---
>
> Notes:
>     This was found by an AI-assisted review (Claude Opus 5.5 in Claude Code)
>     of an out-of-tree btrfs patch series that carries this code; the
>     assistant also wrote this fix and the reproducer.
>     
>     Tested in a QEMU guest on misc-next 3aaf85c188dd with
>     CONFIG_BTRFS_EXPERIMENTAL=y and a two-device RAID1 on loop devices:
>     "echo round-robin:4G > read_policy" followed by a read, and booting with
>     btrfs.read_policy=round-robin:1 followed by mount and a read. Without
>     the patch both oops in find_live_mirror(); with it the sysfs write fails
>     with -EINVAL, the boot parameter case mounts and reads normally, and
>     there are no warnings.
>
>  fs/btrfs/sysfs.c   | 12 ++++++++++++
>  fs/btrfs/volumes.c | 17 +++++++++++++++--
>  2 files changed, 27 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
> index 89b0a4ef40..e4842bfb10 100644
> --- a/fs/btrfs/sysfs.c
> +++ b/fs/btrfs/sysfs.c
> @@ -1328,6 +1328,15 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
>  		if (value != -1) {
>  			const u32 sectorsize = fs_devices->fs_info->sectorsize;
>  
> +			/*
> +			 * rr_min_contig_read is a u32; a larger value would be
> +			 * truncated (4G becomes 0) and btrfs_read_rr() would
> +			 * divide by zero. Checked before rounding so that
> +			 * round_up() cannot overflow, and again after it.
> +			 */
> +			if (value > U32_MAX)
> +				return -EINVAL;
> +
>  			if (!IS_ALIGNED(value, sectorsize)) {
>  				u64 temp_value = round_up(value, sectorsize);
>  
> @@ -1336,6 +1345,9 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
>  					  value, sectorsize, temp_value);
>  				value = temp_value;
>  			}
> +
> +			if (value > U32_MAX)
> +				return -EINVAL;

Thanks for the fix!

Rather than checking against U32_MAX, then rounding up to a sector and
checking again, you could just check the rounded value directly.

>  		} else {
>  			value = BTRFS_DEFAULT_RR_MIN_CONTIG_READ;
>  		}
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index ecd814e336..7cd0b049ee 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -1304,8 +1304,15 @@ static int open_fs_devices(struct btrfs_fs_devices *fs_devices,
>  		fs_devices->collect_fs_stats = true;
>  
>  	if (value) {
> -		if (fs_devices->read_policy == BTRFS_READ_POLICY_RR)
> -			fs_devices->rr_min_contig_read = value;
> +		if (fs_devices->read_policy == BTRFS_READ_POLICY_RR) {
> +			/* rr_min_contig_read is a u32, see btrfs_read_policy_store() */
> +			if (value <= U32_MAX)
> +				fs_devices->rr_min_contig_read = value;
> +			else
> +				btrfs_warn(NULL,
> +	"read_policy: round-robin min contig read %lld too large, using default %u",
> +					   value, BTRFS_DEFAULT_RR_MIN_CONTIG_READ);
> +		}
>  		if (fs_devices->read_policy == BTRFS_READ_POLICY_DEVID)
>  			fs_devices->read_devid = value;
>  	}
> @@ -6673,6 +6680,12 @@ static int btrfs_read_rr(const struct btrfs_chunk_map *map, int first, int num_s
>  	total_reads = percpu_counter_sum(&fs_info->stats_read_blocks);
>  	min_reads_per_dev = READ_ONCE(fs_info->fs_devices->rr_min_contig_read) >>
>  						       fs_info->sectorsize_bits;
> +	/*
> +	 * The module parameter path does not round the value up to a sector,
> +	 * so anything below one sector shifts down to zero: treat it as one.
> +	 */
> +	if (!min_reads_per_dev)
> +		min_reads_per_dev = 1;
>  
>  	for (int index = 0, i = first; i < first + num_stripes; i++) {
>  		stripes[index].devid = map->stripes[i].dev->devid;
>
> base-commit: 3aaf85c188dd26161e41380bc3247f8c98717cd3
> -- 
> 2.56.1
