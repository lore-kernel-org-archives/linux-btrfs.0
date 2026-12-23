Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020759;
	b=0tfLDxaQPotHr5Uz7kPBT/6RfnHZwjCWPw1dytHGzUORqMSh55L4DuOIe3uIn7+BdCLq
	 y2ungsHmGpvtNQfbY92pywbDsdwOSPB3O3aBQpcxl7ZFzzeJxuWhJO/424KsGrshIVxNn
	 I49O94l6ceI3/4fsoldLgceNKxgRw/5sEDA8DYdar3EWkvvL2QrYCZJSIJxEcgi/j/jzE
	 eZrA7ZCoxo0A2sC03ne6y4/iSQnjKazYulXHPTJ0qh61EBhoAHmFIRmrIU0i0O0eBD1Zl
	 GYLOxEs+WpkgZIpNaFzfA8Pb31X4Z2cis+oHrHqdQSCgy4JXw9nePd2jgCc5UKaLrXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QG90XYWhx5lUKvUPItRvdYv0gtaSLqSHBQeiXQYGDFE=;
	b=RKv7KJ06cUH/iQ2YrhCbKBsnrwEVDlHZVNaMJ/Rz6IadDQCGkIg8AfiZ2Gdn02r5dshf
	 Dy0twCwFpU6W7JIa/VLEURqfSm8sEye88bul9JG5i1+21/iegG3YsRJ8Ju6WeYLEo4FeG
	 N9WipVYXaIHpppuEscySXKFZP4QT5680GqX3uMRxRK8IC0kiABRbT25BXIfKi8kwCt2k/
	 kd1SQxsNVMfshsgrLGd5I1VQh351rSUFx8f14g4ow8r0flVl4sabEFIcDvdQ4PSTJt/fR
	 G6+zbGZfJRk8HwOorFSDBqijmugtAacLXlPdFj8r0sV8OHyri7LXH//qoSPu3PuG4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f7cjqxkF;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D36606A333
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 10:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D36606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f7cjqxkF
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so15707445e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 02:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798020758; x=1798625558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QG90XYWhx5lUKvUPItRvdYv0gtaSLqSHBQeiXQYGDFE=;
        b=f7cjqxkFi34Ha15wM5h91b+QCDS9oWHdKaQTdaHe64NU+qkpm9wJ7ksIWuZOPGMNEO
         a7ccuJ4+LCfkFTnMDNnQUC+qxgC7rNp+t0SYRZW6yz2cmrrBqbyXUvszMS3o0QVumdC/
         djv3lz0rHMxjIGvs2koBYpf9iKruY3mG3c12wgPrVYfQ+4NbPzMVt++FY6BmC5rh21V8
         TclhxLpz5qcD16Pw8WullmG1gYPAzr0CEv5Gaa8FxPoggwsiiTnK+HKQF9kUkqAvnK3D
         A99BeBlFnbnpP117iYUbULavfmAaqnwQ0ECr7vKZxAJ5EotYSP3gPyVpKgniIcUGPxom
         h8Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020758; x=1798625558;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QG90XYWhx5lUKvUPItRvdYv0gtaSLqSHBQeiXQYGDFE=;
        b=DRSl3nyEL+U1dYwo/LYu7FukEty5abkEErwsr7eAIHuMxlPyR/OHdcti+BLuqp3+g+
         mjC+sZGJP71OtEdgCjhX5GmwTHJOsmAyNXghjrVyLc7p6uZGBe9r5RqSuSOr4zvoORkm
         f/shcHuUKD/YmV1Gj+bnn1zobIcZUXyY+1npZ1fclU8RLG3vfGDVSBfvZW1ylRE5EHp2
         Vd4CSkwdy6msDrKr2u4t/AKbJaQyFWK+s0WpavPvJntMcz7lPnLVx8KnFyKENx37UCz1
         hlTo4JwZAjLwI9z+JEdr8U8YQwZM+0mnmdBBlgqrMuoP7KYwr5A1ci9FNcDW2ma+jLPI
         WD9w==
X-Forwarded-Encrypted: i=1; AL+hErEfWDZzcCz4+Mb9u+L3MOjNV4QUZkcz+FiD+jW3lpIjpAOhsXJk84MFKneSuEqbBaD+ca/qvoC8k8oASw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOhUcLnLg803nvqQK8IOSDSx4Lq6qSkfZi9B5QdRA1w8D6/0Li
	aBQtABeBmKtKO5c6J7iDzPb1zDo8Sg3pPnKPcCYpYdvfoXBK/8+Kw3gllkp3J41vhV4=
X-Gm-Gg: AZFdTZflrLPCEk/bf8DEOBT5hUMOKP2H2cIg34nyPhTAgZoXb+rvCGIOxaFJeGBWHWQ
	1/2Erz8pv8EWLC4tGgm9LajV5v+g5jOOXoTsizkqn1irpvcEWuNE4tBTaM6UKYFQgPhsBEl2h/h
	mH1psWnocEoodHKNCH/q+DR40ZGIxktdB1Pkb04AYTXk4dJn2DiHHJn/g/isD9bVNsAmMgcB5F0
	P/cuQBpf3lIGpHSq5kuWgCbllXwaGMAzgKDI/HQFMKtepKDI3LIcNSDl4cgyHO++zl4Xa8/XMmt
	bRQu0M0GMj2tFwJpyz3uK/v/KfXI6cPLHOt4eYzaH5L4fo269AVL0YNNGGHmB5nbeWtKgIW9pFI
	2xWfseezK7yZ48Iy5RXOf3fOPSSJZFnk8xjoPfKDcoxXFA9Zpjyt/hi6jxXC7myfg/PtxnNiT9l
	NkATrAPp6JdjX4i+v8uAa2HVLIcjrPoPJPbgofxFfd2eq2DAGoaml4W7bdCm/FDXsBR8vy6/jQE
	uYZdbej5CYEk1+F2ocVzTaMpMg1RkYkj4ZJBMYg81qBQC72kbYCqDcW3oyCNuacxTbG5Cs6FC47
	YR3mSivk7PZnWCrdzG8Hq36rj20LG+P+WVd+rh7QT7Y=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr90341155e9.21.1798020757692;
        Wed, 23 Dec 2026 02:12:37 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm10327288a91.4.2026.12.23.02.12.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:36 -0800 (PST)
Message-ID: <27fac27a-c4ed-4e83-9c6f-9816f03b3960@suse.com>
Date: Wed, 23 Dec 2026 20:42:30 +1030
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
To: Li Kaixuan <kaixuan.li@ntu.edu.sg>, Qu Wenruo <quwenruo.btrfs@gmx.com>,
 Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Hanxiang Xu <xuhx@hust.edu.cn>,
 "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "conduct@kernel.org" <conduct@kernel.org>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
 <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
 <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
 <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <3dd3943e-009c-4460-a880-7357692df914@suse.com>
 <SEL0PF8A7A227028188334606FA00D5F018BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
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
In-Reply-To: <SEL0PF8A7A227028188334606FA00D5F018BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 20:39, Li Kaixuan 写道:

> I am asking you to take responsibility for all of your
> remarks and apologize directly to Jiayi.

OK, Sorry to Jiayi.

> 
> Kaixuan
> 
> ________________________________________
> From: Qu Wenruo <wqu@suse.com>
> Sent: Wednesday, 23 December 2026 17:44
> To: Li Kaixuan; Qu Wenruo; Jiayi Zhang
> Cc: David Sterba; Chris Mason; Hanxiang Xu; linux-btrfs@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression pool count
> 
> [Alert: Non-NTU Email] Be cautious before clicking any link or attachment.
> 
> 
> 在 2026/12/23 20:06, Li Kaixuan 写道:
>> Qu,
>>
>>> If you just want to escalate, go ahead, I really don't
>>> care whatever you feel.
>>
>> You didn't copy the Code of Conduct Committee on this
>> reply, so I'm copying them here.
> 
> Because I crafted the reply before your escalation.
> 
>>
>>> Nor respect someone who just wants to use this to
>>> escalate and force anyone to lower the bar.
>>
>> Which review standard would you have to lower to treat
>> contributors with basic respect?
>>
>>> It's also not an execute to contribute to it.
>>
>> I assume you meant "excuse".
>>
>> Even if a tag was wrong, that is still no excuse for the
>> way you spoke to Jiayi.
>>
>>> If you feel offended, then I'm sorry.
>>
>> I asked you to apologize to Jiayi.
>>
>> I stand by my request for a public apology to him in
>> this thread.
> 
> OK, if anyone, including Jiayi, feels offended by calling an
> *assumption* stupid, I'm sorry.
> 
>>
>> Kaixuan L
> 
> ________________________________
> 
> CONFIDENTIALITY: This email is intended solely for the person(s) named and may be confidential and/or privileged. If you are not the intended recipient, please delete it, notify us and do not copy, use, or disclose its contents.
> Towards a sustainable earth: Print only when necessary. Thank you.

