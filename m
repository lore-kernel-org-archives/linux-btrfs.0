Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930854;
	b=sLiEoHXEr+w9FRVZbBVv1SszkOvA75pqOM4bidGI6Nq/9Y7n4Ku+e3szw2smVgAfWIep
	 mfno8AfrJ731yDrF1NLrlX/RaiajRnbI+q68bbbmINJVP8zIa1TyhqAYdfuh4uq/VY/SG
	 sm9fgCmknjGBjQLtUM3Lx+Vmlg5pJrAAn3MzwoJ9XATVrRFmc9yCcsoHqcoaMm6pMLFED
	 9YDqK6R9FI2Zq7zv+MgGeX/cD8CrpxtY+dW65GgC1iQaU/Q+wslWUIe9nd6xTi655a/Vz
	 TJY8/kxHYbd4hLlObIfAebe8GkYcrai83u9DMJDQJMGv48+shxnWA5Sa6TIsLBFfGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930854;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=x9E+U0+uoa3zp9z2z7TDpPUR85IvxnTdU1EPogBoaww=;
	b=Ms+ya/Ela64fXHwzGoOvLc26jAQMTb4sCJTp+la9cMfC8vzGoXT4QFfhUy0Q4WDCy32R
	 x1gouslDiPvaK2An/djj3Z4RPdGoFQaRZScK8TyAOfkZK0RyHgc0I0S+3ccsBNjN8kJxx
	 DMFovzf19BaZS1K4J8ftw2YqyHZLcUj9de467/G8mg7g2NZjX7h+lCk9cKfbjKfBHr+Xw
	 iPQxA7/ucko1amg48rkzBbaRAZR9iJUaRHYLIdClFIXerJoLJt/duBwQqffInDu/AhLRp
	 Y1NCSkQ55Zg0HkVmjPRdbYYIUDHtNyD5w+Z/YLYksfKpAXEgYOsiOVx4jrs/sOryBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=MsV64Lxt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rdzUN13k;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3581606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 19:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3581606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=MsV64Lxt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rdzUN13k
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id C14181D002DD
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 14:27:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 14:27:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796930852; x=1797017252; bh=x9E+U0+uoa
	3zp9z2z7TDpPUR85IvxnTdU1EPogBoaww=; b=MsV64Lxtz10M5u16zaN7BmGc9i
	uKnwe4pMYlzppF8AvTNXR/bqGw6s3tFS6/IyStznVFchUcyPF1IJ47yvpOewwwmQ
	9Tp8cX0xE6tdLryu0xWiaR4O3CbiVJgETRo6xKudw5LagOim3BZMJDtdAQKb5gEw
	hgsKRKlpb7BJ/ffxmMYnvnNa0u+UcQjQrp4yT03abgZDFv3hWF8r3rqSCS3edXml
	lQ0bpB/j9CyLgpYhVrfWeO8bDI7K0XzNtDCzv44dto890um+Y6SmZNfquQDgIEUq
	7KjVn8fuRNmyknsxvho3KZDXXBbYvmTI83zTI43070rqljan+dxC/7z9VmbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796930852; x=1797017252; bh=x9E+U0+uoa3zp9z2z7TDpPUR85IvxnTdU1E
	PogBoaww=; b=rdzUN13khBsC2j+QCbHcLTGuviEVTr16hSTSC1BQ2FhIH2K/eeJ
	rU4xl6YKe9LAS1gwoE10s9rDqD6buHMRpUjqTLohoN0K1Ldwhw2GJ+rd3OCWU0CU
	k7HAYAFzf2I0Q1ceZBHY1ubx4WZ/+2RoisYe899ISR2LkgdAXZWIAnd9sbLTJAJt
	Ezfga3gYYPbcwLJPULGIrZ/vBy7fAiAQp+IDOpuB+fXccYEr7QOGK3BCh3zMFlAs
	8agHGqv2RiJKiWzS4XdSBLfZoMQ1XYmUojA8xygfd1fvUZcEVHm8Ziq99PTISbPT
	81BYB012ob3PKl1/QtSZcU/KsSNR2en8a4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796930852; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:INxiXBMXH0r34sT5Oo0nOMe5Y7i8eP1DfVUYcVLwxA8eMKu
	a0PXsf8xCRR4HbE6bJ9d9G7nt3gYRfdGIHWpStvDA8Km8cJ4LaHsYNDTy481dIuR
	2Lw/+hA0RAmG6OKcWJ4tfcFOjJuQI8MpvcG+zaE/gGuvpIbD9CMF0WoN8HLKSqUs
	21wI4g4lPoOGtWC6nlfOznbPps1QuRGlj0zRCrFnp1gfNRR5Hfd/vuJbDmdfLljz
	3tuYVXFEhaoRkUZ04sryKBbDVeII8LjT7vg7sfl/U0BsjqX8hW4UZKZRsv70Un6P
	YW6VKJzeh0mkkl1R5b655ULxSx9FMY24yJObZJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oeedg3BiKNzPDsaAD5Pue/NzL0NRhdrmsqTm94nDcmk=:xY3TROyLzDGOG6BkidOSaRpnljTTGwbYkyjAaRjfCf4=;
X-ME-Sender: <xms:I_0aa2kB7_sJBToj9VrjWFjABv_2Zt-K06TY7KeZigtaGd-Kf56XJA>
    <xme:I_0aaxgxRVJ63jU4lnsZITq4E7cPpBgqclqLeKQ5AQX36B6spna5z0q3FWNzbRuDI
    _LtoTgR_GJDk3_Qe1n30qzyOcw3La9ak1b_1gw8yc1V9llqLfX8mKm3>
X-ME-Received: <xmr:I_0aa-fRdIwy8-0LYwvoaDDzG7mbx_qR9EDjTeP9DMmk9zE8pvS7vMv9>
X-ME-Proxy-Cause: dmFkZTENwu57DZqEcp1/v0PNckBT6zK0GDSNnzufjuhhGyqhoLHx2eccTW+qOetMOhx/20
    HX9GmT0cZ9db6vJklJNH9WBD0o+hOgrXidG/xYGklvMhJiqpNve9BBjqOBFcQQzr/h+om+
    hMw1kmbQt4IGqX63ED76nnEUiSRcJQavsu3Bl4pisZHnWyiPBGJcHHALNS//mSHusw/n27
    dZRokVIBN4wMgWVjkMKnVSUZVu6RPpkQmnRGq5oiz4anV8uGlsK8UaoZqy5C+SAaeZIPpw
    1dYwGp83uM3++VQNIQqwL5xVkrn0eNERixP401hAjFMmRjS5zNlogTBpAzM+9l/jxO+kZk
    +h6OuHtvLwPzBaQkUVuhwZkG9Yt7//E0PBFshRSJvZKkmdRBTz2rvcCSy2XprIbcfR3xll
    DiTmF5cS0tnJJFkV8V4xQy8Q5X4c7aewdZ/SM4r3V3AqGhqJfCOLBs9Fx93buY6JLewcak
    GHGg9gWgirog5UBGsJUasLCZB806K0Ll2MTt4b7CDxOpFt5kJhbEwcWM2K9tMNddpMhsvk
    P+v+qZjOtAh/Xs4JQuWywEKdMrRp1SXmWUPlCJIYHHJAEC2rrwo0j3Ccd4iN3dK9mN0NoK
    EWMaXVcelK5WdCOmtZKKt+WKXOicdCW5VIkB+mMFmLA2t+eckqVkjdopHVmQ
X-ME-Proxy: <xmx:I_0aaxhZNHk3SIWRacyXAhHG_Ql_vnXrfPG14irtINX3H6dX_YKw8A>
    <xmx:I_0aa2xO6_s89g7CV0w3qVkgVgXeY7pamzXXJq3K9iux1AGY2096rA>
    <xmx:I_0aa9OKZS5rl7tCx3G3aV8QNbChHK6mRmT3eJ4nr-1dG-vlXRIIQQ>
    <xmx:I_0aa3Ukgv6I2x8PBHs7UNq8hTYGWE7CoQoLDxSkxqCBNw_AhAdJEA>
    <xmx:JP0aa2BTEnCE-jwA4pex5uNRwaRjvnxYAinBbhbghPWrgkJujJHpc2rN>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 14:27:31 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Mark Rose <markrose@markrose.ca>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: mason@kernel.org, asj@kernel.org, Mark Rose <markrose@markrose.ca>
Subject: Re: [PATCH v2] btrfs: fix divide by zero in the round-robin read
 policy
In-Reply-To: <20261210190321.25900-1-markrose@markrose.ca>
References: <20261210044539.111503-1-markrose@markrose.ca>
 <20261210190321.25900-1-markrose@markrose.ca>
Date: Thu, 10 Dec 2026 11:28:19 -0800
Message-ID: <87h5glx7e4.fsf@bur.io>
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
> Reject values in the sysfs store that would round up past U32_MAX,
> checking before rounding to the sector size so that round_up() cannot
> overflow near S64_MAX, ignore values above U32_MAX with a warning when
> they come from the module parameter, and treat anything below one sector
> as one sector in btrfs_read_rr().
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
>     v2:
>     - v1: https://lore.kernel.org/linux-btrfs/20261210044539.111503-1-markrose@markrose.ca/
>     - Replace the two U32_MAX checks around round_up() with a single
>       check against round_down(U32_MAX, sectorsize) before rounding
>       (Boris Burkov). Checking only the rounded value would miss inputs
>       within one sector of S64_MAX, where round_up() overflows to a
>       negative value that passes "> U32_MAX".
>     - Also tested round-robin:9223372036854775807, 9223372036854771713,
>       4294967295 and 4294963201 (rejected), 4294963200 and 1 (accepted,
>       1 rounds to 4096), with a read after each.
>
>  fs/btrfs/sysfs.c   | 10 ++++++++++
>  fs/btrfs/volumes.c | 17 +++++++++++++++--
>  2 files changed, 25 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
> index 89b0a4ef40..2e409976ee 100644
> --- a/fs/btrfs/sysfs.c
> +++ b/fs/btrfs/sysfs.c
> @@ -1328,6 +1328,16 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
>  		if (value != -1) {
>  			const u32 sectorsize = fs_devices->fs_info->sectorsize;
>  
> +			/*
> +			 * rr_min_contig_read is a u32; a larger value would be
> +			 * truncated (4G becomes 0) and btrfs_read_rr() would
> +			 * divide by zero. Anything up to this limit rounds up
> +			 * to at most U32_MAX, and checking before round_up()
> +			 * keeps it from overflowing near S64_MAX.
> +			 */
This comment is a bit AI-babbly and I would prefer if you pared it down
a bit to the bare essential information (the rounded down value is
guaranteed to round up in a way that fits in u32)

But regardless, this looks good to me. You can add
Reviewed-by: Boris Burkov <boris@bur.io>

Thanks!
> +			if (value > round_down(U32_MAX, sectorsize))
> +				return -EINVAL;
> +
>  			if (!IS_ALIGNED(value, sectorsize)) {
>  				u64 temp_value = round_up(value, sectorsize);
>  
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
