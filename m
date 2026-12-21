Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887734;
	b=dr2UEVlpdJhrNOxQPAWwhdEhFuc5rklftFOyNECuIny5Rbq0+B4W5JJV/A5h4giUDglE
	 9pk+7gy6q/ddOTbWHL1pskxOm13DVRH9HQVh+QCc7/i0Jgq9PNkB+NRbq6Q/jCc8V3ZdZ
	 tl5EnUoSyZMG1FzllTG1n7nW3ASDYs+tDGduoP/3MNk+H4lXqiURBbZ1calB9tscBNeM+
	 keQLyDSE4EHtOXJPiuFpRQfSMWG9ZYupx9fWwYPTq9K0+GrFEW2W0FgI5R92jhfXsUXbS
	 W+iKlBRoFBWLHmHj1Gg7DBUQmxrHvoUg3rypqkZUfwQmtI+vtu2C2RKG93EM4+Cvn0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Ub1eQsQkqLZgc3QYBe73UyHogVUMqdCGuMQg4FKwd4c=;
	b=lM1vOMG/1yJyldzfNJEcnxqnpEiNBWvtMTZatPua0KKJVvMzYLHh3jQ3zCNnTq1M5y2m
	 zyXR0SyYJSmtVkmBNnnFw0Envfq0iPCgWpFbGd5PJnRq5Q4WvUsIfHuTqmRGOSC9tyLpp
	 9cBMd2HFG23zLtBgbb07f3+BU7h9/nA7i0Y2a4it3/Ex/LdtcZsEcOp6J+5lHNgx0hv2P
	 Y9oi9N75GDmanYZRp3kw4L2ysJeYO6cxUlnVLefX8t/o7BUx7BpsF+9UFIxAOyULWUgBD
	 nncwEMEsyDRCpqu6cRamhTcKTMZtz+PN6J9rNC5m43uo4R8yQj35WY5XA5ezkSzIgEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMR4ovM1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E8A606A33D
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E8A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMR4ovM1
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db06eacdd2so34146137.2
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 13:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887733; cv=none;
        d=google.com; s=arc-20260327;
        b=QVYn4zWA3J9HKmzPM2ZSFvrsqTgg2cq/psU8Wrf3a0e4sTPBPhSv2+EswvH4NorR6E
         jOaoEOONNK5sawaeDpCZM8Zsjr76EXhAdqJ71xYm37f7xmt50LvpM/PFJhdA6qk8SxiJ
         FsR0aT2vVYlElKSUXtpdpDbTutb7EwyCco6fX+RH+8kSanHybV/mpSt+lq2275L6QLbb
         8kc6ngJiTJpDoYeGzuZe5UOAvaPF99VbJK9McgxD/b8kufyw1Eyf4GUxbeaiiO2eOsfC
         kSs7EKTofy5/gjzbncZ9SMdjDRk8cniQOP+nxQFel/e1Un84k1j7fXmasYi503cw9BYQ
         Ghug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Ub1eQsQkqLZgc3QYBe73UyHogVUMqdCGuMQg4FKwd4c=;
        fh=gccavu6KskZuhdxKZGGZqKbRpE8AZv+Jw1v9OVMw784=;
        b=JuYO5P8VdNqOF4vT1ImgYYhnCHvXaaT5kuQirT3LbHte7AoWH/mvOHvqa1sGQXu6G7
         kHPvw0fZxyz8CN9HBhPJ9mWDXePFgXGwEERAxV/sq0qZzb2N+y2mg+a1roeQUWillmoc
         6DORcrH3dINO2doXw5I7Ttvi2DlpHP/1OZcHEH5OLOIhaTQ2OSV7qVOifspyyslq/Gex
         jDTG3V6hRwwB028D/NIVVNynJgO8YhWoN3zudsVCjK75xWTFHJgwcsGdu6h5HM8nvmvG
         q0G4+ptH5SqpzYEfNHr4GAGrOO+biVKKAAIRwZGxwmN4lfgltMm1vV3m5G3p0pTVNwlC
         mzhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797887733; x=1798492533; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ub1eQsQkqLZgc3QYBe73UyHogVUMqdCGuMQg4FKwd4c=;
        b=oMR4ovM1VEcH70Iyrz04Gt9ALCLgmmuH2lUyM59ynjzioAPvyhbO4z4uEaFIrvGk4D
         fJC7Eze2BXww8LDqHEe9UssRIZewq7kJPEkx/bytwSAAh5ENkTIXn0aRGVHM6SEonibW
         Ko5Xa1JElGPCX2+Ls9VCXoYPUnOXItZl3J6G2efflqPdMENKsPr+cxke3r3gNtYeWhpm
         JnV4+8F2sb7/Z6T+FAacEAUdHUdv3Hc66z/UNu/xSFx5c8B/U0Nkxl9kWVWHtbPphhDN
         MVpxKAuW9BpMWxOjbQBN+u8mlpiCEAtbRx9wCcqPVzWfKMbbmj778nOhQ6B0UoTkUyRD
         pWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887733; x=1798492533;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ub1eQsQkqLZgc3QYBe73UyHogVUMqdCGuMQg4FKwd4c=;
        b=JQqOcHFk86cw7RBN0D+x/pWMfy5BHA1/6JtyMuv2+i4QwrNqtxT7VFrmOS5VHmKZ+q
         5VmMKR4qFcG8mm1hDjzN4cK3uNQIWcYU2ekmVdFlc2QyJLFpvKQlfU9PLFRQJ8v5mKT3
         it7DahFzzW9KldugBSPf5/FOfL8rvUqc6UheHWh8UvXTrTA4zKdhQ8aAM5ukq2D8tVDS
         s0qAkkhAKUYIZCGvhoKnaXSzKkn2OpRNZNFYXdNoipJhA7uSFocvGXE+i31/jqNbCObF
         I3kqFD+/VQTP1zmanAtrhECHPO2Bsc5x4XpB9wr+kC+isdJF04/fPYTgHbI24h+JLAeE
         YzYw==
X-Gm-Message-State: AB4q+uES23VSRW8ZxYkfaPELyaGWb6bfFaTqeRaarDRYlXCF0JZudx6+
	wflo4SROLeq/i4vWCANKOA6R4yAAeEOi5M+NTVgQczKo3ak75c1yAQcOw0lMC4EHfCdo5H2rrCr
	pIG/JRYZnyh7LfUqSBHDbMu18TKcZpUY=
X-Gm-Gg: AZFdTZcjyvHsdxv/rK5r7gTvZvCfU2I5PpUVr8E6oylaN0/Xw3W5hnuoMhiJp3uxFRB
	T3xguiShW7wSZjk9KPUh/3zVrDuM2C+rLSHnHevldOKjYDCc/mJX0INCBWxNevKcpFxoyiMie5f
	yMZAZ9rUPZJRpEPq7XGW2TDFjYUgSXt7ecUCM88cdzVxpupuSOSmWhmmC8YTgQ1yBVBx5Vc/QBR
	utkeeC0j3wkOFsxyJ60kes8Fis1ogu8zXCHjlab5p+F58gT5GSx2UFdBRdEYEtvMSYbpBNfG72w
	R1qNdsRorQLD50YlNyAU+WMzHVZr4Gn+rwLfVfF+7Mb8ocwnjvH7/uy6OKfyDL2M8lH6OSvKbr4
	ghaCtP8cwNhgZN58b798Hu0hKAtChMZZofhs5cJTw6JvKfH2j1+JvXdWN35B0mujToCI38ZPY4c
	7Qlb/v48jF6lWHPPo106nBN22ndClJvXQBg2NfG4zCfKNATaTVcCd9j9CHBklNHlluS/rsgdDhF
	bT3lbMf3sjPSvlCjVOOLeWyiQ==
X-Received: by 2002:a05:6102:6444:b0:7dd:bf1b:c970 with SMTP id
 ada2fe7eead31-7ddc006ed7fmr25765137.35.1797887732783; Mon, 21 Dec 2026
 13:15:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:15:30 -0600
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: peder.bergan@gmail.com
Date: Mon, 21 Dec 2026 15:15:30 -0600
X-Gm-Features: Aa3M54qWkgl4hpNiOlffF7wkf3xwbdY8QjG6rmZR8-Z-zbwvdfVS_OzbMJ2wjoU
Message-ID: <CAKHwh-FzGJz0z+ojTUTvL54Xjq0C_-neFjSWGVBtnu3YHVoZmg@mail.gmail.com>
Subject: Re: [PATCH 1/4] btrfs: defrag: skip the next extent lookup when
 extending a target
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

> Any special reason not to keep the old one?

No. I wanted to share the code that extends the last target, but we
can do that and keep the early jump for compression.

I've restored the original if (do_compress) goto add in my local
tree. I record whether the last target ends at the current offset
before that check. The normal path still checks the extent size
before skipping the lookahead, and both paths use the same code at
add to extend the target.

I traced the revised patch on a 4 MiB file with 1024 adjacent 4 KiB
extents. The number of defrag_lookup_extent() calls still drops from
4094 to 2080 across the two passes.

Thanks,
Peder
