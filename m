Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836987;
	b=uveWgKpoKJECZtJcn6PEUviS9IjHxcjEJ0FeTHO3WndMP1c7EMn3cV3qj2Fr/VkFZsE8
	 5YfAc5PkP0HpSSPoV+UTyedd6TAqk1XK74+Fv2e97SQLEez7I9/seNt8DkSFDOV95RNU3
	 5GccjP9aYRC3cht3rGjBRTQNY1+fkFY9LmmrcAHgZfW9+XOG0uX7Pg2hz3F3mRmeWpHNW
	 eTyl27hLjfYmp8TSslZ+eghzK8cKx2mOUZn9yvxoUCJho5MyzXNWCHG3Zqx3SpReV1o7p
	 pTHxfHb+eUQy7vgwpKjlUuciTfNEXl8hahmVbuKBdg6ogtb1eqoeQR/YWbnhqdfdhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+syJ66Uyl2Z1rzoEyWj8SduMIWwIQq5IJPP/weCPTgI=;
	b=QZNuMaxhrpV2dfwcvGI0S4TIn0CPQtR1nTLZQCqWsnck3RliMETr2uxQHuVGx35pK8Q9
	 KkyOX7QsGlXEFdhrqMQfC3C07pSMWNkIWGXEpmTSh2/gTNEUl1VZl3HdvdW753tNUq59l
	 cJRKWaxqxG7Bt3lTFPUreYYFzcHskL8DX7BIfmhkpDZTSVbizhjTXMnA9DAb1KDKS90Eu
	 nrGUcLZH2hRoQFdkeyHioJ6EyJGDUT7cp5MylxljyT8vjUvC/PlOPRuxglA1cAdJYtGXZ
	 b/HNGUGuBjqD41nojAiUwN6Up3ai+OtmlWsklj+l80iqYNPS21C/c55NEdjI0ELr3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CqU1czpp;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8837606A335
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 07:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8837606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CqU1czpp
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd84544573so28385915e9.0
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 23:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797836985; x=1798441785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+syJ66Uyl2Z1rzoEyWj8SduMIWwIQq5IJPP/weCPTgI=;
        b=CqU1czppKjEJ84sDwDOUPFh+v9KSjbX6oPhwvxX37CxztnODg1n9tIRq3fFKaaJ+of
         b2cEYCDafHqq6H+BFrlDYqkXZgSLuuPX0U575nPFLvbgOc2/BcIRmMHWkJ/t0KlbH34L
         +6iXVLBF4nKogIhsw2Sm2j+5MW5JJoqFz7f2wgLkY+17kTVH2EwXRM8AY38P95aeMyYA
         DVcIpgeIa/Q89p1QXZJ6ftVg/3Ud8eVef1KiG3QYP7ApfrgTejKDZeuD2ZU1GlPzd90G
         b/O8CuXyE/K1rt/f+Sva8W0g9q53ji9lvdMm3v/M068AKKz/wLbiQhxU7vgD2q+KylT4
         k8ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836985; x=1798441785;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+syJ66Uyl2Z1rzoEyWj8SduMIWwIQq5IJPP/weCPTgI=;
        b=abGRbAAJgTReSG2Tjeua1i1BND6iTBM2CybsCTBZlC5BcZ/hB3+ntHNfmfqWcsmcL3
         03pphykh8ICQyBdYYZI3Vz40VRT911VJEnsTGwgbaYLk8Du9hPX2lDuW43yi+fAJwVN8
         SlkGHa0qHjlk8KVsv/4rS1e/IRLL5j4JvWOzI28AV3V17IlKCKEXCqx/PTIfvBZ/1/By
         5uARHWHbiiuLh6IIMDsWoe/xsAtPrZRyO0t+R6RIOxcfGTns4vUExVvwapDKATxCMAHB
         Cx2tjOFHxkAAHLWJEjPQLU3KWn95O36pFqctX4+8tdhnBU4aBpeZVfHmnE8kY6Lf3Hme
         5TSg==
X-Forwarded-Encrypted: i=1; AL+hErGg0+WVfyc6uiPioxfDOkk4CHWJEJsTiWAruS734WIhRey+KOAOjI4mw6SbJYvMyrTgKg9cA0mbvSO98A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrQJfvXhDI70PMpNy+Fa8R/E4OgiBYwaA6Eo5KHxGheUUP1wBF
	3F+IAWiG1Id8SGv4pnNoJaGGzebgZS3/W8OWoVc4nuP4L4Ckdfw6bJh/LtHD/+bWi+s=
X-Gm-Gg: AZFdTZd2mJX2Wf/oWq6tUMJlvOD5NFN+tiUwCkGcLp71GHGyIhnSMezEGO/WYtNOu1z
	99P87eB+Xsa9/DYrD9yYgp7Ten410Sew9QTKD0HEooVjUahxTcuGYqLMzWM03qXsxP5Z0qIe/Y9
	4Tf8hOQ0mRFsqIhX5F7oTyyEoVxTgZwX6j5dXVPePwk8txRgVn8kWwswjb/27Yyb4NNpAUE7/Fj
	V9kkVjPNkHNJaXf0G3kFXnS5wJHyr8EGMVP5ddCcEUIALV/ugPPezb3FExV1jaStcWtHV3/6CTx
	TOGPrRCn608CFwyVdGkgLwFIrXzGjOHW1m9bFddeQBv4yX+Jolto6VkejzfmMj6DgakyodWY4EF
	/jOYRV8G0p0A07wCoI66ZxH7W762svmrUtYUOiCst1ZE5zpSv+nGBhu24zJW4KfBgUcGX9jKAmT
	5soIF9APudkjwIl2chO8/R22jpIzptQy/T9stQ3MiSmPN6bqDwWkv9JXJKELO7e9LMU1DpZWt/v
	8+WM7gVUa0fVW1QSosMtp0xsEhEU6rtbSqhDzFNNO8BJNdUjfYuYu6x72KF8W3v47Kbt/sTh3ec
	ZmYl5wIBgZ0eAdXElwL6T9d9U2bXCi3hU6IYTo6Omu4=
X-Received: by 2002:a05:600c:c16e:b0:4bd:c399:7769 with SMTP id 5b1f17b1804b1-4bdc3997c32mr17038015e9.2.1797836985044;
        Sun, 20 Dec 2026 23:09:45 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm4534501a91.14.2026.12.20.23.09.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:09:44 -0800 (PST)
Message-ID: <5bfd69d9-5922-481b-b992-1a89a30216ed@suse.com>
Date: Mon, 21 Dec 2026 17:39:37 +1030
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
Subject: Re: [PATCH] btrfs: fix data races on the compression folio pool count
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>, Hanxiang Xu <xuhx@hust.edu.cn>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221061840.880495-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261221061840.880495-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/21 16:48, Jiayi Zhang 写道:
> btrfs_compr_pool_scan() checks compr_pool.count for zero without taking
> compr_pool.lock, while btrfs_alloc_compr_folio() and
> btrfs_free_compr_folio() update the count under that lock. KCSAN
> reports the race:
> 
>    BUG: KCSAN: data-race in btrfs_alloc_compr_folio / btrfs_compr_pool_scan
>    read to 0xffffffff89c243d8 of 4 bytes by task 1 on cpu 2:
>     btrfs_compr_pool_scan+0x4e/0x210 fs/btrfs/compression.c:160
>     do_shrink_slab+0x32a/0x6e0 mm/shrinker.c:452
>     shrink_slab+0x21c/0x9c0 mm/shrinker.c:683
>     drop_slab+0x107/0x1f0 mm/vmscan.c:506
>     drop_caches_sysctl_handler+0xdf/0x1b0 fs/drop_caches.c:68
>    read-write to 0xffffffff89c243d8 of 4 bytes by task 3090 on cpu 3:
>     btrfs_alloc_compr_folio+0x12f/0x160 fs/btrfs/compression.c:195
> 
> btrfs_compr_pool_count() also reads the count without the lock. It uses
> READ_ONCE(), but the updates under the lock are plain accesses, so
> KCSAN reports that pair as well.
> 
> The races do not corrupt the pool. A stale value at worst makes one
> scan call return early, or take the lock and find the list empty.
> 
> Do the zero check under the lock. Reclaim calls btrfs_compr_pool_scan()
> only after btrfs_compr_pool_count() returned a non-zero value, so taking
> the lock for an empty pool is rare. Update the count with WRITE_ONCE()
> so that the writes pair with the lockless READ_ONCE() in
> btrfs_compr_pool_count().
> 
> Hanxiang Xu reported the race with KCSAN and a trigger module. It
> reproduces on v7.4-rc6 with the same setup.
> 
> Fixes: 4cea422a7765 ("btrfs: use shrinker for compression page pool")

As you said in the commit message, there is nothing corrupted, at most 
make scan return early.

So why use fixes tag?

> Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
> Closes: https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/

This is not the correct tag, you should go with Link: instead.

> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
> ---
> Tested on mainline 292ac9b693fa in QEMU with KCSAN, 8 vCPUs and a
> btrfs filesystem mounted with compress-force=zlib. The reporter's module
> calls btrfs_alloc_compr_folio() and btrfs_free_compr_folio() from four
> threads while drop_caches runs every 20 ms. In 900 seconds the unpatched
> kernel gave 75 KCSAN reports on compr_pool.count: 74 against
> btrfs_compr_pool_count() and 1 against btrfs_compr_pool_scan(). The
> patched kernel gave none, with 1.34 million allocations and frees.
> A further 300 seconds on the patched kernel with lockdep gave no
> lockdep reports. Built with GCC 8.5 and W=1 without new warnings.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>   fs/btrfs/compression.c |   14 ++++++++------
>   1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
> index ad90e14..ec61b01 100644
> --- a/fs/btrfs/compression.c
> +++ b/fs/btrfs/compression.c
> @@ -157,14 +157,16 @@ static unsigned long btrfs_compr_pool_scan(struct shrinker *sh, struct shrink_co
>   	struct list_head *tmp, *next;
>   	int freed;
>   
> -	if (compr_pool.count == 0)
> +	spin_lock(&compr_pool.lock);
> +	freed = compr_pool.count;

Why not just if (READ_ONCE()) other than taking the lock?

It completely kill the meaning of lockless early check.

In fact, if you're taking the lock early, there is no need to do the 
check, you can just continue to the list splice.

> +	if (freed == 0) {
> +		spin_unlock(&compr_pool.lock);
>   		return SHRINK_STOP;
> +	}
>   
>   	/* For now, just simply drain the whole list. */
> -	spin_lock(&compr_pool.lock);
>   	list_splice_init(&compr_pool.list, &remove);
> -	freed = compr_pool.count;
> -	compr_pool.count = 0;
> +	WRITE_ONCE(compr_pool.count, 0);
>   	spin_unlock(&compr_pool.lock);
>   
>   	list_for_each_safe(tmp, next, &remove) {
> @@ -192,7 +194,7 @@ struct folio *btrfs_alloc_compr_folio(struct btrfs_fs_info *fs_info, gfp_t gfp)
>   	if (compr_pool.count > 0) {
>   		folio = list_first_entry(&compr_pool.list, struct folio, lru);
>   		list_del_init(&folio->lru);
> -		compr_pool.count--;
> +		WRITE_ONCE(compr_pool.count, compr_pool.count - 1);
>   	}
>   	spin_unlock(&compr_pool.lock);
>   
> @@ -216,7 +218,7 @@ void btrfs_free_compr_folio(struct folio *folio)
>   		do_free = true;
>   	} else {
>   		list_add(&folio->lru, &compr_pool.list);
> -		compr_pool.count++;
> +		WRITE_ONCE(compr_pool.count, compr_pool.count + 1);
>   	}
>   	spin_unlock(&compr_pool.lock);
>   

