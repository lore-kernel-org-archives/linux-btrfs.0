Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293645;
	b=QaIkpaHO8ZKMKLomADFDBEBxEBe/POToeQh3ohHYdpuu9P9aAYK9T9nMnbsumMqeJZue
	 KTwO8PhW0FcPVn1Rvp9hz4r0haPcPSjvu09UgGEPg+piR4l71srWkRnA9gJQ8Ng9v5vh0
	 qVGcqJUVcLXh9/Y6Fv2JnkNFWWWgxfLb2ln+hHqxExowpZ2WSHocaCfXa/fmPhSepOX+r
	 pWQ1T5YMDerZMzKzA/CyPegvGZ+VwiRKFDB/Lt9umi/OiTp38Zc9MS+408e4INoRfwuzW
	 gt2xmRD1vYkqo+erJUx2YpcML6gWCZzeOzt/dcdy4VBiEasDNPaK+jg4/jQjSn55BcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=jewxBMmn37kQcrHVfJ97zca2dXwC9+HP5nQQGw723lI=;
	b=4SUdL3QQbmvO3iXMg5uJyiEzIX8zlKBGD8wJ77ff7q7E6Xv4p017eGze2Q5dIK+pTjtA
	 m5Yp5eOp13mORG6GP2oelW5dMl6Up0OhDWJ8pFG+2MLr7AF0WhyI57gI7vS5I9UEq+o2t
	 6ewN4A4K17vafXWk57NgO4egzoH/Rpix1B3f8p3FPi0BzXokAAOi5uD/sRGOEPt9w6HzN
	 Dev6tejX2I33Rg3fmzF6rTmik72Yzch/WYTENYjGPC68FrgChm+jd/K8zo3BqFscMf9O7
	 ApS2//rcjPICFqy9Wn38/RggMrAxww/0vxRbFQzAD0u8THnL7UIScXx1RRooJE5ZTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u0/drKmj";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD55606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0/drKmj
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so7425446b3a.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 02:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293644; x=1796898444; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jewxBMmn37kQcrHVfJ97zca2dXwC9+HP5nQQGw723lI=;
        b=u0/drKmj1lEb9KQqAvI7/R9I0Lyj7y/O6hVj6qyXx5bMLA4FAHO3gd9AdwOen+PwoE
         BXi2K0RKMystU2w7TdjIhjpXQf03vYh4T4GXL4dRfrbn0U3AKi3phlxzl+Wc/VlAbhls
         AJPTr9Q2xY0NQ81XFETYzQyrJYWLXQtEycXsJpNAbQ3iHKl0Wz9gBnphlBMFcnFx+IIv
         VxZXcPIpHx80sfP9zKesaP1HAJlzKCDA44nPLPF294TVDYBKxPTQJYgoDTLZ86JpqMuQ
         v0gFTFKSfRQU2W/uHibJNrHlurmoVVIFtAXqi9ZzAF9X4BXZSRLESKFhR8UEDKYOVdIH
         WNhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293644; x=1796898444;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jewxBMmn37kQcrHVfJ97zca2dXwC9+HP5nQQGw723lI=;
        b=Qpew6HVpN326vRmj7tJCdXTdTRuwAvClq7dbu1m9DZzT9ddU2RKwxG0hduMouDdrPn
         quSynjXQx7DpYsRvZe/uxwnlFO7BjX08YyOuvb97vjYYVdUpvjssXA9GchVervwNRMs7
         FgVVJEgOBQDByZPOqNxhFIPoDJAn+dqj11AKaKtA8c5JFI76u9Q+Co/zb1jllGF7J360
         DAh/d+GCfxVjj6KpdyQcoUF1OKFiPjUs0j1RhqTZ/o5P+bXjN5sbiZMRJDCxTBvZ57K7
         Nfpnjkj2ZgmswoDqHElb6bsbQPqNZuLzeYu2ZC3gS39A80UQbYfJNw+o2jlkp4YPf25O
         EcYA==
X-Gm-Message-State: APuU4Z/XptwMamGECm4e63csDPdgLo6BPv5bxBpK8HP7j2/IS48lYmlB
	i6m060n0k/XyOYOsnA2JOJlvssEycyblaF1ltlgPCEsmQ/g1GPSVq8V13w6AG8Vk
X-Gm-Gg: AZFdTZejdVcDSOO5mzuu4YV34Kd3hvvyDJEHTCpmdx5iT4+GqMHdSRDQC+U5flrQAE2
	FzcWP7kNrrclWEwmww72vaK5KSdlMxT3rGP7bFojVh02e4+ijChoZOWavACEkL69Q8LSau9cRqD
	n9MBo4KV5fJks0/D4ef08dKMTvQ6HM2Fp7q0eBjb66jyGWk2xGETkEt1pQ/KF2V5g4wX9Mhx5jO
	nf5VIzGhtapDNPbzgA3MLM1byPGXyDmnnagALbRSlHvZfbuxfRfsY/UkHn2D8XVCrATolXCy2td
	N4zHJOsVE84GBtQfgYfyzhCGCi9x8EDAkwVgxJ6sqXvOFlSaGb4ESv0AZXv4f/rxhYbtJFpkyvC
	GR6Rpm3LM2LzxslIcRuM+PCnCeTPEfnnf4RW/knq1gT/UAcH70uYk+Ps9HkOnoWzTfVGbF3kfWn
	RcZxoP+/sJYOqOnb3iyq+uUFrmDh7Imwa9BFL7XR9Nz5qyG9AflnU6nUHzXFIlbjhDzQFFaeNnZ
	4CyMZ5xMYCLyOWb+UilThVMxc0EhzedV5vbp3Ght+7XjJ2PRf2iEtdK2d2sv0bHU29Jftdg53pt
	/Jx7Sr+lA1iB9SCCOntn+B1usZoJusLvDFdR1EZDXzU+U28yFxkP7N+Ebci40C6bVtKgZydcWTS
	NbtLrliQl5ydY0TIYRnk=
X-Received: by 2002:a05:6a21:7e81:b0:3e1:a63f:13c4 with SMTP id adf61e73a8af0-4014c351961mr35691310637.51.1796293644272;
        Thu, 03 Dec 2026 02:27:24 -0800 (PST)
Received: from asvkarthick.localdomain (c-73-235-217-33.hsd1.ca.comcast.net. [73.235.217.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm24175306a12.23.2026.12.03.02.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:27:23 -0800 (PST)
Date: Thu, 3 Dec 2026 02:27:18 -0800
From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
Message-ID: <axFEBse2j5wt4bpF@asvkarthick.localdomain>
References: <20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com>
 <bd74c829-5b8f-4396-adb0-2ffa70916060@gmx.com>
 <20261202201018.GA84827@zen.localdomain>
 <4525fae4-e95e-48a6-ac66-52c31b4f195f@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4525fae4-e95e-48a6-ac66-52c31b4f195f@suse.com>

On Thu, Dec 03, 2026 at 07:24:27AM +1030, Qu Wenruo wrote:
> 
> 
> 在 2026/12/3 06:40, Boris Burkov 写道:
> > On Wed, Dec 02, 2026 at 07:49:48PM +1030, Qu Wenruo wrote:
> > > 
> > > 
> > > 在 2026/12/2 19:30, Karthick Kumaran via B4 Relay 写道:
> > > > From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> > > > 
> > > > BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only then
> > > > checks whether the requested read-only state differs from the current one.
> > > > Subvolume and snapshot creation hold subvol_sem for read for the whole
> > > > operation, which includes flushing delalloc of the snapshot source and
> > > > committing a transaction.  So a request that changes nothing, such as
> > > > clearing the read-only flag of a subvolume that is already writable, has to
> > > > wait for every snapshot creation in progress.  While it waits, new readers
> > > > queue behind it, so new subvolume and snapshot creations are blocked too.
> > > > 
> > > > Tools that make sure a subvolume is writable before they use it issue such
> > > > no-op requests routinely, and on hosts that create snapshots all the time
> > > > they stall for the duration of a transaction commit.
> > > > 
> > > > Check the flag with subvol_sem held for read first, the same way
> > > > BTRFS_IOC_SUBVOL_GETFLAGS reads it, and return early if there is nothing to
> > > > do.  Otherwise take subvol_sem for write as before.  A read lock can't be
> > > > upgraded and the flag may change in between, so keep the existing check
> > > > under the write lock.  The early return comes after all the existing
> > > > permission and argument checks, so no-op requests fail with the same errors
> > > > as before.
> > > > 
> > > > Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> > > > ---
> > > >    fs/btrfs/ioctl.c | 15 ++++++++++++++-
> > > >    1 file changed, 14 insertions(+), 1 deletion(-)
> > > > 
> > > > diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> > > > index 3de41987b5f5..25f791f8fd93 100644
> > > > --- a/fs/btrfs/ioctl.c
> > > > +++ b/fs/btrfs/ioctl.c
> > > > @@ -1376,9 +1376,22 @@ static noinline int btrfs_ioctl_subvol_setflags(struct file *file,
> > > >    		goto out_drop_write;
> > > >    	}
> > > > +	/*
> > > > +	 * Subvolume and snapshot creation hold subvol_sem for read for the
> > > > +	 * whole operation, including a transaction commit.  Check for a no-op
> > > > +	 * under the read lock first so that such requests neither wait for
> > > > +	 * creation to finish nor block new creations behind a queued writer.
> > > > +	 */
> > > > +	down_read(&fs_info->subvol_sem);
> > > > +	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root)) {
> > > 
> > > This means the later check is duplicated.
> > > 
> > > Furthermore, this makes the code less robust, if in the future we are adding
> > > a new flag, this check will easily cause bugs by skipping the new flag
> > > handling.
> > 
> > I agree, it does look a bit fragile now. There was already the coupling
> > between
> > 
> > if (flags & ~BTRFS_SUBVOL_RDONLY) {
> >          ret = -EOPNOTSUPP;
> >          goto out_drop_write;
> > }
> > 
> > and
> > 
> > if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
> > 
> > and this only intensifies it.
> > 
> > I think to improve this we should add a bitmask of supported flags and
> > or a static helper that encodes the checking/locking logic. What do you
> > think?
> 
> I think a dedicated helper making sure no bit (better with MASK) is changed
> is better.
>

v2 drops the check under the write lock and does the no-op check
only once, under the read lock.
 
> > 
> > > 
> > > I doubt if this the "optimization" is really that important.
> > > 
> > 
> > Sorry for the lack of an introduction, but Karthick is working on the
> > Meta btrfs team. And we do have cases in production where a container
> > orchestration system is in fact seeing this as a contention between
> > container startup and teardown but most of them are no-ops on setflags.
> 
> OK, so this is a real optimization.
> 
> With a dedicated helper making sure no bit is changed, I'm totally fine with
> the kernel optimization.
> 
> Thanks,
> Qu
> 

Agreed. v2 compares the whole requested flags value with the current
flags, obtained by a new helper btrfs_root_subvol_flags() that
BTRFS_IOC_SUBVOL_GETFLAGS uses too.

v2 is here:
https://lore.kernel.org/linux-btrfs/20261203-btrfs-setflags-noop-read-lock-v2-1-f7465e59b04b@gmail.com/T/#u

> > 
> > What motivated this was the affected system adding a userspace
> > workaround to do getflags then setflags.
> > 
> > If this is not worth it, that's OK, we can just leave it as a userspace
> > workaround, just figured it was simple enough we could improve it in the
> > kernel as well.
> > 
> > Thanks,
> > Boris
> > 
> > > > +		up_read(&fs_info->subvol_sem);
> > > > +		goto out_drop_write;
> > > > +	}
> > > > +	up_read(&fs_info->subvol_sem);
> > > > +
> > > >    	down_write(&fs_info->subvol_sem);
> > > > -	/* nothing to do */
> > > > +	/* The flag may have changed while subvol_sem was not held, recheck. */
> > > >    	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
> > > >    		goto out_drop_sem;
> > > > 
> > > > ---
> > > > base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
> > > > change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
> > > > 
> > > > Best regards,
> > > 
> > 
> 
