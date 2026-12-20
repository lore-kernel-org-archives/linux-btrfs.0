Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811083;
	b=rYKmc6kumGcvBzYmHOpEE6i16FpPBSPZozAzJZ2enqWvQsRlSMexornbcxFJQbdz98Ko
	 XnHOal8snyH9smbN/Mhq/9iDgW2ZOb9oTjNw4HBBcTlHS7Ymj0+yi5qQeuZWitRdeO4ed
	 ZPJzazSnswvY6AhERX3YePPdMb21fSO80ctsPzxoQBfABSs0oMK6R9Yj7Du3SAAKUzrKI
	 jiSz9zqR1MlrnfgWebEzmN7hmjkGDh7P/73qO/+7KMSRxUwNeENwvmMx2Bk/FXQaHG5lJ
	 8vpkmA28QNuauum080yMnmJJWc9pXE1687SGXFFuctfYDAIHaNkN5MV/vm72RJGjjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=weEVlXOnb/Lw/zA1qZAAPhKHaDMqBVNnaUMvPXuIRhc=;
	b=3xSstA44OWQtCES5VRTAv0oi3OS2QccMc/TJGHD+gbVGqgjoDhewWalsk/OV8j5OfS7z
	 tTvONsdhA0sm8V/3/1RH2dLXQvzXED2dHOAXJdwf5cxybBRv8nfiiJxG0FDHv3pMMieLk
	 PhxuEvk2WryychPkvEpVpQ13BXgka1iNSfEgedNPuj3SpuQ8gE+uzDj2IGn5xrQ3eoc0x
	 uMZ0UJummkvtqQoEo32dYZOZOlU+iO6uNDZcBg5MuMXbPYRgQH/IwiWDSF76JBcsNoVqX
	 k4wWSWYBiEmXeaDyptGXXAjQ4wKFv+XAa1gGElqJFlSWlkWHASL+l98sBVXWXHQLmcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="f8F/0B/N";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F22606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 23:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f8F/0B/N
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2093503f8f.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 15:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797811081; x=1798415881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=weEVlXOnb/Lw/zA1qZAAPhKHaDMqBVNnaUMvPXuIRhc=;
        b=f8F/0B/NugP4XQbch4ZxAS3c92up3Z9M+p1BYnCsLG9CiO3+QAr+9KFZqhhJegL1xK
         fBpFaa8BewnWdBVOQB//MP/4I2PwofEk2SmcHPQ30k3bnxALW6C+B/tbZ5lJC9Yi34ZF
         GMzC/vTjKO0BQnxDL7xs8xbO4H7usAd2nIZmJHGK2JQCKTN/8P1Vp7TpuNpWWsK/OWjC
         CxnV2q0yVP0bD0VdEdoaULT77+QfK31XGE4PaKJRBBDv9oTu81lP6vhpw8Uiw9pM4LrC
         a+dxCsmOu2waZHlOXi/DIVKmKLTiAZ79c+4wutVHN9h7/CV8T2EM0B3aBtJsaVLNUFcI
         0AqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811081; x=1798415881;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weEVlXOnb/Lw/zA1qZAAPhKHaDMqBVNnaUMvPXuIRhc=;
        b=0XNnPFgjxIEufJ8zavgMJgi63nn/W1XOTG7/TPlur/Rce3MhS1cJ17ppQrKTF/kRyP
         5u/Wd1cS3S9RsqpgyBugZzubLFAe1hVWbmcC6gS8ImsCRkVfSkqf0fm4Yhdl58SV5TVk
         wrls1qFBz+sjHVXld7Xxe9GfnrrMrM8zI5cmoRtmI4BNN73PgS7paEe6BrjsT2l55a8o
         Q9iMn+cbJ8uyZ7gsvGLi3vNt7QRBCvBfxoeVPA2DFOXBACPCNCDF/+ceoTlX6rUJqdqC
         /qPpxLNT3Vvy6SHWiWfSxfwn68ULK8BHWx5re7WVtsOIrdBBgBqAjicLeki9dUpZdc2Y
         zQEw==
X-Gm-Message-State: AB4q+uHJvN1z3w+zs9XE5KKimIBP/3YvM0UYRJp1AWcSXt9Fomse+gn8
	TKGPnhlAIp+KHtus/Xor9wrkOrzi7I/6EvDWMDTPI1stmQfAVo0OaZphNU9Yq23vbv+yE04JIKl
	Csh/LB0k=
X-Gm-Gg: AZFdTZdeYhaN/vsw1pJgl8o1m80uKSkqQvTpMoYYFQvNBXPTB1HBYklor4FA5Jg/0z+
	s/ENrtSIh0Eznx76UDKVZ0xd2zQ5VCz070jfbEkCFqOwzxYFThPMagoZs5cNGgK+tSKv42USqXf
	2OhQq7fMyIdvypb9pGn51V2FXcSzOYf2/6nc3Df4dgV/CfLbYxiEWh1gXTrhsDsu5y1vcrnA2SG
	CuandK2imwwalDdPlRM/TYrChkz1E7/Bl5ZBcgEFwbSWwCv/mBU5zynQUGqK1MB+A4E6Vm5jnIV
	cApYwmRqdNTiSzA9KvD4NBPtF3cx8mtei3EGtJp+O3NzUgke1caHRFkJ+3eHfPZtfEtU6dZ5Dkf
	ccRkiJ6UnX5VW36gNkxNIZ+GrHZjL5y2hP4T8WZHR1bqypTXVwywDjKdi6n99KDNJCiFpsZ1O9l
	wWdwY7PGM0GPKRv8JOtMvRjnRsA4rvTF33qvycBok5bMVjmxEbJJSUy2qxN1trOmydIpXT0D4yC
	hAPLFTc3CnZdE8JaDKWs1AhchqmZ5NJ6QK6nnGOSkWyYjlCnZ/kGOcgXvYwFw5755WGmhmnhYfJ
	muBoMe1cXloCDfIkiSHtXngx/qPPdpfHgNI8aZpr/70=
X-Received: by 2002:a05:600c:6291:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bdb26a5052mr93264295e9.0.1797811080994;
        Sun, 20 Dec 2026 15:58:00 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm116940a91.1.2026.12.20.15.57.58
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 15:57:59 -0800 (PST)
Message-ID: <5d8ca172-7d03-4a5c-be06-6c6af1c16b42@suse.com>
Date: Mon, 21 Dec 2026 10:27:55 +1030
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
Subject: Re: [PATCH 4/4] btrfs: defrag: check ordered extents once for ready
 folios
To: linux-btrfs@vger.kernel.org
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
 <20261220-perf-btrfs-defrag-series-v1-4-bfb7b5e7c95e@gmail.com>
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
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-4-bfb7b5e7c95e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/20 18:55, Peder Bergan via B4 Relay 写道:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> When preparing a range for defrag, we lock and unlock the extent
> for each folio to check for ordered extents. We then take the
> extent lock again for the entire range to recheck the targets.
> 
> Try to lock the existing folios without waiting. If they are all
> mapped, uptodate and not under writeback, use the range lock for
> both the ordered extent check and target revalidation. Cover the
> full span of the folios even for a partial target.
> 
> If any folio is missing or busy, or the ordered range cannot be
> locked, drop all folio locks and references before trying the
> original path. Waiting for an ordered extent may require writeback
> of those folios. Mark folios accessed only after the batch succeeds.
> 
> On a cached 4 MiB file with 4 KiB folios, this reduces calls to
> btrfs_lookup_ordered_range() from 1024 to 16 during defrag.

Another thing is, we already have large folios. So just use a larger 
folio size should achieve a similar result, and it's already in the TODO 
part of defrag_prepare_one_folio().

Have you tried with larger folios, e.g. 4MiB file with 2Mib huge folio?

IIRC that should only require 2 btrfs_lookup_ordered_range() calls.

> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
>   fs/btrfs/defrag.c | 68 +++++++++++++++++++++++++++++++++++++++++++++++++------
>   1 file changed, 61 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index cf59dd23344b33..15c95efca7df46 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -4,6 +4,7 @@
>    */
>   
>   #include <linux/sched.h>
> +#include <linux/swap.h>

Why you need this new header?

>   #include "ctree.h"
>   #include "disk-io.h"
>   #include "transaction.h"
> @@ -1130,6 +1131,58 @@ static void defrag_one_locked_target(struct btrfs_inode *inode,
>   	}
>   }
>   
> +static void defrag_release_folios(struct folio **folios, unsigned int nr)
> +{
> +	for (unsigned int i = 0; i < nr && folios[i]; i++) {
> +		folio_unlock(folios[i]);
> +		folio_put(folios[i]);
> +		folios[i] = NULL;
> +	}
> +}
> +
> +/*
> + * If all folios are ready, check for ordered extents once under the
> + * range lock that we need for the final target scan anyway. Return the
> + * exclusive end of the locked folios, or zero to retry one folio at a time.
> + */
> +static u64 defrag_try_lock_folios(struct btrfs_inode *inode, u64 start, u32 len,
> +				  struct folio **folios, unsigned int nr_pages,
> +				  struct extent_state **cached_state)
> +{
> +	struct address_space *mapping = inode->vfs_inode.i_mapping;
> +	unsigned int nr = 0;
> +	u64 cur = start;
> +
> +	while (cur < start + len) {
> +		struct folio *folio;
> +
> +		if (nr == nr_pages)
> +			goto fallback;
> +		folio = __filemap_get_folio(mapping, cur >> PAGE_SHIFT,
> +					    FGP_LOCK | FGP_NOWAIT, 0);
> +		if (IS_ERR(folio))
> +			goto fallback;
> +		folios[nr++] = folio;
> +		if (!folio_test_private(folio) || !folio_test_uptodate(folio) ||
> +		    folio_test_writeback(folio))
> +			goto fallback;
> +		cur = folio_next_pos(folio);
> +	}
> +
> +	if (!btrfs_try_lock_ordered_range(inode, folio_pos(folios[0]), cur - 1,
> +					  cached_state))
> +		goto fallback;
> +
> +	for (unsigned int i = 0; i < nr; i++)
> +		folio_mark_accessed(folios[i]);
> +	return cur;
> +
> +fallback:
> +	/* Waiting for an ordered extent may require writeback of these folios. */
> +	defrag_release_folios(folios, nr);
> +	return 0;
> +}
> +
>   static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
>   			    u32 extent_thresh, u64 newer_than, bool do_compress,
>   			    u64 *last_scanned_ret)
> @@ -1140,7 +1193,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
>   	LIST_HEAD(target_list);
>   	struct folio AUTO_KFREE(*folios);
>   	const u32 sectorsize = inode->root->fs_info->sectorsize;
> -	u64 cur = start;
> +	u64 cur;
>   	const unsigned int nr_pages = ((start + len - 1) >> PAGE_SHIFT) -
>   				      (start >> PAGE_SHIFT) + 1;
>   	struct extent_changeset *data_reserved = NULL;
> @@ -1168,7 +1221,12 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
>   	if (ret < 0)
>   		return ret;
>   
> +	cur = defrag_try_lock_folios(inode, start, len, folios, nr_pages, &cached_state);
> +	if (cur)
> +		goto locked;
> +
>   	/* Prepare all pages */
> +	cur = start;
>   	for (int i = 0; cur < start + len && i < nr_pages; i++) {
>   		folios[i] = defrag_prepare_one_folio(inode, cur >> PAGE_SHIFT);
>   		if (IS_ERR(folios[i])) {
> @@ -1188,6 +1246,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
>   	ASSERT(folios[0]);
>   	/* Lock the pages range */
>   	btrfs_lock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
> +locked:
>   	/*
>   	 * Now we have a consistent view about the extent map, re-check
>   	 * which range really needs to be defragged.
> @@ -1212,12 +1271,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
>   unlock_extent:
>   	btrfs_unlock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
>   free_folios:
> -	for (int i = 0; i < nr_pages; i++) {
> -		if (!folios[i])
> -			break;
> -		folio_unlock(folios[i]);
> -		folio_put(folios[i]);
> -	}
> +	defrag_release_folios(folios, nr_pages);
>   	btrfs_delalloc_release_extents(inode, len);
>   	if (last_defrag_end < start + len)
>   		btrfs_delalloc_release_space(inode, data_reserved, last_defrag_end,
> 

