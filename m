Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109081;
	b=n06V9n4rj7JM5vBCsRtxJiky8PdpGUtlm2mYfZBF+J3I8180gOfBK1Zu9t88nHYCG2YP
	 JwRTZOiMcqbYBhpJI8lfFSNSkjZc2RJ53Bt5cqsfswqUzItz/gmyy3ygPDT2TyLihBYRu
	 pAXc4F7SPz4lY8hUDrP1evU29hBZda3oo69ReGHblVRUJuuQhRkulFwYPZ4d5Wh4poW49
	 /ge+RMQ3doXyApEis9/1GS6yHDNQiBHYjfUvCUNEuWhW+kc2L90r1QIYt93+NZmwuS+9/
	 Y+zfeNG7pdupr+X1PQPImrbmdOdJHqtYSGr8DAHPjeZVSiZ/wQW+7hnECFWEH6Lb9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TsUmFY+pq4sRHSPdxs/aY8UURCGBUVmh7V2i9RoKhmc=;
	b=PSEBitbqVOkA9y2Px9prk16CWEnRbiQ+HgnVZ9+YpQGtTmAySc7OxBETMYttQULelMWv
	 /5KLSmhoCk/mxWae1JfMAHiLSb+9aASRT2yB893Oh3IC2qyT0rBZj3gQWldIUczhIARga
	 8gE2myXb2xTFL1CbXHGrsNIaxNzsmzDTTIOPw1PPbGGE9MKs9cRB3vx0TKz1cIbmB8Kyp
	 FiKGMsReoxySkhcLyymw+c8Cgd3Jod0bb4Uv0Y0Ydvm34B7CZ6bNk7g+uvmWA5sZ8dQ0L
	 NT8l2RTMDQTWbdxvyBWgzwLYhzmE50GZRElivdT5EM5wed2muk754ROsNyaeCcKmd/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Bn6i2Ez5;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55F5606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 20:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Bn6i2Ez5
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2676605a12.3
        for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 12:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797109079; x=1797713879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TsUmFY+pq4sRHSPdxs/aY8UURCGBUVmh7V2i9RoKhmc=;
        b=Bn6i2Ez5WMdSzYgLZ/Lt4NK/5VDR2icEiBGwN10mmsmJHh5BiLQ8wy7ZrmfMY06fSB
         pTvbzJV4cC0UEZdL5bczQ4a2kx1HzZiwu4G6bUZOFLuVAKT/OznDEXUHBKgJWG4HPaOa
         o17Z9zzGOpcgzMUxG1vtu3jNcuwJWcxxL+YkmcYyBWL4p4+oji782NYQckgU4lpfhXXs
         mz0OKZWgbfvpZcbxg7bJkMq0T71TYJZSYgR2YCrwZ84a7m671UWVjPG4/Nvf8JMPD3dO
         9quzWIjOwLYk2IJjIodLQr1cAFBG9OeJeTa/EHnhp0UT278zSVAsh1W+P6VU5PcpnDS7
         4qUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109079; x=1797713879;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TsUmFY+pq4sRHSPdxs/aY8UURCGBUVmh7V2i9RoKhmc=;
        b=Xy/whdCSSDrIcEMR4niajSf0oF0iOCFOBdXhSkIogKq/i/zsQasEpZjOz48b6ddT47
         8arlSRu2lIYtFFSwg34OKA10wzPu3xTGCY/uXKoE5BYDGb9OewUEag2tSzcRGZDDK4rN
         FYNtTyUn36yslW4Cshy4MdGRjwPl2VXOBfQ7757SqsiOutdFM9/vmgW/BFBaHYhd9uSQ
         mcTryyRZ9c3URP4Vz51LWjSE+Hrmo5rV0AkuZizd+Konr+Af6+SI4mQnHfsTlZiNvCaQ
         O/36lM4F/f+CdNc9plZuRb7F9t8B//bexxTN9tBVI/q1o57maJVaDpmPhTUEApz/82ZY
         0T4w==
X-Gm-Message-State: AB4q+uHrvv53wQ8i+zuS5R6xn73R9DwsPtmq8unCG+5vChEKCITF67Gj
	AdXtlB7AvY3z4PrtlmaO/UbT4EGu7g91QfBVek1McQl2azp5QdcklcUocicfvZ/DBYr8yKbCXyd
	d+YJTkcTYGg==
X-Gm-Gg: AZFdTZeus+3VZjWGOBBaxNsY/DamdNaQaiyuTlmHjqD1O2QAukko3AR8JicPnkaRv0I
	tqSFAZ7oqCYycCNB+PGbYPEje4xhl88tGPv8sgRIj09XgFSeYVfIbRkFevw8uF0M0GdTvxJQjBs
	6ujGifK48/Xzy+E/df87wYkS0JaMLtsZTxrjVRlScYVXjjhWHCdzJ82HMSx+ZcV9wNI9LSoqeub
	aQDGM/30sWCZQ+i1dGihcRs17TML6CcIx8ifTMYgXyWGnfVrfsdu2/LHFyl0BxnGgC3y+zI3Kvx
	vfCr8bd8y6FlFy/qT/igZoUDhVkUlwYMCyQYlomshi2OgVsyi4YtjOpSjMKRNuuTMRFTzCaSGZq
	gz3BXPt0C3uznaMyisx7D2nLedVzC1N9kpgk0kl7GZ8dYK10Q890HH6hFtrTaVa/BdWwlpGlWu0
	wIo8wjt9radZMjk9uaQYqKqP3qjSOBl8L29V/jRPpuo6dCU4/2O/dPFQaugorkRp7dhggExc7CX
	VL+s7GSyqkimmm0aXu5ZwxdmEcWkc0K9jFfLAt8cOeFceooO1acX9MX040VLHTUp6/sbzUKgIh3
	JCjXDwQxUCzreK7dRSJ59Q==
X-Received: by 2002:a05:6402:4596:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6c368878935mr1185618a12.5.1797109079087;
        Sat, 12 Dec 2026 12:57:59 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fee7dsm643834b3a.5.2026.12.12.12.57.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:57:56 -0800 (PST)
Message-ID: <13d20dca-9d8a-4656-90d8-7c3ad345d6aa@suse.com>
Date: Sun, 13 Dec 2026 07:27:48 +1030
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
Subject: Re: [PATCH v3] btrfs: end the repair when a repair read fails at
 submission
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
References: <V2_MSGID> <20261212184520.3529835-1-torsteine+linux@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261212184520.3529835-1-torsteine+linux@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/13 05:15, Torstein Eide 写道:
> generic/475 oopses in the first iteration with DUP data and metadata.
> 
> ### Reproduce
> 
>    MKFS_OPTIONS="-d dup -m dup" ./check generic/475
> 
> 1. dm-error fails all I/O, so a data read fails.
> 2. The csum lookup of its repair read needs a csum tree block.
> 3. That csum tree read fails too.
> 4. The kernel oopses at address 0.
> 
> ### Cause
> 
> A repair read has no end_io. Its completion goes through
> btrfs_check_read_bio() to btrfs_end_repair_bio().
> 
> But btrfs_submit_chunk() can fail before it sends the read. It then
> ends the bio with btrfs_bio_end_io(), which calls the NULL end_io:
> 
>   btrfs_check_read_bio()
>   | A read failed its csum or I/O.
>   |
>   \-repair_one_sector()
>     |
>     \-btrfs_submit_bbio()
>       | Repair read of the next mirror.
>       |
>       \-btrfs_submit_chunk()
>         |
>         |-btrfs_lookup_bio_sums()
>         | Returns -EIO, the csum tree read failed.
>         |
>         \-btrfs_bio_end_io()
>           |
>           \-bbio->end_io()
>             NULL, oops at address 0.
> 
> ### Fix
> 
> In btrfs_bio_end_io(), end a repair bio as a failed repair:
> 
> 1. The repair ends, and the original read gets the error.
> 2. The other mirrors are not tried. Their csum lookups read the same
>     csum tree, so they fail too.
> 
> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
> v3:
> - Go back to the v1 fix in btrfs_bio_end_io().  (Qu Wenruo)
> - Drop the cmpxchg() of v2

Why? that part is not related to my comment.

> 
> v2: https://lore.kernel.org/all/V2_MSGID/
> - Give the repair bio its own end_io, btrfs_repair_submit_failed(),
>    instead of a special case in btrfs_bio_end_io() (Qu Wenruo)
> - Set the error of the original bio with cmpxchg(), here and on the
>    "no mirror left" path (Sashiko)
> - Remove the reference to an unrelated patch
> 
> v1: https://lore.kernel.org/all/20261211183802.1112404-1-torsteine+linux@gmail.com/
> 
>   fs/btrfs/bio.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index 2e12a6d7e16f..40f27db13843 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -102,12 +102,23 @@ static struct btrfs_bio *btrfs_split_bio(struct btrfs_fs_info *fs_info,
>   	return bbio;
>   }
>   
> +static void btrfs_repair_done(struct btrfs_failed_bio *fbio);
> +
>   void btrfs_bio_end_io(struct btrfs_bio *bbio, blk_status_t status)
>   {
>   	/* Make sure we're already in task context. */
>   	ASSERT(in_task());
>   
>   	bbio->bio.bi_status = status;
> +
> +	if (bbio->bio.bi_pool == &btrfs_repair_bioset) {
> +		struct btrfs_failed_bio *fbio = bbio->private;
> +
> +		fbio->bbio->bio.bi_status = status;
> +		btrfs_repair_done(fbio);
> +		bio_put(&bbio->bio);
> +		return;
> +	}
>   	if (bbio->bio.bi_pool == &btrfs_clone_bioset) {
>   		struct btrfs_bio *orig_bbio = bbio->private;
>   
> 
> base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0

