Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445096;
	b=EXFYaYTKFIVohi+VRkUwdjFMvh6SPkfkRlxAHN3MoMyHgu4UdAOzLeU2dsmhKg0je3qs
	 3GFhH9gUd+/K1vqA0UIWPAYV8auxqa/cMJEGAsTY4JL2twQ4lPBmbuTzqqtK5mowngguF
	 Wq/O/oE/MUXtS92BK+vx8Amr+O/TLweN55f8/kNXY7o85gjcaPimsCSpohZvojWawLyNM
	 l2oqMV3PjaPDEehdrtRpUhm0FlgL/nwT3He630tkn2j+5nplmsb7cKELDNYkiENfHQL+I
	 2f1qvlYLM5T/Gse+U6ZuL1AJObfQWAkCnwLL9PxOXHQO14AKD/kpgmHDpoJGr5xzlxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:References:
	 Content-Language:From:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kmoYMOUrPF1e+hLN45ssUm+Rh1Hxn6IeysoW4J9Zlfo=;
	b=NT1WFqdsy7cGJnTiNWSK5+2phIx4H0wKG8NG/677Vfkz9+xXI/R5uEqNvhEXqofzB7Zm
	 DyUKaeVlGm1SRLw7odWtmmQ61qQuof+8OLOkrHXkDLbL3kJzBfXZk96CNMw3iEicTPe0P
	 Gphtjjese4lQ/MMW8/6KKs+VeDJ+bsJhdcb67M1OexTJ7sePN5Ecij7fZt62vxQCB5E5P
	 N0ox9OKVoQSfsEvvBIZa3d30qdD6yxtSsqtYOYMKRV35yx7X5xyq1cyL/CKmCh5ZbX3PW
	 F/h5xUVAWyaz8b9LeDBQYK+Ntzs5P87D6YzLu61Bg3PHgPHgdZPHJXB8QnOYg2XmOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKQgY2NG;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12149606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 08:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12149606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKQgY2NG
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59b602888cso824376066b.2
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 00:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445094; x=1799049894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:cc:from
         :content-language:references:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmoYMOUrPF1e+hLN45ssUm+Rh1Hxn6IeysoW4J9Zlfo=;
        b=JKQgY2NG5PXr9uxl18TGIubZJybKtt7kFm27CDmt4X1IdUSaiUcMPdPe9L8VXUCxSA
         pzMR6pNTBJNbqVRCiXhzYn8wN1ZjM1JJPRG2I8aT08t/aTUIYOwrNWjJQ3vpXrHhcvIk
         OENQLF4y2eeJk4zWVbn/8uOsXaPLMjhJkVD6rVPKIVRh8mTsFzjhYYMZE/KHIya2Du3n
         8XvXJgEuHjduMqK1QyFXx56QxNtEZ86clW9OIylg6SoRlh+xLwaz4tVeuNyN8ddYSgh4
         Obbnz1mctq/3ud/flAnYsa/WaYB7AW2F96XeNQohJrwAiL3uHI/YpKejj829dv5d1pSA
         SYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445094; x=1799049894;
        h=content-transfer-encoding:content-type:in-reply-to:cc:from
         :content-language:references:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmoYMOUrPF1e+hLN45ssUm+Rh1Hxn6IeysoW4J9Zlfo=;
        b=YIdag8+90uZYeapJ25Fs1X7JQcqXjbkPpe3WRtWf8ug7j31gW+PqSxRPads/Xhx0ga
         Yy//HTKMBvr/V6pkLQe+GeruiqRCpwJk4KARx81GajBo1U6mrMY4p90Ie2qhKnT9KtvQ
         XzFNvgXazrfugvtBwYL20iUZK9qmkv7ztkB8LHYPZom6AvtmQu0M/efzDjKWVx3IN1T7
         4/cvjEeCUZkdAa6TMWmUFOmf7xBbIoUUWDF5vhKHuWmNe92SM3kfajRXApR9OsKYUQJT
         qz+DRyig+kz7KZNuMFdrgS9r4Rf9CUbxuGWtNC+g4/3k32fuUuNULHe4OCtmYtzqtRVC
         jNsA==
X-Gm-Message-State: AB4q+uHQmqxQeB5xFyzIkq35lgNKbvp1vW080LBpfzYrEQONW+HNHtVI
	eVRu0Isfu5hJyog9HTdFaai0x5nhEkDo6A21i729N4NYv/bHaazaM3lVRal+vG/hnZ8=
X-Gm-Gg: AZFdTZe38YmBuKLiHqM5UdgRlCdAWXyiNLjJV3ThGqYUynSAPry4eiow0QXlooiCRH/
	UFeqUhhuZJTO7btTUaw5is+t8RI5+5J6yi+UNPnt0COZCgjnu9ylKSM6Nq+MmPUSiZ+mIwkrANx
	ZEmTaUIJGbb+3OdE1OzS1PbuEWC3sxv7Q54wDTp26nFIbRmbI8oDRvrEKGbPzYQLzgDpPH/pIPD
	Z6jSdeZWYV5Qz5p9Y5G9+t8mj0Dvh8uHHKIR6HM7itQZYIMF1wUs1MwOqvrd+8O9ehhj9yLh+o6
	TqEPZfhvQ+/1RdrNskDn3MLqeqeYYK2nOIT2+e5w9EDITkpNRX9pudJTyiTsG5E/odk9jMifNSX
	GnkczTcJtfMWqKq3n3QWbQWmKbANgYFc495aoi2DxxTj08QiG6dTuN4cGDdq6LVwQDy1OkyrvSL
	zIeqRR/e6uSWJ7aLkdqL/JS/Q8g8Ase6TWV8cgrRUwUeA9ve410otuj2WNwVw+Y59K11ObzZZxV
	stTajO2B30PumFI+rcvjMChvaLM16ztCeHuUht5qdfQTa7lv1P1fWUPPpmv8+ENQJ0Jli1McEw5
	dvdHwsIjKSIwnWNIYFWexSxLKWKAXrXDyxKkwXFXtIACmMEr5VRiPxVDveEAzIlHOh1s6tosDCf
	Yeg9GXu+WBJuZZDzjL2EYN/iIzzY=
X-Received: by 2002:a17:907:86aa:b0:c59:894f:49d7 with SMTP id a640c23a62f3a-c59ea92e7e5mr1169575266b.40.1798445094105;
        Mon, 28 Dec 2026 00:04:54 -0800 (PST)
Received: from ?IPV6:2a01:799:3a1:9700:4c40:ac17:382c:c169? ([2a01:799:3a1:9700:4c40:ac17:382c:c169])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm763509866b.24.2026.12.28.00.04.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 00:04:53 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <1e70c733-ba0d-4051-b8ab-fd6d28419c24@gmail.com>
Date: Mon, 28 Dec 2026 09:04:52 +0100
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
Reply-To: torsteine+linux@gmail.com
Subject: Re: About future RAID56 + replace/scrub patches
To: Qu Wenruo <wqu@suse.com>
References: <340cf4e7-3b99-42eb-94f0-2738cbb0c600@suse.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>,
 Christoph Berliner <caberliner@gmail.com>
In-Reply-To: <340cf4e7-3b99-42eb-94f0-2738cbb0c600@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Den 28.12.2026 00:53, skrev Qu Wenruo:
> Hi Torstein and Christoph,
> 
> [CURRENT RAID56 REPLACE BUGS]
> Firstly I want to thank you both for the recent patchsets for RAID56 
> scrub/replace and fstests.
> 
> Those patches are indeed exposing problem that I have never thought 
> about in the past, thus the current mirror based scrub for RAID56 data 
> stripes is not a good fit (at least for now).
> 
> This includes all kinds of corner cases, caused by different status in 
> the same vertical stripe.
> We can have 3 different status, and mixed in the same vertical stripe:
> (I'm already ignoring metadata RAID56 here)
> 
> - Has extent, has csum
> 
> - Has extent, no csum
> 
> - No extent, no csum
> 
> Those complex combination is the source of all kinds of problems, and is 
> bringing me tons of headaches now.
> 
> [CURRENT RAID56 IN BTRFS]
> One thing I want to mention is that, currently RAID56 (not only for 
> metadata but also for data) is already discourage.
> Just running mkfs with RAID56 profiles will already give out warnings.
> 
> There is the long existing write hole problems, then all the new exposed 
> bugs from you two.
> 
> 
> On the other hand, a lot of fixes from you two are not small, although 
> they are indeed fixing bugs, I have a concern that, a lot of those won't 
> really move the RAID56 feature out of the discouraged feature anyway.
> 
> As the write hole problem is never going to be addressed.
> 
> [FUTURE OF RAID56]
> Furthermore, there are already two candidates of future RAID56 rework:
> 
> - RAID56 RST support from Johannes
>    Which is using the RST feature to decluster the vertical stripe
>    handling.
>    There is already a RFC patchset for that:
> 
> https://lore.kernel.org/linux-btrfs/20260619090211.497100-1- 
> johannes.thumshirn@wdc.com/
> 
> 
> - Variable stripe length (VSL) from me
>    Only the first part (smaller csum granularity) is submitted.
>    The chunk building part is not yet submitted.
>    But it will soon be updated.
> 
> I can not say too much for RAID56 RST, but for my solution, one sector 
> will cover a full stripe, but we can still rebuild the content by 
> csum_unit. which is smaller than sectorsize.
> 
> E.g.
> Sectorsize:                    16K
> Csum unit:                    4K
> 
> RAID5 VSL full stripe length:  16K
> RAID5 stripe legnth:            4K for 4 data stripes
>                                  8K for 2 data stripes
> 
> So that there are only 3 states for a full stripe:
> 
> - All csum units have extent and csum
>    Every csum unit repaired will be written back during replace.
> 
> - All csum units have extent but no csum
>    Again, if a csum unit is repaired, it will be written back for replace
>    target.
> 
> - All csum units have no extent
>    The vertical stripe will be skipped.
> 
> This means if we go the VSL path (and maybe RST path too), a lot of 
> extra fixes from you two will become dead code, and only makes sense for 
> the legacy and already discouraged RAID56 features.
> 
> Furthermore, the mirror based scrub/replace will work just fine for 
> RAID56 VSL data stripes, without the extra fixes.
> 
> [MY ADVICE]
> This is only my advice, nothing will be enforced:
> 
>    Please only send out small patches that also fix bugs out of RAID56
>    + scrub/replace.
> 
> For example, Torstein's fix, which writebacks the free sectors that is 
> involved during vertical stripe rebuild, is indeed going to fix a lot of 
> RAID56 replace bugs.
> 
> But for VSL path, that mixed case will be gone, a vertical stripe will 
> never have mixed sectors with and without an extent.

I will send patches 1, 4 and 7 of v4 as a separate series, as they are 
not only for RAID56 replace.

Patches 2, 3, 5 and 6 only matter for the current RAID56 format.
You can hold off on applying them until you are ready.

I also have a prototype that closes the write hole for data on the 
current format.
It has two parts, one for COW writes and one for writes in place.


Example with RAID5 on 3 devices:

1) COW: never write new data into a full stripe that has live data.

                     devA      devB      devC
    full stripe 0    A         (free)    P        <- A is live, so closed
    full stripe 1    B         C         P        <- new data goes here

    After a power loss only stripe 1 can have a wrong P, and B and C were
    not committed yet.
    The free space in stripe 0 can be used again when A is deleted, or 
after a balance.

2) NOCOW and prealloc: these must write into a full stripe with live 
data, so they go through a small journal first.

    write B in place
      |
      |- 1. write new B + new P to the journal, flush
      |
      |- 2. write B to devB, P to devC   <- power loss here: B and P
      |                                     may not match
      \- next mount: replay B and P from the journal

The costs are the unused space in closed stripes, and slower NOCOW writes:
4K + fsync went from 36 to 12 IOPS, in a VM with simulated HDDs.

It needs a compat_ro bit, but the data layout does not change. So 
existing arrays could be converted without a new mkfs.

A small cache (1:500) could reduse the IOPS lose.

It is about 3700 lines.



Thanks,
Torstein

> 
> Thanks,
> Qu

