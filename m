Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156099;
	b=RHfs+uTgUIb7+OFiDTj1VGwvp45IvnW6rZwtrl+0f4bbN3WvHzHqUKfJhDc/J4NP2h7y
	 1wO6teCFkcGO+Mj3gzTMMC0VbFPeAAW7K58+GHSvzM80l1jmq0ulUlfeBFxGfclAQf8MN
	 ARcWR9Nx29gERCZEWSjmkAw1tdZFduS9WWKXRTV8EiDeac0icKIi0HSC+lE5a+oS8KlrW
	 b6L4rQhpoBP9Lo2D2/uNODox4TEwrepndDxzDkCZXs4u5fGeWbGXLaHyOFGUT7bnx/O7y
	 YO4MsE1crm/I/nNSUAKjqrq+WefKEvOYxYM4WDUPPLEB9c4evRYSo/HCTesf27YQIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hx8eEogQ6cravSv8bG+Hni4lVdvGbJFfPyK2AQqhXxU=;
	b=FwU4PJIPjdTj3PcPpOA5GAbGdhH+YN9rNHwbyVxyEsg06LH+Pj2h+5iwwG4R21V3oPcU
	 lLEjjk6gNGYFQ7+Oo7NQK+NIl+C/2N2ZNnFi19ZFf4CsMpCIYWBkpua3mNp6L5RXkHDdl
	 JRAvRhik+iEnbRDYUt0eDmhacdrxjjSx5agtt0pgeaHUb63SyBssvnWzPNgzdYVl3wNYR
	 c2jHQfWyYK1DdflJu0XtdrjpI8q8BkjdpMpXOqiQ2cNgCh0WLbvW/p1nndCgLaXQSZ/gj
	 GYEpPLYeXgWIToSgiJ8Wm2HyVYj4MZ7Gv1kso06RnjBRp7pGxygpJIVnRYqMQsqlOQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D6Bsin0N;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E307606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E307606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D6Bsin0N
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so21923345e9.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 15:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798156097; x=1798760897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hx8eEogQ6cravSv8bG+Hni4lVdvGbJFfPyK2AQqhXxU=;
        b=D6Bsin0NUFZI05Y2V0GcPz3dZiI1kXDY2kBPxTcnkgTFMONZiEIFmMjubb7DmwciJJ
         p2mr9d8Z6IOtEW20qV3WS3MlXiSEHEaSsz49yxB6owSKmsGBd77TntObQn56UbsJK2KP
         xzV2Rxq/+NcsTYI7Mc1Hqtd4iiWTnv6UO+tA7LG+edsTf0DimDjr/xsVV2YgQ4Ai7B1Z
         915246Mc7g9d8R2779Fd3FXdmLFtpbs0Pn4VJrGt+6VmLdEQse7HAhwvLQBI5bffRahw
         1/zOWkXDL+RtbSfbhO9aLGUPQVOebcJ+1hZF2TgIhDCOXw2+Cip99RzAtLFFiIrnN+4W
         k8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156097; x=1798760897;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hx8eEogQ6cravSv8bG+Hni4lVdvGbJFfPyK2AQqhXxU=;
        b=CUXsqDjn3vs3z7M2T3BJqOrPRaszxHp9xLduixqTjMfFLAEBAVilUq2FnW9iWXRH9X
         SXf4zh8Mhsfb3KU04EFaT/Rp6+AtB4CIwXvustHtRHsSB78UGF4OownNmIt/wsWd1fbk
         ohEQd/l4xhRF+wdmFBRU1PXxay6S7SVUccO0tAogA2L9OeQpfAqV99jf1FGeySeCuAZ3
         TCxZuNs7Gh1wxqRgLSqZIWZkzKuxWg82j4jSBQJ+ByGw4+kooWMAjnlH48Tx6K6dFRav
         gNMe9+nDhNwwUZFQqKZ+OsraAEI3npDmQBzeUJ59HwQH87kq5Ygndf9I28dMi/ZGiAKN
         OCuw==
X-Forwarded-Encrypted: i=1; AL+hErGoGkdRbVUIksi5o1dCNFv6S6W8xxI2JyqRoVTCQJXocxbhM7hv8J6bd4vARuTNju/twGQfkzOZ9J/hwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBBukEr2T9bCju/jv3mODTsaHBETRjuPGg+B3W+hV1FwexDHjx
	dvHbMW5kD6VAlaxsw5DvMTWhnE3AMyu3zeSKiUkQJQho0DiMvb6VgFYoAPb9/RBDGnQ=
X-Gm-Gg: AZFdTZeVOTlUo5IatTtRCHCTjnyriDuusoRTbTXKLlCM1aWmNg8yhtEdcTcT6T94myq
	ikVL3noJBIdxxcEs6hY/1kc8kw4QJSeCbHOukm+nfDMCRv6YQovng8LS7n/v+U5QrUGAXXrCzOs
	8a9GUbuMfPwiOnT3xQGZdU/YS6rAbWo53dZ7+poIcFqNk6xXIW+kyzJ0mrl97PSxY+JgkUIdhWf
	GbUo5xB6uU5w+uscPrQYPFT2FIoo6xFGF/z6wCwUKtEKbA9fKAYa7bhfVzQUz4v+Bp+EXrIhhKy
	baeFr0q7lEI+irEa96BmcVSx4XftLsfuTZ1vil5l9/WonPzkgvslA773tbyzP2iRrOwLV1Lh97f
	D5F4jee4ExSyKdv3Zpog76eKcncj3ZXxCUvWK700OuPp18EmwO2u5J6avden9Tg1W4Q3lP26PQU
	6g8AigVbro0DQPQGpNU8h85p4xpLLlm8nHJgZXGI5IESg8QeuqbxV/uO9dCZgGoUjisqcwumRrP
	6uhrOoVv0xRJktbr2YbCmTfD1q2gET/Zs8B1NWwKmjyRv7aWR32kKzLy7nXbjtv3pr0+G5ABwpt
	pen89CCaTDCK8JsOqAlXSAOGh6DOLXfQuV+f7ROoYfM=
X-Received: by 2002:a05:600c:4e91:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bdcf8bfc73mr159350065e9.32.1798156097387;
        Thu, 24 Dec 2026 15:48:17 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm25233284a91.1.2026.12.24.15.48.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 15:48:16 -0800 (PST)
Message-ID: <06b33c8a-4f98-4554-8bde-c35da207b3eb@suse.com>
Date: Fri, 25 Dec 2026 10:18:10 +1030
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
Subject: Re: [PATCH v3 4/5] btrfs: fix full stripe length of the first new
 raid56 block group
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-4-0eb557702f85@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-4-0eb557702f85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/25 00:03, Torstein Eide 写道:
> The first RAID56 block group of a filesystem gets a wrong full_stripe_len,
> for example when a balance converts the data to RAID5. The value stays
> wrong until the next mount.
> 
> create_chunk() sets the RAID56 incompat bit after it makes the block group.
> But btrfs_full_stripe_len() returns the sector size if the bit is not set:
> 
>    create_chunk()
>    |-btrfs_make_block_group()
>    | \-btrfs_create_block_group()
>    |   \-btrfs_full_stripe_len()
>    |     No RAID56 bit yet, returns the sector size.
>    |
>    \-check_raid56_incompat_flag()
>      Sets the RAID56 bit.
> 
> So far only the allocator uses full_stripe_len, to align allocations to
> full stripes. The next patch also uses it to find the extents of a full
> stripe, and would skip sectors which dev-replace has to copy.
> 
> Do not check the bit. The only caller runs once for each block group, and
> the chunk map is already there.
> 
> Setting the bit earlier is not safe. The removal of the last old RAID56
> block group could clear it again, before the new block group is in the list
> that clear_incompat_bg_bits() checks.
> 
> Fixes: b036f47996c5 ("btrfs: quit early if the fs has no RAID56 support for raid56 related checks")
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Although I think this patch should be put at the top of series, not in 
the middle of two related patches.

Thanks,
Qu

> ---
>   fs/btrfs/volumes.c | 3 ---
>   1 file changed, 3 deletions(-)
> 
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index b93fba0000c3..b66a6413d824 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -6605,9 +6605,6 @@ unsigned long btrfs_full_stripe_len(struct btrfs_fs_info *fs_info,
>   	struct btrfs_chunk_map *map;
>   	unsigned long len = fs_info->sectorsize;
>   
> -	if (!btrfs_fs_incompat(fs_info, RAID56))
> -		return len;
> -
>   	map = btrfs_get_chunk_map(fs_info, logical, len);
>   
>   	if (!WARN_ON(IS_ERR(map))) {
> 

