Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248709;
	b=S9irWrnwTJkGz4/xhVo6wAxgeAcjTt/YeXao9HdQ6PyQa7QuTCrajfpWoml9RQEKFE7Q
	 N3bzFr52CnEoqsopRkHhx3kNHqBAiQBu79ZgQk1rkq/WqZPZch9P5cLShJMOyvKc8Aj66
	 jsMM+aI+SC2l/hVjt4s/IO1wTj7UEVIEPF6ljr99OSkxtzb9OWDuW0aYTGSq+xHaj0oxY
	 1AY2XoFnkLaMC8yeARN+bIZnG1q/FsUPR+j5P3v5B7EU165wBoqOiJiGq/XVN6UmG3Ya/
	 egd2QL2mGeYMTlYXEEl4/r1Hz+9RtW9X2HKAVes6ctxN/npLWjF83llrYBGlL6hPlng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1MvWvFSNSZl3gXeUbUBa0yQmY3rfmAiw4HFFllrx5ZU=;
	b=0NiEF7LiYoDQu8/0WaNjWK659CW2IwqzqHMTL3ruot6KlFhQy6FQ1t8D6S2XYIFbv4vM
	 fIeFEPSfUFYzmiKulDJsvjRPnF2BS7XTxggB8zmDZmOWrYSIs+QRnAeLB/HgCQLiNsQTB
	 OVGlseOn8gyDKMwZy1Zr1SDz71m+vj0J/EZWspmVOq1Q0pqYQjliWEsZftVWobBUPDJ+v
	 ECr1qZw5qEvLD4VeGzJ6GrRz55Q3BpiodSo+PEvqWvUqKY99JgDWwlN7xo47etY+0+7+q
	 Y+gbZZYNLK6dZ6AZS/JEqP31Xemm15UwkXXz77N3Sdh7mWSU5yKgikPR8nDmMeXo7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PmiFAPp9;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B8F606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 21:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B8F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PmiFAPp9
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2176210366b.2
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 13:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796248708; x=1796853508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1MvWvFSNSZl3gXeUbUBa0yQmY3rfmAiw4HFFllrx5ZU=;
        b=PmiFAPp9ZtcFPal+fi8lKndqgZGwBiTVOUdJCtJi9d91PLSBGpbRXS7dWBWke84lTJ
         FK5IPPFfw0E3YMvQgPhEaCo11L9FsG29p/v7T9K7QD12s8J/fr3gGWgTNXS/cPjJSpNR
         yLAp+HwSFQE0hkS+ibHgMXzT1ZsZzFDFMdxAEVOwb/um0ZOnzFWcDe//02U4UyxcW/Nj
         wc7Tjl5Cb6wu2PORqTAdqKu+KEjsA7wA7N1IMF9UYMNUnWALi2BaG/b1O1m7VvI7yZH0
         ++5yGQ5uC2D1x9z9E90ppdrAfCyXU+orMdffZrOFCtfVa2+G11MFBrb3wWH1jy6YKrwt
         LHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248708; x=1796853508;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1MvWvFSNSZl3gXeUbUBa0yQmY3rfmAiw4HFFllrx5ZU=;
        b=Q40m7NXGzZa3CEaz+XqhkcAXKeKoDr8Uim9JPVtZHmjybu2AbzqJYl8qXF26k4o4GR
         otuO37WSfBpKBrSvZdq1ihjuzBSxZqogcaQxcy4gQYOvhyFLqOHoY6nfAB4x00YItvX2
         RP4lUswqL8w0QYv6ekXwTES9F9klPSZTHEwuWb4RWcnMCezhBdraUq4fZNLhulWsEmIc
         0JGSUGT2URJstCeKF9yKtKPGqKjdJBLLqiFAbZB5npGIvbLuwfI2o2tIThcuiReht089
         Tkpc1FVoweDRNiK8/bJh2H3bMLAWQ0bdz0WeVnzl0Z0sEmAcEQdnoyPNbzrZl3AG7Gt6
         WM8w==
X-Forwarded-Encrypted: i=1; AL+hErHLMtu9Z5DiLuINkSJI+xoSktupb0rnRXXfyvKkutem0xKcPDW9fOH68uB2eidtD6QLqnqhstjRVvfaLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9euluR+cyIqiuG19i5z3P1SnIc+itm5YlQ41GQYMG0CNjGrex3
	VFHe2NRZL6BwGIPzk/DP5Dm3IzTrGV7P+/ViGwBGwJiyxfzbW8HTcGz8WlZ1rUPoxtCvEwCebXd
	kz/CFaocT/A==
X-Gm-Gg: AZFdTZe3r4a0OKkj4YsKmsCzFBLnCxBlzGsv/UsnCSJzQSOKehJ/fXVe836yY6GSAE7
	WRL9wsoqfgg3t1QnFBl/1PnWlDCWZY8CjqN7drgyIwMeaXFFgsZHhlg+7jsXUpXFAfny3zsCSWh
	p0iZkPcqdLVdnvfIpzGJ/en3h02I6ZsBKNhks0Smm4ZK67+UQ1gYzX+NsexV3i74rpZ+Ez4Dd2a
	VYefsKqQOahcwgrbtJI0siHwd8DtPjGcT21R3y4Bpv6zOctiYbQcN2L7XAf3Jcxz3/yptxvfQGw
	Tg6NuLmIx5X3/SxyNyQ6lK2kCiujKTctjHslwG8xCqeqOQAfsxugm6PjmPyglgARoPupIpjemsz
	R37o3CGlKxCuZnTu+/bkeBzZF0+SZmFKdldnuyo7HEexfJC3kblXDNUip7CPeFVKpcC5a3vf4ZP
	XJNXyqcfFue3OYU1NGh3zAsL9zAwuDBJ1pSvUMHR63IQPIDAJjQlTgHYXxx7ufN+NpSkWJrVztR
	sftCBlSZGQhedIlsdtIwmplU2STsJc3T25f6n+jHeE67mOvP0sI0Id2JJafGuCokwLKekt+SCkV
	YCgkJMfBM6If9FEBeGlF
X-Received: by 2002:a17:906:e28a:b0:c31:e958:408c with SMTP id a640c23a62f3a-c513aab021fmr2434726866b.38.1796248707760;
        Wed, 02 Dec 2026 13:58:27 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm928070a91.16.2026.12.02.13.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:58:26 -0800 (PST)
Message-ID: <b67281a1-7996-400c-85ae-b2a03a822d25@suse.com>
Date: Thu, 3 Dec 2026 08:28:22 +1030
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
Subject: Re: [PATCH] btrfs: fix inconsistent state after failure to delete
 orphan in finish_verity()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <11a351167825b335d04c258000331108b0e8b02a.1795717416.git.fdmanana@suse.com>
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
In-Reply-To: <11a351167825b335d04c258000331108b0e8b02a.1795717416.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/11/27 04:54, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> If del_orphan() fails we remove the BTRFS_INODE_RO_VERITY flag from the
> inode but only in memory (in the btrfs_inode structure), while we
> previously persisted it in the delayed inode when we successfully called
> btrfs_update_inode(), and we return from finish_verity() without setting
> the COMPAT_RO_VERITY bit in the super block.
> 
> This means that after we release the transaction handle, someone can
> commit the transaction and we persist an inode on disk that has the
> BTRFS_INODE_RO_VERITY flag set but we don't have COMPAT_RO_VERITY set in
> the super block.
> 
> Fix this by aborting the transaction if del_orphan() fails.
> 
> Fixes: c349b233d6ab ("fsverity: Set S_VERITY only after rollback is no longer possible")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/verity.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index cdd63af14c0d..8bd9f141f2f6 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -567,8 +567,10 @@ static int finish_verity(struct btrfs_inode *inode, const void *desc,
>   	if (ret)
>   		goto end_trans;
>   	ret = del_orphan(trans, inode);
> -	if (ret)
> +	if (ret) {
> +		btrfs_abort_transaction(trans, ret);
>   		goto end_trans;
> +	}
>   	/* Now that rollback is no longer possible, set S_VERITY. */
>   	btrfs_sync_inode_flags_to_i_flags(inode);
>   	clear_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);

