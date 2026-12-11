Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985147;
	b=EqNUbIwJ2PCdNRMqLJtoKdKiIRXXk9QP+0ZnEFsZR66UGtzbLjsE+PnpH1Mh07/FbcK1
	 DzCwqXJ3sBVQFLWiV5mS9s3eGnGySfK8VRNeJcu+6Vyfqu7r7YrN3qGmKtTzhgKHB/1tb
	 a1hC2i4YdQDAARNAilU48O7u/KL2dCSY3CYJiWOITxujX14kz8m22LcQkCOtQXw7cUvBU
	 a68STo2PnAAmpWZYBqpFgj4VvjElel3gJdmGNctUTFPCs+ot/yHlovSLk+2lBqDJd5u3S
	 AmgRVJyi1vqQgrIIdqF5pBrBX8ZWLtBOkG3NBawxp7GFs0qw+csJeQY34Nb0dF+3fCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
	b=5AdaPY9HrCBdE5LqMB35+IMlCHn8uDaE7RSxfrgvOJeqIqVGdHdNuyM64BnFO9oUaXXm
	 ZWM6CK3nb0bPojVFbR0QXqrrfeLXJWkTnh8FPe/kUKptUS/7DJ4JUR3heIOjAvk2lqaud
	 Lg0c9MKUtW5i5ua3K6vqoBrpNDcB+LecxsFg5gcJjtCvQAOoZ5Fmk8xWWnsdfndmExGo1
	 +bX44xVzH1RnR2ruT+NPGIXgnhRGJJua9Zwl2Xg8IbN8DVDpFQmw4BBgckXGwVLN7x0l1
	 uo67/4/8JYgwVtNE5MwUSwZtkBl2Zc4UGBkLDpDlFaLzzHJVOJu7C2soNc5hNmxBtlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ds4FnnHc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3636B606A31D
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 10:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3636B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ds4FnnHc
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b0dba37a7fso6084717b3.0
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 02:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985146; cv=none;
        d=google.com; s=arc-20260327;
        b=SRaHw+lORGYqhSuqcIi8r46Dwv6Ny34K3pIrCCT6uX92QJ4v9JnTCou0xJeAODreRj
         OsRzxRX25+6GTfbEL5xFXhRVsd3oUSRB1BTLT4Huz3Juw4StmDb/JTMtigWhgpRQdWLE
         1zb9PJqI2F9JZlksSbCcR4SMJ/aVB8xAozPmMgs/qt5jr6DwpS0rWYA8qFb+nsc7jcR3
         fWsRVmJop+DJ9aBKNJLney0HAJ8b2N6R+Moon46l5FQ9e/4/xvJDagS5iIukzAOMFTeV
         4+xOWccIOj+7DwKGE0xtGrAttgekaUhDZE/y+FvfSQ44XlkNnfznlPM+o8UEwvwlXHcz
         DFqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        fh=zgXwplFaVbPuWuAGxv2BxphPfAauJlY/TK8iWCrLVMM=;
        b=EoskgRYitEpcOD0mKIy2AWa7+tRLT9ukZ5VleTvg6XTLH2sUQkxs1QtYgusg6JuaZE
         lypKR/X0TPqU7nZ3+u0FeIlwkIvwvSsl4zJXDIt5Tn9ixJoWe7GJQO/Rqjsex2YJkWYn
         xwUFaG01KgGWs4Eyay2kkNTsPP//us01vU/qxOdhaBv3Yp+yC/MMLoCnFdiIaex7hd+j
         UaCbC/tyeotCJaLLTGKqivdux1i0CWmBr0IUG+O3Tr2uDeijoQiBh4bma3PVZid75eNq
         TWqRsOnMe41mWys3M1T9m84T3j3VrWeWBnTjN5+DYfWyNd93FyDvJvU0Q9gaiAkdCOQp
         L84w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796985146; x=1797589946; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        b=ds4FnnHc3UML43Y1IAgBSP2h+tE4oNCn6I5MnqoM4kX+oJRh/jec/we6nC9btBlyql
         dG73js1hghypLOsvNzZFVdZchb8PNO8eBONSirg8mYZerMe0Fv+yw/LqJcbJZvqNFiNy
         /bGpveYY7sV/hG9LWt+dszWdVBjBBr1EiAjhg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985146; x=1797589946;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        b=wzxpi7sRsKgbdBjGTd3DQwdICpXx+5bve4I11ov9ikV5UxB1pvq9ZbKxEVr+cGsk1A
         hOEN82CPUbHPn2733Ng4WeWv80x9j3pIlBH2Tjj6Cqa+xjGNuxOSm7nDFUfgwWmCt61X
         ousW/aIoWqmTARcNhBOA4QnjWFadku+AQKTGBJPNAK/x54GBan0YEs0PUQIay3FFYg56
         wsGxrCXKZsF+2QWGMg8f7TPxd4wyUg48kpNUmw3iW1OIb4or21o3Q3ch0ObHDYyWiJPd
         ZUompS52fGEeMlO7SS4N0wYs59r0OlO3n55L8DUyZmmwW67+VnXm1Y1cEf0VFTpbJyun
         vJqg==
X-Forwarded-Encrypted: i=1; AL+hErFIXcWeg4Rd1WaOjgVKRn5w1PclKsC3edR27euFZ1v8DnpR7B6yBlsXSTL0znyCTWhJfhjvLpRbv76Hiw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NWs+sajorRBOLAnwK6Iv0wcZmB7hzj/Jjk+M+t81rrNbTymyn
	HqBEJ5r43Lz6MKnz1B4OwvEIWJpODRZfPnGGmrjEDy3mbYmTjMJpJs+SPCFxXh/wkw5T61lS/Lk
	WvE5SozbM/M91TtsMeU7PQ8n8hS4LyVkBGl5pOtwb+A==
X-Gm-Gg: AZFdTZc+wGCZYf4jRHCxt/U9w9MbzouoPGDPmOy/1SzmvzNueKzaD9i+lzfGmz4p/wk
	DUbiUE9mnNnCacMRatE52LrGawEHAz/z9lsd0tGTY2FmCnzACzgnz/gDJBEMAGVTLz+fnL4BznL
	i/ZfzcpGrqfaoPeD1NR6UtOPE90b0dr8OIq3C9K5q4AynGmpcI1yFra9myO3XX91Y1SRn+R4AId
	PtxBj0PVU6WAzwwPcKSwE9u9zPbj6KGO0dtjKVYUDhdHycH/7/sK67+uJi7jC/nK/1FgzOqzc0t
	sZQs8wSy63WRaesL492D6psRJzbYPILv1oecJ7kPEI0LO863OcJzLvXevqA6E6Wf0JqHMF0ILmB
	lQbr2eV4gC03RPUCQKLpGP2MFk+3aY2ip+oBQiuG/qip6pi5Rzm2WtLdagDCBJQDmEAXEodMjU5
	/fVDNnaGSkpTGCIRa49TaNNDOZON4Ld0UWsaxOtwdZ/3jenT6vpX2SPXA61YMM1vWqVEZC6my40
	Z6HMCik9w9OOc09W0GYs2BMcX0fbSLHHrHS
X-Received: by 2002:a05:690c:c50d:b0:8b4:fc2d:2fbd with SMTP id
 00721157ae682-8b75ea7c172mr10854877b3.22.1796985146266; Fri, 11 Dec 2026
 02:32:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 10:32:24 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 02:32:10 -0800
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 04:31:53 -0600
In-Reply-To: <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
References: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com> <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Fri, 11 Dec 2026 10:32:24 +0000
X-Gm-Features: Aa3M54ojCtrDFq48h0TBpWWyNdjtq70nZtu9HNq0y1uSR5ec-XZIAybDaDPJr2o
Message-ID: <CAFaZ9eoKggW2inHRE0cBG_RpyXST90Zrzwrj6GswRP6yUoHOoA@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: quwenruo.btrfs@gmx.com
Cc: stable@vger.kernel.org, wqu@suse.com, dsterba@suse.com, 
	linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com, tiwai@suse.de, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026/12/11 20:10, Qu Wenruo wrote:
> Stop mixing two unrelated fixes.
>
> Mixing the two into a series makes no sense.

Agreed, sorry about that. I've resent them as two separate patches:

https://lore.kernel.org/r/20261211-btrfs-meta-61-v2-v2-1-166de6924ea5@certik.com
https://lore.kernel.org/r/20261211-alsa-oss-61-v2-v2-1-3e39e622aa95@certik.com

Please disregard this series. I won't bundle unrelated fixes again.

Thanks,
Dickson
