Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245011;
	b=R3JPcn930ZeM8TTbsWf5IeXH0ntjzTCuFvn6dYTFzvpvB60OFlFSordsR2JQB1w8+ySW
	 X+gZ9SidCg76CzLyEq5p07MQA/0ZRaJHBYf5Fkyasc2mq8jEu2S2Hq0DBetCAFfij+T8d
	 GnN6O+9habLD4/MKWMbvXhNWRTgPvzTX/S+RsGyYN1UzMJvV95v5yZrAECqC4ZrP1pDUg
	 PLLDcCG5djuWmTEEUPXrOvrHj25na8RrSw+1Nrt8WWkWkt4Y7Es6YkNtlGvgxBWBbNqKo
	 QRTBOsfwZthIBQnv9c5IMnRrITObVPyzScMW1UBZAFmUgOO7AEcgyzlwhjHNSlLgacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
	b=ciJldncJwnfisJdfklyjENzKxIcZVcW/LiYeKH30zTIyZreo26DgQr4NgnvRn4b5WNca
	 B88Ri4hecjZy64sqYjMx4fq45YRmD+00/BqKvioefKkIg56Y8wGAy9J9orCt/9m78fsz2
	 sjn5SEjSL21leqAmiPBH58shyQ82wSL4yA2zOhG80dA5cJhU3szREoiLiul6OmbQ31Bvd
	 Hehze0Huupf0NvHHvGERT87K5FQrwtyNlJ04biNp9HTekvnp4upZDSFrNCVxZ4OPICqgM
	 RXIGXZSeg0fJ+yEQwRmWYNbMQ37HRG3oPIN3Sx31F6qTrWlyicuMtEEqMGv3sGUu2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GhZQ7r8J;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F94606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 20:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GhZQ7r8J
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so10322075a12.1
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 12:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796245009; x=1796849809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
        b=GhZQ7r8JeIvPgg2OD7ao7plQcYxlsjbddPrOP8woyfacRMFTHHuBdf0XeEejOAPcZT
         nI/Jz7aZdPVKYfp224u0/Wc3u0K9Y+NTziPB1S1l/OINVrOt9AB+gvQ97wNbm+0Oy4MG
         /oAvTJ89FOVxoCGF9FW2FLrBGWbmMcTI3UCvNH/wtlLdhVsAJFhWtmoZ92SfNm7ktrpF
         /YqljGFQ4MOYOTPJZNPIhd7v7D9wgouBhgifCFd2HBsV+y6j2RW1vnFL+HGUHK0sdNuu
         f4aT5J/Ees5/CV+7LGdEYrX0XtF7NyMK1S2gmhrX4mwZpjGnfGYWmmd6RmyV2ESovH8j
         J2aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245009; x=1796849809;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
        b=FL4OpmtMtyfMLeapT13L/lL1XeFJG6m4n6XAndgsjdDHMT8tsClIDETnnUSgDqzV9X
         xohPe4rKuay6ChGTaF+3R7Ns/E1Db57B5c3WoaACY2411DB/RgLVhtr8e9HNJ86EpD3W
         2agcb6QT0/Tz9CH3u3YyX921pZvun3x3ySCniTsoXzaal2a8834nKBSQc4HvuDN0uElJ
         wto6XgCQzX1so9ZPNLnc4+iJJLPXBQWMctMgnl+bHuU1gTYwwnfEP1Kb0aXJu+cGEqn/
         1kUlxO/mwHwXxj+96nxl95nbSyJlj56y5hBcDx/f9RfzhA2tkziCScOuyU14VU+Iqb5C
         BoHQ==
X-Forwarded-Encrypted: i=1; AL+hErHueXw/jG44ZEXgKlMlpjDL9MVhtaTMo8FYugwC1pJX8SRf+DyS3a5bZUJ8ot5U7vZZwC7XqV19MAFE3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AMzx2w8j/dYnS6wRFk3EXTrk6SdABgjJS8Y2ohOiPA07oHA9q
	6k8ZqXU/2GI3AHO3FWE3BTI0PCWTLqYOTAfJURrysGy1rIkUaxRskggUO8TkQyg4pnM=
X-Gm-Gg: AZFdTZcNN7igGCNlGuveGRoQ68DU2YpxKh+JU2zNcxJeWwEuIU4jRrOEIUNDWtRFopW
	YuF8NHs4aQw2sIlTWBff8ebKOOANF+T5R9AWD4yjtfbIE6MqQYMJLFQbXozWXlwuetDdZr0b7E0
	oyO9fwiaCqs2bRRL/YG310OGNemjw/RRENb75i5PPK+fy3e0ooQSKoRBtFYYq4vZrakIOb7wtd/
	Zrw7BRcHGMW9YuOw1B1oH+el5iNmp0fpk1QBAWMu0I6ntTY8HtFOf3dPUqZUYzQcKSp0/lUr68r
	hbIXepzOb+4vG2fF+G14bWUXSWcXursBGiyMlLWzOs8I/1SuufZE1r+pFwWzWZQiXAKQORHPmaC
	H87Owe3WaM+/Ha+mjQrFqxdzyyFH8tgQ1os5u60C9+GLN/4joZ7MOdiSDKlMfvbCdXg7cfBRo6B
	yXZk/x2ra+cYWwS71Ww7bcJzcPgDOQIOiUOaQTnK+K9YqwsJdMEw4EVokNrtk/fAv4j2shfnZx4
	bKKHS33GEvJmfnwioauAQQo3DD/XVaXGDAsH1Aq2gtIsB78O7JxCyfiYxkxP8zokCym1OcAeIOO
	GIxQIIwifFCKPSH4STw1
X-Received: by 2002:a05:6402:440a:b0:6ba:a799:d9b2 with SMTP id 4fb4d7f45d1cf-6baeb8952e8mr21452627a12.25.1796245009327;
        Wed, 02 Dec 2026 12:56:49 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm21926157b3a.21.2026.12.02.12.56.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:56:48 -0800 (PST)
Message-ID: <bebe3421-ee68-4871-b755-8d3be8a5a658@suse.com>
Date: Thu, 3 Dec 2026 07:26:40 +1030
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
Subject: Re: [PATCH v2] btrfs: fix bytes_may_use underflow after a failed tree
 block allocation
To: Vlad Poenaru <vlad.wing@gmail.com>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: mason@kernel.org, osandov@osandov.com, josef@toxicpanda.com,
 fdmanana@suse.com, boris@bur.io, quwenruo.btrfs@gmx.com,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
References: <20261118170332.992625-1-vlad.wing@gmail.com>
 <20261202203656.3429321-1-vlad.wing@gmail.com>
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
In-Reply-To: <20261202203656.3429321-1-vlad.wing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/3 07:06, Vlad Poenaru 写道:
> Hi David,
> 
> Gentle ping on this one. It has Reviewed-by tags from Boris and Qu.
> Is anything else needed before it can go in?

Now merged into for-next.

Thanks for the patch,
Qu

> 
> Thanks,
> Vlad

