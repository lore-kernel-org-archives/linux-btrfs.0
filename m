Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009281;
	b=cNy2hFRVzbEA/gga3uBMspNBNdLnzvWLWMJSktdwQLOwqSHjY+8YLslPwg5lusbnNkeK
	 1wFGn8+cUgN22RZVDhbAU8fUiOBZZs5+jS8QUYy4/Tgv7T1SrPHWoUgWQud7FpRG+OfLg
	 8TTJqiCVHgEuD6cAg9Dnjq7094TKFU6nJAvcEUiSSam0upSao3N6XPyDssJZN0U9Xudmv
	 pSsAz6tqXfBp86v4NG25CcL8B2jje1rrc7mTthK+S82vunrrkgkfvlAImf4HLUx7LVjLW
	 yYoUbm3fVnQ5/9Dlt/9I193KyI9pWdN5VCN7OAnbLrKwSJ+0C12wZqFyX4eY5rK2b6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZFjahoSPkX4I5PbHY+8QMAmmA0d1d1RetP8a5S0RGY=;
	b=m4GJNPY8LOOpUK2wW6v4xJvwp7EgEaQdOzcChzy4Xyopg+5PqrFqd5z8/rkqItgZEJN7
	 4VexDBKloK8z9SdLChNAF4hUkBCRtowOyxJZM8LZ5GFNlrqhkVFLYljHmbYfyQVBOLpnT
	 kqgo5eKSVPH/be00eFoDQ8jklH7EvJNZ4idd9US4YODOYcDm5AUCwwGlQC79JVEMA8nb/
	 i6+sQfp7Lz+TVBRKeqAGcu8S3/Y6Brj47p8YpxXPbWIYiL9l6rOVL2fUKqA3XiZR3Ei0h
	 Zam3Sx5oNfGlWEk0tTS6q+3uSoV9GdCv+0fm89JFeg6pZ5oZLHUDmhRGnk4G19oyTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fPIYSOZV;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A37606A687
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 07:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A37606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fPIYSOZV
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso12932765e9.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 23:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798009279; x=1798614079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZFjahoSPkX4I5PbHY+8QMAmmA0d1d1RetP8a5S0RGY=;
        b=fPIYSOZVo9+Ffm5V1cRIPjsmwWPoClVXA+pFdE1vbfHBCfkcVKRT8Fn8t9LoOaRAPQ
         66+znLPVEAM87dFtJaNWwo1qpH9qcKzOymifsE6Lkz8J0zGTq91LYLZzdEnHD93GHiBz
         mMYiFn64hiSkMC19U17FAIVrYZtmM1l1r1Mz/H+cVSV+QcRjrnpG3/DqHtuhqTz9wGcn
         afEM6OGPLyWPX7p9nxk1t9D5EOLR2ailCXMq5J8NLywYHXc4JxsoMfAilbiZAUsMahDB
         Np93BT1CKTSUZ5q1jqPDHSqreqvlVuxxi3Jzu1RdiqUguQD1staHAH1g7AlKpXPdK86P
         5apA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009279; x=1798614079;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZFjahoSPkX4I5PbHY+8QMAmmA0d1d1RetP8a5S0RGY=;
        b=T6HcIuLOX18LlzQdEZ+4veCk1o62JjdPmxZsRxEqrd8FwvB1tF8doKGdVtChF8coSX
         UFtId6yc5A0UnZ1+PUsXzGbtGWUVWLlOEF0keY7pkswcrz67oMr7Y8mfOtT7jWx8Vh2n
         Nes9d3H12rEnqXTLa7I7JqOX3ZSQpfs5dh3FxusRrT/M1YN1tjE3Mkh8LvJz5Hqfm/89
         BGap7auzqSp3v0OBj65DilHCAdgyI/LFYiDYgBlYDFoIfabk0JFQ6WS6tP+g8mUbgWDf
         Wx1Izixike0aGCnZSJikaZ1JYjBMFnBXFrV6tgMMH3q9YqJW4BvDcA0NgGFvSfBBFTCw
         RCOA==
X-Forwarded-Encrypted: i=1; AL+hErESaDQDxCDhJPVAx/PCjl9pObDt5UC/IeJm3qdBqqsffjIBI7y9sz/cgIxcQVeDgPDY9aLQH496U0fUng==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnLl9yZhYyzgYCJ1hGF7XYoiZ1WSJHFRk87+wBFyKoyKVn0fJW
	iwwmiqnLS+y/3jsFKYOXHbOWWDZkVSJU9mKPLqTKtZGm8lJwpCy4ulB3uNZPX2aEQWc=
X-Gm-Gg: AZFdTZd9Iet6gffz4Tj/sTsPgFqjMBl2izox0I1naSykNHaxvf+A0UXpd+nS/Xh8HL+
	cN0xdE7v8B0WaAvq9Dt/ScesesdrrtVn4sPFNwnd7gRi2VQyzAs698nnyhyMoFblEikLkVHAD1a
	HVlKrIhsZk61E69WnDEyCWRBYxk85KrEkxcA5AUn4GFRtqvSVaOI5Eh6IQQgwXvmk+m2gZoCjcM
	cf/AVlsTOScKRkno4UgkPMoUfsSwtonSShnNBW3ZWEzkdaMDV1G9oAOfnvoaor3GGJGOOuHCV4o
	EeR6KIxds6J+/a7KW14W0CAtiH425vHZ9uc8DAbhtR4AcfDXWaTPntp8qwGxII9Ib1dxKNw2x8T
	dQN9mLJZL8iy8O+CaEPVUgP/z7HJI4RxjGBrNAIt0ySJWxuKVdoCPv3xxAILqgaFb8E6Wu9M1RS
	7h7IvclsRmCtm5BjbewN7tgy2o4niYoJM5PM1t95hQCEsBtQWERTahpr9PGT6+9lb0ya/WQ0625
	ghqPVlDvo58imA2tt6vh6DFz/6vjDj8dvCnyBMBwl/ynnKck2y0k2DgOaYkdo3HQjvPZmUl/sHB
	kGeCoayV3bomcdlFCa19O3GFvPFYvWxsgXDc8ipPx3I=
X-Received: by 2002:a05:600d:6507:10b0:4bd:b035:9cc4 with SMTP id 5b1f17b1804b1-4bdcf85c89amr54569055e9.1.1798009278954;
        Tue, 22 Dec 2026 23:01:18 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm82417065ad.1.2026.12.22.23.01.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:01:18 -0800 (PST)
Message-ID: <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
Date: Wed, 23 Dec 2026 17:31:11 +1030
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
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Qu Wenruo
 <quwenruo.btrfs@gmx.com>, Kaixuan Li <kaixuan.li@ntu.edu.sg>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Hanxiang Xu <xuhx@hust.edu.cn>, linux-btrfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 17:16, Jiayi Zhang 写道:
> Hi Qu,
> 
>> I suggested nothing, don't randomly add unrelated tags
> 
> I disagree. None of these tags were added randomly.
> 
> In your review of v1, you explicitly suggested:
> 
>> Why not just if (READ_ONCE()) other than taking the lock?
> 
> https://lore.kernel.org/all/5bfd69d9-5922-481b-b992-1a89a30216ed@suse.com/
> 
> I incorporated your feedback and added the Suggested-by tag to
> acknowledge your contribution. If you insist that the tag is
> inappropriate, you may remove it. Documenting any Btrfs-specific
> conventions on the use of Suggested-by would also help new contributors.

Review is not a suggestion, no matter if it's btrfs or other subsystems.

I didn't see any subsystem uses suggested-by for addressed review.
> 
>> nor I see any reply from the other person mentioned in suggested-by.
> 
> Hanxiang Xu proposed this approach in the "Suggested direction" section
> of his original report:
> 
> https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/

Again, it's not suggested-by.

> 
> I would therefore like to retain his Suggested-by tag.
> 
>> Now I also strongly doubt about whether those tags are really useful.
> 
> I find this remark unwarranted. Kaixuan and I have put genuine effort
> into developing this patch, and the tags accurately reflect his
> contribution. If you have specific concerns regarding our authorship,
> please state them explicitly.
> 
> As a new contributor, I welcome constructive criticism, but I expect our
> contributions to be assessed based on facts rather than assumptions. I
> believe mutual respect is important, regardless of how long someone has
> been contributing to the community, and I think you would acknowledge
> that too.

Then don't do any stupid assumption and add such incorrect tags in the 
first place.
Just tell you agent to check and follow the git history of well known 
developers, there are tons of examples to follow.

E.g. btrfs: fix iput imbalance on failure to allocate path in 
log_new_dir_dentries()

There is a link to the original report, which has a suggested fix.


Furthermore, it's not common to have multiple authors/co-developers for 
a simple fix, no to mention you and your co-authors are not well known 
inside the community.

In this LLM flooding era, we have all reasons to question uncommon 
behaviors.

I'll remove the incorrect suggested-by tags during merge.

> 
> Thanks for your review, and happy holidays!
> 
> Best,
> Jiayi

