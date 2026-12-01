Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159885;
	b=nh3qXX9Sg/M3zhYSRTVAXJeIaVhmiq8km9us+RlpZl2WwvpEFpzOcXjptkwMjsh5FZlJ
	 F9zOzDS2dXTIXCK0tUX/Z2gEHX6a9/kpB7peZMXZOMgwvw9rJUOaJr/rseitw17QWVrkA
	 tYaysWgeCUfCKvbURQrmc34VnFcvhyTL8YktcxrzMmHNTJwbPLdwl3mMpmbeL/gxPAcGU
	 0t4VpW9Pq8aE7sUGi8XGaa859WQsyHyr1ufbdk0fhp7E0Wv3enSamJy7aMTRzeKKU3nTI
	 cH327LqgKQWoV90MXAD57GTzSaLWG6lDsg2CrJFrCdH8X7/4guVmMH+QWxBZPZVRbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ix1qgSMn6tEwl7taPzGjl8r6FSof/x31DqLhdPLpDMs=;
	b=Rg3eQ/F2fnvCJbIr+W7t0/p0rTWwDEd2iXUBJ8p3UddYT3LrGfhl+WGv3xv7HDkxNbG9
	 BEZTGcPmgpbd9cQKOirxgRqwl4Z2A1Zbo1KSq7jEGnQgN9fE45XwONdIRXPVO3NAFgjzO
	 9rxOVxJSGGeQ8MvqxoUIm/2D0DP3WQbGl7gr3hfUPHZEKyRGVakIt1pTpRg+Af41KOHXD
	 grYSLESn6bS8t8n/zHw/1bnzCv2j7ILQ89g/PhE6mRSBr0dEYsIizXEkdu+dFzPetgnY+
	 EiuYl+pMqJAHdj6vDmYSJF74tobm1rjWWCxx2znNaPIA1BJQ54/QBUGTcHTCu8eJxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=C42UqJiL;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F96606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=C42UqJiL
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2090582266b.3
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796159883; x=1796764683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ix1qgSMn6tEwl7taPzGjl8r6FSof/x31DqLhdPLpDMs=;
        b=C42UqJiLrGVD0hm4hnjXClOo7k6Z5mfcgcF7fEPbDGzeUl8WP4X3pUDclfWK64d8TR
         hJw3dDfI9IFAZmuHGz+feWLs5X0f1Z6wqrZ3vlgyHn+GJZPFYgLArDRsUyVybZcqBFe9
         ZEZzinAT6H9e9BG82GZx+q+PMFLUiPdSBVYZL5OhthxfL8HxMwmgg+cWg1MAk/ZtjZnK
         c7UBNTualXhR3M+7ZplxhFrP57mIEbgLo4OszH8UyUXFe8SS1+C7kTgBtftqu+rh3xOU
         2L6H7Vj4LXA6cGA7QfWrbRm5xksA6vItr0hewKLMeryht+/sWnebJDZu0SlChO1ZKfGU
         VAdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159883; x=1796764683;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ix1qgSMn6tEwl7taPzGjl8r6FSof/x31DqLhdPLpDMs=;
        b=pHFqlj22ZaV5QVBZ+VOMJPCm5hXbTI2XvQVq14BW97SdBZMHnU8IQ7UcSQovfar2qB
         KMz/yLrUSHKmqT+fdIYgTEABENsXTscg5UiUFzFvwKIScII/9s86Rnf7vPSjBaebFrbM
         uA0HikGP+PaMk1ju8TSibB4CAvudGY2riyrARFP1bn/T+TYcEMk43j0uqZq6JwsoWAS3
         bkWp4xBzomXDXOu16oEOBWXHdcRYUI8Fv8QHdbt31I23Rz6qWqSmMnuHDCKrRRzdcykm
         ctzk4CD98Lr5LwvmWpH/ZmiuxA4XxJPFvAuz1kvIYHXqoLCBExW193slRO8tv2X57UCR
         X6uA==
X-Forwarded-Encrypted: i=1; AL+hErGpFk9gJiCr09PKzRhbV/pmQQ0Rl2rJ0tu7EFczfvhxMWGf6YbN9+MxrXpkYzbMiaBy0hiL1JQUUxBJ8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+r12ESOG/Pltb+yGxnMdVgNdgNoxwTszKrwL80teCC1vjdZP4+
	32y1N8KfVC5qMpCZ07V6m+U1zhdJGDUh/m7bbI5diKvU8GpwCc6/B8YkTWigHDswSUkvQ+mqogP
	nnFOVn+WD3Q==
X-Gm-Gg: AZFdTZcNmNhVwm+fUcVkezk/bHFpRY/yyncHQWgB4oBhcT8tNF9NDaxPJIdomyRhrCd
	TZvh47eiZ6i4Zz+WFXj8BUGxjXyQ0CkcCsJMQM91Dr+GWhAbjkz+bbEA/rjTJwHdouXwotLGbd+
	RGUU4gneWb5k5uDhF3nIGwglaXxZ5sfQ8VIjttAEmQJgVX4Vtp5jzyH0p9B9bBDwblKsZAZLpKd
	HOptqhMB8qIpS88F2HZwIqMzVCUoWPIABmvQqyEB9MAwvwEJZoAMVEumWbQkhWeC354QYkoACS0
	kRBKQmUvft8wOuevoHhvaBIK33/S0LbBXZlj5usZm8YE8434g7Vr9Ig9gu3/xrEs1Q4emCNxZGO
	RSe7aOExCvDYVjF3cKN86jV7lePuFYH87IMh/ouqVUn4hNZoBQHgAhnQrAp409Thh/C6X7sSS8x
	ya+iz0HaB5tK1YDHh7fdTtbHf/xfSzbq1d0EtYnk1lSgmB5dUm9O1SjH8qBpSYCAFRGydIBlUbW
	GLsxNaq5bjGxqLu2ggX6gsG/eAisgPQEePIn/RiMqcHx05+HSIOQAgR5ZB6gcWRxvwIF8nXWaCK
	JqcIzaRXogNle85Mahh/
X-Received: by 2002:a17:906:9e2b:b0:c26:2a2:b91d with SMTP id a640c23a62f3a-c513a39f13fmr2541160166b.6.1796159883190;
        Tue, 01 Dec 2026 13:18:03 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce0ea3d3402sm4790491a12.14.2026.12.01.13.18.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:18:02 -0800 (PST)
Message-ID: <a2b455a2-fe1e-428a-85b5-42e1784b5209@suse.com>
Date: Wed, 2 Dec 2026 07:47:57 +1030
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
Subject: Re: [PATCH v2 0/4] btrfs: scrub: support low bwlimits
To: Boris Burkov <boris@bur.io>, linux-btrfs@vger.kernel.org,
 kernel-team@fb.com
References: <cover.1796087540.git.boris@bur.io>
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
In-Reply-To: <cover.1796087540.git.boris@bur.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/1 11:44, Boris Burkov 写道:
> Scrub currently bottoms out at 512KiB/s bwlimit, and below that the logic
> doesn't make much sense. But if we support it naively, we ruin high speed
> scrubbing and add unacceptably long uninterruptible sleeps.
> 
> Therefore, to support arbitrarily slow scrubs, we must also spruce up some of
> the sleeping / pausing / cancelling logic.
> 
> Changelog:
> v2:
> - simplify the last patch which was splitting bios below the
>    scrub stripe level. Just throttle per 64k stripe and avoid issues with bitmap
>    concurrency.
> - remove the bwlimit changed via sysfs wakeup logic which was buggy
>    and over-engineered.
> 

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> 
> Boris Burkov (4):
>    btrfs: scrub: release the commit root paths before pausing
>    btrfs: scrub: cancellable pause during throttle sleep
>    btrfs: scrub: handle bwlimit below 512KiB
>    btrfs: scrub: throttle per stripe instead of per stripe group
> 
>   fs/btrfs/scrub.c | 108 +++++++++++++++++++++++------------------------
>   1 file changed, 53 insertions(+), 55 deletions(-)
> 

