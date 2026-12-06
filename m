Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538970;
	b=LfKD7PU4LTwE1OCHGuEnKjd8N1MNsdgDIVg/cWnouk1gn5ORj5lLm3ue9FJgnAebM0VH
	 6gWg8nfWeiPhh6QLJ2DKGzDT5QMRCBMB/BiCuavMxiU6RD75/cljiN6JsS6ieJjs5A/tF
	 FWF+ul9lZ2fUVOCl7ZZizl+e7iIdJgaQLyZf1O0RDwWPZaK2mqe6Fluh7lc2SwWnce5/T
	 sQRHyd+gGuIAqGRmj9XnCgZyS4Ho6k7Xvn6tpsXrgYVwHpA5Ll/9HgwnA6s/B3qicSSXi
	 tTsUqqqxPk8yxmXoBKT+FTvQt9vcFStcAD94SHTD/VNWibSkPF5Ucjdc/qbY8YPJC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rkMWnW/1i922YKoE/gbu6EX2roySc9QFMZh1itxxDzY=;
	b=yWz7kzzTyMR7P6EAv0iJlpu2QJwCRvKln9feCqwHplUXo1bJRaziyDgLm+KWIyf2O6es
	 siQTuMk9kYafps7qkSWCnRxyih/Ry95ZAWp0vPMifqrJiZrnWluUhagB7ihu1sUk0zRNJ
	 n97b9M1pgzK81Cv5aUFM6uo0NoZQ1LZ7xgedfbgBjeOW820rPkwVMLmscrDWTAF7dY3qN
	 W03IvhtZU9C1FKmLwpKLRCYLn2khQBzgvyoytfaWUcGUJHTJp6jcFK9Dir5BFggK1xQzA
	 Hkcx/PkI8qfhXRwFNoH3gExo+FYVt+XKvgZyBp+gdHhwQKPIs4ThAx7cLApLbhQQXjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BaN2Mjke;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3144606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 06:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3144606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BaN2Mjke
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso2478054a12.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 22:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796538968; x=1797143768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rkMWnW/1i922YKoE/gbu6EX2roySc9QFMZh1itxxDzY=;
        b=BaN2Mjkeq9469eaSZdBTK73H0O0922e9CZfeS/lxpbXQeqNeIWgBpni+bfSw7h7fRY
         XVAds66/qo2cT2eLB+HXNkzFzv8p6dO+cuS4OWwuTs9xSxboG0r/u1WMIYQu5lpzFidx
         OxRQR04YHQviNhuH84h+fxXE3tMXsa3G7+U3tzgVJROSGa03ttcsz8WnAZFBdte1v/jK
         B4k41ETJsCRggftwxxybM4Sna/zRYfDvFnc2D/sjTJWHiL9w9KMHH3000K1a7ic+iSWD
         vol5Eoxi8SHneJO/V6NCAlksHviIFILl8vbwh7SPB9IYnH/4W/kmhCupmOxQHS1JOCtg
         IfVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538968; x=1797143768;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rkMWnW/1i922YKoE/gbu6EX2roySc9QFMZh1itxxDzY=;
        b=QtYY9dz4vDbRq0P8Il/n8EH0IrMyoiq1f2FZbASMC0QLJMDZ+TZXblPHorVRv8EAde
         2UUycZm/xTZTglqv4QylW/IHsO6m+OEpBpadWGJJ+d0Uw28tckfFJj7b9Sr6njLRwr5s
         n9lg8c+X2M2gFpCFDOFCkbaDwc0H5gLz3PhGKXzxqAAFXg8KeDtvdF94Oc+bQfvDW/YS
         /Kk89EOABh41EdPod3NdG0Dd3dY66AmkDOuRzzLLZSWV5iuRQMt+5777wbWmnOG+tc48
         vV7wc2VzSRwxq5Bp7WNtNqtE4rwVCDU9SkLDzV+UUf+SIvQmtUIKArX6+cS1N4vo6jK7
         pqAg==
X-Forwarded-Encrypted: i=1; AL+hErE/cpv0o9+u5LPFdlOROZm/+I+sL7+oBdQncdN2D98hXSShVnN7LBC+hiIHBzd0Cv8HNfXh8FJWWgG86Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEths//vNik36Z4AikN0TDZjgbhAgL1Pdn+wslEtBArin1wAT8F
	193Z6bn9zCY2pXq+MitNgxnElseUALSBqVjM1Fg5j/IkYcjsc2IwhOQH+B9+/ExJy7U=
X-Gm-Gg: AZFdTZcEATT+babHyohTDoYJqtWEkc0QkJCdY9Y52C8fkt11OzxhFZQiBEpDbkzTKBd
	e9iAwDrEZVgWgSrRg5GRNfxwVBWuDDcjHfze7GGQ2Rmw6qjo9nlUfVRlpOrQWGT9m9bdkeYrg0A
	2R9xXRFR/i/wnBcQrw0hCb3i307gg6pm/7TY0I3PSNGCfHL2iD2ciZ829B6yE30AJMUqhla9fUc
	65KJG1+ClO9o9NY9eX1KPHztp9MBMkMZHSx064AHqGYXzqfVOD3ZrtxCARBBKKGL3P0A85+ZiOR
	ssEAgktRMiTiZiJVULjhzUC9nA2h+vGJqMs0rckfqwaw/608uesZqirvQjH7eC7lI6Cp0ZpcxN3
	h5v0xI4loyUn/1CBaO6XHpmzb+ojWJmqROuxEud1eCDM/rb40008fLKVQ5X+rwQHnElg3Sojgg4
	1wbHYE/iMRz/OKZXptgGJeMAAJ6xUIcGI8brtkIsFtv4phPAYKbwdBgtyde7/NNzb1pCUFiSEgU
	Gk4+Aap+VIcLv/btQhhnPqjw8AEmkhi/NzNwKErd7qEtXfk8XEHK9GlzQWJB4aXGd4gi1vcd62p
	/RNt8qtNZzi7JVOrF1xU
X-Received: by 2002:a05:6402:1f02:b0:6bb:3e3f:52ec with SMTP id 4fb4d7f45d1cf-6bcc1645ebcmr3809411a12.22.1796538968198;
        Sat, 05 Dec 2026 22:36:08 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm17574440a91.7.2026.12.05.22.36.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 22:36:05 -0800 (PST)
Message-ID: <606006f9-f96d-4ee4-8876-c6902e925fb7@suse.com>
Date: Sun, 6 Dec 2026 17:06:00 +1030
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
Subject: Re: [Linux Kernel Bug] INFO: task hung in btrfs_writepages
From: Qu Wenruo <wqu@suse.com>
To: Jiaming Zhang <r772577952@gmail.com>, David Sterba <dsterba@suse.com>,
 Nick Terrell <terrelln@fb.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org
References: <CANypQFZOAxbWH+p6CmeNDX0pX9MYhNqfQ7AqVpxJZuvA=3s52A@mail.gmail.com>
 <a92b9c06-109c-441b-8dda-57451c51ade4@suse.com>
Content-Language: en-US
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
In-Reply-To: <a92b9c06-109c-441b-8dda-57451c51ade4@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/6 17:03, Qu Wenruo 写道:
> 
> 
> 在 2026/12/6 16:50, Jiaming Zhang 写道:
>> Hi Linux kernel developers and maintainers,
>>
>> We are writing to report a hung-task issue in the Btrfs subsystem,
>> reproducible on the latest version of Linux (v7.4-rc5, commit
>> fe6ff8d5d675).
>>
>> It is triggered by mounting a Btrfs image with zstd compression
>> (requiring CAP_SYS_ADMIN to mount) when memory pressure causes workspace
>> preallocation to fail,
> 
> Test again on the latest for-next.
> 
> There is a patch changed the zstd workspace behavior:
> 
> btrfs: zstd: use a dedicated hidden max level workspace


And update the memory file for your agent to test against the 
development branch, fetched from MAINTAINERS file, before sending any 
report/bug fix.
