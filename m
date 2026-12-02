Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201640;
	b=z/pXQEggb4a3Sn0WgFD0sMyrn6EumZNqofcxke9QpMU5tcMgFiaLr+rkZXbsOzRVLxLU
	 TK9mym83EQXJHwC+0iEAxn+Nf97Q83EhDgATs73mb/CJFWz687PJJvp2K1FesQ5oQ7n2n
	 5/AicH2FyDZP74FELfP37PwrCdTIK1lNGL2pNl3DXYQrPKSKhiwve3ndaDrsg5qGUyu6t
	 Pzv0oQGuAfveq3C56ikLz83+RukaGtt0KFknT3gVea8Aaytd68asc6x37xf8b6jDNZFw3
	 1KRJ/0Hpnz4+XsomgqLAmZi4oKIGQn9wOttcivMDDt8Y7oLjTFWOSYkLwK0hnZSbUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=y+HN+nJNLwiDS6LIfM0NhgxBIFfYaSntz8+NWNH/zyI=;
	b=3WUPWb+H3ScBjePhrFMncQzk3jbvoOU1b8k0liilMg9X8mP9EOXw60O3ZGB+Ri0x8CFS
	 +GkZO3yqHSBEfiWRu2IwHOtME+qbpgXaevpln5UTHHC9/UmPdVMRHNsWxBow2gwNFB4Z6
	 2Zz1+WUo5CLxBVAjBaqQsr6sU7qDb8951WVl6pspqGOFBMm9v0creeLXPz5EBCeotKf8q
	 2/GTbMydST7cYkWZFssVUOP0WySpvanfgEG6vBVfckRX0bhZO36sk/9inOH4PVyie87vN
	 DVX5fUAU8uWN8sChoCz8ehDosR/YkK5Q+8WxEIAqsuYxErDw26uNOQWKT88Vw03GAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZsXC8Pif;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF9D606A68D
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 08:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF9D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZsXC8Pif
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c515369b627so1456922566b.1
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 00:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796201637; x=1796806437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+HN+nJNLwiDS6LIfM0NhgxBIFfYaSntz8+NWNH/zyI=;
        b=ZsXC8PifkMtdVjLvM04xb6nY1fcEx4xp/p/OiWuIG/s+Gt9Iy3+S2Op/faoA5E5/Z4
         kvGLNdAm9EyT0hS4iCV4b4Pwli1lnQNb/bA+kBJWlK2wDlFjx5dYGBUMVP11xkJtxLcy
         eLFpvU38SI9O3EL0r500auRAJEpvpTjAXwu+nlMhJM90VTceO/5Vdqqg/t/iXe8NKnVz
         vmKXwZZzi30LLc0qUdHIp4q0Q/GGGa5ii6DvgyBQG1hNPTC0J7Dq/L+KDOBFkvkUfxa5
         pomgIIdThbyJVq8066rI4rSM3QKG9OfybmSE4RoaSkeGBUXUDaa2h7+aubj+pQ37UD7Q
         xX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201637; x=1796806437;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+HN+nJNLwiDS6LIfM0NhgxBIFfYaSntz8+NWNH/zyI=;
        b=hBb8kUWvqtSfnDUdN9mO/GLXno4Qtk1bh0tDal3QiI9ve2aFOfnSFL70wvgCSZ/Yba
         Wdbd/fUnxe4wz+2JPrdZ9DTwoOYU6kY+msk28FRHPq8PCb/gFkDEOosmIsw/z9We4+0b
         Se9slU5fjEaHQx7eD4FahAKWHTe0rQnhrY1ht8/pVETxuUL7QoVJ2q0cvxZTBR8XpjLu
         vAAfJAh77AxgIWe+I4LFhZqarpzH1d/NKT0mrztyhCBXTzr9lpgFPMAQIzuMkkMbd7os
         lCO9KsQGYbHLDke2/kYZxjRj2m2k+Am0goiSnt/+s9VzUEfuciwMuhsx+GY5IbTGIkHO
         j3CQ==
X-Forwarded-Encrypted: i=1; AL+hErE+vYn8Ou+iV1JfwhdArGW0EGtobBsPR6dWULNvIEr7wuvsUePygz/Jhbqr82Prw8oNl7+/iVZ5UkImnQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+qniz8qW2vMVymvh75H0tNn0K9hpZwLvfmEj26P/iN1Jn84aaz
	GT8NW7kIMSL5cVG5MyJq4fI0NdoC0JTSeFClq5AgaXpp49XgUqd3o+BifreKKc/Fqek=
X-Gm-Gg: AZFdTZdUbQtH8QTCc92eFjz2ax9qFXYaktzkt8pbOk0NCWYmIKj9WluJ1AjPN4TyAnp
	MKuXFxcAJJIenQtofpSqt2qvTlR9nKloREugVkkJKQjm+PhLFdFeV9Jz3hMOjbGvFrmkyOx39jv
	qTvz05Vbb5A7oa4kVmJlo8RFeZN8RSJvytUPX1nO1F4MOkB7IxPX3+5ibquaJIpyqmW5RlLDFKY
	PyezRpWtZ8Dcxly9fZr8nM38aQHoHZhe0XsCk1pp6NbapMpflCf/3WNjVrm373KMNKFmvqGia3K
	jC1DGBzHFv9DVxS5RDTaYnEiu3pVG0IoEOISGfs9mviclAOaK6c7/d/GpTqpV2D5aMyhrKD+2e0
	rHYPw0w2QIiqyOaX8eWuLIOWPlPeJuh9gX84dlXDQ0ELVAKQjUoraY0bn5E0gta2tme+KHe6/QG
	GDUTClLJNV8FrdytCoXvZQJU09yeYWLYd1Tt1xHXYg0aR6zyTnAuLM50HfKcEveW9Jqt5dQnKqv
	BMxRA+09yQnmFiQAUEC5lZUxwl1BVaeRC98I6d8QmAvoxXSCFbdpvVlmp4ex0v4hWw63FkchzHi
	UaIWeQBzADri/pWV5Wd0
X-Received: by 2002:a17:907:ea94:b0:c50:aa10:d888 with SMTP id a640c23a62f3a-c513acab9d6mr3012216466b.40.1796201637098;
        Wed, 02 Dec 2026 00:53:57 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc80d4sm22027565a12.6.2026.12.02.00.53.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:53:56 -0800 (PST)
Message-ID: <6e64a6df-2154-4591-8fb6-9fc3c32c2514@suse.com>
Date: Wed, 2 Dec 2026 19:23:50 +1030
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
Subject: Re: [RFC PATCH v2 19/22] btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN
 for compile-time checks
To: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>, Petr Tesarik <ptesarik@suse.com>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 linux-btrfs@vger.kernel.org
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
 <20261202031533.1665444-20-ericcurtin17@gmail.com>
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
In-Reply-To: <20261202031533.1665444-20-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/2 13:45, Eric Curtin 写道:
> From: Ryan Roberts <ryan.roberts@arm.com>
> 
> With boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot be used in static assertions or to size arrays.
> 
> Check alignment against PAGE_SIZE_MAX in the static_assert()s for
> BTRFS_MAX_COMPRESSED, the defrag CLUSTER_SIZE, and BTRFS_STRIPE_LEN in
> scrub. A size aligned to PAGE_SIZE_MAX is also aligned to any smaller
> page size.
> 
> Compute INLINE_EXTENT_BUFFER_PAGES with PAGE_SIZE_MIN, which gives the
> largest number of pages per extent buffer and so is the worst case for
> the inline pages[] array.
> 
> No functional change for compile-time page sizes.
> 
> Co-developed-by: Petr Tesarik <ptesarik@suse.com>
> Signed-off-by: Petr Tesarik <ptesarik@suse.com>
> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>

I guess as long as the PAGE_SIZE_MAX on arm64 is still no larger than 
64K, it would be fine for btrfs.

But if one day it's going to support 128K page size, then btrfs will 
have a lot of extra work to adapt for that...

Thanks,
Qu
> ---
>   fs/btrfs/compression.h | 2 +-
>   fs/btrfs/defrag.c      | 2 +-
>   fs/btrfs/extent_io.h   | 2 +-
>   fs/btrfs/scrub.c       | 4 ++--
>   4 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
> index 1022dc53ec51..7b3506d4202f 100644
> --- a/fs/btrfs/compression.h
> +++ b/fs/btrfs/compression.h
> @@ -34,7 +34,7 @@ struct btrfs_ordered_extent;
>   /* Maximum length of compressed data stored on disk */
>   #define BTRFS_MAX_COMPRESSED		(SZ_128K)
>   #define BTRFS_MAX_COMPRESSED_PAGES	(BTRFS_MAX_COMPRESSED / PAGE_SIZE)
> -static_assert((BTRFS_MAX_COMPRESSED % PAGE_SIZE) == 0);
> +static_assert((BTRFS_MAX_COMPRESSED % PAGE_SIZE_MAX) == 0);
>   
>   /* The max size for a single worker to compress. */
>   #define BTRFS_COMPRESSION_CHUNK_SIZE	(SZ_512K)
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index cbc532b49c67..9795a612e3c9 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -1117,7 +1117,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
>   }
>   
>   #define CLUSTER_SIZE	(SZ_256K)
> -static_assert(PAGE_ALIGNED(CLUSTER_SIZE));
> +static_assert(IS_ALIGNED(CLUSTER_SIZE, PAGE_SIZE_MAX));
>   
>   /*
>    * Defrag one contiguous target range.
> diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
> index c55b37cb24b7..ca86d619dfaa 100644
> --- a/fs/btrfs/extent_io.h
> +++ b/fs/btrfs/extent_io.h
> @@ -81,7 +81,7 @@ enum {
>   int __init extent_buffer_init_cachep(void);
>   void __cold extent_buffer_free_cachep(void);
>   
> -#define INLINE_EXTENT_BUFFER_PAGES     (BTRFS_MAX_METADATA_BLOCKSIZE / PAGE_SIZE)
> +#define INLINE_EXTENT_BUFFER_PAGES     (BTRFS_MAX_METADATA_BLOCKSIZE / PAGE_SIZE_MIN)
>   struct extent_buffer {
>   	u64 start;
>   	u32 len;
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index bbe74af3506c..426e00c1d59e 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -219,8 +219,8 @@ struct scrub_ctx {
>   	refcount_t              refs;
>   };
>   
> -static_assert(BTRFS_STRIPE_LEN >= PAGE_SIZE);
> -static_assert(IS_ALIGNED(BTRFS_STRIPE_LEN, PAGE_SIZE));
> +static_assert(BTRFS_STRIPE_LEN >= PAGE_SIZE_MAX);
> +static_assert(IS_ALIGNED(BTRFS_STRIPE_LEN, PAGE_SIZE_MAX));
>   
>   #define scrub_calc_start_bit(stripe, name, block_nr)			\
>   ({									\

