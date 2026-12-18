Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590339;
	b=tuA5eBjMiYT4tm9a+g+acSv/mXbYrSf/W+ipBdhnkHuGQn4YRVFQxg8UBPCeV1XXKHgX
	 w0U0SKKP882oTkyaluk/KL859bbCTwcK+6W25T5dFxC8vFJr4SYM2mEGckuSMly9MMxNw
	 bRiTJXcEeOvziUP5iYYun2ks/QtMRNFXeXMAY5/HbarY6ybSGW/aTmDFHIZY6Qur++9eI
	 n/F42BLvtW/kl7px2Gm+1nUyOHqDkuDmZ1YcV0FmiDNBKCmz4BZ6mPcu3FyCZ+m/cJP7e
	 eBz6CHLei7p5mXD1TMeldYlnvrSxzoOGqO91jCfQBgmoeN27q9lsU1IB49stCDBSuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IQQjm2D1AEZo3GxOX1eVEU4xdb7LIPYjJG2yuLHmOAw=;
	b=bcuSGLDe71Fa1ZPc5hK8P1X1Eu2CTfZJ4fDk1yVGheeem6SGFp0D7x0UH6t17rh5J9Ky
	 1XfVvg/+Fh5Qw1MDRYJ5S7R2z37Eay4oWeSs0vNTCbAnZz0+iAtcozASnFJr2QU/wWvFB
	 Iyt3KQAqBsxCzA9Riurp1SWZAYNpQTMhfIvS0AHmGMbigEfCxmo8z3w33+i5TAy31Apz1
	 Jh0OMp5ojQ9qjv1O3WC/snZscwnpE3EbcWVc20jc2CSJbArx9O9NmlHBDWlxeJHuoZCKV
	 7Org1fSktO09SYYXEvSNhxSqckKg6OPe4YDBf5oscPYanZOcjrBIBzv3+Q2KzZiKT6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eybw6pes;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CD7606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 10:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CD7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eybw6pes
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so10930445e9.1
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 02:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797590337; x=1798195137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQQjm2D1AEZo3GxOX1eVEU4xdb7LIPYjJG2yuLHmOAw=;
        b=eybw6pesnAmtAwLwI1PHiou0793giERjnyb8ZP1fXNHnJDRN14HFNkX5aadmL6m9KC
         ETEIfc9/CyPwnwnY4Wz1kmXcRWjo4EBo3NsztYj0V6wSUUih+0Ep3UjtgvkrggXlc6Yr
         1pJfTIvAcklUZ6TjMhOJCUIjcGc9zJkglNXhblE+m/HQUD758CebJTARLynD1wgd6eUs
         JqDeDu4YIIM8hHNzE8oTuvVh3acfJvVbmCdmm/J1qz8LsIPVScRF6EPWoUq7exyyXlmy
         6bv1zBB/5tvlGl3PwY4kE1TTx66Em9kMcIaPxOTFwhWuxZKzyTmBwNXeojURuQS+slzA
         zAzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590337; x=1798195137;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQQjm2D1AEZo3GxOX1eVEU4xdb7LIPYjJG2yuLHmOAw=;
        b=SpKTf2Vo8ZLKIIC89umO6Eg74pt8c/QUb7v7DgMTPcfuPhrBoFcSqDmqQ3kaLr3Wjh
         CSknB7tpCxaliyjfQQ2w5xkyBG4dPfQDMd5JiayPeEruHM4jzIst413pUEmTOCHkDaxB
         DmFhv3l9jdzfrhHWxAJS0wszlLceKbG9taD5pYG9oI49qB/fsJ24d+TdJXCUbzcTMapE
         w7j2nDPNRLYBTrrAoZwT3Y4HV26b9LkIawTRKCvbSyXS97tSW3m7mgoXSscLYMzKwDRX
         4jf/1PjN23HWbWLFhhKXKuvSQIfJpC2zuWKV6IyAJbEY2sFur4Jr3yfJEzsVSFpUfICq
         RANw==
X-Forwarded-Encrypted: i=1; AL+hErHdZRNdHzDSY826Zgt+C9JCTI/Snutyu+TqDumjNtfXt5XI9AFlsY3scoW6zBJFugUkiWa4xieoKXW65A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6/rFgmDSOMJeKlpEJjYRYzRVZAD4BC2qQ6y6XFLTNI0GAwtcA
	q51G4XzTuwhTKP8gJ6O5VlsttBFVGiFOwYkiJTtweafPZouYtPEh1cq6J4/RNCKk4c0=
X-Gm-Gg: AZFdTZdjODQbKvFqrPAZEdBVsXY70HFBsEOKS5pG/nwEDLdxSHOHpuVeJy9tx4/xQfh
	F3Fut96+lbjnRJ6RpzJy91NkVV5wm1GXYlUVQFyYgWiOgOEd/6eKVzWc8Aa3cTAyfY3LC4rl8qe
	BC50ei/XSHARoneYxIfLMFOboBUFQ50ozFrYRSoMmRq9gmAR+i1IqmK8B1pXTTvvQuHjBmdTsNF
	Y3IA6z4Xvfd9fAA6j7r7o1/o6bW4U0cvhvcHgpLL2q1Af0B8Sfoe33uWYAbgcbiJheODnOXeUms
	4w6khM6mfV9JitDymN1u6pXOYbMmniD/RdZMDHa2//LY2uBU//v7OcKBjTe4o5rQ2JyPKvEZQQM
	ZneAqRA3xb9joBRrqhyb3qb6T6fFx8glPkPP0EIjrGhG4zO9cK199uT6PH3MHaMWWkjs/SOEM/P
	l9EE+UHFNuTUF7ix9gKndloqZ72mSZCEFPfso/jWCkBqn4iVstUG89EQshkTBp414ZmmZ6kU3Oh
	bjhQxGp5Z53OKNYbgHb44deR6f8IAAdY42jKfBvdpcxLzrcgeD6tUu/ccJ/EZQs1JfFdqPFYVgU
	5k2EEj/xky0Mugq3/dQ7os5uaZwgqbZ7v7zuK39mo0w=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr91904805e9.35.1797590336888;
        Fri, 18 Dec 2026 02:38:56 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm18587863eec.16.2026.12.18.02.38.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:38:55 -0800 (PST)
Message-ID: <c6d1b296-b047-4511-8daf-4804f932e790@suse.com>
Date: Fri, 18 Dec 2026 21:08:52 +1030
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
Subject: Re: [PATCH] btrfs: fix iput imbalance on failure to allocate path in
 log_new_dir_dentries()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <9536d5783a23f394a0515ca945ea27b33113d5ee.1797585929.git.fdmanana@suse.com>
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
In-Reply-To: <9536d5783a23f394a0515ca945ea27b33113d5ee.1797585929.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/18 19:55, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> If we fail to allocate the path, we jump into the out label where we add
> a delayed iput for the inode, however we did not get a reference for it,
> leaving it unbalanced. Fix this by doing the ihold() before allocating
> the path.
> 
> Fixes: bb10bfba7526 ("btrfs: tracepoints: add trace event for log_new_dir_dentries()")
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261218074924.3364401-1-cucdylandeng@gmail.com/
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/tree-log.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> index a27fbee6c910..5841ed538022 100644
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -5950,15 +5950,15 @@ static int log_new_dir_dentries(struct btrfs_trans_handle *trans,
>   
>   	trace_btrfs_log_new_dir_dentries_enter(trans, start_inode);
>   
> +	/* Pairs with btrfs_add_delayed_iput() below. */
> +	ihold(&curr_inode->vfs_inode);
> +
>   	path = btrfs_alloc_path();
>   	if (!path) {
>   		ret = -ENOMEM;
>   		goto out;
>   	}
>   
> -	/* Pairs with btrfs_add_delayed_iput below. */
> -	ihold(&curr_inode->vfs_inode);
> -
>   	while (true) {
>   		struct btrfs_key key;
>   		struct btrfs_key found_key;

