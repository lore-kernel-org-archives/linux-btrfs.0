Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202676;
	b=W0dhuJ9ADvSSm8tn3QdKxYKaioA6QqNIKJONuMUjdFHo6nrM+dbPc/H/RV9lYK9UrUlK
	 KcePdlgQB8Xm0FOxSG3fQVWDoAS68ur/FESJMNQxq9tdn1MVzB48Q8kCrvV6GdPo7j/iA
	 riSxsm+vnqr10bxB2CBBGaJLvFecA2a/KvsXrEix2tr+9R1vLjReb9184CgNYTrdDS7fq
	 J44lOzdeeXPfHjJlmrsBoBJNDN6DuxmpByo41GQxl9nri8a9p0FuAqdF+FAMU7LacNO6/
	 3Lo7xALLRiji6YRnxmlvParVqpUi84JAOK5EJnprONaqlvfU0B23Nw1tR9khUS/0HDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
	b=1NI/OmBhR1YLd//V6xw0Avi7UWtyOlBcr/8+tB48XSp++3PukMmSuzNaInyPl775etsG
	 aRdyLvng4id/Y4SLzfoE1CRwwHz9p8cBpynmsPRGe4uQHBAP3yY6rljWE1XQ4aogzNwMq
	 HMabBCETr3LtvCwskgVujMBlt8KE/s6E+QYabcrT7f8uwbxuhZlapoKophJVoAUR6r3yQ
	 dg4I8CHZKBY9zbhhXQRf1QAYEk7nxXOGdFzjXFe6k7JbRUV4Yo+DHFARH/uFEbLbGlB/H
	 1V3E0yJeiozdnNChfDmsQndpShrHDNyJXk/nlPNAbMFrH3/3Pa9K4icgeseQW9yJhIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PmQSa1yx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F8D606A329
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 22:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PmQSa1yx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so32736215e9.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 14:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797202674; x=1797807474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
        b=PmQSa1yxXwxRQxqqdEs3jWtdqo3GrjndrZIqD4RI1nbkhw9ROApxmq+Y68qrCggA4F
         Od16uv0BEZeDId5Z2AKn66KerXS786KPi6GiXXb59XH6Lo8fzmP89s1oj25DHRu+9coY
         4puPstBTv7cQZev1nPmWx4fvG7Y/PhGWlvmRd8OTDH6OA1oIUl/VmIlmDiM8bNfb3yIS
         KrXjj4lZzb871u1WrMreec31G0Z0/q8xSFEaZm0Eb1ZVgoUCHw/X5Pa5oWoAgBYwW/KG
         GaxQu8fsZxwT05W5bV0WE/3g8RHMMEzEH3cqNZZ5YxrZw6eW2Q+vYvN0k4kfX50GrgwE
         UcUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202674; x=1797807474;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
        b=sRhwSAVYG2qW0T2yJ8xTH2NIPVGCDFYNwkciPUyQETqLZf+l5Maa3UQTt6RFhRKa9Q
         WqgBTa+73a6CkwTNAaKm3irI+XOlZuARxaPJ2kIJD7Posi36vWpm/GBcWDSDZQtH+pRE
         R1iuMsHejkk1ygWVarHSarfbJMBqS3XMADJVroMXY1411ylxakoAy3jGGqg67gwk4wqI
         kj4qP9u0keT2JV99x4EXoMNUVR15Qbkf3jUMiCXl70OkRm6S7yoMM64Fy73Usdh6Q7HC
         xxggRCvw3ZX4aysfCruCpBc8tOkGVBeBd3X6PemxoLKK/GiIsf11Wx8ct7v8aQhSWdne
         tVCA==
X-Forwarded-Encrypted: i=1; AL+hErFsaN0wcm/d0tBhs4WUoCIdyo055kuoeSN6IbSJoh67mbD53w3eiOwGr1tAjJKO1YeFZFgtzrS24XHskQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9vrZxiYBeydadm3T8YS63tgYQfbCE9p6To+n/aQlgh/27C64qp
	PvGspM5EiRH4nftUXATLE8yvNLBDHqGVtPNGU+q3jFBcNOONOiPYZjRs4iCIK392eCs=
X-Gm-Gg: AZFdTZeuQjl3MfWCflO+42cbAOqxZK7r29L0ZPLz2eo502nCuQg9B/5VbXoo9+GLmvX
	qooWyFzRxGXzksE/9REGMI18bCya9twafhNacpqkRcKzG3sufAjFnCE5K+pYcFXlehOsb2davo3
	3JsQo5iE4csymWtUOf/PcBkr2lOhHpiBqFATq19ouDOIGqZRaMm27S7dyKtjn/bM+ezACVz9LgF
	wJDvZvYvRCwjtFErbBdCtJVp+Nidl7RevKs2bHO7umpEe4orSMQUjgkg1qI+B3LXezQtls1pEIo
	u6+ByCrb7AYcWk/10hMudB3cYTzNutzsLbqF797xIPPf1EjPdtjnvrsFFyayRKNxN75t0PunLsl
	sHIWeKOzjznHxMbpw2uuQYUDT+OTJ4agCy05USFIQDwoku6f4zm4cNZ2WocaB0p9nBsrrZxWL1s
	Gn8N/w3WnEgafSh8J4zyElYlj/baLtqHU7DIRWwIJbkh+H4vlt10MVGRiHj9hUZGxNy/7/970oX
	n1JUxXwHzUmDdDkdZ10NN42Alpmc1cYNP0aaAH+5rM9xWW9UBQjzLzW3fgh5/nZVVOTzN/WW7vy
	D+VHndKzjH8td6RjObU/vw==
X-Received: by 2002:a05:600c:6387:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd84eef79fmr2098225e9.29.1797202673883;
        Sun, 13 Dec 2026 14:57:53 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm24017415eec.26.2026.12.13.14.57.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:57:52 -0800 (PST)
Message-ID: <3c0baf19-ad11-475e-9883-df09dd9da3ad@suse.com>
Date: Mon, 14 Dec 2026 09:27:41 +1030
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
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: davispuh@gmail.com, miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, linux-btrfs@vger.kernel.org
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <20261213212553.43715-1-davispuh@gmail.com>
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
In-Reply-To: <20261213212553.43715-1-davispuh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/14 07:55, davispuh@gmail.com 写道:
> Hi,
> 
> On Fri, 11 Dec 2026 09:31, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>>
>> Now, there's one subtle reason why we might accept more than 255
>> characters: Windows.
>>
>> Apparently windows also has a 255 character limit, but when they did
>> their (completely broken garbage) UCS-2 thing, they made it be 255
>> UCS-2 characters.
>>
>> That's not the same thing as 255 full unicode characters, but if you
>> translate it to a sane format (ie UTF-8), it can become 765 bytes.
>>
>> Put another way: I think we at the VFS layer should limit path
>> components to that. And because 765 bytes is such an odd limit, let's
>> just make it be 1kB with the terminating zero byte.
> 
> Yes, please don't enforce filename limit smaller than 765 bytes.
> My use case is that I have a lot of Unicode filenames/paths on NTFS
> filesystem and I haven't been able to copy them to BTRFS filesystem due
> to `BTRFS_NAME_LEN`. This is why I have been planning on submitting a
> patch to increase it but never got to actually doing it...
> I don't remember if there also were issues with path length limit.

I don't think btrfs has extra problems accepting 1K filename length, but 
simply increase that BTRFS_NAME_LEN to 1K will easily cause 
compatibility problems.

As tree-checker will reject any filename larger than BTRFS_NAME_LEN.
So if newer kernels generate a filename larger than 255 bytes, older 
kernel will refuse to read such tree blocks in the first place.

So even if you want to enlarge that, you have to introduce a new 
compatibility flag.

I know this strict checks can be problematic, but that tree-checker also 
helped us finding a lot of hardware memory bitflip.
So that tree-checker will definitely stay.

Thanks,
Qu
> 
> PS. This is only reason why I still have this NTFS filesystem and I
> would rather copy files and delete it.
> 
> Best regards,
> Dāvis Mosāns

