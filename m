Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820634;
	b=oLiPBmgvq/BKLOJpbVyCrMfjV8pJIsiMF6DPJaMlNXYzfYKzl1f4BlAIqpPpbNZl/LyI
	 CyBMbWHtbQ24UOf92GKx/T5wZRYajBymDxobglUgezrWrbRbG/KhVkWYTQLSMokuk0Xx9
	 krkQie4NJnOE/zAR6NcGy9D+m/WTeCMj67pOK5oBx0o+L+G+MGH/f/qHtYwk6QFTAt7Sd
	 pyWu8UX0BpcEwTITi661ptXJeBgJ1xVUxOiHLGeql4SfbBp6/vCIaxX7eh50EXLnTL27p
	 e1MDRKRCcTVcHuBxbi+fjlw5a/jFEt51lEH7lgsLIj+RwtJJ5zZCfX8jDqTGVpq9kGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WkyjsQTIZTkAw0VVHEUnMA719xNLnsHqQBGPiYdRnQY=;
	b=1QfcMw0Z3q4QxX0jIkQL8x2cjRprUhgPjZJka9ao9OtruPhQ/0eDSzSsBxgJtirrWQDx
	 WL54lnARQqiNj88ArVKpgc9JollvwjhJDEP88H69rFN1fKpRPjZH9qhGeeEqjZetQ+6pd
	 EX/0yfKTMFEq51igRnn2RYRdZcSuF7bCv5z3H+fgDhWcUq1wHqbT3AizkDCycqOOuZdil
	 F/kSjEOcSFLN8fmtuhb0x1nhQxzlMmGdqoWuA1IyVyHc+GnurwUMz7FioKZpZ8LA1iSoS
	 xESUKR5Rt4YnyZwibLjaX85akxCiQqJ9atewZyvxlONOHQliTwq3PmmKloxB0XpdJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PPjHXtjl;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B1A606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 02:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PPjHXtjl
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so32402505e9.3
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 18:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797820632; x=1798425432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WkyjsQTIZTkAw0VVHEUnMA719xNLnsHqQBGPiYdRnQY=;
        b=PPjHXtjls2l+kgWciPIMUoOd5995xyTKc2zbKXMknapKEMyKLbqi1LZxPEIu2jSDZh
         jYjSXgORbJmqkpew80Z52hybKYFOtDCfD07XqqsEm5vri3Kb/9Fmcelc76QiioxuOpg/
         lYC3E7nOGzpZNaMjmUsLFPCCsOm6JTdDbMSomGNbwo0sflPSpVTegXHKJmT9VcQdEn25
         k6/Ctitw03SYxCeH9SwfN7jIr+neDt58w/TNwFmELvm1NfLA+ko29SOTHC0YsXvuQC4n
         Prm0GyDkA3nE8B0qLlL2uAAZWvSVG+YhhXYQRC6TQApLX5zX1WKL3nuXO85iXB9XhgJj
         wf+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820632; x=1798425432;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WkyjsQTIZTkAw0VVHEUnMA719xNLnsHqQBGPiYdRnQY=;
        b=2V5yTtqCPhXoxOY9EJxCL1cNV8LE8eUKYjuWC8zbcQZZrhKuEK8q5u1MZXv3uOwuH4
         E0SUp+wCjnOnT1Mz5aOpSfqgerrEB/mMKu9wEqRZ5fyMPlL2xEw2q5iuANVToDxdTYcw
         Q4VFG4/puzwK0IWGpEcrzlBElQvoJNOey0k6vHjapTCWrx5eTvxxAqcjlVnaOFxX6n5h
         1vj/d4eR7MgtxXgkFdM2GqU0vBLRF0i3hfzY7Py3zxA41R5PTvuoj57HR2E9l6jhyL1V
         32qlBMaHDV5jx1H4TqZVaNO7UvTHGTts6Q0YK3DjTNrkwO5Ewi7VDvPOyydliOlv9W8v
         oNig==
X-Gm-Message-State: AB4q+uGbKGEy9f2OYLSQhAXx7eaf/P7rD/rKvtzpjoPx81Y4+I+SI12J
	UbvVhFl1KpQw6DBaN8y0YnZnEPJ9L4+1YWeCkZ7NeK1GEgPdDfOUhCV6Z+Qs7CLHcYI5SE3hzAX
	beI4n2RQ=
X-Gm-Gg: AZFdTZdYSFo9BHt2TGxi8oRsvYpUvWf73wcMIrBgso7/XsWW6AjBPSHW/wtzvML9BX+
	nDyA016ots7kS3X0i7Oekc3oHeHkiwgbtlAYD4N0V8wPFqP459IREu0EAacu3nkdVl38PIPKgQT
	4XPNGe32+iH8YlsSmP++dC32HyxveXwLMrcZUOOWz3e2RGU9QflRiOvaLsRsETtkOFZnlKgB+Gk
	7U7DZ/auzcyDu2MIFq3qKLMtYhC4aueIL+ZPAmk6XJXQxCrhuBHcatpdCcyw1iNMLFz/7mOoMpc
	LdmuGzmupQ+cs3DNtTrVZvU9vXbS6vyBXt6+mCpKYRuPQK/1EQ11lnII0uFY98Rs2aV6wagT+jy
	lZSFfGD8SE+cNZ3BTmL8ff7Ol346xcPVvC4lKY1bkJuliOZ1GqTkuEBL8pJ0iXYCsWmphbGOLHi
	i0gsWexI8c0xuUwOyfFKAj7rXgjDkXv+hC/r/YrQatMlCMyVkKPnGbQJmcXQRkPt9CzPuTNv79f
	oPyIVTGTg0FJnzZkwN7hlqMK62PgzxygufIddE5EDt1VMhKB86DTXVyY486Laq7Ax+e8Xkft0Q9
	GJniTybH+nDWV9/IPeYWeEsHgBEHQTZNyBXNcbc5Wnc=
X-Received: by 2002:a05:600c:3b86:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdc422cadfmr12358355e9.31.1797820631973;
        Sun, 20 Dec 2026 18:37:11 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c51b354sm8728507a91.4.2026.12.20.18.37.09
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:37:10 -0800 (PST)
Message-ID: <1da78e48-56a1-448c-afd9-4f4837518b26@suse.com>
Date: Mon, 21 Dec 2026 13:07:06 +1030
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
Subject: Re: [PATCH 1/4] btrfs: defrag: skip the next extent lookup when
 extending a target
To: linux-btrfs@vger.kernel.org
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
 <20261220-perf-btrfs-defrag-series-v1-1-bfb7b5e7c95e@gmail.com>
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
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-1-bfb7b5e7c95e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/20 18:55, Peder Bergan via B4 Relay 写道:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> When collecting defrag targets we look up the next extent to check
> whether it can be merged with the current extent. If it cannot, we
> still accept the current extent when it extends the previous target.
> On an extent map cache miss the lookahead can require a tree search.
> 
> After the size and eligibility checks, extend the last target first
> if it ends at the current offset. Only check the next extent when
> starting a new target for a regular extent without forced compression.
> Keep the locked recheck and update last_is_target on both paths.
> 
> On a 4 MiB file with 1024 adjacent 4 KiB file extents, tracing a
> defrag shows 2080 calls to defrag_lookup_extent() instead of 4094
> across both passes. With alternating 4 KiB extents and holes the
> count stays at 1536.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
>   fs/btrfs/defrag.c | 77 +++++++++++++++----------------------------------------
>   1 file changed, 20 insertions(+), 57 deletions(-)
> 
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index 32d4975874f2dd..435d547250d4a3 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -959,7 +959,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   	while (cur < start + len) {
>   		struct extent_map *em;
>   		struct defrag_target_range *new;
> -		bool next_mergeable = true;
> +		struct defrag_target_range *last;
>   		u64 range_len;
>   
>   		last_is_target = false;
> @@ -1020,70 +1020,33 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   			goto next;
>   
>   		/*
> -		 * For do_compress case, we want to compress all valid file
> -		 * extents, thus no @extent_thresh or mergeable check.
> +		 * For compression we want all valid extents. Otherwise skip
> +		 * large extents and those already at their maximum capacity.
>   		 */
> -		if (do_compress)
> -			goto add;
> -
> -		/* Skip too large extent */
> -		if (em->len >= extent_thresh)
> +		if (!do_compress && (em->len >= extent_thresh ||

The original "if (do_compress) goto add;" is pretty straightforward, but 
now we need to add !do_compress for every check.

I don't think this is any more readable than the old one.

Any special reason not to keep the old one?

Otherwise looks good to me, this does not reduce the need for extra 
extent map lookup, but also much shorter.

Thanks,
Qu
