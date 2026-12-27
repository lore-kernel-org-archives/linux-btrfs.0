Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415648;
	b=nTBbu0YhmvcQtGhR8NhlOhM/S+E/uCfF1fQryQmiMVznmR2DAeziNbznNWz7M+YXCh+B
	 pyHRSopNFargVkzTmehwWjqaqJjfRSp7Qj4TBo4jldHPljPPjosHO/5jwFlkH2AamU1p/
	 m+adWQjq1n6Aj6tbfNottNjfCMLv8cWsykZ/l/eQZ71SHwg3X7Ag1+T5q+W6qdA1IDTjb
	 q4PO/p+SkuLmMiLhj83VhFEGtzeq34q+nqJ2yXKHW74wE4l4MDMhtAd0uTBvnc0pSWDVp
	 OLwDukB93OcuN6tIQZJ6CIQ/NdTIiWrHOq8VdWu5uK1IM6tBnI+TfQjfsCMllVhLUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:From:
	 Subject:Autocrypt:Content-Type:Content-Transfer-Encoding;
	bh=GncUpjI1b8HUCUxw1sqIsry0ou9vnrjoJOUPvDdPv2A=;
	b=MOBC0qFlsBdTnL7dK2+kOmANhk9cF3VCjbNOR0wEj3zIssaGVZlErUjyhH0MQrqv/NJl
	 XHKx7ZAtrG19/qVrFvas6YCqqYve+oQnrXztQc0ZuztVS8iEh/hual3Fix+b5HpzrmuPt
	 FV+WuflHvQKCYhPCBW3r0aAQEkJQfVwM/bM55VJdrvr5IoM+AqWwcHyaA7o26E6aKZlOB
	 sEW3g6Qj6hENsDuxFxqI11dR0NmiSb2Y5ziFpKSVHALY/jseUrtATh2clB+5Z9rn1mi56
	 1SP5OUjL5I1xdgFJXiCaRgaG0Xtfd0/lm3vjGTKJVQWOCKLoXfk5Af/xSEWbtRiNRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="fOE0y/46";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CE2606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 23:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fOE0y/46
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5793095a12.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 15:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798415647; x=1799020447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GncUpjI1b8HUCUxw1sqIsry0ou9vnrjoJOUPvDdPv2A=;
        b=fOE0y/460uKLexvv+MPDmI3BqFX0t/qsgQw921qqA2mTzoxwmNOEqn0C6zY3kSQRTn
         9ohRxYfbOmlH3KF3I50Gr/GsGZGdOBiqkVhZTIKDKUDopcnCiVC4IPRLyWStQhHpSJE7
         Utp2O8uXHWtU2C7t21HSRFDRpxB+XafUnUvLUvsCM5wCD0Xqldxwd0EWwxgXmTPN0erB
         WLcJozC6qL2EYxSl+RyzDDn3v6Mr2nPThe51AL3zK1NeOnKhYyIzh2J+FaCPA21tHxYy
         6cdNTPpf1FUJZT7a+Ah2OK0S0WgKd7lfgcFbYUhLLAkshZBfiBsAbICL6YQVZlGO2tCA
         Wbzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415647; x=1799020447;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GncUpjI1b8HUCUxw1sqIsry0ou9vnrjoJOUPvDdPv2A=;
        b=QjUSFuZHp0Xstv860ngiLLxevk7BlfGKz8Y+b/H0FBtbj8vnQHE4DJvZCKWJuzKKWs
         dIHY3kpJJGLyId4m+8KQKBTgCCXsn+ZzTiU+6XUUe3HyP0EhnBjUO6EiRtq6iRSVEgwt
         //eJtCwtH8wtFmB85iyn6p6v+NvZUB/AY9VcAafChEs/QsKQqhplPf+Mi0x6keKR9eso
         J5I6pNvTamc93ypCyp+DkqQY0FR9jWprHrRisV5sBeWJhWB8z2byS/3LX2c1eZDtci3d
         rdQVGuIVlAQJ5OI75Cl6z8UCG5m0DsZQILjm/0zzsIjvMZJBrRG+JmXiN8nQGdH69nx3
         mZEQ==
X-Forwarded-Encrypted: i=1; AL+hErGEQghfJX7NjwYEdTh2h6Nm3abnsCQsW9ZGxakkGmDgZLwp3ps/Ykl8u65vfW3pM4vN0wiUoEUmYyd2vQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkmv7S6r2W1wxxPKkKkBZnOMqtW5KJ9dDPfr4SNcXT/xymXY+v
	loHV4CPfkeFGqRhfum2phABMWc7j1W1R6dZbK/bAym+dB/uW/HuLLiaXjMD3havhbWg=
X-Gm-Gg: AZFdTZeV+rD0Kvwlm6WKAk5vr60fMu+ZSqcT4OR+fsMzDbFM4fZiArfSIWk/vzZqlVq
	MvC6YEClItMnOqo5VD5cmMrnTIL/ti5CTYL0qtiiOdllVpJKQZsGxQfw8cPHjnesYVgK0Vtd6cZ
	LxEAERegRHK7UFncM2SCZFdhP1oETnfOHr+RUsFNx5TS7kTj3OYh45xTQX4EATO9fZnVHPRDBG8
	MxDW9Ac9grxrlRU7hSEzuKbPzyfokzT16mNAHVd1x16ZQI40ScXsrMn/yKA0Bre0QWs15E2GuVP
	5ZocqjTdXPSKiiV+2vrJtHEIigVmhT7d82cQ7wKsSHyfHDlcxkBYcSEPMNEPUii33QQFyz+nNZz
	6Y2ARCBhHkPJ7g6QvWIopmEJltFK2pkXD0VL9XTe1zig3S0WvyykwOwFSYEsBgjfD1UR8zbIMcg
	lWD1chwbol8gdpHlIfbt7ijE5KYCgqfo9nS6X0jNSUBGHRYeVDsG745d2cjnKjjDwjFcQGoULg+
	3IrSveBCU5HRueP+sKD3FBW+dUO55p6ZAQmTWK9v2aYqVeNV5GwB2DKvYYqKOZX4Gm4Z5vcAe4B
	+1bwwaiujHOcBiltHA/AlCflNCcegDUQ2HZ/LpManmI=
X-Received: by 2002:a05:6402:1f11:b0:6d2:bbaa:a765 with SMTP id 4fb4d7f45d1cf-6d2ff8cc118mr9355941a12.32.1798415646722;
        Sun, 27 Dec 2026 15:54:06 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm18631212b3a.53.2026.12.27.15.54.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:54:04 -0800 (PST)
Message-ID: <340cf4e7-3b99-42eb-94f0-2738cbb0c600@suse.com>
Date: Mon, 28 Dec 2026 10:23:59 +1030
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
Content-Language: en-US
To: Torstein Eide <torsteine+linux@gmail.com>,
 Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
From: Qu Wenruo <wqu@suse.com>
Subject: About future RAID56 + replace/scrub patches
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
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Torstein and Christoph,

[CURRENT RAID56 REPLACE BUGS]
Firstly I want to thank you both for the recent patchsets for RAID56 
scrub/replace and fstests.

Those patches are indeed exposing problem that I have never thought 
about in the past, thus the current mirror based scrub for RAID56 data 
stripes is not a good fit (at least for now).

This includes all kinds of corner cases, caused by different status in 
the same vertical stripe.
We can have 3 different status, and mixed in the same vertical stripe:
(I'm already ignoring metadata RAID56 here)

- Has extent, has csum

- Has extent, no csum

- No extent, no csum

Those complex combination is the source of all kinds of problems, and is 
bringing me tons of headaches now.

[CURRENT RAID56 IN BTRFS]
One thing I want to mention is that, currently RAID56 (not only for 
metadata but also for data) is already discourage.
Just running mkfs with RAID56 profiles will already give out warnings.

There is the long existing write hole problems, then all the new exposed 
bugs from you two.


On the other hand, a lot of fixes from you two are not small, although 
they are indeed fixing bugs, I have a concern that, a lot of those won't 
really move the RAID56 feature out of the discouraged feature anyway.

As the write hole problem is never going to be addressed.

[FUTURE OF RAID56]
Furthermore, there are already two candidates of future RAID56 rework:

- RAID56 RST support from Johannes
   Which is using the RST feature to decluster the vertical stripe
   handling.
   There is already a RFC patchset for that:
  
https://lore.kernel.org/linux-btrfs/20260619090211.497100-1-johannes.thumshirn@wdc.com/


- Variable stripe length (VSL) from me
   Only the first part (smaller csum granularity) is submitted.
   The chunk building part is not yet submitted.
   But it will soon be updated.

I can not say too much for RAID56 RST, but for my solution, one sector 
will cover a full stripe, but we can still rebuild the content by 
csum_unit. which is smaller than sectorsize.

E.g.
Sectorsize:                    16K
Csum unit:	                4K

RAID5 VSL full stripe length:  16K
RAID5 stripe legnth:            4K for 4 data stripes
                                 8K for 2 data stripes

So that there are only 3 states for a full stripe:

- All csum units have extent and csum
   Every csum unit repaired will be written back during replace.

- All csum units have extent but no csum
   Again, if a csum unit is repaired, it will be written back for replace
   target.

- All csum units have no extent
   The vertical stripe will be skipped.

This means if we go the VSL path (and maybe RST path too), a lot of 
extra fixes from you two will become dead code, and only makes sense for 
the legacy and already discouraged RAID56 features.

Furthermore, the mirror based scrub/replace will work just fine for 
RAID56 VSL data stripes, without the extra fixes.

[MY ADVICE]
This is only my advice, nothing will be enforced:

   Please only send out small patches that also fix bugs out of RAID56
   + scrub/replace.

For example, Torstein's fix, which writebacks the free sectors that is 
involved during vertical stripe rebuild, is indeed going to fix a lot of 
RAID56 replace bugs.

But for VSL path, that mixed case will be gone, a vertical stripe will 
never have mixed sectors with and without an extent.

Thanks,
Qu
