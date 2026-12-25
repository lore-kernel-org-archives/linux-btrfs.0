Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228940;
	b=nKIuizo1uYtJRWN57D4lLrScnx9en7EtsLQKgwB2fVUW67TqF3qqrUMxMwmJ3xaIVWWw
	 iT5IF0K1Zf0T/ye1I980tjCLJoC1DSM+Cx+M88TSdyabM7XgcYcQW6OX3PqT93s6M5KEV
	 4YTFynk2vijTJSoMhA1faIt2GIwaCoMR5ldLneWB1YLiBGp6IeFN8IVqcZHwTqLLQOBJ8
	 qqlBBIBo8buI0jmtZ2g3zEjeB4W3Idj8OMrwYrDGp7ud5xpc6S21OkRxr3XN7SBzKbOWS
	 lqCIk4zUr41nmw9gBatgKmtQAAHX6iDGxv0hlWYOkxI/15Ht1Ls5buUkggp7dzsKaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=83Bmt3V4NZjIp8/EY/Q+SAT4cXZuDw02Uxjj+6qjejI=;
	b=FpTLYIrNQVf3t5F5NXLZlW0ZTcVgOnBp7WxFHLqlkaD66nbXaf1lq+i6W47eeYE62umu
	 L3HIaIfSeZb/MFvtW/THXlAUIy8/A3TKX7G5kenkHoaczRHNM+RxoiMna9o+ZSyfqCuwX
	 UkFnxzpcRdqzjY1uDKCHt8OPKSkdjwRcql/ikfvUr2CVs0CvN7dPcUrPiSOE00FbeQ8Tx
	 YLMBcCX87VMmVYotEyWi//U+M/ZDkEPq0S/XKbjBeZGEEVnmYhs7ayhyCbBoQG1TKWXSZ
	 8cfOmAM7vZm0AXvwxtebDbxVrXjcOC6Hdw9xMtg0w7ji+O99C81gg5Dzq6+4IU8TTyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cWZX7Bf4;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B29606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 20:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cWZX7Bf4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so25204595e9.3
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 12:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798228939; x=1798833739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=83Bmt3V4NZjIp8/EY/Q+SAT4cXZuDw02Uxjj+6qjejI=;
        b=cWZX7Bf4PS/IZdMrd8mk8f5hGmOm64KrxEfrUvDK7O5l/IKnAqBH1XMokYGtkKTV+6
         Ckl9cXxudP+muxYZfhmj+WedbYbgKuKdpyRoR4miFBMtmFlybj8fnsVwvXe93Vf7HWOO
         pEMtF7fV+RbjgYW+p5WNsWMzsnktG/zoiy3KS5ImU/aU4haFKT4FhgmOJ3D6KFWTAn44
         fZq4GB0QDYrpHzWDzTgYuUsKALCVIN74ELrhcbe+UmmxQB4bvHVwfdk8yBAZ6YPA6cq/
         4qOUl4TluuUFlEMnpNUuh/Mf2lV67CkbQC2ml5/JEDPjEoous2lV53AFwIaXpc11UFku
         nBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228939; x=1798833739;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83Bmt3V4NZjIp8/EY/Q+SAT4cXZuDw02Uxjj+6qjejI=;
        b=DNflRdRfvd9NI8Lr+01k2vPJLfXyF1J5vZJ77t3TdVGHuC7V219kZCB1QT0nEMsjoU
         K49Iqm7RhCt562bOAY9lRYgjcIhFBj6mGdYoQ1nEkxJUGtNwMO0TokahOj13F8Krfff5
         H1q031G19ftV+AAVspEpnYsXz067mtuikJu3aR6GPt4KhNqVYnAPI2CbEy7IYjmEMYJj
         Xf+1KHeVEZ4dyHJepE3WxuOowCzXUuthhAf/FXDz7LxMc0YBH74iAjtJoTf+Rl3H9NnW
         ikjPI7b7QqVURbv1lF8EY04UVYiARiwUv4q9qpx9ygW1vbpB8qIncVIM+3K+xV61horS
         /IWw==
X-Forwarded-Encrypted: i=1; AL+hErHeP2fwdO0iGaX6bPvT8yKEz0y70CRjNuj9Eg0dI2JiCi7KVjOdCdUgKqgUh8Y/g2Esxt/3xEzoQSCpdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI7I5/4Zw9NcI3IHYcNrFiGTjxcCE8Hw11fjhNZjTuQcjwmMC7
	CRqN2l0VgunE+PDagvqO4ZCnTZWRgG1nAS226MRP5Tupvn2BI10i1/Jdy+PJia/NKiz+9+Ur20/
	JeYbl2Zw=
X-Gm-Gg: AZFdTZdiN2ZfHJnMnzNop1gXbEVIM/ogtciLm8qa042Cz5Qo1BXOEtXtZtM34VOxCAy
	jQb2H2Z0hIBjXZuiJpIS611EBC76Fto1mXTbIFfbHGn/8lekfWmT95uN0q0X+OBlgnOdDOyY+KY
	mKNewJoFGHDP62C+RPikP3DAjR8/GcdawZY2CB4TU++wIufePozIm8KwvLQc4+EeYLhSnwXZ/qb
	oX/uEtDN487qtWzK673hMT3JeL0EnI+cGz8AIyopmsqBVWE6jgaPDg3JWytD6YDxdLPjKYW+QCr
	ik0ILDiFyBMKqDMqUDUElyI6mXD/3gMPnN3C+YQvsJu9UUYgKMIWyLmY/JmhJuvgjv3Iu0wM8cU
	RmoGM/lKd5ZtSvOtlUncy4kPtujTERL/qYzFYH/83ExXKYnog8ejjUHiyNzSrcSG2baYlWKc+Rm
	VDK/JnQ4bFtQIeNqLRDbKFhKJZGoe/v64FH2gwoJI1biYco2BvC6/uD9uYcyShpnQ2fLG/ryK7N
	kPTcPUU4jEOyuqO5AxSO4M5AjMxGcMjH2Dzns3/FUyHCGVcSggeVoNBpNrZ1D/x//1p2Uwx6eR4
	DvMpds4AEkg+0pVDXEn+7dYAkYOj97g98R+h7DNpZ2A=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr191708645e9.11.1798228938544;
        Fri, 25 Dec 2026 12:02:18 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm17839225ad.6.2026.12.25.12.02.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:02:17 -0800 (PST)
Message-ID: <de56a40f-14a2-4bf4-b963-80e42c07399a@suse.com>
Date: Sat, 26 Dec 2026 06:32:12 +1030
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
Subject: Re: [PATCH 3/3] btrfs: scrub: do not write P/Q in a read-only scrub
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
References: <20261225170154.784839-1-caberliner@gmail.com>
 <20261225170154.784839-4-caberliner@gmail.com>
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
In-Reply-To: <20261225170154.784839-4-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/26 03:31, Christoph Berliner 写道:
> finish_parity_scrub() writes the calculated P/Q whenever it does not match
> the one on disk. It does not know if the scrub is read-only, so "btrfs
> scrub start -r" writes to RAID56 devices, even if the filesystem is
> mounted read-only.
> 
> This can be reproduced with a corrupted P stripe ($pdev is the device with
> the P stripe of the file, $phys is the physical offset there):
> 
>    mkfs.btrfs -f -m raid1 -d raid5 $dev1 $dev2 $dev3
>    mount $dev1 $mnt
>    xfs_io -f -c "pwrite -S 0xaa 0 128K" $mnt/file
>    umount $mnt
>    xfs_io -c "pwrite -S 0xff $phys 64K" $pdev
>    md5sum $pdev
>    mount -o ro $dev1 $mnt
>    btrfs scrub start -Br $mnt
>    umount $mnt
>    md5sum $pdev			# must be the same, but it is not
> 
> Fix it by passing the read-only flag to the parity scrub rbio. P/Q is still
> read and compared, but no write is submitted. A mismatch is still not
> reported, as before.
> 
> Dev-replace never uses a read-only scrub, so P/Q is still written to the
> target device.
> 
> Fixes: 5a6ac9eacb49 ("Btrfs, raid56: support parity scrub on raid56")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>   fs/btrfs/raid56.c | 11 ++++++++++-
>   fs/btrfs/raid56.h |  3 ++-
>   fs/btrfs/scrub.c  |  3 ++-
>   3 files changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
> index 60f270c3a33..6b255e25737 100644
> --- a/fs/btrfs/raid56.c
> +++ b/fs/btrfs/raid56.c
> @@ -36,6 +36,9 @@
>    */
>   #define RBIO_CACHE_READY_BIT	3
>   
> +/* Set for a read-only parity scrub, P/Q is checked but never written. */
> +#define RBIO_READONLY_BIT	4
> +
>   #define RBIO_CACHE_SIZE 1024
>   
>   #define BTRFS_STRIPE_HASH_TABLE_BITS				11
> @@ -2517,7 +2520,8 @@ static void rmw_rbio_work_locked(struct work_struct *work)
>   struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
>   				struct btrfs_io_context *bioc,
>   				struct btrfs_device *scrub_dev,
> -				unsigned long *dbitmap, int stripe_nsectors)
> +				unsigned long *dbitmap, int stripe_nsectors,
> +				bool readonly)
>   {
>   	struct btrfs_fs_info *fs_info = bioc->fs_info;
>   	struct btrfs_raid_bio *rbio;
> @@ -2533,6 +2537,8 @@ struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
>   	 */
>   	ASSERT(!bio->bi_iter.bi_size);
>   	rbio->operation = BTRFS_RBIO_PARITY_SCRUB;
> +	if (readonly)
> +		set_bit(RBIO_READONLY_BIT, &rbio->flags);
>   
>   	/*
>   	 * After mapping bioc with BTRFS_MAP_WRITE, parities have been sorted
> @@ -2723,6 +2729,9 @@ static int finish_parity_scrub(struct btrfs_raid_bio *rbio)
>   		q_paddr = INVALID_PADDR;
>   	}
>   
> +	if (test_bit(RBIO_READONLY_BIT, &rbio->flags))
> +		goto submit_write;

This is definitely very confusing for humans.

You're checking READONLY bit, but then still jump to submit_write tag?

The code is fine, because the bio_list is still empty, so even we jump 
to that tag, there is nothing to submit.

But still it's very confusing. Can we just return 0 instead?

Otherwise it looks good me.

Thanks,
Qu

> +
>   	/*
>   	 * time to start writing.  Make bios for everything from the
>   	 * higher layers (the bio_list in our rbio) and our p/q.  Ignore
> diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
> index c86ffd65536..54dd3458187 100644
> --- a/fs/btrfs/raid56.h
> +++ b/fs/btrfs/raid56.h
> @@ -275,7 +275,8 @@ void raid56_parity_write(struct bio *bio, struct btrfs_io_context *bioc);
>   struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
>   				struct btrfs_io_context *bioc,
>   				struct btrfs_device *scrub_dev,
> -				unsigned long *dbitmap, int stripe_nsectors);
> +				unsigned long *dbitmap, int stripe_nsectors,
> +				bool readonly);
>   void raid56_parity_submit_scrub_rbio(struct btrfs_raid_bio *rbio);
>   
>   void raid56_parity_cache_data_folios(struct btrfs_raid_bio *rbio,
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index e1b26b16fa1..ac4338d5251 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -2235,7 +2235,8 @@ static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
>   	/* For RAID56 write there must be an @bioc allocated. */
>   	ASSERT(bioc);
>   	rbio = raid56_parity_alloc_scrub_rbio(&bio, bioc, scrub_dev, extent_bitmap,
> -				map->stripe_len >> fs_info->sectorsize_bits);
> +				map->stripe_len >> fs_info->sectorsize_bits,
> +				sctx->readonly);
>   	btrfs_put_bioc(bioc);
>   	if (!rbio) {
>   		ret = -ENOMEM;

