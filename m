Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907360;
	b=aOXhJmyPCZLtBblFoO6FQTBad63Xcq73AP1VHKwRe1iAj0pKmpQXg3xwuRlnO/byXzd0
	 tkIc5+xbCmld56hYYmxQF2W4Of8QiVBag3HDUDYd3Zx9LhlpcPg5DYruZheec8Kh594mH
	 ls/hI1OZFsRbjG2U9HDGLSWvvua1FLffQT6O98Y026esR+et8lRvzw5n3+cCz8vys7xd1
	 2YzG9mPoca72vLIq3ER4Jx7DUNGwm1qDiCgQrVJ+ORtup2QEdu7scp36Uk8/UgVxVysXw
	 YLiw/mO365var5eQ8+DMkIYL0cA7pRWCpfWsJ6EqxJ2Zg9l/B6RzfyMlRN35k378hxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6SeMoGlKd00ItfBjESZCPiLfd4hVNHzLZztQZnLz3bo=;
	b=h74GmJJE6TrYXeLmjYRRrA4y1C19OWs+SReXob9c92KrbFc1HEdrOxRuPU5gEMEGPumS
	 e8clKXa747V3OiZYdqq8X8KLhGoeOvh0Ns9QbdwOk5BIQ7onOXtGSXMT62zmTQmIuC5xR
	 /9MFHXDlHIhZUakKtMMs2PpKY17olXByp6jzrZxX9PsF9XVieyd9TOEu96jel7l6vHOHO
	 J/qLc9AgdcV2QEKQ+Dy3P8Ty6HJba/dSu6btAtQmJ3cITWX8XMq7ypxA5nPRG4p0mXEn+
	 M98HZYpcyGFFXTbIw6riJVt6arMsXtKwZd5pZCGkRoSILh5NaB9hMKUpcCf9xFeFSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QoyXFpxa;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E9F606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 02:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QoyXFpxa
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef23c94113so468179f8f.1
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 18:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797907358; x=1798512158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SeMoGlKd00ItfBjESZCPiLfd4hVNHzLZztQZnLz3bo=;
        b=QoyXFpxaFxSjbUo3490q4lGv9YdeNwkT29MZUsUo31stsfNQzFRyRDSDARVz1BMEpd
         QBA0FNjZtC/hNGhVYk50vQpAvdluN/8cZqt4zsKvJ4lESQZLXzR5fG9ne0e1PUUSG8UT
         cBDUhNZOS3InrzcxPqL+FQgPEFWVg8DOWbZBOEpkzp0+zpZNKm6n1HMLfoK8ODrtwP/u
         NzERJBdERKtwghB4+DU6rn22gMXkj4FjTtOCQUhunwMbGH29r2GnyNcPWV+jD5wfla32
         MT0hnRCE0cuCX+eGcY87sRTSGBjjQnG55yCyJJiCxGTb0tmvdw8MrtCVNqDfaSBFOlm6
         PzPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907358; x=1798512158;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SeMoGlKd00ItfBjESZCPiLfd4hVNHzLZztQZnLz3bo=;
        b=Zm9Uld5iLPv13AdnvinIwraj8FdZ0rZfan/zHMRWBEUmqCyT5Ey9TqhXuaLceklPv4
         AAX/HhlYSSAJJdoPp+w8pQqPY/CHmw9wZ4QIzQucS51txpJahV6bFP/976BKmllTh7BL
         BUhNRhspIxVztPkswmlzXsxN1oGM7FY/RLTI8KGEXnj4XABj/IcbYUXOSEKG4uAFsES/
         wX0ducZva49BC4jnjV2kdvNUcbtL00Xcc/nNKAFz4YS6j0OLBC1+rho6loVnbqwbrrWU
         q1ILqtOukIrjarj/Krr6oBkY4kt1TZmOmRw9FNPbnrmIw//zt4LqY5IejV2MKr7DXtbg
         v8wA==
X-Forwarded-Encrypted: i=1; AL+hErHsg9bhHj1De6MsDSU8DajH7ozLpnnpvYVziAeWEXyw5cE7iZVuhCTnyJNkCE/31lls3TKRAyqZkATkig==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkNx8z+zf/y0ia2MV8vJUYVKOipOdfOQ+BX7a7mYfDmfUi/Myv
	g1QErIKlHtkW9HuYqAWe/+eARzfn7IkcaovkZb9rn/GMbtPqndh/NH+Aer76yFL0ryY=
X-Gm-Gg: AZFdTZfo4FPS39Eh4trJT+ZCGYl5kLFE6lg+7I9y3BMCJjg0YtlFTaRtIBJydU3ZOvr
	RrFhJF4qITJyXatP1CgEy7tHCkVyyIFlGjW2ksUWn5n8mwK6FVhPyd0V5/HmwQ1VBDjrwDj9zyd
	ql5J/8pMEF7AuEOBCYPOqpsSwPosb3EvtP3K+uOJYmmMoRgFgswRsXQBEFFirs7SYf4S368QopT
	hSKte3oJzPr6vQpS74SK5nrS/2OAvO05ZaCYuTsjH5AfBhLSHlm7M5MPVE5PnsWTTUi3t/l4jC3
	vFpHXIvWcMefztSh0Y5nXxk9nuaTv1HNY066rP5v2keQG0R/t/M8u2doAp5pPGoH+Ufp5rnfY0j
	KVCfkieimjqvzOf8FHdh/M4QEizxwCKk+QX/YetO7l+pP55saBEi9/y3jD6/1aSo4P5KVfZlQ8b
	6SOkMM9BKodixehkSf8xe2VkiwXuBZWchyBMROBR+LNh/z9L7W/tDfdK/fQxsgfOTKm5OhfaOwj
	XtX/zED/dU/23MDRxwjZjRnm3/HrbkIBqA8IZgBm9NUX3V858BHqm2hRsmJ3H9yWo/lZDAbjg/S
	+TspvWPrbFaksql+t78aWkR1T3q9LaxGW4W/B0gsnqM=
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr23029865e9.12.1797907357879;
        Mon, 21 Dec 2026 18:42:37 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm9601130a91.1.2026.12.21.18.42.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:42:36 -0800 (PST)
Message-ID: <1f03d798-d644-45b2-b916-fb901d283c0d@suse.com>
Date: Tue, 22 Dec 2026 13:12:32 +1030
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
Subject: Re: [PATCH v2 1/4] btrfs: defrag: skip the next extent lookup when
 extending a target
To: peder.bergan@gmail.com, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
 <20261221-perf-btrfs-defrag-series-v2-1-af971d47c46c@gmail.com>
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
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-1-af971d47c46c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/22 07:51, Peder Bergan via B4 Relay 写道:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> When collecting defrag targets we look up the next extent to check
> whether it can be merged with the current one. On an extent map
> cache miss this can require a tree search. The result does not
> matter if the current extent can extend the previous target.
> 
> Remember whether the previous target ends at the current offset.
> After the size checks, go straight to adding the extent if it
> extends that target. Keep the early jump for compression, which
> bypasses both the size and mergeability checks.

I don't think this is really worthy a mention in the commit message.

It's the typical LLM overreaction to any review comment.

> 
> On a 4 MiB file with 1024 adjacent 4 KiB file extents, tracing a
> defrag shows 2080 calls to defrag_lookup_extent() instead of 4094
> across both passes. With alternating 4 KiB extents and holes the
> count stays at 1536.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
>   fs/btrfs/defrag.c | 54 ++++++++++++++++--------------------------------------
>   1 file changed, 16 insertions(+), 38 deletions(-)
> 
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index 32d4975874f2dd..855f4b5ff17637 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -959,7 +959,8 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   	while (cur < start + len) {
>   		struct extent_map *em;
>   		struct defrag_target_range *new;
> -		bool next_mergeable = true;
> +		struct defrag_target_range *last;
> +		bool extend;
>   		u64 range_len;
>   
>   		last_is_target = false;
> @@ -1019,6 +1020,10 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   						EXTENT_DELALLOC))
>   			goto next;
>   
> +		last = list_last_entry_or_null(target_list, struct defrag_target_range, list);
> +		ASSERT(!last || last->start + last->len <= cur);
> +		extend = last && last->start + last->len == cur;
> +
>   		/*
>   		 * For do_compress case, we want to compress all valid file
>   		 * extents, thus no @extent_thresh or mergeable check.
> @@ -1038,50 +1043,23 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   			goto next;
>   
>   		/*
> -		 * Normally there are no more extents after an inline one, thus
> -		 * @next_mergeable will normally be false and not defragged.
> -		 * So if an inline extent passed all above checks, just add it
> -		 * for defrag, and be converted to regular extents.
> +		 * An inline extent can be converted on its own. If we can
> +		 * extend the last target, we can also avoid looking up the
> +		 * next extent, which may require a tree search.
>   		 */
> -		if (em->disk_bytenr == EXTENT_MAP_INLINE)
> +		if (extend || em->disk_bytenr == EXTENT_MAP_INLINE)

This is never going to be true.

Inlined extents always start at file offset 0, so @extent should never 
be true, and your comment is not correct either.

>   			goto add;
>   
> -		next_mergeable = defrag_check_next_extent(&inode->vfs_inode, em,
> -						extent_thresh, newer_than, locked);
> -		if (!next_mergeable) {
> -			struct defrag_target_range *last;
> -
> -			/* Empty target list, no way to merge with last entry */
> -			if (list_empty(target_list))
> -				goto next;
> -			last = list_last_entry(target_list,
> -					       struct defrag_target_range, list);
> -			/* Not mergeable with last entry */
> -			if (last->start + last->len != cur)
> -				goto next;
> -
> -			/* Mergeable, fall through to add it to @target_list. */
> -		}
> +		if (!defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
> +					      newer_than, locked))
> +			goto next;
>   
>   add:
>   		last_is_target = true;
>   		range_len = min(btrfs_extent_map_end(em), start + len) - cur;
> -		/*
> -		 * This one is a good target, check if it can be merged into
> -		 * last range of the target list.
> -		 */
> -		if (!list_empty(target_list)) {
> -			struct defrag_target_range *last;
> -
> -			last = list_last_entry(target_list,
> -					       struct defrag_target_range, list);
> -			ASSERT(last->start + last->len <= cur);
> -			if (last->start + last->len == cur) {
> -				/* Mergeable, enlarge the last entry */
> -				last->len += range_len;
> -				goto next;
> -			}
> -			/* Fall through to allocate a new entry */
> +		if (extend) {
> +			last->len += range_len;
> +			goto next;
>   		}
>   
>   		/* Allocate new defrag_target_range */
> 

