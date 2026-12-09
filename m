Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796851654;
	b=yCArRRviKqgbGvu4vfWGi+j4pXQOrEhfQlHQQGSmaD0B6c8erwRUnEJzcsoiluoPgAT5
	 LtCCm99dv+bqHqwO+Y9/vB8gJe2A0ZbQ+CNBrXOy/VCEhIQ0MEbLaZz6GL/+mlVLjmTHJ
	 gEuKmSs0D3dqzFtxv24KYRxJzeIVJLPvVuH9U8+S3pQE51BpG9B4cJ7B3PYDNA6igDnh6
	 x5lpC5fxK5lOZSCH27jpK3SFo0eywJI/7YrRekBtJP3CdP2YcLqXS8wDkXj2K+BWMrI5A
	 36O7RUBsniEdzZ3JRe7m7vwDmQ9q249boDFFVye3VxebKucRONhBjOZ2DVtxmrdFvbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=TBodTQ7uonPLvrmOkh5Xd9fCWFway+OGARj7IZ2VQ7Dukjh8lVNE6qhIklQfl+yqJjXs
	 A3hXIt4PUhHEZ95J9xRpgCwJJKa0NbnMYL6L4/BH4oU78SlD4DpG+kN07yskUXGyqH+Aj
	 3O0642UaeT1h3dPRJnme9FTU1jawVHfOz9m2h8QVRK/ZCb2/lLu++NZmoqNQnYZuVxM5b
	 DcdJ6SXcSLABgkFYa00sMtEImSeCh88Tu/+k44zRRmtbXqlkSPEBSj5y9HBOpqVPap/++
	 RSzZDn4k2LPrYfPrHGpcq8rlR5StyY42SoQYnZURhgY3ai3jua6wjjy0OJwhvspOvOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=fail smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992C9606A327
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso220635366b.3
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=BctMxeIEGptAsv76U8ukkmIL31RW34mq2B4qEkbU1Zif7afNVQh8M+4t1VSyPA6ADy
         IHsavMZV+IUcnBFtEESdFtotegcNh0H9LY2WLcnPZFJvPpiiqBGOC6ujeDydGSDZ0KNS
         nLCCLMo99a/3I8viDolIbPjkcEBqyQd0WO9I8xZoHSnJCKfJOm5fShFlxocUjjIZUc4b
         xoNoELi8cZi6KxVRpgFSNAggYCfQUqEtNmzlsKEaqofECiGJvv6on+O3tFAb9yT1Lns0
         7uStgw38gC1HaCuIrS40i+nwNcwhdADWUNN9VRRh6KV5jGZdz2OyV/ZWwFMHAQRfqFPu
         T8NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=acFyADGhe8vrcJtcwZUcE5R9UZ9kZN9LahrxG+eiQGU=;
        b=Afg4/iSu/73/8E6G6aHx1FxGxQ35qHrbRm2MsJ4mIqRqMDBHJLxNIhuMT/q/DIsYRm
         RjoHT9CcGnz297KCLsZQS0g6+u5TidwUVD8kMBfLid5XXSuRAGdYSW0xzIUOuzo26Pqy
         6yHjwOu3N5BXfj/aLctgnbXmUQO2pxvgn+hP+sJYxX91je466UOWPiA70ChOZ6YTv4uc
         grXQkE+H1a88JBDJsbcApWQZaCrvWbZn/56hZynu1GODwGPwf/q6888NyGzW6zo+ocd3
         NmWT1TnjUHxd64zp/V45qyak9HtS9Sulo89nWqCJYwL3mes/+M7kMIPRi9n4887/K+rj
         MEuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=mr8aArCIQ15Xkj276oEwBAXi9e8vD50sSzdibgrOA9W4eJHxP25QAGObZ+nNU3fk63
         5Cq+g0pv0hoYBgBaDgnBLgAQ2QfOu47yZfPL1B+8Yw5mOuGrpJPytYgTvkRAnycOBERP
         JJpK3lNSoe5PfLqGkNYgDVwAHLhwYebaN1MWbigPhAVnD7x0YuuhPsdyJuPJC2WFlkgK
         8th0UNnZ48QVI9+afn9Lbc59KG+72lT2g3BGulxIW5EtjWX5YLmwUvxYg+O0UKSbdkqJ
         8EvvMkEZk2NW2kC4bZ4pO3Q7fQKKXIWE4+RuYR7eq4k+ESzQXizQki4PaCAbqgYQaz8P
         iSjg==
X-Forwarded-Encrypted: i=1; AL+hErEfbWutoczCXFYY6oSCyEzwkxr1cT01iltAqGO+7jo/uKYEtQRzCWRMizlgdEUZkzHXTr2DE/fzD1OMhg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3kiQVN+E6+oZkbT+91s82Ji7aFlAzTYr/LiLRVA2nbDz3aX9m
	llf+tYFJ4d785agn+1/MDyR+CtEYWezVlf2DPJTLJSXfD2xsQEcK2Ld+mzhvVqakb1NB3ZrWZcq
	e3VWV4BAiG/paQxVOOdWpsjgObMOtzUKmCuM9wbu8
X-Gm-Gg: AZFdTZcz1p+e+7RworbbMx28OUeIRTm/enNysEseEKYLawMkFHJVpxqcHCcszC3QuE/
	7bUN5EErfqOCyhfDRA65oVpJ6gK15CwlqKZJireiMK6ePL3jkKF2MqKo7uOk9U4CW+8AagNeEpM
	t/TDr77pM2QHunDp/5lgSKEPwaCmOEVIWDS8++X7PTWT9FxPkJktrX2VW67HgmeAqIElWogE6/4
	9ZXRQXOLgKuCd0zzkotSWUnUcGbF07rbrDkNaaKBZr81Eb+8lm607sRsugippdGlu1/Uc5F4pjx
	HWIxaBAOIkOxA97fBCiosreQJ6jXcTL21qzZPbBhFkrpXHuhDGfQBerbCSMZeoD75tJaoaTCSKH
	8vRf2fAtk0YYPLt4xpjgse+tmHHaznD7dnHLUFieymokVTl8EbLD9rKQ4Yhqwh0k5dfgXsERzO6
	pe662euIM8moSbM0zo6nHwo+vSX/HOGbMe9BJ29Iq+8EM78CtybVosK10tkKq1riV5lUjB9K5yH
	h06iLNqBjTWfzo8PhuzeR3PYkHhGJnhYVG7BorS6YbSJCDrCBsY
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
