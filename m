Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502393;
	b=Q36+uqoLs7VeSctIcw/NKd43jkRvC3NJNbejiwU4KivQWe48665iy7+hhbkcgTeQh4YF
	 lJL+yi7iMcg7YWJ2nRiWyypbZCXYeMIETy7JjD6JpAIupcu5ANPeX00arOaMo+BuZc7mc
	 PgFHmhYa5iC1cSoHnETiw6mnJqfHwl6DHZPYOcWQCXnNugW6+ae8/rfpvwOO0c8kYniWS
	 gF5nvppgZqiqJEa7pAXaFyWtHmuRsLCVU2VMmmARdgffIjnJLpV+whR77lvZcvqXSZX1p
	 1FWpPFA02iIsgRjKCxh/d7Po+qN+pemsY10C7Z+uffY1y7PkGvo6LsoF2NEa5oNCcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eESkZrblMkygjYiIQiMI0v4B72AWsXioAosDcyd5eOg=;
	b=Um17mQr5nRLIDLvfJX+NQXgwMlHvIVLOffrJCh/+V5zrqq7Qw2xJ6m+aX+xMD6O7Et1N
	 CxdDzRJ3tUHHzmonBTAxsgTxZfTWZMU0IA/Glz4fWL0k+WYuevq9NYetYMmq9oSQeOZIn
	 D8/av175uOoZNmdlMTLeFUNDO0UHueJ3nDo0wXg30RYu0t3qyAE8j82y9AW3Ki5wtVV1Z
	 1nFUpZSdV3t24Yd3aJQhwmA3bPff6x0cZuqz0I1+68HEtBsUTZm1Q8qn6+EitaiL55Elk
	 nOnAHUC5es3E0v7iRgHAfQD425nvil3jHXkBwswR8lvQTpnB6rNRyE5JwYagqiRCcRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gEikL408;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B183F606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 23:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B183F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gEikL408
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso37212055e9.3
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 15:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798502391; x=1799107191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eESkZrblMkygjYiIQiMI0v4B72AWsXioAosDcyd5eOg=;
        b=gEikL408DcprIA+lesBA5UFl80pns1s2RabRhM6I1figs88fAwcV/Qbdv5T8tYG36Q
         /mQMy8zVTjHWJAUXO14P50YbXkbGlErNQE68qsGlsraF5HvvCsBRxOaaC1Mt9ma2ixVc
         jtfd4JuFxmwrsO/OwFHBSLijRVATELhStA6qx6ICUpMBeH1oH9j3PUbnbKTUZmBMQa2d
         qNGEdTiKM+2fyQjdybkI4l6Hg8sGr9kIV0c+K24WYfvCVMNhkQsq3x7KCgyAbDi4Wb+F
         ZdD99MPp3Gso8r/gsxVEP7iLe8Yqk6LEYDmaJCokATeI7y0QxLS0ZrZvIKT6pil0DgDQ
         RTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502391; x=1799107191;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eESkZrblMkygjYiIQiMI0v4B72AWsXioAosDcyd5eOg=;
        b=gz0r7pkh3Axo/i1wCYtuXE+ubiZ/PJU1ff/gSQZ8kw1Ly5J8/sbB8Ybbw50/Qo2gzS
         gNmdzUCeN7vxUoFq+GeR5bWGrvpH+XkYzZgFN24SJYf9aiN50ZsVuvMWKON+zKnKzVN5
         KuuSHiaXtTytUK/qSnr6h2L8Io7lQAIQ9DBxFwP4u/smkLtkYRN6UIGNNiclY98zRCek
         WQ6nb2QFrBQszZvE7PscvgfrNHW+MSKZ2T+TEt96sdGvXYpgomLmMUEj6J9v3o8lK4Fk
         Q8gLVHPxonXjJ3nSwwi83cnDKVthmMgUkq8ZyQiB/OMA699ji4Yx/CIoXzlSLwVZam4N
         7IKQ==
X-Forwarded-Encrypted: i=1; AL+hErGoGGZ/84m0Cm/K12gRb+oWG1/Xg79xQv7SbLQ91ylAu0qdd+3lkBhGUsm2PCc5CErrP8HX8fuQY0sW8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCVu2A1eLIcfo6MSF/JE98Fay+BNKgZC048OnqAsmmdnw+oyxh
	QckUwkA4WQqlp5+a1awZPwhEKb05/cOfRPtvCHcg1q4eWbCD7VwdvwrjrQxVFzjwzds=
X-Gm-Gg: AZFdTZcnFGBwztBpH9vVD1Xa/UJ9rFu1Wrk46LysqDiPM88cMrXzUs3g6y6DE5+7QbT
	JzD/PclBEbuh8jjzpGavUZxJn+3xw/mSp3N/yEROjydGlGQJ+kSg8AK6hCHaj4xT3LfIdEWx+dA
	79l/u+LfcVn6KY++gk3OnI7naVHe3crj0e4BMyCZG6oikG10EX4OUmupmknhrrS+b3bo2JDtljq
	3Jx4QS97sM7k/B9s1IYXTd6XFDIguMwbstcC8VCmtcE6bgpBbCIMbF2bpX+Q/zc7zbZoLGLhkz6
	B/MB0YjsSV0zqiGopovVhBO+YSrp0G18pm3isvw2dg7PpBdnqlGppWOuPbBVfeW3dEDpGkecQ80
	iyzSVlOasDwU2YA4InYwL3aMyv84SHJ4Q/8KlOZGlr7EC7MCSEo1mkL/zUEyVK+84DIze6BtTvc
	SPZRspXQkL65GPRfdF0avx/GthlNd2Cy4lE22i/itS1GkxvTiqUlMgJgC3QOE0ynwcGflZ5h0qt
	7cUyXZuXT9utZQba/rX1yjMlgiBuQ8hRLKIC6R7H/A/wkkxnVG+DEAdW8eUbjbJ7bc+Y23hKrTH
	jo17N04uoJac+3C4Gpq2WNaLJohySl3OpsBSYQ9G4Ig=
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr350598315e9.20.1798502391115;
        Mon, 28 Dec 2026 15:59:51 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm25627823a91.4.2026.12.28.15.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 15:59:50 -0800 (PST)
Message-ID: <583b0d53-641d-46e0-9a4b-59b1038f69f3@suse.com>
Date: Tue, 29 Dec 2026 10:29:45 +1030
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
Subject: Re: [PATCH v3 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
To: peder.bergan@gmail.com, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
 <20261228-perf-btrfs-defrag-series-v3-3-3e1332ffd9fa@gmail.com>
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
In-Reply-To: <20261228-perf-btrfs-defrag-series-v3-3-3e1332ffd9fa@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/29 07:36, Peder Bergan via B4 Relay 写道:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> Defrag requests readahead for every target. Even when the whole file
> is cached and no reads are submitted, readahead walks overlapping
> windows of cached folios. For example, on a 32 MiB file with 64 KiB
> extents, page_cache_ra_unbounded() scans 320 pages at index 128
> and then 448 at index 192, just one 256 KiB cluster further on.

Sashiko is still complaining about the current design of the patch, as 
it looks like the filemap check is not more efficient compared to RA.

So my question is, have you checked the runtime of all those 
page_cache_sync_readahead() calls?

IIRC if the RA range is already uptodate, the runtime should be very 
tiny, just re-checking the folio status in the range, which is not that 
much different from your filemap checks.

If the existing RA checks are not really taking much percentage of 
defrag, I think it's better just to drop this one.

> 
> Check for a gap in the target and one page beyond it so we can start
> readahead before reaching the first missing page. Take a reference
> to each cached folio with filemap_get_folio() and advance to its end
> even if the target starts partway through it. This is only a hint.
> We still check each folio when preparing the range.
> 
> After the first gap, keep issuing readahead for every target. Earlier
> readahead may have populated the current target and we want to read
> the next window while processing it. Only check the cache when
> readahead is enabled and userspace starts at offset zero. Later
> ranges may continue a stream started by an earlier ioctl.
> 
> On a cached 32 MiB file with 64 KiB extents, tracing shows one
> page_cache_sync_ra event instead of 128 and no block requests in
> either case. The lookahead goes past EOF on the last target.
> 
> With the same file initially cold and a separate ioctl for each
> 256 KiB range, tracing shows all 128 calls to page_cache_sync_ra
> both before and after this change.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
>   fs/btrfs/defrag.c | 62 ++++++++++++++++++++++++++++++++++++++++++++++---------
>   1 file changed, 52 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index 824930ebce29ba..dd9090064ef79a 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -1236,8 +1236,47 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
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
> @@ -1278,10 +1317,7 @@ static int defrag_one_cluster(struct btrfs_inode *inode,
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
> @@ -1326,6 +1362,9 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
>   {
>   	struct btrfs_fs_info *fs_info = inode->root->fs_info;
>   	unsigned long sectors_defragged = 0;
> +	struct defrag_ra state = {
> +		.ra = ra,
> +	};
>   	u64 isize = i_size_read(&inode->vfs_inode);
>   	u64 cur;
>   	u64 last_byte;
> @@ -1339,6 +1378,9 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
>   
>   	ASSERT(ra);
>   
> +	/* A range starting later in the file may continue an earlier read. */
> +	state.check_cache = !max_to_defrag && !range->start && ra->ra_pages;
> +
>   	if (isize == 0)
>   		return 0;
>   
> @@ -1418,11 +1460,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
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

