Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242159;
	b=BGhR19Rsj3bBLBtenUFkbQIDTlOBbpdRqGM4cM/6HDrd6rtNyDQuT+jTnZWRMB42VPz9
	 4Akh8OoxA1bIglT2opr2+5Nhgw0fEFRpdX6JQfsUouVKfCbtcOKEju6rs/RNQbIV9dx45
	 JCprDyd29pXIlS6tR7fLUtaoQJOYp6RqXoaL7H4N5GzcUhvxt7W907I3ckbTW5S4dLkKY
	 LXw3WMK4YFEJ3VYX4mUXXcwzpIhI5br/W40ua1U5TjyKCdJWgH35d4Bqz1aNGxpYmnWLA
	 iRvjcCZar81CFRgms9dwzxRSKyB5BK6HwHUa3OYB0o6ZdkPTge15IeMUK4XaA6ThPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242159;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=HMDgX/4iqYu+k3koSnX4U9TdLfzdtBW/VTzmeR8Kk6s=;
	b=VRnpEMOErIX6VQSI6BNKmcaSPRRVsIlIx6DaXZkVypcm2IaMjHFvHeVrd0EW/n8Qe1wj
	 +1fuTG6iH6ioDQ34cYOlXPEg6bbY/hi+lS2Ud/2XHY2ZSKX5v35hWh87rKSw5NVBs1Jz4
	 M/cprrQZ1AF3wid9HapWjTVIbtemC9sF4+hZTVPD6kjwyer8hz1a1V73n7I3FBF5YpvK5
	 qkp03/bihszYlxpsdE7lgEMXkLHJAgMpSHwm9/ZQhI8OiJKgvVAFY711GXAB/aiETbOEc
	 dS+6SnQaXZj4P6qUSucHfFPA8sgdaSxsQ/NKlrJRzwTZUJNA/12Aru3X6H3iJsjoKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=hj01cmf6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=LVIEwEUK;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E3A606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 20:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=hj01cmf6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=LVIEwEUK
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 879797A01C2
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 15:09:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 15:09:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796242156;
	 x=1796328556; bh=HMDgX/4iqYu+k3koSnX4U9TdLfzdtBW/VTzmeR8Kk6s=; b=
	hj01cmf6UTRWjghcYzx0Ks9JgPNegykYuosd1Pe3l7TBZF21bsXcX7Ay3j0M13FK
	NZ3FZ2dC1/elSOjkMbzP1K+NIa3gitPkZioORYedharrf2UTKQ8afqpBVFPJoTqa
	f7hPioBSlPQ5pu0wbmyJw8iL0c8W5NBZ8HGVB2Wu5fcVlvRBlU6IClvrRxRya5yb
	eymEckFFCX5Sxd3H5oGCWq9ZTNULgfcJqSBVq2QGDQs7fAeQS3A2Ss5Bxjs72Gzx
	agnKiqWlSmpo338qFFk918yTctP4l+thwZ99+00irxoP+d+npa7cqnBPoT+Mvy0V
	A762U20e+9eORSa1bBsg/g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796242156; x=
	1796328556; bh=HMDgX/4iqYu+k3koSnX4U9TdLfzdtBW/VTzmeR8Kk6s=; b=L
	VIEwEUKMqdCF4H8RQq4fY9SLZaLAb6CCOEzIGQpLYoZoNjxh6Zcx8tdTsP+fjQCb
	W1K9t7pICVdiD1O0iRLkkddeEPyO1JY9jhH6YsD2kNxvFAdiJXBNuLoi1pLpFU7W
	HjxIBwI9AfbfchhYeLlSUD6bP56W8NK7hS1w0zvzBqB2YdWq1r5cIpl9kesXk5SN
	GrJkpahU9G3a7W2+rEyfmfMwYuWvMW5X8kMuE8R6JztvexzxlJLKOS2crH5vBT6Q
	7DSTd4kC0cZckUhKh6qChNxvFMPiQ/FIFICcqMpcB/ELN/3ZWKm+BIMyboT0cyxo
	1BX0NBUALZNqCqViJrvzg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796242156; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:V73lF4lcPq2/nzRKR6N+xaXwWbbroiJ6yI9yIKr8dvDvmWu
	F/agPfadbET7KCC30L3ODHV18ebzvHGzCM5Ta4cJaVkYutSLQIcFYcrTCaiPOWEj
	1YX+6m9Le7sqcCVgFAsnXGwB4UK3AmYXCz8fkI6rNtMgdFtmphCDwzNfR0UqZYLN
	7fja+9rm/A1BsR0iZYUurdQNQUNfmCu1lHBeXsC6TCBCSmeOavyWqslliY3Tqk1Z
	2oCQadvs1aKfg7DgmpBm51YzV7v/jbryPVBZGjvEiRxYAxvk5VItCAPcECjivqiq
	aCeVTUG7JvOfs+A58Uj3C5eMgVS73O6eTMwfa0w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yVa5d5w3QckfeT5YDpM6iUtYcPg/O1XxfxdYGbFR7CU=:CAD/ka23wbzao+weHS9/pYzSOUCjnML3rkczvEMc0Ic=;
X-ME-Sender: <xms:7HoQa1b0N8YihTgOb2J0-YotZrzaig217fACYDYIhFJnPYX0vW28Uw>
    <xme:7HoQawGOEXY8fFEYJMrph83ENHfygAOg9iLSrDHKSyakiuKM9AoWju4Lo_2_zionl
    Knuz2zM41MPiRN2guEHNEKuqVjiAXtCM9eXYziIxRgIqAkyfZJcp-c>
X-ME-Received: <xmr:7HoQaxy3vRoNj1ZhPc2k7OlkRyLuXnGAT-2UKoNaepBFf2pZdDFhfRyl>
X-ME-Proxy-Cause: dmFkZTEz+wNJXVMzXugN7jU27vvXEoxicjoO17TRMuqCTqiKkkYoj5IOyFSHcfJ+L1gbyQ
    OEXmMiat/Tc3QONBVnDNELa/8Nbl5lGn+Wk963ctNIra20cK9p1jrpMTaKlYpOgwGRtDbM
    //CweIMhO7rDbXy6LjeQY1ZZF/THA6Bws6eMC2UthgNAM46JWlTI7+bQRPnUK0sq0Prw6Q
    y7r1lem4MKpjXHuEVgaSFzmHX3erGHIwlFtjWUhzkfj/Qi//fFOfUefgqtrMctRG2ejDbd
    Pt3+PJCXctBTC2Iv/WpEyT2omt8zhi0CSGUUSeBO5jEjbt4n/pyzBKmttBssFYVh+FPgtQ
    vIYRVZZe44XbG7V/Q+4zvGhjvovKuQlc0QX0CgLdqDwfoGKkW3ByAs1DJPJG2WjOLUAUhE
    asHeuTfw0CRQDmouEQ8UC/eM2sUdMptl0XoR9EP0zkVqtxRoRYWLi5tZHOXW8eWN/7T1e2
    IJW7hz/i6eTRBUitGM7bhtTFulHf9RTrrzVTu148/lC4ImDwkQFP7bAh3yOvtfUq9MzmGS
    B5UDmhwX/KW+e0ZdyfSt8WMEm4q6S4pwH9YfxNY1XwABTHPTqg7r4Wv5Nvgj5ZezB0DTeh
    cAIrfFOF5VRtqPoaG+TnfDrtgieE8sg34GOEmFb8JEH49Trqkn3uLRrNxMWg
X-ME-Proxy: <xmx:7HoQa6mOB88a-rRZcsPJlEOAkyDkw0_qkr1XOkm-M9cp3AWRcZjJ7g>
    <xmx:7HoQayljpWjy0pNS_BOdk5EevMhBJA8TRcHFsIsAoOsKskg3E_k-WQ>
    <xmx:7HoQa0wtfqwbO1eL94uozawEfGgvRwYWsvenVXQzTonemDRwI_qBEQ>
    <xmx:7HoQa_oHhIbDdY-uc5hIpFiUVdCRchXDScR11rzPQ-WhJda63iJcJQ>
    <xmx:7HoQa_j2rx2MQ_8irMRNTi6dgV5xq3lle-yqYnkq9KomlCVnZHKnIPdh>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 15:09:15 -0500 (EST)
Date: Wed, 2 Dec 2026 12:10:18 -0800
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: karthickkumaran.asv@gmail.com, David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org,
	Leo Matrins <loemra.dev@gmail.com>
Subject: Re: [PATCH] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
Message-ID: <20261202201018.GA84827@zen.localdomain>
References: <20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com>
 <bd74c829-5b8f-4396-adb0-2ffa70916060@gmx.com>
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
In-Reply-To: <bd74c829-5b8f-4396-adb0-2ffa70916060@gmx.com>

On Wed, Dec 02, 2026 at 07:49:48PM +1030, Qu Wenruo wrote:
> 
> 
> 在 2026/12/2 19:30, Karthick Kumaran via B4 Relay 写道:
> > From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> > 
> > BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only then
> > checks whether the requested read-only state differs from the current one.
> > Subvolume and snapshot creation hold subvol_sem for read for the whole
> > operation, which includes flushing delalloc of the snapshot source and
> > committing a transaction.  So a request that changes nothing, such as
> > clearing the read-only flag of a subvolume that is already writable, has to
> > wait for every snapshot creation in progress.  While it waits, new readers
> > queue behind it, so new subvolume and snapshot creations are blocked too.
> > 
> > Tools that make sure a subvolume is writable before they use it issue such
> > no-op requests routinely, and on hosts that create snapshots all the time
> > they stall for the duration of a transaction commit.
> > 
> > Check the flag with subvol_sem held for read first, the same way
> > BTRFS_IOC_SUBVOL_GETFLAGS reads it, and return early if there is nothing to
> > do.  Otherwise take subvol_sem for write as before.  A read lock can't be
> > upgraded and the flag may change in between, so keep the existing check
> > under the write lock.  The early return comes after all the existing
> > permission and argument checks, so no-op requests fail with the same errors
> > as before.
> > 
> > Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> > ---
> >   fs/btrfs/ioctl.c | 15 ++++++++++++++-
> >   1 file changed, 14 insertions(+), 1 deletion(-)
> > 
> > diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> > index 3de41987b5f5..25f791f8fd93 100644
> > --- a/fs/btrfs/ioctl.c
> > +++ b/fs/btrfs/ioctl.c
> > @@ -1376,9 +1376,22 @@ static noinline int btrfs_ioctl_subvol_setflags(struct file *file,
> >   		goto out_drop_write;
> >   	}
> > +	/*
> > +	 * Subvolume and snapshot creation hold subvol_sem for read for the
> > +	 * whole operation, including a transaction commit.  Check for a no-op
> > +	 * under the read lock first so that such requests neither wait for
> > +	 * creation to finish nor block new creations behind a queued writer.
> > +	 */
> > +	down_read(&fs_info->subvol_sem);
> > +	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root)) {
> 
> This means the later check is duplicated.
> 
> Furthermore, this makes the code less robust, if in the future we are adding
> a new flag, this check will easily cause bugs by skipping the new flag
> handling.

I agree, it does look a bit fragile now. There was already the coupling
between

if (flags & ~BTRFS_SUBVOL_RDONLY) {
        ret = -EOPNOTSUPP;
        goto out_drop_write;
}

and

if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))

and this only intensifies it.

I think to improve this we should add a bitmask of supported flags and
or a static helper that encodes the checking/locking logic. What do you
think?

> 
> I doubt if this the "optimization" is really that important.
> 

Sorry for the lack of an introduction, but Karthick is working on the
Meta btrfs team. And we do have cases in production where a container
orchestration system is in fact seeing this as a contention between
container startup and teardown but most of them are no-ops on setflags.

What motivated this was the affected system adding a userspace
workaround to do getflags then setflags.

If this is not worth it, that's OK, we can just leave it as a userspace
workaround, just figured it was simple enough we could improve it in the
kernel as well.

Thanks,
Boris

> > +		up_read(&fs_info->subvol_sem);
> > +		goto out_drop_write;
> > +	}
> > +	up_read(&fs_info->subvol_sem);
> > +
> >   	down_write(&fs_info->subvol_sem);
> > -	/* nothing to do */
> > +	/* The flag may have changed while subvol_sem was not held, recheck. */
> >   	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
> >   		goto out_drop_sem;
> > 
> > ---
> > base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
> > change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
> > 
> > Best regards,
> 
