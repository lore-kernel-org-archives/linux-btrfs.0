Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797145;
	b=lnMqi1IeyzSgafEbL8k3hWXbkfywyItF2SgGGyfsX+0WgDT6n6ah9svMAyqb+2FBef0P
	 g9QWhAx0ajo4JW+mj93kBYkJOFFnU+Mpyb/8mpiwfGNYRxLrQKt3cVYYiooi9qRrWXBFb
	 p0be3Ip6MzbgfiIxV+Rto0GyIfq9WVBzlv4jWG+c+hY2IL3FHKej0rTlioYxrWW//ld8u
	 793+5ar32Evg8sJjOMjh+mFoRV7OkXGZJlUGnkoGrxRR6zbqYnWUoJJrqUyhA8nuzcFuo
	 cntLnka71TMVHFfXzEFctSrqpEkDfenVOAD+n0Dl8oFfXx/N/y99xSJee5sXEyBN8SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=23PEvczDXqsFes/iG3ZFFRpuY2EAxorKv4h9MIX21mg=;
	b=H5X3HRXozceiW5CLmhpw7J/THHeOh+FvxxjWPYNUoxhmr7N6Ax0qNmUPUHtnEQeuQmkD
	 LmXOx1yAgy8LKonynuy/IiDwPMgNysWqTQGMcMufygkliJHiyAuxX+ZVjFTLHv4T+KuQp
	 z4QKSt7k2LCkC2XT2UXxioB0emKGNIEnBdr16NCqfJjQANwKQksccyZhR+mLVfvXRtNl4
	 408gzuvqGJe6FbVSHvIHHzqMpwXUuaGP/YSVhA+IQycJkSY6gs9SPSo0V8q/BKl4ktoyg
	 djcVaOc7xLewcYRlaslykTpydMO05NpIrgem1gbuUcH0Np/b2MGVUMua1v7CwVjziRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ct8ERf0+;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A924E606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 20:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A924E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ct8ERf0+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso22038055e9.2
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 12:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797797143; x=1798401943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23PEvczDXqsFes/iG3ZFFRpuY2EAxorKv4h9MIX21mg=;
        b=ct8ERf0+FHNE9FqWPfR/W4Q2SH1Z35DdFO3HWF/bx+IGHK7Xc4FBLPbNVJhyc7AYDz
         cOIfpD29CarDhGpHYsaGJ6y2lep7tBQhlC/mj3sFvevFYZTAiwS0hCLslIOnF4hYBpfm
         WyqHU7+YnGyMb1L2UeRDK7HbPHmtEl336d+xnEf8m2yKUuOOm3LsVQo9R69yaNk7LlUC
         IRXUKM446sVIh6p2xzHKcyzAAZrlNDQXYnOkI8m+MKAmEeLZ/iqhHWCvQsQaCykAnDFb
         aM8pvS7p7MgjjAZs/WF3izAe4fAtW+mwutbQJaf5kVE1G8FPqGmj+i82F2+9oCj2OFqx
         M3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797797143; x=1798401943;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=23PEvczDXqsFes/iG3ZFFRpuY2EAxorKv4h9MIX21mg=;
        b=lMOujN/mjEr1HN8fNcH6tokC0LcVQ+5MUem7xlOWJ+En959FgY+YiTeFrrWSMfWARy
         FePMlKoUXF8cHKuh0Ol/DIoAEffNDXmnxIVosPW115ktehgBqeFXD+WwAPZ5ozxjMkq3
         lY0WFpFQ2Ng30xYbUOc5TK7icz9D9aYiXH0y8iceFZ+hAVcO9Gt3dDekdtwQS/+CUEVA
         NjTBNCdWJGpiDd1Uoh1bDLz3UrzBjrR9xQbyEnwmZk73jrG7GBJLLI9ZM+/v36PYvkcL
         z8+qrjGGBVFlmVslrmhGE6tbZfUk+MeYt0K8kWRRB5f1ao78ftW3aoBuCR5QF63uIJfV
         0nyQ==
X-Gm-Message-State: AB4q+uFgH5BEepqBqiMqPM5T6wR9jV3uvsDwaZTHIwJGyqPjkd46BUxq
	V+A0LZR/vjwEzFNeUCG3vBtLlUvyEq7w6NDgjbKx4frOFXtNoyasfOWJKnsScLQwsuU=
X-Gm-Gg: AZFdTZc+VaE014EU4OxKJKIgr4TMa4A0v3FvMRUyaCkzVA5rb1SE9sw3iyntJAdPkvJ
	U85na13B6VF6aAHDNBph1ShsP3iKO1/GPcsLQ8F55LDTaIFbfa5BT4IE0C5Rni5HpYKUS/PNxZ6
	rUJlJ62EgvTnGtEHs7K4t8QH6GKQtjrUevfm4uLV6J9vccSzokbEeBCtH2e17CIl6YwitjckdaF
	y5LNmK8G4ZZ5MZGG9m8maAsoDqkDYdwPiblRzaKjXbH8K3SA6WXvE7vAc6/+Mc8hrYZ+20s4lSU
	MUkMfXRwmQvzMMEFtKZuxyxIZbkuMmQj2MDweusYepzlEA+y60TlJOQPHQcsp7mK+/NxXhxAfCp
	TdfxzXkmrKKpap2nTk8y2iI4jF6OI6DcXyotSQVo1zuMRPBWtLUt+ljCskwphywrlAD0pldgsMB
	v7rAsq8FWBGvRDxA5Ltk8dObrWOiVV+/a9wENBGNvgKRw640dcdBNR+84lDowt3AFhjV4lIIRHU
	QQTRUDlw9jBEw9JO8VQ2prFevlmBA+g5SQIbEtYTNgNZrQmwE0Cq24RHlS3ie/W8gTK2ggggi26
	Oik4VpdjVLzmdKmqH9g1fw455KQ3dSjAyxDsMjItSGA=
X-Received: by 2002:a05:600c:3e8f:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bdb28b7ec7mr77759385e9.17.1797797142981;
        Sun, 20 Dec 2026 12:05:42 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm2844060a91.14.2026.12.20.12.05.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 12:05:40 -0800 (PST)
Message-ID: <dace15a5-dd5b-4a9c-8b52-f296d0f5645d@suse.com>
Date: Mon, 21 Dec 2026 06:35:36 +1030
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
Subject: Re: [PATCH 0/2] btrfs: introduce a new experimental feature,
 RAID56_VSL
To: Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <cover.1788417288.git.wqu@suse.com>
 <20261220153805.576645-1-caberliner@gmail.com>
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
In-Reply-To: <20261220153805.576645-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/21 02:08, Christoph Berliner 写道:
> Hi Qu,
> 
> I tested this series in a VM on top of d9d80a859b (7.3-rc1 time) plus
> 890e2e8ea110. Two hunks needed manual porting (one was only an added
> ASSERT, which I left out). I found no mkfs support on the list, so a
> small helper sets the incompat bit and data_size in the super blocks
> after mkfs.

Then you should already have stop.

The chunk allocation and stripe length are not even implemented.

> 
> Write hole test: three loop devices, data raid5, metadata raid1c3,
> nearly full fs with many holes. Old files are committed, new files are
> written back without a commit, a crash is simulated by mixing device
> images from before and after that writeback, then one device is
> dropped and all old files are verified. To emulate the missing chunk
> type I set BTRFS_STRIPE_LEN to 32K in kernel and progs, so a full
> stripe is 64K with 3 devices. That is a hack, only valid for 3 devices.
> 
> Cases with lost committed files, out of 54 (3 rounds of 18):
> 
>    stripe  datasize  lost
>    64K     none      36
>    64K     64K       24  (expected, chunk type missing)
>    32K     none      16
>    32K     64K        0
> 
> A random write load and reads with each single device missing were
> fine at datasize 64K (3 and 4 devices, 64K stripes). Not tested:
> raid6, scrub, balance, real hardware.
> 
> writehole.sh and vslset.c are attached. I would be glad to run the
> same test on the chunk type patches when they are posted. The scripts
> and the porting were done with the help of an AI assistant (Claude).
> 
> Thanks,
> Christoph

