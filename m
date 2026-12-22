Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909329;
	b=JmAGzUKJLqGjReE1z1kdWYso5p5VtrU8buawHp5iZ/OnZjjLHMcBF5W6sf590dA4i/ON
	 Nhdjt7fi8sGFXThNjmqb5MVpyN1FuNWVq0uNRYMRKTjJo7pwiKYrsy/bMNbtkmhD7JGjx
	 m85BCbIM/UH/1vtK1xdKRHbNznMLERhDAqEnqpijq97C2KYhYeAEOSQDnjwFETqDJtB4V
	 y+hNqaYKEqWrnWCERwjfHM1Oy6TqvOPrU2c08ZgRIUQF9Aky5BaO6tzMOMsqiIGjGSthk
	 VwNzcBfeqGUoS++SQCVFRg/ieq3Xuhq20ko/seBBbjyh7TXh50QAv1iiasVlz5b3J5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kRJeIgHIer+L2kZEtYgk544guUhulSlNjP1JKp8Mj2E=;
	b=UmuzqDIxVJJmiLEkQGXmeLthIeBeAEloAl3U0YfzAtHVXc+TJudIlncp30euU5lyuF5v
	 ziQmXqqL/bejo/JNAtixWaJHmR+rNyvfxgHUtNTtNZv2tTIy5YW26J6fIt4TZHSQ4fSkq
	 oKlcbcivJ1UfsuKxrhPy7tnbuP4166LE48cmRm6U85APuqu5DdQqd+/EvsdGD+ofZZppC
	 tyY9Jpg8vy05aq6SxbhE1eA2hSSPe3un27B+rogYUIHvDn9xGmy0avjTvFQ2r/fGT8glt
	 zn1kogRFZ2gMbh0eXjlHu6rfhjW2E+hb7ajjusBj7THXTmOUN1AuREyIrsKhXYNw/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="E/u7avok";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73C0606A33A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 03:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73C0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=E/u7avok
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso2768445e9.1
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 19:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797909327; x=1798514127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRJeIgHIer+L2kZEtYgk544guUhulSlNjP1JKp8Mj2E=;
        b=E/u7avok2Xl16FWkPCQOq2ppQxEorTypbzVeUHZ0TZoDq92O736EoijXl/qeMdszeZ
         r46vLQnivYGcitVgPSmyWMAZAjz1PEqw/Qwf2NT5z4Czq0m7DXXBvl0wGwZPljk/rMiq
         DLXeeYRcuCb/ticNGoDHC7FCOozOctLAvLYCENbw3jgKlILZUbl6N3/5cVFQSSWCnHYC
         jqEUFDf2T0zc0MeUpzGu4mAPfJjhlDXu2f900FfrcXz8VcPikfbdV4k7hBSUhMx+YpYs
         5JaosORbsXsT+Bvy0h0rIUQNDXn8FwUDzwufZlflOpKQY2UaXAyUa4xd4PzRQ0AtRRTA
         jbng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909327; x=1798514127;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRJeIgHIer+L2kZEtYgk544guUhulSlNjP1JKp8Mj2E=;
        b=GHPl8kYTM1JoXBrt6ReP0BxqoGykDZ9gRO3sRc9cY8g752yiu0AThWBJuujg3JiPVM
         DUqU71q3ARCVkQSqLF1d19791nJkaGaagGZDG0cA9j7IVxdusXg5gRFiGPYZVJA9Ten9
         KEgmk4fQESXLq6i5w3uojACZCz0lnFhM3myLkdUj8QL2klLbtxUbo6CkU996/kr1NVQe
         Idd6sjd9h3gwRZz5ipwpV78Nrh1NeNjj00AkI4VofHJ+UHE7ouvaHTZInRUMHIZKiD3I
         qmKs7YqZk8GonMVkeiKZxJE9dxXmJhJmY0XrQfU45DkxKazOe76HDMYVQWon9Sq/zGt5
         VWLA==
X-Forwarded-Encrypted: i=1; AL+hErEl5l66VYHw1w9RFh1FEfbHtsBamOU09Jj2wV+fGPfiRvRTyJgaT63iGGJzJlDoazTyGnW+1hJUt7X2DQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZNf4qc7C6mWiXs2EsDS9c67yJhR3H4Pv/UPYv7/SUCCMOfaY
	yTDTsVf9dKqjB/gUphR+2KIngpoBtTSCwsrUJk15mIuw2a6UkSl061nkfYMnw9b5Nc4vn1zjeSz
	lqtqVwm4=
X-Gm-Gg: AZFdTZejWvxLPXrvEAMnfNes0VYpkJ1j6J4nB2osYEEMc5Yj/unwPoBwwzfWyaB4DJQ
	R2c+cB3X4mEC4CeaUGocK/FtBCPOwmpB7oA3OT001LvTrdfpid7ZHo/BcxKnZjwYqjU/JPW5zDL
	SSLrdiEk5ARv9ImKNnSF4o2eOfxAghUGNU4OnJjWWnsnDJMyoFiX/s0k7dF4ps6HNfPK6iVvDel
	6m7cq2EiFbnUD9Y//8LzMSlVgoiwAm0dhOSqHHv6XcOk9o75glAPv6Rs6atNDsoSwQNREOz1JrH
	jBvHbJXWzhBW0MPv1U6kpwbL8pTuF8t5sKvzJ3jjQJaesfKwn78DYK0Jfkn3V+Zg9XdFJ+ifuz1
	W1g67bub2yGMydqAfcUnbjsF0rVouh6OpdXmGDd8dSYdv7k9EBvYTY3ps0jzVTr04z7LcA+Gp5O
	kZzSj4VzYQCvvCu90wtyBfrRbur6KrlWeYoc60M005qRgckVNcir4SHeurtfAAB9IF6zBRED76H
	X0ud507+9Cqcw4k65oMv2LfdoKJUXs/OSi0dDFHk0JXuqbX1BN063gcCQrjJoBFeBzASoQM93Yd
	BWEZ1HbL7Gwv23zOivxIUKuajPmxrV2lS5mb57+B8AAA
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr10252925e9.34.1797909327115;
        Mon, 21 Dec 2026 19:15:27 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm5113882a91.4.2026.12.21.19.15.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 19:15:26 -0800 (PST)
Message-ID: <873c0eba-2484-4885-902f-15ae19171fc7@suse.com>
Date: Tue, 22 Dec 2026 13:45:21 +1030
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
Subject: Re: [PATCH v2 2/4] btrfs: defrag: reuse the extent map from the
 lookahead
To: peder.bergan@gmail.com, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
 <20261221-perf-btrfs-defrag-series-v2-2-af971d47c46c@gmail.com>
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
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-2-af971d47c46c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/22 07:51, Peder Bergan via B4 Relay 写道:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> When deciding whether to start a target, we look up the extent at
> the end of the current extent. The next iteration starts at that
> same offset. Dropping the map immediately can force a second tree
> search since defrag_get_extent() does not populate the map cache.
> 
> Pass the referenced map to the next iteration, including when it
> describes a hole. Run the usual eligibility checks on it and drop
> any unused reference when the scan ends. Keep the two passes
> independent so the locked scan still revalidates the targets.
> 
> For a 4 MiB file with alternating 4 KiB extents and holes this
> reduces defrag_lookup_extent() calls from 1536 to 1025.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
>   fs/btrfs/defrag.c | 56 ++++++++++++++++++++++++-------------------------------
>   1 file changed, 24 insertions(+), 32 deletions(-)
> 
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index 855f4b5ff17637..3dc3986cd01358 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -798,47 +798,26 @@ static u32 get_extent_max_capacity(const struct btrfs_fs_info *fs_info,
>   	return fs_info->max_extent_size;
>   }
>   
> -static bool defrag_check_next_extent(struct inode *inode, struct extent_map *em,
> -				     u32 extent_thresh, u64 newer_than, bool locked)
> +static bool defrag_check_next_extent(struct btrfs_fs_info *fs_info,
> +				     const struct extent_map *next,
> +				     u32 extent_thresh, u64 newer_than)
>   {
> -	struct btrfs_fs_info *fs_info = inode_to_fs_info(inode);
> -	struct extent_map *next;
> -	const u64 em_end = btrfs_extent_map_end(em);
> -	bool ret = false;
> -
> -	/* This is the last extent */
> -	if (em_end >= i_size_read(inode))
> -		return false;
> -
> -	/*
> -	 * Here we need to pass @newer_then when checking the next extent, or
> -	 * we will hit a case we mark current extent for defrag, but the next
> -	 * one will not be a target.
> -	 * This will just cause extra IO without really reducing the fragments.
> -	 */
> -	next = defrag_lookup_extent(inode, em_end, newer_than, locked);
>   	/* No more em or hole */
>   	if (!next || next->disk_bytenr >= EXTENT_MAP_LAST_BYTE)
> -		goto out;
> +		return false;
>   	if (next->flags & EXTENT_FLAG_PREALLOC)
> -		goto out;
> +		return false;
>   	/*
>   	 * If the next extent is at its max capacity, defragging current extent
>   	 * makes no sense, as the total number of extents won't change.
>   	 */
>   	if (next->len >= get_extent_max_capacity(fs_info, next))
> -		goto out;
> +		return false;
>   	/* Skip older extent */
>   	if (next->generation < newer_than)
> -		goto out;
> -	/* Also check extent size */
> -	if (next->len >= extent_thresh)
> -		goto out;
> +		return false;
>   
> -	ret = true;
> -out:
> -	btrfs_free_extent_map(next);
> -	return ret;
> +	return next->len < extent_thresh;
>   }
>   
>   /*
> @@ -952,6 +931,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   				  u64 *last_scanned_ret)
>   {
>   	struct btrfs_fs_info *fs_info = inode->root->fs_info;
> +	struct extent_map *next_em = NULL;
>   	bool last_is_target = false;
>   	u64 cur = start;
>   	int ret = 0;
> @@ -961,10 +941,14 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   		struct defrag_target_range *new;
>   		struct defrag_target_range *last;
>   		bool extend;
> +		u64 end;
>   		u64 range_len;
>   
>   		last_is_target = false;
> -		em = defrag_lookup_extent(&inode->vfs_inode, cur, newer_than, locked);
> +		em = next_em;
> +		next_em = NULL;
> +		if (!em)
> +			em = defrag_lookup_extent(&inode->vfs_inode, cur, newer_than, locked);
>   		if (!em)
>   			break;
>   
> @@ -1050,8 +1034,15 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   		if (extend || em->disk_bytenr == EXTENT_MAP_INLINE)
>   			goto add;
>   
> -		if (!defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
> -					      newer_than, locked))
> +		/*
> +		 * The next iteration starts at @end. Keep the reference
> +		 * even for a hole so we don't search the tree twice.
> +		 */

What's the point of the comment? Or is it placed at wrong location?

The only extent map that survive one iteration is next_em, which is only 
assigned later at defrag_lookup_extent(), not here.

> +		end = btrfs_extent_map_end(em);
> +		if (end >= i_size_read(&inode->vfs_inode))
> +			goto next;
> +		next_em = defrag_lookup_extent(&inode->vfs_inode, end, newer_than, locked);
> +		if (!defrag_check_next_extent(fs_info, next_em, extent_thresh, newer_than))
>   			goto next;
>   
>   add:
> @@ -1077,6 +1068,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   		cur = btrfs_extent_map_end(em);
>   		btrfs_free_extent_map(em);
>   	}
> +	btrfs_free_extent_map(next_em);
>   	if (ret < 0) {
>   		struct defrag_target_range *entry;
>   		struct defrag_target_range *tmp;
> 

