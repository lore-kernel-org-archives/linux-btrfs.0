Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909434;
	b=IU+h1hbHDYJ/omTXfbLI6V+zi4EoqtMCG1LMRvXsOS1yCEauRRPk0XdLZ94luhna3rEW
	 7aU+1gtKKHFUzScF2JGi+5zWHw5AiudK4GpkVe0yEHPmMbECDXqbrArJRVRDhi7Hawnnz
	 nXw2CaOo1T0h9FmSy7YsXcRLEnYEPlvOQVVvV/Xw2g9Dzqf88+QBm46P7sGH2OgFprKc5
	 QU+ua+b/uT0QJUWAB0zdWXQxZdiQvk8kM2sas+jtAk+/m9a5Fx60OaiCQfJs8Gevt8FkC
	 W30hKZWn51YtoWkFhrYHF75IIbCkh0XqnpWUS8/0W1dfO1v/jL9JE0TrT/rRhsP0QQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BjthtTPx2FnnXQmsQcHDYTv5MIX/O3En3iitaYeOcdw=;
	b=YswtImgPIOshJ9w5TasWkXQgIuSER2bAYQjBsTGYyLl4/JgeMJEcoejNKfRl3+vqqzk0
	 AKogaYtLfSitb9PqehkzP3p42zDipJiBwUdyhxdR5m9uvTFhUZM0MHxTbghCjvOJe8HLy
	 XN/YXK8yERKGkpqGRu0bT1wrkDwd3qiFJ9A1k2NRzoB42tEEiQKb1SBjHd6Rx9nzcraDH
	 HVd+49B3Dc8REO3mBETIbFW7CE1l9pLiXMyL0IBpsa7g9rsLPHGFX93W3wyGkTGNLtn+X
	 QbU/Qu0HRlMSvhXcDGg76IgLU5muKPH8fUa5oiiwiZQzPPkB/Sn0Imsjc1N0rXEaeuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cgj8JWEQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D78606A33C
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 03:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D78606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cgj8JWEQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3443495e9.1
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 19:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797909432; x=1798514232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjthtTPx2FnnXQmsQcHDYTv5MIX/O3En3iitaYeOcdw=;
        b=cgj8JWEQSHswNvtyonsTn2qsl/SBEi5bQmjU6gBO9Pa1XVg7MBwcgTMA96yTCN+X0w
         RpHxd+h33ShZlGF/jso+HfNpnF/1CwFszrycDlOBoyfFT+duJYsVKDUUrU3eVZC39akj
         0A5LPSPQVrjyaxc7GY5X8MJ04+xRhnyDmQ9di31vYjMKNt+DMXdZrf4XYi4OX3OE/Y8V
         j2RNpNca0vhc7RYf1tUZujIzuMZ3k7hoiuuuOchszb80Ps/VKhIKNFzeBMnQ79efPA/g
         0uLq/Bw3OCK1toMvE2NQhmXP5mmftKAYSOS+Q58k3+2lep11XVHEuP18QJr/e3O8VlAO
         qlsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909432; x=1798514232;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjthtTPx2FnnXQmsQcHDYTv5MIX/O3En3iitaYeOcdw=;
        b=h4joaaCDoEm87UbuJ7Lh3beVPmBQACYulJzfmO3+Llqe9Lh7/Lj3RxJJxs8hBd2Bhd
         JVIONGnsoidLXjl2YUIfZPiMdMwrYTrAuPWIo3p6nl8ylKjjWRxVvqbrcU2aj5wuHU8j
         nhj+5d24pJXhWuPd6D1nkC7v+/kizOANQ2CRvzQ2uKq1P26niHwuOkr7Yl1/7JjcNxHG
         9AHhit1gPerKwrYzNr+nYwIk4uyAm8axBz7An9KL4TEHYzbZW0e+nx33YsuzyQ/1ruFt
         lIphFilswWxlXirpDkQ33IliWDSkif1Wogdoi7MZPgy1Y0ONYUOHw5odWI5MhPaCl9jC
         YJjA==
X-Forwarded-Encrypted: i=1; AL+hErEwMJBFniLr5ozB9TCEsPWRTTr7q7W2RjHrpC6pBJJqIaxat+bDgqdE/TBnurUH8mqrgMPzixanZQsM1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFcdOBBwvwJIikCfIDl1LdffjK6lxC7M05GZ2Pj2gkaSNcl0Wg
	OVj5bVrQ8Y9+wkh3i1+oEA3hPahhNzcQc2+he5shRXncU04xo0VeylcQdCYw8Sji5tiRQxZBV53
	Eviuubnc=
X-Gm-Gg: AZFdTZfmfAqOojjOg61SFQnUGN2h6ppX2TvMT6olCuGBU0E96NQ4k1qaq66hBATSxXM
	kVUUN1RR4GMW6ergCXXviIFbEsqV+glhkNXGInOTfcdbOTZZs4Q6RUTe0yynIcZ8yoDa8q18lcC
	JaNOH/KCjx7UpzO4/1GThZF531JR3wwW7g6ItigvBcNFg4bvL7OQ8ImZ6TwuDz7xpYLc4KbnxAz
	ede2C/20zripFuMGgOW/djxdCfDj8/iI7VNweT4oEmOFJokcErS9DjxAxQB4JLH7EH94d2JEwhb
	PKkLMdKR6FD0BiAiEJTVKmhrVEaxwilO+Dd29QFBdrXkYcktXam+F9mP9+oHWPJXOv2+lXQXNwk
	bjD1xk4sFmt8vt7IpC+C92pd3Q6U7K8lTBTiVdW0gLBcHeokDLtwcfUbJlA7JyH2UymZGA4p9iI
	BJ8Wb7AjwjVY91wl5AHYzb8T7kHQ6q7SteFiKy0WQ4KPulclzEjRr7dUWXnbiDihshXCx2y32TI
	B3D+1aZpfMsye3GTK8BCwcMFYRM+atw2chDLOpy6ESBfe3qs4LTCqhY+BiJdqloYDqE1QN8LxcW
	aQMYFhU0eXZfwadb7z1opWTTIFCXAqF3NAKTfR1HBQ4=
X-Received: by 2002:a7b:c311:0:b0:4bb:5f12:336a with SMTP id 5b1f17b1804b1-4bdccf5624cmr25587505e9.10.1797909431983;
        Mon, 21 Dec 2026 19:17:11 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm57940485ad.73.2026.12.21.19.17.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 19:17:11 -0800 (PST)
Message-ID: <b50a32fd-801c-44d8-8e8b-c7ffc506ab81@suse.com>
Date: Tue, 22 Dec 2026 13:47:06 +1030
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
Subject: Re: [PATCH v2 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
To: peder.bergan@gmail.com, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
 <20261221-perf-btrfs-defrag-series-v2-3-af971d47c46c@gmail.com>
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
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-3-af971d47c46c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/22 07:51, Peder Bergan via B4 Relay 写道:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> Defrag requests readahead for every target. Even when the whole file
> is cached and no reads are submitted, readahead walks overlapping
> windows of cached folios. For example, on a 32 MiB file with 64 KiB
> extents, page_cache_ra_unbounded() scans 320 pages at index 128
> and then 448 at index 192, just one 256 KiB cluster further on.
> 
> Check for a gap in the target and one page beyond it so we can start
> readahead before reaching the first missing page. Take a reference
> to each cached folio with filemap_get_folio() and advance to its end
> even if the target starts partway through it. This is only a hint.
> We still check each folio when preparing the range.
> 
> After the first gap, keep issuing readahead for every target. Earlier
> readahead may have populated the current target and we want to read
> the next window while processing it. Keep this decision local to the
> defrag call. Leave autodefrag alone as it can resume a stream across
> multiple calls.
> 
> On a cached 32 MiB file with 64 KiB extents, tracing shows one
> page_cache_sync_ra event instead of 128 and no block requests in
> either case. The lookahead goes past EOF on the last target.
> 
> I timed btrfs filesystem defragment on 32 MiB files before fsync
> in a two-vCPU KVM guest with NVMe-backed virtio storage and a
> 4 MiB readahead limit. The table shows geometric means of per-boot
> medians from three trials per layout in 12 paired rounds against
> the parent of this patch.
> 
>    Cache and extents     Before     After
>    Cached,  4 KiB       2.58 ms   1.69 ms
>    Cached, 64 KiB       1.98 ms   1.06 ms
>    Cold,    4 KiB      21.65 ms  21.30 ms
>    Cold,   64 KiB       9.24 ms   9.40 ms
> 
> Both cached layouts were faster in all 12 rounds. The cold runs
> showed no consistent difference.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Please also check sashiko after sending our your patch:

https://sashiko.dev/#/patchset/20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c%40gmail.com

> ---
>   fs/btrfs/defrag.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++---------
>   1 file changed, 51 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index 3dc3986cd01358..40a20dea7e3394 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -1239,8 +1239,47 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
>   	return ret;
>   }
>   
> +struct defrag_ra {
> +	struct file_ra_state *ra;
> +	bool check_cache;
> +};
> +
> +static void defrag_readahead(struct address_space *mapping, struct defrag_ra *state,
> +			     u64 start, u32 len)
> +{
> +	const pgoff_t index = start >> PAGE_SHIFT;
> +	const unsigned long nr_pages = ((start + len - 1) >> PAGE_SHIFT) - index + 1;
> +
> +	if (state->check_cache) {
> +		pgoff_t cur = index;
> +
> +		/*
> +		 * Check one page past the target so we can start readahead
> +		 * before reaching a gap. This is only a hint, as we still
> +		 * check each folio when preparing the range.
> +		 */
> +		while (cur - index <= nr_pages) {
> +			struct folio *folio = filemap_get_folio(mapping, cur);
> +
> +			if (IS_ERR(folio))
> +				break;
> +			cur = folio_next_index(folio);
> +			folio_put(folio);
> +		}
> +		if (cur - index > nr_pages)
> +			return;
> +
> +		/*
> +		 * Once we start reading, even a fully cached target can
> +		 * advance the readahead window for the following targets.
> +		 */
> +		state->check_cache = false;
> +	}
> +	page_cache_sync_readahead(mapping, state->ra, NULL, index, nr_pages);
> +}
> +
>   static int defrag_one_cluster(struct btrfs_inode *inode,
> -			      struct file_ra_state *ra,
> +			      struct defrag_ra *state,
>   			      u64 start, u32 len, u32 extent_thresh,
>   			      u64 newer_than, bool do_compress,
>   			      unsigned long *sectors_defragged,
> @@ -1281,10 +1320,7 @@ static int defrag_one_cluster(struct btrfs_inode *inode,
>   		if (entry->start + range_len <= *last_scanned_ret)
>   			continue;
>   
> -		page_cache_sync_readahead(inode->vfs_inode.i_mapping,
> -				ra, NULL, entry->start >> PAGE_SHIFT,
> -				((entry->start + range_len - 1) >> PAGE_SHIFT) -
> -				(entry->start >> PAGE_SHIFT) + 1);
> +		defrag_readahead(inode->vfs_inode.i_mapping, state, entry->start, range_len);
>   		/*
>   		 * Here we may not defrag any range if holes are punched before
>   		 * we locked the pages.
> @@ -1329,6 +1365,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
>   {
>   	struct btrfs_fs_info *fs_info = inode->root->fs_info;
>   	unsigned long sectors_defragged = 0;
> +	struct defrag_ra state = {
> +		.ra = ra,
> +		/* Autodefrag can resume an existing stream across batches. */
> +		.check_cache = max_to_defrag == 0,
> +	};
>   	u64 isize = i_size_read(&inode->vfs_inode);
>   	u64 cur;
>   	u64 last_byte;
> @@ -1421,11 +1462,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
>   			inode->defrag_compress = compress_type;
>   			inode->defrag_compress_level = compress_level;
>   		}
> -		ret = defrag_one_cluster(inode, ra, cur,
> -				cluster_end + 1 - cur, extent_thresh,
> -				newer_than, do_compress || no_compress,
> -				&sectors_defragged,
> -				max_to_defrag, &last_scanned);
> +		ret = defrag_one_cluster(inode, &state, cur,
> +					 cluster_end + 1 - cur, extent_thresh,
> +					 newer_than, do_compress || no_compress,
> +					 &sectors_defragged,
> +					 max_to_defrag, &last_scanned);
>   
>   		if (sectors_defragged > prev_sectors_defragged)
>   			balance_dirty_pages_ratelimited(inode->vfs_inode.i_mapping);
> 

