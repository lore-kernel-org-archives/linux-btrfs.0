Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797256;
	b=xv7ElT5/O8awaAVDHbzFDhlg6Qfo6BHBg/8Rbodcc/UNE+GdxjTbkBtjsd/8swQZWRDW
	 tRa3ouX3EHVvlMNO+4DD62/9hBV+i+/omvQxjbnDJeIzgHBvAuCvuQKCXShBkYrypVLyG
	 Vl+Kbt5n+j5D5iiE7zEJaHQjdqp9ucIBdgkE1knqZC51S63cvh/KcuOFg2VNndWEtunrJ
	 RMJWnAM+cA036R880e9luxzlMJ4L8juNWjTGB3wXkPA+zrThxw3n0AyTtXd0snIwfNG9t
	 74LoKHaV0/FC7aPV9nDPWNU5dEN/z0Kw0gd1m/nL2cKIR5XAAmGdZjm/xewlizKQhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=A320hdFu3WKHB8KDpj6D41GfGs3SbDmk/HwbjEMHfTs=;
	b=3Qx6AEHjzVMu9LRhqawXB7tz1sA+fB7StViKdOYFdzBMd7PAglTBd1M+vkF01M1oddGH
	 Gb7H0w8cEShwktU56egLw8uDOOlBNEyMuSOMBYIfkNdJPvkYoOyELzOtrgJfipWoE9x8a
	 dLToEtdjeUtNHge70Tlj7pkQSrU/FbrFziQrWW7o/mKEPAoKXl3MeOF9EC5vs8vVtLl7B
	 +hICldifCuHzCWKsj2clkNm8DUR0XCgBryXWHgOK1w5zwgOPwfp3wTYVrBgtMvRAqGlZd
	 9Ij2AjKcWGgbaFOqWBUtcQ96Uw/N7CdK2lXnZ+V6RqWno3AE3KrSha2G4KSuIFhRRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LHNvs0LL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06FA606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 20:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LHNvs0LL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35415165e9.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 12:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797797254; x=1798402054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A320hdFu3WKHB8KDpj6D41GfGs3SbDmk/HwbjEMHfTs=;
        b=LHNvs0LL/Qxtd6DP6icrDXEFatQ7DqhDrIInDapiTnDSI6ipEHRGIU0az7PVlrlEHm
         BUBWPcG+ZrNbf7qPxHZ/ft52htT4b+GDTg4eiDJVFT3A1XdbkIbHTyC9kbm9iem2Cysl
         hDpNgqV2vuKYzJxeWmH+PbRLRGtxmzAJi7RRzr2Vs9RE4GQiNXzf7bSD3WXi562MO4bx
         eKhiqx3EbCuktRgZNVGLEWzVm74njZd2k4slcFjCIi4JYY1ec9LzdCt7Avnmo6P4drqk
         z7MOeSt/Kvl5q+69Uo2jEKBmUINps7ZgjnmZx3qkQsk/I+1q7lM4V1mhC4wWCCA4yHFj
         dveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797797254; x=1798402054;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A320hdFu3WKHB8KDpj6D41GfGs3SbDmk/HwbjEMHfTs=;
        b=TdIPKyQy8LKeBZqJ/4j/GFcmM3Kc7omfFaMaBU6GKy+5h7UJ8rmgYl5mlA2a/sXWZc
         cmMWPXTD06g5klJtrKVTqSr/DXvr9e8QIq9/ZKdvc8dJI0A4N1wuumoxvD1gwm12ni2U
         FwwPHGSWO4hzrGme6OQoxJz28HnfdTmT5Fe02h1mN1rkNMEaMvvp90x/6y2qhgN00BCz
         VpfdKz4FJDOO8RGx1Afsj3ghO7rl91SV/rLAP1TuRvlu2GuQxKWjyaXOYuK3x/rYBuVA
         pRCZGEuQprY4UM8y4oeMCId+/t+qXoW0o4jQY93wy1BLXoaT0jo0M6h1x88K965clOGJ
         svkQ==
X-Gm-Message-State: AB4q+uHV7nOc8TWisUhvqxGyJ2NbqSiYn9uhUBs+hJhwW76vchyDbcqK
	RQFBAi3G+UyywkaGsCHMwaUXmnpPQex2uCmmGLN+6L+UVPG2fsPN9d9V8MxqmyUY/jc=
X-Gm-Gg: AZFdTZchh9Ovx4UJYFyTeDiakiYOoHdLlbbvIv7dXonWjBy+SV9X19Hurow9pC9eomB
	iLehrvE8RADDcePbTnvCfoI7rx9D2K6siPv9Ike3qngsuIwK8tfVrxtUfgwuxBg8IdmMSaGb2Qu
	b+b2BuvR0xAU307BeMP5jix3p/ys0unG9Yotsxd4a8vI3BRpPf7UrhueyVPmNCPyzfOtRP2nXKA
	oRixzzHo2uy/fe0CwnhqFFJ8G67uwEeSl8AlT/MAiJbpnqcl2RjaVg39soPW88U91vlgxXzBQz9
	7BUrhsHkB+GJDfVneH0KqQsSfam0gbyQaxJGcDXO2mYaWPQfIKSIofUVpAxllCZCHTwdlcpbH5d
	yV3opOJRnZaSi1ycCsMn4O8PQZtU5/FTmwfsTsKYcdbRODufuq52Yh0DkBTQ1xAAAfk7wFIcHOX
	vzIhkcFqu862Viq4AzfS9B4ImwwloBnZFFTlrEJ0NkPiqUvUvjeMnJUvzBsBMzmWaYbGYZbqT6V
	mnZzh0UqN4hiR3wJjr7C7SUNSIr/TNFq/tJWVuaRFuWmyqXlJ1CuLnmTrRDW/7h7Tl+J15lUZtN
	FBh7RzIDCewUMIfS12cuSzO/iW7KLeFwfKT2M7MM9xKd
X-Received: by 2002:a05:600c:e544:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdb2734389mr64192445e9.1.1797797253955;
        Sun, 20 Dec 2026 12:07:33 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm3993118a12.21.2026.12.20.12.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 12:07:31 -0800 (PST)
Message-ID: <ffff565e-4894-476b-9fdd-74587764861d@suse.com>
Date: Mon, 21 Dec 2026 06:37:27 +1030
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
Subject: Re: [PATCH 1/2] btrfs: split sectorsize into datasize and sectorsize
To: Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <cover.1788417288.git.wqu@suse.com>
 <9eb239fc2296eca51494c60a3cceb71423cbeb10.1788417288.git.wqu@suse.com>
 <20261220191813.1102331-1-caberliner@gmail.com>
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
In-Reply-To: <20261220191813.1102331-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/21 05:48, Christoph Berliner 写道:
> Hi Qu,
> 
> with datasize 128K, scrub and device replace crash here:

Stop spamming without any knowledge.

data size 128K is not going to be supported in the first place.


