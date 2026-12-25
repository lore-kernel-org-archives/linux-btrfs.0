Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229957;
	b=EsfGZv4Vj2sJkRviF5EqhaPK8YEsgNPxjFi0Q8PeTcj8UOzuapY2uRfolaK/D+s48P/H
	 h7vXHCDB/qxypgPXI9tU5rrAV0ZkyaDXvcw2Qt/PyLmXQLX2kXGjg+XaPsWr4voKA8qKI
	 R3t1C76pCTBb1zXioHvcR1Mtcul8B/uD7Mg/gBJlj1ewJA7UGi5iY/B5edboXtmcIGOKN
	 mUmqHqo7gOk/rsRrDg3Iqkh8hQH5jJWfM6QpupzLVzY3PZoevuQ5evrRnRX0aM1pzHma4
	 9XH9QoRWZ1bEBgJSfWkAtO/I9Dr5ExPZo6wZzJpq9Xb+JgfkkAJtA6RnroxTcngkg2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NLoxYq36XiDFjmyYpttW0twY005uiOxlUB1hF2LcKtE=;
	b=e7KDWAOUC1IkFI4/bLS+nsN4j6Zb+qGx/XudeFiqpPcMHOWcTKY6fFGJiQZlenFJUNvg
	 9wzMGW0jpkiV0q7rmvEuQTsC7pISp3pgaK7RKgNmBlFbct4Efhm16gKysinX8yDedwVPR
	 o+344zy6ouXbNawui24Et/llh1ES1iWtWqBghShV5kkJogB7C6bKcJN6cx5K6/CPGBKK4
	 vv6yKKXJjyAGDOUuDgwgdhayl5sv8m8cD9c3AmxXN3g/19i0HmnkeWgi6oRfiF5zfT1aA
	 XloeU3c3oajN7hZbiINoI16O4r8UMycBS5QQwLWEGU5gsqWn6XrF/4s/UCJql7dUkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M09b3pSv;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D25606A327
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 20:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M09b3pSv
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so2972080f8f.2
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 12:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798229956; x=1798834756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLoxYq36XiDFjmyYpttW0twY005uiOxlUB1hF2LcKtE=;
        b=M09b3pSvcuV6L7blnFml5IAhruHmHS2NPmbw+0HoU1/SzLefS5LMvGcZVECbybaAgj
         /D2v74VPyV0WFjbtd7q6otlJREUNLSLG8IHX7lFUgpf1tRBST+S5sNdAEJjUHYS07hMK
         DuNawBuZ8DDvQX06S6+A3EmzQw++UQrK08+kogXR8p8gFeBlOD57BKnK3KjVkHrw+Bpt
         DLyNXw93DQngssiNRrf4cJV43QfA3wsAl9K8rYh1QnwPS4X/p3PiqI6TTov9NFV5Q6R0
         sDcrirNUmHYXO3evStV/gamSQcvz0QtKgjOePoPL5sgG7TfC01AiR0U9SEg/ymLqZQid
         D/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229956; x=1798834756;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLoxYq36XiDFjmyYpttW0twY005uiOxlUB1hF2LcKtE=;
        b=pBP+At9AspNnLEODt8QYm0VkB2cjIxPOkCb9Mi7SAVMw8i3/pNhuGcg+z9doArn9Xz
         AhFFGfWBg8zuPGvu2E3fOPSKO/r6/6zR29YX7/7VnZnWihYQi4ZSHBA9b8c3LEtUSd2p
         sitJ/rFzmpW7lNhNyyJLarN+wt8q74NU+7oO084ZOf5/TcT9+3GULR1qEy2FDECtlRnA
         aSaqdLvyTkD2krGUmzfjrWvhfi7+qR019aarev3L9K5vCBzmcYLLkjMMHMZEBzrrLiUZ
         Yzs4eLNkDiNIhoV8z9VC+q2365H/9XGAN0hkr3q1tEU8kUv+j2VkcUE0IJCQFrNBAI6y
         L6Ig==
X-Gm-Message-State: AB4q+uEdFZnmLHQGTvenMdGAxITr5WM3ONJAKatswMRHG9CbWr/gW1Mo
	cscHH36nYtcbYMqzfrPe4c4bMScVyjpxFT84OF/csPvZvOn4vHIuETBoD8O9eIMgv4I=
X-Gm-Gg: AZFdTZdqD9Ow6yngOiGVGrWmyzgYKa9BPXc5+MHkRqtDLs4BcAxuSAV7Yl8ARJEjz5n
	5S8nCJLenIWmxBA8/KVSgs/d+DE9yGJGvNoo18fK68s1y2ef74WPMi9oq5dR1BNiFpOELHBERD4
	Dv930nuWEOsClxbL9WnQ6buv9NIsGzCfpcfXBL8tBexQMfPnlhb9Y1cIWxhAOrQMZ9cFPk5dGmw
	8N5N7Oea+A7mMeJ4Tl9WnCFeMnWrIxG8FBIvvZLbHQwpZbXD0VrlL4XNE/7XLRqZwu2BcRre+tA
	kw3iMHUTl8+g4F7sCPZaeybjyPIggiRzBQ40HJxD4XRDfKiZHAHDPmlJhlrtfAgRamhkqog9ip1
	j71vYdO94kQo1v0r/ndKnnq9fHnyPY9delZIFrJDAVPaz0FfBrRsL8f4BgXk3EIhCQ1tYJox67r
	KjHMc8QhK63i7AoED1Ty7p3qjfowRMCWyKLb0el2w6DrkKC0IpbO3JczaZGPmRVD+hYV0ZxPXnB
	wH5metYwkKRyHEwbbrGRnoU6NH5EiFGZP1NVwwgKvCtk0h1fUzh51WKUDn5dSoXcnaxi2baj0fT
	0Gvruuprjx6WkSrZxPDw8a6DRbJTnUAscwDk4pxAwSA=
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr199366795e9.24.1798229955849;
        Fri, 25 Dec 2026 12:19:15 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm2827455a91.7.2026.12.25.12.19.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:19:13 -0800 (PST)
Message-ID: <1d74cd2c-6b0e-4bed-a067-5e902f7660db@suse.com>
Date: Sat, 26 Dec 2026 06:49:08 +1030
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
Subject: Re: [PATCH 1/3] btrfs: scrub: do not overwrite good sectors without a
 checksum
To: Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <3bd133b7-72f1-4b0e-930e-3b96718614d7@gmx.com>
 <20261225201400.174345-1-caberliner@gmail.com>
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
In-Reply-To: <20261225201400.174345-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/26 06:44, Christoph Berliner 写道:
> On Sat, 26 Dec 2026, Qu Wenruo wrote:
>> If you're using nodatasum, there is already no way to distinguish which
>> copy is good.
>>
>> You assume the data on that mirror is stale, but it's also possible that
>> the original mirror has bad data.
>>
>> There is no good way to "fix" this.
>>
>> Thus I don't think we want to put to much effort on NODATASUM cases.
> 
> Right, there is no way to tell which copy is good. That is why the patch only
> leaves sectors alone which can be read without an error, as scrub did for
> non-RAID56 before the rework.

Since one can not tell which mirror is good, using the next mirror or 
the old data can be considered the same.
This applies to the same RAID56 rebuild case.

In that case, I'd prefer to drop this one.

> Only the unreadable sectors are taken from
> another mirror. If the original mirror is the bad one, its sectors just stay
> as they are.
> 
> For RAID56 there is no second copy. If P is stale, for example after a power
> loss, the good sectors around a bad one are overwritten by a wrong rebuild and
> lost.
> 
> If you still think it is not worth the code for NODATASUM, I will drop it in
> v2.
> 
> Thanks,
> Christoph

