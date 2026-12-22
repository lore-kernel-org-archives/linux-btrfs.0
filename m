Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972088;
	b=RPKDDpG0iv9QCKbgAzEx33Qd/b1zrydiYlCehHlLqtQ4NcjUXuzAJnTS6BbOG2cri6gG
	 OVyh/taMv9kM8xaN4Oii+nka4Ji6GAbwYU1pKqJRV94WZuy+1rxHXpndAJMMGTVl56O7O
	 wQ/oOp0Sc04ZYvDAeEd9HHOjMXK2LFgt8u+8GZZ4Xo29QiPLH91dPnnyvSkIKWE4HO4EP
	 Su3OdCSok3gee47LB65aN8IUd47yIxkCwBXVLEeSMxHyvhOwPN1Bh5wmqhiaVGJqD/A7/
	 jVaNlehuZZzrGmupZNcNFkjupkpj0vczYU8dmCFTRftWASi/q0WQu3R020Yv+lR1ttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BuSSGNDcyu1HgXFUQzukGRU7LB1N+xWcgwYDQsagRbw=;
	b=S7mfkaHxAWV0MbqxHMNlmDXipljq/xJANoRoySBjmsy1SPWwh0mjD+mzIyitwBGSnxca
	 cgW+bWzvbzx/lnZJs0mBcZ/+9R7KGSBbPM6l/83OcbJ5AXqbaF7Lio3uJlUQ5xastPa2Z
	 rbunaZKDWykUfLIEkutYKVrffQ/qeB+qraMl+DHRrpKqqPrOOOttsrZ6OUZbeOqPHGZ9V
	 6QokyX0UI+s7ZDglqBUZIe/pCR0cRkNgxX9eMN+05gkFeGO8dhEmi1RG0AgaAYAOar5y3
	 npFQTD0k+iUW5rLMTa7XBxLs08R4YIZIyjHt+Aycqz3FBeIwOnBL3sMITd9sns4/vYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gw0Ga9bN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D00606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 20:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gw0Ga9bN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso938665f8f.3
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 12:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797972086; x=1798576886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuSSGNDcyu1HgXFUQzukGRU7LB1N+xWcgwYDQsagRbw=;
        b=gw0Ga9bNGD3oogBQ/DeEWy2oCZMF5Ad+eJ2j13lijqIeL4MR5uDbhJSciJnpWrQnda
         lcKaisAYS9m6iS5uWTz9QEco3KIOeGu6E4QbBHm4WVcnP+QTQfvmUrY0YPL1eVLgVJmW
         B4TgFOjP57Yat3UhrBeNf8wA+GiTACDNatK16vdAtY4iXPyyycSUiTZnk9WgbdpG4vDZ
         AfKT4MMbnSzsqATWKJkoYexYRJE8hfpayQgFTrDB5il9//rrYmKESvmIKvrfirYKmBuA
         mFdC+toSdoO4968BDofdYgAkr/azbiHvat30c7AM9Uo94dvTCfl0pXJ+WyDL1F36LfCk
         N3JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972086; x=1798576886;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuSSGNDcyu1HgXFUQzukGRU7LB1N+xWcgwYDQsagRbw=;
        b=OIKHd+5gsce8Lr4Wd8GK+B49wvAx1ssTpMMrSJUWr1LJIDWF+G9Bf4xRwxNfxlxH5O
         odLY+Cnrvv2771lwtCqJjHVXuoMwzhWY37JcmnyqSfMjo+SHke5EM6dWu/XK5CuQ7Evd
         FEnMIYasXtqmL6tHKOn+w9jaHOpuazEH9Yz0Ie2xpewyP1VWPRMqJgnPzkHhM90cKd89
         57ceFqeeom8Ype3tvpieGzObRZ38Deh8quVllqxWSZhCa8JjOrNDCPA5BloJsAmWeQSC
         Dq835MLypjMBLuV2M25wJ1yYh5Oyi6dJorzdnBPwcxRFl3NNC80Nbj2ClIRnf6BskE6+
         Y9Fw==
X-Gm-Message-State: AB4q+uF1/N7ua8VNW4WKur45ZNQEwlNis3o4HG7s59A/N4yrgrUZ55X+
	uibZuqYadKXNO2+LFuc1uMEUcdFaxiMOEYgkiC65tI3qVNEIuFQIeYud28FxNdINh74=
X-Gm-Gg: AZFdTZeMchMvyMGArr2yZt7hA8x4mggTTmADThpzdK2L+oe9YcD6lzRLWStBw2FAKnF
	ftmCjBVEVk4vgRJ+F/xF+g/kiiMmWjyaPkQS0E9xmkovlHuqOUfFN1E5lgZ5wTN/7c6QpURJR1m
	WOubW/EJq8qcVMy/oT4hE76gviRatGTf8zut3C4Oxul7y0RO/PY6gJZYj8pHnGxzPqMqYzlT4B2
	Yt5qpHpv4Q9WcLW5WMhwS7Cqa5LM3ZYNKpKXkmTpgeOnHty0SqRv4mSmdwymfBCPxPrl0aceijJ
	CXRACNgb3UnUuLl8AONEzsSkmBCTFHl9jn3vzi49yFggFNV81wcSiiFpHPuxCArC/VCOznLC/Xz
	YfFGjPqkHFY08NV4u9f22kMGP5kI/GQzICB3L/CHe5aCVnGeLL90rkLtDUAfb8jBp0UCfESbar4
	ih2nQqoZ55k1OBAw+jFebqykbqbsNfcqj3A3cw0AXb2O4eAC+SDUL9b46+b3P/dSaws32AUvJXm
	LUArHbyflhCYA3/441DGgZVzlQi7HzIpGCaawXd9Kxww5PyzhUblPPTCniMAfsF8DMlNjNFFIXS
	I1MIrguKXM9njuLiHZ1+tPA0hc5TJDt7m81xk+Gl/8k=
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr39683135e9.32.1797972086162;
        Tue, 22 Dec 2026 12:41:26 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm5709067a12.26.2026.12.22.12.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:41:25 -0800 (PST)
Message-ID: <61e37b3d-6ced-4f7f-abcb-47d61320d71f@suse.com>
Date: Wed, 23 Dec 2026 07:11:20 +1030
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
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Christoph Berliner <caberliner@gmail.com>
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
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
In-Reply-To: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/22 06:30, Torstein Eide 写道:
> Dev-replace copies only the sectors of a RAID56 data stripe that are
> covered by an extent. A data stripe without any extent is not copied
> at all. But P/Q on the other devices cover every sector of the full
> stripe, the free ones too.
> 
> After the replace, the free sectors on the target do not hold what the
> source held, and P/Q no longer match the data. When another device is
> lost later, its rebuild uses the stale sectors of the target, and live
> data in the same rows is rebuilt wrong.
> 
> For a dev-replace of a RAID56 chunk, copy the whole data stripe when
> any data stripe of its full stripe has an extent. A sector without an
> extent is written when it read without an IO error. A full stripe
> without any extent is still skipped, as its P/Q protect no data.
> 
> The cost is the read and write of the free sectors of full stripes
> that hold data. On a raid5 test that fills three devices, deletes three
> of every four files and replaces devid 1, 8 of 213 full stripes with
> extents had a wrong P before this change, and none after it. The writes
> to the target grew from 12 MiB to 13 MiB.
> 
> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
> Reported-by: Christoph Berliner <caberliner@gmail.com>
> Closes: https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gmail.com/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>

You should check Sashiko before sending future fixes.

In fact, your patch has several critical bugs, that can lead to data 
corruption:
https://sashiko.dev/#/patchset/20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com

> ---
> Tested in a VM with raid5 on three devices and raid6 on four. The
> sparse test (fill, delete three of every four files, replace devid 1,
> then check P/Q of every row and read every file with other devices
> missing) fails before this patch and passes after it.
> ---
>   fs/btrfs/scrub.c | 123 +++++++++++++++++++++++++++++++++++++++++++++++--------
>   1 file changed, 106 insertions(+), 17 deletions(-)
> 
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index bbe74af3506c..1039e7202280 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -1317,8 +1317,10 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
>   	int sector_nr;
>   
>   	for_each_set_bit(sector_nr, &write_bitmap, stripe->nr_sectors) {
> -		/* We should only writeback sectors covered by an extent. */
> -		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr));
> +		/* Only RAID56 dev-replace writes sectors without an extent. */
> +		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr) ||
> +		       (dev_replace &&
> +			(stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)));
>   
>   		/* Cannot merge with previous sector, submit the current one. */
>   		if (bbio && sector_nr && !test_bit(sector_nr - 1, &write_bitmap)) {
> @@ -1972,6 +1974,21 @@ static int flush_scrub_stripes(struct scrub_ctx *sctx)
>   			has_extent = scrub_bitmap_read_has_extent(stripe);
>   			error = scrub_bitmap_read_error(stripe);
>   			bitmap_andnot(&good, &has_extent, &error, stripe->nr_sectors);
> +			/*
> +			 * P/Q also cover the sectors without an extent, copy
> +			 * those that read without an IO error.
> +			 */
> +			if (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK) {
> +				unsigned long no_extent;
> +
> +				error = scrub_bitmap_read_io_error(stripe);
> +				bitmap_complement(&no_extent, &has_extent,
> +						  stripe->nr_sectors);
> +				bitmap_andnot(&no_extent, &no_extent, &error,
> +					      stripe->nr_sectors);
> +				bitmap_or(&good, &good, &no_extent,
> +					  stripe->nr_sectors);
> +			}
>   			scrub_write_sectors(sctx, stripe, good, true);
>   		}
>   	}
> @@ -1996,6 +2013,24 @@ static void raid56_scrub_wait_endio(struct bio *bio)
>   	complete(bio->bi_private);
>   }
>   
> +/* Add the filled stripe at @sctx->cur_stripe to the queue. */
> +static int queue_filled_stripe(struct scrub_ctx *sctx)
> +{
> +	sctx->cur_stripe++;
> +
> +	/* We filled one group, submit it. */
> +	if (sctx->cur_stripe % SCRUB_STRIPES_PER_GROUP == 0) {
> +		const int first_slot = sctx->cur_stripe - SCRUB_STRIPES_PER_GROUP;
> +
> +		submit_initial_group_read(sctx, first_slot, SCRUB_STRIPES_PER_GROUP);
> +	}
> +
> +	/* Last slot used, flush them all. */
> +	if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
> +		return flush_scrub_stripes(sctx);
> +	return 0;
> +}
> +
>   static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *bg,
>   			      struct btrfs_device *dev, int mirror_num,
>   			      u64 logical, u32 length, u64 physical,
> @@ -2022,19 +2057,7 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
>   	if (ret)
>   		return ret;
>   	*found_logical_ret = stripe->logical;
> -	sctx->cur_stripe++;
> -
> -	/* We filled one group, submit it. */
> -	if (sctx->cur_stripe % SCRUB_STRIPES_PER_GROUP == 0) {
> -		const int first_slot = sctx->cur_stripe - SCRUB_STRIPES_PER_GROUP;
> -
> -		submit_initial_group_read(sctx, first_slot, SCRUB_STRIPES_PER_GROUP);
> -	}
> -
> -	/* Last slot used, flush them all. */
> -	if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
> -		return flush_scrub_stripes(sctx);
> -	return 0;
> +	return queue_filled_stripe(sctx);
>   }
>   
>   /*
> @@ -2261,6 +2284,65 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
>   					  &extent_bitmap);
>   }
>   
> +/*
> + * Queue the data stripe at @logical of a RAID56 dev-replace.
> + *
> + * P/Q cover all sectors of the full stripe, also those without an extent.
> + * So copy the whole data stripe if any data stripe of the full stripe has an
> + * extent, else the target no longer matches P/Q.
> + */
> +static int queue_raid56_replace_stripe(struct scrub_ctx *sctx,
> +				       struct btrfs_block_group *bg,
> +				       struct btrfs_device *dev,
> +				       u64 logical, u64 physical,
> +				       u64 full_stripe_start,
> +				       u64 full_stripe_len)
> +{
> +	struct btrfs_fs_info *fs_info = sctx->fs_info;
> +	struct scrub_stripe *stripe;
> +	int ret;
> +
> +	ret = should_cancel_scrub(sctx);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (atomic_read(&fs_info->scrub_pause_req))
> +		scrub_blocked_if_needed(fs_info);
> +
> +	spin_lock(&bg->lock);
> +	if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
> +		spin_unlock(&bg->lock);
> +		return 0;
> +	}
> +	spin_unlock(&bg->lock);
> +
> +	/* The caller filling the last slot flushed them all. */
> +	ASSERT(sctx->cur_stripe < SCRUB_TOTAL_STRIPES);
> +
> +	stripe = &sctx->stripes[sctx->cur_stripe];
> +	scrub_reset_stripe(stripe);
> +	ret = scrub_find_fill_first_stripe(bg, &sctx->extent_path,
> +					   &sctx->csum_path, dev, physical, 1,
> +					   logical, BTRFS_STRIPE_LEN, stripe);
> +	if (ret < 0)
> +		return ret;
> +	if (ret > 0) {
> +		/* No extent in this data stripe, and the path is released. */
> +		ret = find_first_extent_item(btrfs_extent_root(fs_info, bg->start),
> +					     &sctx->extent_path, full_stripe_start,
> +					     full_stripe_len);
> +		if (ret)
> +			return ret < 0 ? ret : 0;
> +		stripe->logical = logical;
> +		stripe->physical = physical;
> +		stripe->dev = dev;
> +		stripe->bg = bg;
> +		stripe->mirror_num = 1;
> +		set_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state);
> +	}
> +	return queue_filled_stripe(sctx);
> +}
> +
>   /*
>    * Scrub one range which can only has simple mirror based profile.
>    * (Including all range in SINGLE/DUP/RAID1/RAID1C*, and each stripe in
> @@ -2523,8 +2605,15 @@ static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
>   		 * We can reuse scrub_simple_mirror() here, as the repair part
>   		 * is still based on @mirror_num.
>   		 */
> -		ret = scrub_simple_mirror(sctx, bg, logical, BTRFS_STRIPE_LEN,
> -					  scrub_dev, physical, 1);
> +		if (sctx->is_dev_replace)
> +			ret = queue_raid56_replace_stripe(sctx, bg, scrub_dev,
> +							  logical, physical,
> +							  stripe_logical + chunk_logical,
> +							  increment);
> +		else
> +			ret = scrub_simple_mirror(sctx, bg, logical,
> +						  BTRFS_STRIPE_LEN, scrub_dev,
> +						  physical, 1);
>   		if (ret < 0)
>   			goto out;
>   next:
> 
> ---
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
> change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
> 
> Best regards,
> --
> Torstein Eide <torsteine+linux@gmail.com>

