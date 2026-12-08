Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703780;
	b=3jw8Pdz3j7NU38dUEgmUQUc4iAfYQmnclWFXT6mbmFai9S5Kppgkb2QQn9mmKPvpi1J5
	 bF10ootZRaWLH7RmZkhwrbpSA21n2pF+TfWg3q8JRB2SCYkPThwONgWUKSdds+HYv/wLl
	 2QI+Wx/y11lTcPNwxdqHBWsFkCbcw/pLfFwGhEPzU5iQxLqkCUdOwgZTB8MmEF3X8vLu/
	 18ZXDfhcPL+llNazGb5TEhHJvaRF+LjPQ4VCcSREUfwW4uDNO3xlNTJmOW7t9HGissr9b
	 ywHLg9aAsU6rKwoCoPPfMvPveek2UlPYuUCv1KT4GmKIOdvu3jGQJfdzIurilQjI0SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QMbENmDN3d5Zdi0oZGZRHWybHh56LgjDNLUDTLNqbgU=;
	b=svn7TSkcxr/K6DVBw2vBs5fntVzQDidVnaDH8BacyWMwOUQlwiV0PPpJoN15ZD8UEI6R
	 QzoIVCAglt4AVvrvTdi6AVjzNWt99zFH1NpGNfw5Wim9GDp0G23P/fjH9HItkmfXMwqld
	 gw6rlABP7pM3skcE+KesGctkXuLiNymBpBM51y10buCfRrsxg4V9husTOCY5W9c22E+NM
	 ey0FlNJBahfYvXxQDNjquZzEu/rPlUmXpbNeXjboRlXSnANVYAIIxku4FtVnfx6WHHou7
	 YqBzM+5oQsajHxdQllebds/YUMtEnJHoHE5T22Wpah23bOjBiI/BVOEOvAsEL3gCSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="as/uHbby";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B1C606A32D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 04:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=as/uHbby
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so5100844a12.2
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 20:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796703778; x=1797308578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMbENmDN3d5Zdi0oZGZRHWybHh56LgjDNLUDTLNqbgU=;
        b=as/uHbbyNKvGRBBEfv9mb6InB/1bbMVXNda0KgHbdzXAy3O7S/+zZqlduqIYea6fGu
         ccIrIG/s0hvy9lmX792Sv9Y4TEXW/vehkVplC4zIY365zKyNqO69IDWVHEiEWrSRiCh7
         pnTlvG7IxBu6MhB5lzpEx3Th0GA6IFPb8j19tkFsqKy+vdJX/6gWZYFsMBQVpgdcG3bd
         Srn1nQhSRVbb39km8AdW5OtOlVaUkQoHEVBfHSCpdrQXQ54jXiqQbQRYKpU1ZMLqejaI
         cwexV5u8HnyGrP6g/TsB1kOUTu1vllbE0Y3CQEnmSzOHAPSxqAeb6WktRnUdsj8kewk0
         thFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703778; x=1797308578;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMbENmDN3d5Zdi0oZGZRHWybHh56LgjDNLUDTLNqbgU=;
        b=hxvBFsSe9g98J2WhVeJrTfy/flOjvHxnBSt71mB5wGLXoxdEl0V6MnTIOtKBnarjPL
         6UQEUibbM8h4zqitl9p6F/IrfHH2rmIYxogBjiyJyWgP4fMIkwxQ2k2MVfHl7Rr6fAPC
         QE9VwRhnXqgchDD0nzj5JDH5yqtf2vzWtzpscyvOzwa3GLjdO3jK9Rgn/Ty00IG/SYbP
         /msip+o6vDaeyeSZRZm1MrLE2hJNLVe6Cd1tD2zngBy4ys6kM0uIddQvocdewdccVdsR
         bal9zWNAAvdkRAkrJNN4M77Ybb3855/JuOkglEAVaS7nQddzl1H9bTkfR6r9TK1wTdCg
         uqRg==
X-Gm-Message-State: AB4q+uFQrXQ62dkJ3gYHjA1OoIqibaB7GO35Xhh/DRvWVCm2OQAmT0IP
	W9dl34etcKj1Dr+YI2OhJRnNJBuK3oyTfnMFxH8wU5JalZIDuQ1UU9BBFeNSc5Ve3vA=
X-Gm-Gg: AZFdTZfyzWbdkVTNDEkrlzXcTAdOLzUeZ+DtqdALJ1Bsw07Ek4eJd/SNYKB9dRYNyrW
	vJP4BRERrKOqTdwXD+IKIj7sl5G4d1RMBjtp5EITf9g8Jxv1uKalOVn3d4oPKM5Mhy5GtaQsrDA
	p1Xfl6q8euA/+3z3rTzhHC6Xbd0knn2xx68+elZmWFTioi2YGG554dqtFE8QnEpCwKys7IkUP2+
	/5M/WZtRqQmntwzqVhjA/XhT35n7NPlupPthdd6/m6YEsP1o1Uy6KlHhvD/9RKfCQ+boIJiJL/R
	WcxupZwlKN6l7q0JkR8NKG0fuqtgQRa/ziIpKtxAJ5/RRHgOmH6wTtV/wxipuE9h+kk1bsEr5Tv
	GIUN6bwRpR/NpIIMhPbdKiUv2bd/FdTyle8ZyF11KQjN/udvXsQB5fBtpZ+A4X9qkyc1tnkq2sL
	rM/ljmWprRknmkWQRlXIQOWbP7E5TH/zOy3hbQ6etIjpTHOW0HGxC1sqjIQObne2bhfClbHDhet
	aRidRoWKe6y6BMlQiOa/HQxLpl2NOxX/IfMXGiM6dqvZ/c7HA8Rk6N5mlbNSDeVvXamyLEl7fYm
	s6Z+j1/lrUI+SLJ4G7We
X-Received: by 2002:a05:6402:c9e8:b0:6bb:13af:f613 with SMTP id 4fb4d7f45d1cf-6bcc173d793mr7151643a12.36.1796703778266;
        Mon, 07 Dec 2026 20:22:58 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461bb5sm5735095a12.1.2026.12.07.20.22.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:22:57 -0800 (PST)
Message-ID: <44779ea8-a952-4a0c-95a5-ace64f1efcad@suse.com>
Date: Tue, 8 Dec 2026 14:52:50 +1030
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
Subject: Re: [RFC PATCH 0/6] btrfs: support three-copy DUP on one device
To: Li Chen <me@linux.beauty>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 Zorro Lang <zlang@kernel.org>, fstests <fstests@vger.kernel.org>
References: <linux-cover.1796633338.git.me@linux.beauty>
 <2b7baed2-5545-4b10-a15a-09513002f8e6@gmx.com>
 <1a253a8d5f6.66c910f71342146.3579424100677445561@linux.beauty>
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
In-Reply-To: <1a253a8d5f6.66c910f71342146.3579424100677445561@linux.beauty>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/8 13:48, Li Chen 写道:
> Hi Wenruo,
> 
> Thanks for your reply, and sorry for not giving the full context earlier
> 
>   ---- On Tue, 08 Dec 2026 04:53:11 +0800  Qu Wenruo <quwenruo.btrfs@gmx.com> wrote ---
>   >
>   >
>   > 在 2026/12/8 01:07, Li Chen 写道:
>   > > One intended use is spacecraft storage exposed to radiation-induced bit
>   > > upsets.
>   >
>   > Typical LLM overstatement.
>   >
>   > In that case, your storage controller is the weakest link. With it down,
>   > no matter how many copies there are, it will be not recoverable.
>   
> This use case actually comes from a real-world issue I ran into after recently joining
> a low-Earth orbit satellite startup, where I've been working on locking down the linux kernel
> because we're looking to run high-compute SoCs without radiation hardening and heavy workloads on orbit.
> 
> You're totally right that if the controller dies for good, all copies are toast anyway.
> For temporary connection glitches, though, we have an external MCU running our automated
> recovery (FDIR) that can just hard-reboot the main processor.
> 
> Using DUP:3 is really meant for when the drive is still working fine, but two copies of a
> sector get corrupted. In space, radiation makes bit-flips and data corruption way more
> common than on Earth—especially as you go to higher orbits. Honestly, dealing with that
> kind of corruption is still one of the biggest headaches in aerospace right now.
In that case, btrfs is definitely not your best choice.

A lot of features are definitely not useful for your usage, but you 
still have to pay tons of extra maintainance overhead. E.g. metadata COW 
overhead which can greatly reduce your flash storage lifespan.

There are things like FTRFS or even fsverity over other fses for 
read-only files.

Finally, without radiation hardening, the main memory itself can easily 
be the cause of all kinds of errors.
Without exposing to the low orbit, computers on earth are already 
reporting memory flips.

We know this because btrfs is already reporting it thanks to 
tree-checker, but that also means btrfs has tons of metadata to corrupt 
in the first place.
And no profile can detect/repair such in-memory corruption.

So again, you really shouldn't consider btrfs for this low-orbit 
environment in the first place.

Thanks,
Qu
