Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676328;
	b=OU3ZzZZQEDY3IuX0e7ZWppo9tyPtVfTo3+/hikE248diVQtCuslaZLGnLT8kxHqqgxsN
	 UUmu08yetLw9Pl5Z5A3VW6WuGotYOzlnn2OHnom6loe1OVY1IJ40cXpXSRbmOuIYl00Nu
	 wFW0HOeW24IojKwepE7yb4/FOrP9+m58y922lbdYmeq45gB0cLHLtZHjOB7qXVy5bgGIh
	 Vu2dUQQrlq5jhioBo6pGcg+tLZA8eTqyUGcGhut6tIozcmCqjxi5EPZIDbJWNCeqz1+rL
	 7z1M3g/n6QFm8XZMHTtdHxx8og0WGw/V1LiMivRW9r7FUn5hIV+ViFsl3NjDS+Z+BpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5RNacH4V9Kvyfa1RdFIgiFSXeiwyaSFV4VdFjssnwQQ=;
	b=BIZcok1iy0mD9jlT7EQUAOh8tXVKSUm1aIow98X4iZbaG0ANU8zQ5+YZbS0BOuGJD5YM
	 qc2J8tlZ3bI2n5GEJaWw4PsIbmJqPs+AiSFo0gxzG/7mE3wJIn2KLpv/yp7m92G/2Ryyk
	 Raci1b3qigR80q/3qmn9MO7fXObhrNKpprB7VGCUKD4n+FIS3BLKkgRJj+tjG/Db4jWpq
	 D76acHKH/y0p0CJX3g9Uj93PJxiuhVBb3IUQ2udJLSKudl5HAYhplL2AptJBT6UUSVD9U
	 Qiy9nlmNwWqJdHSSYlFvmTxPGgImobczPNE1neRLiqL5tpqLV5tMNkLPZbbZ5ahfinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gPy4lVKC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FBC606A336
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FBC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gPy4lVKC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so4717735a12.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 12:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796676326; x=1797281126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5RNacH4V9Kvyfa1RdFIgiFSXeiwyaSFV4VdFjssnwQQ=;
        b=gPy4lVKCSEmH2UYgCSBLT8M3sOfJ0UM8OqnL79bfUqEtFAYIwk/onehew3lW4DhN5b
         cGm/+4VwLTrJptqCgW8JTKsxPP0swuip6/B5nV36Rb/jsJMMas8S7lnskriR5xAWKnAe
         sx08D9EuuUlP2s33JLr9/uzrSY15F+baFCmFGmccyjlH+ZE41BTKg6J8mWT7jO/hJTes
         BLVnADtTRGBm6gSrqrUOWwMjTsubZd2dv6lbjLGCLVoHa5H5bBDaAfvqvU1Fc1dqPzpP
         MqUXnXSrFUdef2yTT7ZGmo5lM+R+G8LCfM6JY6BaU1u9i4ZYptKcQ6wXy1L/ezemMxMI
         olaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676326; x=1797281126;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RNacH4V9Kvyfa1RdFIgiFSXeiwyaSFV4VdFjssnwQQ=;
        b=bmzcyIs3O5vdqRpAtdN9OKccSTdBCN0SnkdTAkK7Ru8ZE0yD78n92RcazDpG92/bSP
         8+T2+ddP+J+a+rs7np6Pl5Q98OsokvLyIOufQzOHuvHO3hyrh6COT8ofEX1O3Y+Z4pcf
         RrHSs2rJ3VB//g/ht3YhXcAfS1/lwWsk3yXY9pcgTWCE9lYklLrOJtELAV6MxhUAsJJO
         4k7BY6gvIP3qX/Bfuch1PIM/7P0QYmMRFRuBGNYDq+5Cz7xrcEna8JRh1ujU7WzpRTkE
         t1cTxEN0Zde8s7aO6b3NJCFKXjNM/od/CzQlUnZJtiRJGOanoUeO87j1jyml1q0CGNnV
         xgMQ==
X-Forwarded-Encrypted: i=1; AL+hErGsO9of7JJkQ7DMA+u8n5TdGFIxpu/hvwZxixqAOouI46PGUjVdgs+fdSTXL4hHx7yLXTli7MnAeOXy3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEusBRTigkTrWoWgiYvp0iYZuO3tNrwv4O8ScLkyhV49ViRkt64
	SNllUU5Q6TLV4WR0XdbBM82Nw7F4wdoGaWKqiUMhxnbc53S/boUxxzCfx8Ig6gi5V8E=
X-Gm-Gg: AZFdTZcNaATGOZzuydu7jcUtv4OgV9U/aqDpRDcMqxpRlF0oFeTOCYWWpgoV0mXF2Dy
	Wo+tcPkQRKyOt8AbEhjtQETodM8KqQuLbC2wOeS0ymGNI1pO3oIZrowY/XUnPg4GsiKtLDjEqrh
	+PkcWh1e3Jcii/jidAMLSDL22gsxshd2a8lHa2Z+GaldsbthqMkxQDydagus3PTCvK/sOQy4jN6
	l6x4U2rqqkiaQWypqRBZfj8ulyAGqLrWUdDYigqF1pbjb6HvS9Gh7b8kPI+alcTLW/sEoi9x0DF
	AODU941HDQ5nI0zTjWC1qVndR/FUd6LTdBXa7K2/7229/bIwa4yO+ic6/Kp+sv5NfedJxjTPvbC
	eVNtMZfulFYI03lLVXi9i7usV9i3seFo1A9qmnD0F4JyI76OaYTaj8Deuy8u4enzKjU/Ft8XUwR
	UuBZRCtjbhwx7IsrH03Hx1wbZArAdtfF67HFWIlP1S8lm1u5whyACtTCbi/d8wg9yGZUim7k4MD
	lCaCyk3MjXSrBck6n3lf3o6jU3QhrvP/dhWJKltxcnRUabs1vrau+d+eKXg/ZFQNPfvgSw4wjSZ
	yUlSnwlbQCIENGuhgHi9
X-Received: by 2002:a05:6402:c88e:20b0:6bb:2049:ca80 with SMTP id 4fb4d7f45d1cf-6bd06cf511dmr2341489a12.25.1796676326005;
        Mon, 07 Dec 2026 12:45:26 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm89714a91.0.2026.12.07.12.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:45:24 -0800 (PST)
Message-ID: <3b02a58f-7c99-46cd-82b0-4a6fb054b134@suse.com>
Date: Tue, 8 Dec 2026 07:15:17 +1030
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
Subject: Re: [PATCH] btrfs: fix out-of-bounds bioc write during dev-replace
To: Piyus Kedia <piyus@iiitd.ac.in>, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
 Kapil Vaswani <kapil@presceralabs.ai>
References: <20261207140632.2586581-1-piyus@iiitd.ac.in>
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
In-Reply-To: <20261207140632.2586581-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/8 00:36, Piyus Kedia 写道:
> Since commit 1faf3885067d ("btrfs: use an efficient way to represent
> source of duplicated stripes") btrfs_map_block() gives the bioc room for
> only 2 extra stripes while a replace is running, and
> handle_ops_on_dev_replace() adds one for every stripe on the source
> device.  A valid chunk has at most 2 stripes on one device (DUP), but
> nothing checks that when the chunk tree is read.  With a crafted image
> whose RAID5 data chunk has all 3 stripes on devid 1, replacing devid 1
> writes the third extra stripe past the end of the bioc:
> 
>    BUG: KASAN: slab-out-of-bounds in btrfs_map_block+0x1017/0x1d50
>    Write of size 8 at addr ffff888044fedd00 by task x/9446
>     handle_ops_on_dev_replace (fs/btrfs/volumes.c:6977)
>     btrfs_map_block (fs/btrfs/volumes.c:7466)
>     scrub_raid56_cached_parity (fs/btrfs/scrub.c:2100)
>     scrub_raid56_parity_stripe (fs/btrfs/scrub.c:2260)
>     btrfs_scrub_dev (fs/btrfs/scrub.c:3170)
>     btrfs_dev_replace_start (fs/btrfs/dev-replace.c:715)
> 
> The ASSERT(nr_extra_stripes <= 2) comes after the write and is compiled
> out without CONFIG_BTRFS_ASSERT.  Mounting the image and the ioctl need
> CAP_SYS_ADMIN.
> 
> Check the count before adding an extra stripe and fail the mapping with
> -EUCLEAN; BTRFS_IOC_DEV_REPLACE then fails with EUCLEAN.

Stop doing stupid ad-hoc fixes.

Do it properly in tree-checker.

> 
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
> 
> Fixes: 1faf3885067d ("btrfs: use an efficient way to represent source of duplicated stripes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested with KASAN on d70570cf8003 (fs/btrfs identical to mainline
> c3500c5ef648; the patch also applies to next-20261204): replacing devid 1
> on the image hit this in 3 of 3 runs before, 0 of 6 after, where the
> ioctl fails with EUCLEAN; a DUP chunk replaces as before.  Reproducer
> available on request.
> 
>   fs/btrfs/volumes.c | 31 +++++++++++++++++++++++--------
>   1 file changed, 23 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index d297acfcf2fa..a8bbc146a5dd 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -6935,10 +6935,10 @@ static bool is_block_group_to_copy(struct btrfs_fs_info *fs_info, u64 logical)
>   	return ret;
>   }
>   
> -static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
> -				      struct btrfs_dev_replace *dev_replace,
> -				      u64 logical,
> -				      struct btrfs_io_geometry *io_geom)
> +static int handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
> +				     struct btrfs_dev_replace *dev_replace,
> +				     u64 logical,
> +				     struct btrfs_io_geometry *io_geom)
>   {
>   	u64 srcdev_devid = dev_replace->srcdev->devid;
>   	/*
> @@ -6955,7 +6955,7 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
>   	 * the dev-replace process. We can avoid cloning IO here.
>   	 */
>   	if (is_block_group_to_copy(dev_replace->srcdev->fs_info, logical))
> -		return;
> +		return 0;
>   
>   	/*
>   	 * Duplicate the write operations while the dev-replace procedure is
> @@ -6974,6 +6974,17 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
>   		if (old->dev->devid != srcdev_devid)
>   			continue;
>   
> +		/*
> +		 * btrfs_map_block() allocated room for 2 extra stripes, the most
> +		 * a valid chunk (DUP) can have on one device.
> +		 */
> +		if (unlikely(nr_extra_stripes == 2)) {
> +			btrfs_err_rl(dev_replace->srcdev->fs_info,
> +				     "too many stripes on replace source devid %llu, logical %llu",
> +				     srcdev_devid, logical);
> +			return -EUCLEAN;
> +		}
> +
>   		new->physical = old->physical;
>   		new->dev = dev_replace->tgtdev;
>   		if (bioc->map_type & BTRFS_BLOCK_GROUP_RAID56_MASK)
> @@ -6981,8 +6992,6 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
>   		nr_extra_stripes++;
>   	}
>   
> -	/* We can only have at most 2 extra nr_stripes (for DUP). */
> -	ASSERT(nr_extra_stripes <= 2, "nr_extra_stripes=%d", nr_extra_stripes);
>   	/*
>   	 * For GET_READ_MIRRORS, we can only return at most 1 extra stripe for
>   	 * replace.
> @@ -7010,6 +7019,7 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
>   	io_geom->num_stripes = num_stripes + nr_extra_stripes;
>   	io_geom->max_errors = max_errors + nr_extra_stripes;
>   	bioc->replace_nr_stripes = nr_extra_stripes;
> +	return 0;
>   }
>   
>   static u64 btrfs_max_io_len(struct btrfs_chunk_map *map, u64 offset,
> @@ -7463,7 +7473,12 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   
>   	if (dev_replace_is_ongoing && dev_replace->tgtdev != NULL &&
>   	    op != BTRFS_MAP_READ) {
> -		handle_ops_on_dev_replace(bioc, dev_replace, logical, &io_geom);
> +		ret = handle_ops_on_dev_replace(bioc, dev_replace, logical, &io_geom);
> +		if (ret) {
> +			*bioc_ret = NULL;
> +			btrfs_put_bioc(bioc);
> +			goto out;
> +		}
>   	}
>   
>   	*bioc_ret = bioc;

