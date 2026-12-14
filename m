Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239839;
	b=pEDq9ZA0wenCn/+cuPyBrz6gTuuXCNJEl9zOxNWX6ZTnFupw3CsSgU22Cfwy4SY4blBG
	 +PFHKZcSUz2FQRVC23zrdV8HyE1emR2Bc+a+Ulu6bD9hvT4i2ZILyFHv2N/nG/8VvsLmb
	 WPURSfxRPoQ8Z4Q0eqUWWlfNr4r/YTUSpcAEpQ3xujdAM8RIcuE6onYUQWXs1bu8wEF+n
	 VOwOwX4kH7AEh2E6LmKXekjcsj6xyQrf9bjsOq1c+pJn4O5YqKcPFeNgvXOP6/UMrV2OD
	 jNNHLra+CbdnXKRB057+hANSj7IrIXRsXXmyLphJGt5bf6rcGfTP2Hu3ZCOLCYQkK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
	b=XNbARBTxSqY+r+Nnpi+WccBBeSr0NZYNoRQrv0qO8gnKkFYDYBjH+MnWKF27NyPT3mvN
	 rTuUHF1qjpWH1HvEQIp43zPZwP14/L6chsFRFJeHr091OyPk7u0ZyljcPaf1IhXZxQSiq
	 buLxMcTMqqdhUX32HgZ0j25+qBQjYrooddNSoCyaUmtyMkNqIjh+AGP+A3sqv9EgJLMqR
	 GhcbKmnP10dWGhj3g2BpvIXWCpORFDQcFl+kVNawOPp8mAcAcGrc49P4SIpifdp/Re59e
	 rg2P59W7isKSTTbL99/bp5QEDCOtfs+dGxAfS+5IXmlhDB7OmITVhZxEjJo0eXeKiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gbLaoDuR;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CC3606B5AE
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 09:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CC3606B5AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gbLaoDuR
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3740062a12.3
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 01:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239836; x=1797844636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
        b=gbLaoDuRkl1C6owJ1CpKkQXHS98Ncl/HNO/pHeZ7GHK6ft5dALxfj2L50RxkO510ED
         Bs438dUTiaXhCYNlAS0C8y/a5bPq/RC5LoM2PC+Vw0uQhcrY2l+qLzgeOHO+ebS916Mn
         v4Rk51smp4hMhdWKgpe+IlJT03qvUJ3XcSmhVH6Ku8LRUun6q03HVNawbNP/cPiKNDUb
         xsHuIw1TaB4GqRZo4DIddV/JkHh4T/Q9NQt12HU2X83TpuiWrLQv5nHI/yPUFmYzT8Di
         qqvgOfFQ3mZ9EcCCTsq1RnQrQS4zvPdExcT3JYxVILnUDfBkzmNXjmt3kqHr2r5kvkWS
         voCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239836; x=1797844636;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
        b=nfq3Rq+SZdGEKELa1hVrRY9XFuQTMbYdw4jatd2m6GEh5cwhv3yVzv93Y+6VnSRZh9
         n7qosgV6kto6Nk5ZqXF8xeY41Xabl0xJ4xwxl805enDlgBo6bWvVjEkIW2wzaVOG63mG
         dD8ggLnMJuflGrXlXazjmM+iUEsmeZkCLAG/397sY01pTcgiioT2OgABzQFpiu11a9dm
         82G56s99lZuoTn3/6HofAkEYO8BPqT2rwqCmf5RhDH9KirjGhA0PQ8Ku+c9FhCUgvUoi
         hYPOC43cx+I3GfFOKySZbNJoumBSF++IPOo2AvLzBYAoH1O20aReC84kI87K2w/RH2DO
         EE4g==
X-Gm-Message-State: AB4q+uEyjahb6lmELXLIMOIScR0HP4gBYlbi5NxhMjIb5N++xcKiulGK
	shiFahYSN6/yS1yi2atyWKtaf/fTqiCuDaiSiTeW1R2ZPDJIV8V/BR0RHILVjh2e0ck=
X-Gm-Gg: AZFdTZcEyo6MbfVztFKwgACfnQ1zeDOr2SK+rT3lcwlPzh2OAU08jkO2hHWP92GOA8d
	kGf2AruMmUi10sj2NlDlbGsoiVoYmYuXv1bIZoeAWZJD5XBmNV8JJniUMFkvEOddbUYwljxFZIm
	/QKN4+ZYYGHp83WVqCmFQlvvez9QJu1wY96sryWYGoN0VuDAzCHiTjpOATSDN4YMI8Lb+WQB6uf
	uFWkuRJNKA/lEo3mpBePDwZU0XeF0iuciVpNKPmUU7pa5Ct4rDr40pkO/zM1+p5BOwZ4nwV+HTL
	aVULVY9OTXMaFrQKnMm5MuKwUbC7TpF037mK2f1/7yS91BnCIOsE4K32XR6wLlG606R172lXkc4
	9mdP2Ekmrx9oMzJ3DeIdKhrFowX1Vw6RU6U9Bzu86oJyeZRqtCC3hcgun5KoGPXPLwRK4T1Kxu/
	fNSktajFiyJ89Jn33429HeLLprRjxUOF1VFXSD17QkK1BI6dJ8rvRGdNHx7n5sJDy+mx+5n5IK/
	xho0QNJfciF2Mi8NbOtouXkdBv68uQtnL0k0G3Rwx0QV+5BhPybjUy946576IyT46fqvlzqeeRA
	2D9M+0psrZqioFug//WUI8Tfp6qZu+CkcxwKirAbwmw=
X-Received: by 2002:a05:6402:2355:b0:6ac:73f8:2e4f with SMTP id 4fb4d7f45d1cf-6c6fa6d0217mr207636a12.29.1797239836453;
        Mon, 14 Dec 2026 01:17:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm3078964b3a.4.2026.12.14.01.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:17:15 -0800 (PST)
Message-ID: <282670c6-5dff-4766-b8bf-fca3b064f0b2@suse.com>
Date: Mon, 14 Dec 2026 19:47:10 +1030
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
Subject: Re: [PATCH v4 1/2] iomap: don't rely on bi_vcnt when copying back
 bounced reads
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <9eb539b16166a7d18f4cf1e4bc282a7fa3deb564.1796980162.git.wqu@suse.com>
 <ax-u1Jj5uPnElfiU@infradead.org>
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
In-Reply-To: <ax-u1Jj5uPnElfiU@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/14 19:24, Christoph Hellwig 写道:
> Looks good:
> 
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> But you forgot to include the iomap maintainer,

Not sure if nowadays maintainers are still happy seeing patches CCed to 
them, especially considering how many LLM generated ones are already 
CCing maintainers.

> and this probably should
> be a separate series / individual patch given that noting in your patch
> 2 relies on it.

Right, the two patches can be merged separately. The btrfs one doesn't 
really rely on it. It's just exposed during development.

Thanks,
Qu
