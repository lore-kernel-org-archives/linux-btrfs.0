Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=35.74.137.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798156930;
	b=1wkZrC8mQw3XBll8mimtSPBNGB535bBeyVA9tYUDY4eqhljNnDfcoeCis9WnbL2kQLhi
	 lrUWixpikQpjg5B338QyERcnrVUfFf474imIjYrqxcW+vLUz1FFcLwZWZT/CJQnRcT8FM
	 pOh9S0uvo0gYb5EDtsByqyTi4n+0OmAl8aE5em5zVKQ2ONcW8XCxwCzl1ILYsT6ihEx5i
	 1JA5gUxLPkHNSMiA11NInLu9yUqJxut194Ic9X58l3FiaM/+4cFcQX6CKTGOQ4KPNw/So
	 ENAOMv13AOQTonCefQEcl/bf847IvMdJR8R4HtH+XCiJvH7wmDyLkWil1wGGm5Do6wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156930;
	h=DMARC-Filter:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
	b=oiBg3ozl4OehsZFHS0mDPEh0eHy1i8aswI+unw3n6fBmN2ZhwkMutLDZlcUNjRd/JqQ8
	 H/KaAPX/wV6mJYf5pwkXOjkprWHCYpUaQmth093N7kg95rmRiCicGEOuvt/QhRWQJ/Vnt
	 guhDTZMFfl0Ws38j2V1pBPe1v5VzdIOPKe3iBKUosTZsU3jJ+fk7OGDGJxQBMNCpol9Lk
	 U16mLL6gNACr9AKL/i2T/VTk2kWsDKoerWuAukaLZB5YZQfwqmjDpcA/0SsBh43p1jkjI
	 xTQCQ8KAWWwH0JNxH2V4hP6h+6lu5CaYZTso5P2UeZR7wbPC+X3N11HL7587B+MJMyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=google header.b=f2VhXCJX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337BE606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=google header.b=f2VhXCJX
Authentication-Results: gw2.atmark-techno.com;
	dkim=pass (2048-bit key; unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=google header.b=f2VhXCJX;
	dkim-atps=neutral
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id 1711C20F
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 09:02:09 +0900 (JST)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1cce7c6a8so873739e0c.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 16:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798156927; cv=none;
        d=google.com; s=arc-20260327;
        b=J8gw3+7o99MIbQU2G97GIQzljWwP3FdKENJWg7UL22y5syeJ+WaMUuzLOOkMA8gqry
         uT3ZCHhhDMWYzCrxrX3G+xeUmsEYQHnBE/B0ZTNs1HRKF8KKtsnTc8BMgIndJgczhLNh
         N7OCxmmhAMIqNfaG2f9UlOhe1Nqt6rcfZPTWEtezO7SwYiGp4J2mcdG2hk8vkWHeDpqO
         UduE4iSdF95Tac4Ttti+CpmJvLt6HWd2VG0/rKE4dgmbC/S2JIFbbLPQzPyIACPT4AxG
         ToaQnRP/zr18oVD48kmTaakij7FaoV+ZssL66L1N5tQKide0jAwZyFA9dxaR5KgLOS5E
         QDcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
        fh=o0UqUW/tmA9/ZtLSWQv/SRloG9SGDgsM1oz96zZ13OY=;
        b=jHw8P/tYg+mAs3EAszrg6Dc68LqvEwT7euOd1GdlL8D/EB3tXmNc7+lBUK8bHH5zPV
         Fsf48+utZq1FtlysuLA9RHW1rV34Nria3dFdbdrk0fjHfuFSGs7hrtewxNwdTeQfxs25
         ZgyZHW/0RKndJA4idNKnDEbaRYznfxaKhWnKSyBp+06uUbL4ePwrBy4S/cVnZZKhteBK
         E/Ajw+xmP3iKJonVpTGCfcGInFGRR6DotC6eBv8HhGwsruQ5iiyCIaM4RBdS4mL7Y1//
         /MtolcW8LMiMiWD0myuflOhlUmJeY1eK6KBVbpPdn0CLcAw+MGC0R2v+XoPbV8TUpV+f
         JD1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=atmark-techno.com; s=google; t=1798156927; x=1798761727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
        b=f2VhXCJXBd2zLRLQNBT+yAyFUGnwf/OEKbuqdHtw6BJvIBL+YHsy5BUM3CFDuIr0M/
         0sHWICnfqEugYoNEqk2pHMQ1oY6ZJO2GlTbm0ThyUxNozGUsYVMZ73yKtXfWmhmR34wS
         +Xu5I0jYAXyhqUCeYMhr+0w02jP7wUFIFhNm6Lvp/A9LiThKz1GryFrx9nfNmbnFTTKd
         Y6vzH4iakqY8f5wdYm6sD7Px9s1Rhio/yr5xAWp8TLgxhzmIOq6wcwF7iyMm6N7Qrp02
         UXuznz2hP30lCoqPchr0FxMD0UZ5FmSgXDHbn4YIjiL0fwWp+Cubr+Ra4dRpYXIw/8VV
         0Nhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156927; x=1798761727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
        b=PyJ0zmEMk2HTasrvhwiU0ooobt1WD6H2Kw0uLmgyGuxbxF+NWUlCOYvSuEUdmv/b5F
         +aWhQk+V5u6gLzGgfgeXwWEktnSVuUfi+qH/8j6s6d8nx152n5LhZ1/0Wrs1ZfYom+/Z
         xVkHz36WrY8by6OXK6/ighi9K8L35axXaJyXHArfVTYeFUoRSnF0hvr0VwJu6Y5O6Mje
         XmkHc4+iIjAs64i950fdplKZPUtLV/WeBWPjnB+uVjSwujgwm3TU8J4691/VJ0oICQif
         Zc8VPXNukpFGoPDn6hL/F0oQOP95/iKdYIGbPKb8wj2YN8Rjr9rGS1Na9t2pSQpyGPBr
         kniw==
X-Forwarded-Encrypted: i=1; AL+hErFhH4/vA42nl4npzyI5+NpgCQDRG/+hiCBUeWhSjweo7YaQGb4JlhvT4xnR98Jl9dqNqJJBFH7YXwdUmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCBdbObAkKgEu+730gX5vFlwVUQXOd+BAdpWJx4D6XW98zIH9I
	vsNyJ94lJognZqUUTeEtOS4AkxbET+gfi1zsGT42nJSve/d172tquqWYQQa3ObhD/5zfnRy/97M
	WKgPNrTrP8U72rky3P3Fk5V7CQ0Zat/8nUoqIqyfpH4qzZiFWIQ7mWkf0UFIqCjd8mitCuULFEk
	McEf+kH1yLtiEOt4vW2e2qQfUnqDYYXheVL6jpMuu6
X-Gm-Gg: AZFdTZdfolw1x1kvS8gr9Yh6zZOiR84ejqzhFriUSXEuu76uOfzRUz0f8YWKeqOaNWh
	cXeBL5/q137HePe0hCqonyDq63bIAiMywuOgS2BzP9ci7ySuYQgS4ZpNQdn+VkTrrTK0Lp4yXLU
	ZNgwuxq7nOy3d/fYiZHkp1fHerVir0kyaX3bUHgk54uqcgXsUfG73e+Kdg+wJKoWTKbreO0e9R9
	nXi0eBUh26cE+KOAXiSFP+yYKP966FipXGhEUrXQjULAXvsJcBEtMLxLRW6FBrKF4TArCxtomuP
	awkF8OweOo2y346VOB4nglz8knxPSnQ1dZacIQin7p3Tw5vJajJMz4hK1Gtmb1QGMcSTMydgSKt
	eYKk=
X-Received: by 2002:a05:6122:20a4:b0:5ea:b1f5:a657 with SMTP id 71dfb90a1353d-5f1f4b7732cmr3616329e0c.7.1798156927530;
        Thu, 24 Dec 2026 16:02:07 -0800 (PST)
X-Received: by 2002:a05:6122:20a4:b0:5ea:b1f5:a657 with SMTP id
 71dfb90a1353d-5f1f4b7732cmr3616324e0c.7.1798156927160; Thu, 24 Dec 2026
 16:02:07 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261224064209.321099-3-mizo@atmark-techno.com> <d4fde028-c722-4493-86d9-224cb07bbecb@suse.com>
In-Reply-To: <d4fde028-c722-4493-86d9-224cb07bbecb@suse.com>
From: =?UTF-8?B?5rqd5riV5aSn6LyU?= <mizo@atmark-techno.com>
Date: Fri, 25 Dec 2026 09:01:55 +0900
X-Gm-Features: Aa3M54oieIVTvQ-o4kXmxJYY9RJi7dYPPYzfXaP3gFavQQQ1mAAJGCXOlDQMerM
Message-ID: <CACWOwiGQacc=NzXNn+hpC_hHZK52wToXJYO8AiM=YGjG3c1K4w@mail.gmail.com>
Subject: Re: [PATCH 2/2] fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
To: Qu Wenruo <wqu@suse.com>
Cc: u-boot@lists.u-boot-project.org, kabel@kernel.org, trini@konsulko.com, 
	linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Qu,

Thanks for the review.

I agree that limiting the total number of symlinks followed
during a path lookup would be more consistent with ext4 and
the Linux kernel.

I'll consider addressing this in a separate patch.

Best regards,
Daisuke

2026=E5=B9=B412=E6=9C=8824=E6=97=A5(=E6=9C=A8) 16:54 Qu Wenruo <wqu@suse.co=
m>:
>
>
>
> =E5=9C=A8 2026/12/24 17:12, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> > A symlink loop can exhaust the stack because btrfs_lookup_path() passes
> > the same symlink limit to each recursive call. The limit therefore neve=
r
> > reaches zero.
> >
> > Decrement the limit on each recursive call so that the existing check
> > prevents recursion beyond the depth specified by the caller.
> >
> > Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
> > Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
>
> The change itself is good, fixing a real bug.
>
> Reviewed-by: Qu Wenruo <wqu@suse.com>
>
>
> Although this exposes a behavior difference which I only noticed recently=
.
>
> The @symlink_limit here is how many *level* of symlinks we can resolve
> in a lookup, meanwhile for ext4, it's how many *total* symlink resolves
> we can have during a path lookup.
>
> I think we should follow ext4, as that's also kernel's MAXSYMLINKS
> behavior. Feel free if you want to submit a new series to address this
> problem.
>
> Thanks,
> Qu
>
> > ---
> >   fs/btrfs/inode.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> > index ff766e5c9a5..e08c51a534d 100644
> > --- a/fs/btrfs/inode.c
> > +++ b/fs/btrfs/inode.c
> > @@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 =
ino, const char *filename,
> >
> >                       ret =3D btrfs_lookup_path(root, ino, target, &nex=
t_root,
> >                                               &next_ino, &next_type,
> > -                                             symlink_limit);
> > +                                             symlink_limit - 1);
> >                       free(target);
> >                       if (ret < 0)
> >                               return ret;
>
