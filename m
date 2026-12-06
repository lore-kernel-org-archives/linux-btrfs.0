Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578502;
	b=ddHvzwdr4M8Qy81fQSt3nh1AjnUF0ppLxsRwZGEbovF8VfgCSh9oRXZOQ7zo0IaYaqTD
	 wF+RvM8BAuGVrkTodeDeIS/++e5S4TS7v21w0j6403Eu6PM6cIvGU5bZREPDVSslHafJc
	 PUcF+XIxIuKEJVyfHxAT1eP3iiXpZ062kkAwkXcA/AsTb/Oj39tZxZLNHuGNHu5DslBXm
	 xMjc01TWxpKdIG/z3lZkgfFhwKrioMtGQ/Cnvuat6HaS6VY5MKogqrZrBHp3uATZggPlx
	 8UyYGbb02gDtldBkrk3gC5H95OpBj6WzeQzOlcoT85/2pNtH9PRTPkTgIn+1NcgB71g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
	b=Hx1aKREG3FXGzBIr/i++/K1Njay2E2J9ZAejKEqclWXq7nTVG1exzROBNvhWP4V9p12U
	 Yd90YffZ74t4Uj9Khxyra+csrcPLcU6pbDzpjlM8fsqX0xMlTPi2J47DSR/VtXXJOXEUm
	 +P/a37dh2R//CUUr9pbanGxofgSV7sH7fnmq8koAaUUa6Q+MQ8sVJIkoP4D/7kq3eKUlI
	 Yrpy3zyEn/pWZR5v7aU/EFezbgmpQUmvQ5tyYmOMC40jtJ/TEpviIYLdtVB86Q54ua1WI
	 AnkQFFRNb1B1bFqhH/K7zSon+AKoTB9eXimLJkpGNWtGgPEWeYZvIXiyS8GkfAXbBIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhotz72B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0346606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 17:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0346606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhotz72B
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5551b16381so49911866b.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 09:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578500; cv=none;
        d=google.com; s=arc-20260327;
        b=ac6cu7twB07GnPqVx/JtOwoaNTlzfYFrRT0Tu09Tyxp8sWyZt73EdaAobu3AiZbCbO
         N05r+mr80QkfoSMSyASBMRaa7lZbtA4r8l6myX2bDBEycNUfBiInIzp6EWcYxJ235ODl
         JTW1HDbApUJkaXj8UrJ9czFdGpUoSdahzgiumECTPjaAMGKsNy6FyTZf9il84i7oKKHe
         +OIujh/cRF4at9jrkjJ2UZal2um4+nKTEAHgyjtBtfOgJSiOOH8OskLCzBf7fb62tsm2
         CPQQPthGRuy9zERPJTCH5AVKceiDQsYb/GS+p+0NqcWfsRunuyW9oGJE36LPSN/pVwwO
         LgQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        fh=BQkyWEWiM/Hlasuk4Dk7N3vpoPUUQylFPpjfSLqvi5Y=;
        b=PMq9GNv70MPL/L1H3e4BEZy4f1JISj2XQKLOmLFSQUM3qsefmTUYbt8WvW2KyPjYXe
         11fFr5gLG2+4PJLBA69fYFKB44jJBM+7wtmD4gDOrW4MghwZlAVwBTUUWAs0WR87KYEE
         RwWhmuczH3k4K/0jnCJVi80Y/P1F4h11FmvC0Ozf9++wxHMC01SeNWwGo4WSnvesPkfe
         7ZcnMv0vzlZePsnyV1pUdA9WEs9CzpS41iK98jTFVhPX5zfLebSI3xALxyqaqWSz/WyK
         ahaL36TcTALQzekysc7wjIDmoNwXHKKPPcL66mtjhNSKLLD50fLOoAHNigMd74rVjE3V
         KbSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796578500; x=1797183300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        b=Hhotz72BA1Y8k6iqMp/l4LA6A9hOPrGtJWdz1kgHfdi8FC4kIKE2xmowmO/ZIw2GM1
         FMfSOUfCkQL8JV8fuSGwb3MuPvGZr2luhIN8/xzCHrMUf1USn+kLxsDJtxeFJGxNLDCi
         VUHYYbOkiTq5s/7zw6o05zheRmHgFW0DNleIOgNdx9eBblZnvWlols4GwfXcL3PQpoX6
         /LpMvxkoJ25oiuts9Z3VmwD+z43j6JZY1Cus18E7uSpm++2zG+AJERFRZ6eVsAtDEk22
         m+uaJ1wvmYDGk0uZMJCdGVfPUIHJaW3MjZ4kjKROuLWw5FzK9j0EF/58daTXyHLHDObL
         gsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578500; x=1797183300;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        b=bBgCGqXLvIZ6jtSsMzJvnm4G8Nf5jmTYDIBeEQAcypvL2TlapmtC7+wHAa2mRZawvn
         JZ4RFmKKuITnpv26inhlS38HKw1v5jsDwd0RjiQjbPlwjAfn/fNfLTFVyV+GUeo+gRfy
         mIp0aC6NXO2YQQ3gEOaC1a65RRD2CKfBGHIO6LS3nvSnrKrn0ncwfdE/iaMiAEjB5rFS
         adK+JQQXsIgTRFQYuB9ZwDVhZA3qDEAaD14zruOGLELpRCVmZXr+xPs4cweIqvCUNZek
         qSx2RYQU2ORoTquYp3XbYPOtbNnOvEiNtl/H328msBYWIl4rOu0R2cWyeEdOfaHBSsfs
         nOZw==
X-Forwarded-Encrypted: i=1; AL+hErH0cLf/62b5YqYMDaU4mE6MGyeLfb0Vv6FPMnTysOAKCMDk2n6mBG2JCCVieoKT+gcWtNji2lvdZBdMOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YUbkCLlJMkWNlFKnBXNQT0qdh3R8yGk5MDJnA+B8LmADDJkyQ
	kQgTKZxAHO7Clye/oBK1tu97rAYK8HZqjWT0zkZTKg5PGGqO1mXc5npSZBW0Oc0MwkFH41CDtON
	mSEwb2Q/l32fVfdPSbVmjtxz3j95XOhWYZRUykYkjmEQwpuU=
X-Gm-Gg: AZFdTZeye5jghqPrQmBhpLXD+kZ++TpzttHXRaqi6oEBJX55q9XetO/3TgsACwhIAG/
	0uzkMGZeAoaAGFW+izkVPNjrsUDjpS+RZelIkOhjM1XH6mGfxUI1ii1vVSiZf2bcj+UbCEyAwla
	RvBcV+n18HWzHkXlODTGGW+ki64uLjysXuYfDhbh2f/WMcgxmtRWxqo3o5sAp3qzGwYOWuvVqgF
	mPb+eNX5xGp+el45aGmbLqo/oSxOytIVqpid9Ys7F0ld7rAVk3UMLhYLl06peixMX2zaX8vTmxh
	2LCU41U4+RvGLjn9wI2lUmsj4YuNHAeftMMWljhe/gFPKAQMIcRaRuqNAclXIpIHqxPMvWwxxWY
	Rt6OO58sr8n4eOZXnciaWgjKiBXAcAcop7xxUHDXOxckXByP4ZjP54T7Ejd8=
X-Received: by 2002:a17:907:c0b:b0:c52:4d8f:a22e with SMTP id
 a640c23a62f3a-c5262538a4amr456524466b.47.1796578500129; Sun, 06 Dec 2026
 09:35:00 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206122013.496614-1-r772577952@gmail.com> <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
In-Reply-To: <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 01:34:21 +0800
X-Gm-Features: Aa3M54oIEQmG06y3dEML5WVwout8Ybd7oL5Fu1-LxQDGIYnO-XX873HMpFWU3D4
Message-ID: <CANypQFZp34AcwmjDq8L+0MQ8XLBSCAVtMKS+87=H1_JxybuDSA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
To: Filipe Manana <fdmanana@kernel.org>
Cc: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Filipe Manana <fdmanana@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=
=97=A5=E5=91=A8=E6=97=A5 23:28=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 6, 2026 at 12:20=E2=80=AFPM Jiaming Zhang <r772577952@gmail.c=
om> wrote:
> >
> > To prevent early transaction aborts under low memory, Btrfs allocates
> > extent buffers in btrfs_init_eb_prealloc() and inserts their folios int=
o
> > the btree mapping using __GFP_NOFAIL whenever blocking allocation is
> > allowed, assuming the caller is not running memory reclaim:
> >
> >         gfp_t gfp =3D nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
> >
> > Since commit d1b5c5671d01 ("btrfs: Prevent from early transaction
> > abort"), extent buffer allocation and page-cache attachment have passed
> > __GFP_NOFAIL unconditionally (now in btrfs_init_eb_prealloc() and
> > attach_eb_folio_to_filemap()).  However, kswapd and direct-reclaim task=
s
> > run with PF_MEMALLOC set while shrinking dentries in shrink_dentry_list=
().
> >
> > When dcache reclaim evicts an unlinked inode (i_nlink =3D=3D 0),
> > btrfs_evict_inode() truncates its B-tree items, triggering copy-on-writ=
e
> > via btrfs_init_new_buffer() and alloc_extent_buffer().  Because
> > btrfs_init_new_buffer() sets supports_nowait to false, both
> > btrfs_init_eb_prealloc() and attach_eb_folio_to_filemap() use __GFP_NOF=
AIL.
> >
> > A PF_MEMALLOC task cannot run direct reclaim for itself, so low free
> > memory sends that __GFP_NOFAIL request into __alloc_pages_slowpath(),
> > hitting WARN_ON_ONCE(current->flags & PF_MEMALLOC) and risking a lockup
> > if reserves run out.  Triggering this requires memory pressure while
> > reclaiming unlinked Btrfs dentries (CAP_SYS_ADMIN to mount an image).
>
> I'm not sure what that observation inside the parenthesis means.
> Are you saying the problem is reproduced with an fs image you have?

Yes, I reproduced this by mounting a crafted btrfs image, and mounting
this image requires root privileges.

> If so, given the technical explanation, that detail is irrelevant and
> just adds confusion and noise.
>

Sorry for the confusion, I will remove it in v2.

> >
> > Omit __GFP_NOFAIL in btrfs_init_eb_prealloc() and
> > attach_eb_folio_to_filemap() when PF_MEMALLOC is set on current->flags,
> > and propagate non--EEXIST errors from filemap_add_folio().  Callers
> > already handle -ENOMEM, and btrfs_evict_inode() stops truncation cleanl=
y
> > so mount-time orphan cleanup handles the inode later.
> >
> > Fixes: d1b5c5671d01 ("btrfs: Prevent from early transaction abort")
> > Closes: https://lore.kernel.org/lkml/CANypQFaT-R48PR04tTZRETT+QHN2T4rUD=
2vfg2Si5gb4_W2eCg@mail.gmail.com/
>
> Please don't spam the mailing list.
> You sent an email to report this bug and then sent this patch a few
> minutes later to fix it, and you did this with at least one other bug,
> not just this one.
> There's no need for both; sending a patch counts as a report too. You
> certainly don't see developers and other people do that.
>

Apologies for the noise.  In the future I will only send the patch if
I already have a fix.

> Include the stack trace you got in the changelog.
>

Got it, I will include the stack trace in v2.
