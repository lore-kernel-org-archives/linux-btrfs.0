Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=KdPY5MogDVqPFc9jlNVdCPe8j22Dt+S3Fm4SrjFygHktjMXtZ9OP335f5iWm9mO41gD7
	 /8cu7k7bVj0TquracEGl31AJKaoy52A+/1nwCat2xtwDFIl8Py771Jw5OP7S2EofH9aaN
	 5IX5Xwuj+pShz+7NMQdi28sIrNN3RhsKMdf3MHxOwp/PzBuQjs5fCmC29Ax6spna1RN0y
	 SyLQjacaTfGaO5M9G+85fY9qqBjLm67+Gx7WKCj3oTcIkpw2qoCf1qEX43vFMrg+2EbBm
	 +fGc18X3S3WO0RowHv9xVoxG3j7H7ShALjES0sHK9bDMdVxEJUI/Csu1bEQFJRhWm5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=yFCe4Y0yUws9NWvHJkqPuFKMTHhajWONIrfDPqh2eNrzg8vrqn0geXHY8u4zPTBoLRP6
	 gzGnPOCevkoG8g4SrrPXi9o0Zy9z4eHP3l4tggTwZ4WsJJUnGZQr/vVb1zYx2b0PinCHF
	 UEZsSk8XeuvfIe0/wtfTZVrx6M5WDWQwf3sjKI0yJ1XNleJ814rL7UWwT1Jajpuwt6xNJ
	 Nr7E5qMgdv6wE3ZlECwqZ8YG1jiAWAranPagoNxcO3iLZcblYq3k4WHSXduzCil/OVQnZ
	 dZtAbGFla+FjkqqEhb3sOqZCcef02jL2+SJg+k03qmxcjD67pl/BapJ6s13UJzpuXdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A280C606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A280C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2079831a12.3
        for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=ihyiFvhUN/+eGUOx6y3x8ubohHay8U7MNw7OYnyKkgldh6OpUADnoqV0cqFZFD3ycW
         25jlxNFxk34bZzI2sPxEJHePe/+E0toS1DsOmjBrarejuDCMIQ9y5umy+3iImUa14IJ/
         Mt2y9PFPFOlCg0F4WtAUAhssotVRebXIRDNJ046HgCQmAfoyDNrJN3SFuLwNeOiyLgFK
         qBkrWkv765yRNqxsHPtkSeHXRt9BNnKvIZolwhB5/Sf2CX5BWEY9QsrDJip3pXzcXjGN
         ZSZQq8pSgmkhKn7S3g1P/jvr0WvbuC6DLcHJrUt25G1yGxhR6g/sqNaMdgBgh7QX0mL2
         hyBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=WRgpIGM6r46DErSBzgoMIDaSLqji3PrFMVHFmk8GI44=;
        b=kIS9eQMd/q5wXAlYHZySMRoGDbh26oSg9KGGtbu80mDuV/mA5xfjjALu/L3gPtNRne
         QgeFPtDRinlchhvedvwkA0lv9DYRkVeuDdXn4NMgnJ0CklPTXw2V9/zbIzA57YeoD1iw
         5eaILPwtGKWIZDA3eQlhaDEKWY3IKQYDR42zE735hQBxFdeN54wWS7KuTmkyx/V40zI0
         EXW9B5mQkZJ+BBnXDu79RnlVT1UpiFreN0SWOmib3zfeMVCkB8Q2vb1hfWeoAKMR4ljs
         GlQcxKBDYAQqFSkY2Zxu5kdyuOiKSkpvqhS8RlBukfPXejzCaqbdJARBFXJCpbXbDf0b
         85ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=oZmDN42uv9TlPpgmerNJCaWM/UU8Au5rqOPpneuYtQw+XfEQqV4luF+amgFIZWC1VV
         6yaXYrcZm7kEvohWd6p2Gw4/DF8THU8bii3z2a2KozgH3muvaiCvqRgRh/68Su4yTdzU
         vy5HjZtBVQ55SzpyVtjjEbVlV4xLea3CxUrK7z5/fpuiZZ4GbVGNDGz0sKTczFv0HHVl
         f/PmxYqj2c6LicplRqZCuAT4A3oTiqEkNM//obXtgoyx75THWJec7UUsykZT4pCNwcVR
         mTCV5QR0zIWcnvZcEyXt/4+WHrZ2jRkfqquOpDb2AqbLOCFOObAC5P5GMkSN9yqBUXGI
         Uy8Q==
X-Forwarded-Encrypted: i=1; AL+hErEWd9APx7zpXApjt1ltqfrP6qurN+vNC74/iNMGKtTWN4afX+qB+TGaXr3Ga5Ri9onRy7lAINn27gF0aA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGqyvI92FfwQ9qd9x5pS3p3XrphmvUMCBeKWwpCpSby0jqC39U
	5zXY+REvhbmmoerMJWJwKCDIBOjBITgDp3FKdBKZGmUnyN0xJtvs7VuSA81cffIhcJ4p9MPb9fq
	0F2a/MGZuZXkzKuc26gN9cOoTM7E0ctk=
X-Gm-Gg: AZFdTZfao4ovyEWvoFQIxy35h/8LXcfratFHQ4NN2KUtxYEOuoFWQ23iAQVZPuLZaVc
	veHnk40KCA0bcCgkvG3MYbMsfIIGXV18P+TxMP8VOvpmqQbjvLUNN7XMprW3p0Y2I4AiyPrxfOY
	Ka9D1j20apXJBVp4OAqRQlZK6zCmRPExgLcB6KgAVEjuNgsi2rnJ7VhxOFMrFwTFiUqu9Z6bb1k
	KQ8bX/yH8A1nm4iBInsFoP03/R5NQj5xYEc2KOSYSrLVAt6u1gYkODbS9qY7pbZzToPk7//BSlW
	GJ8PFgfNJKSN/dg8NaFe7cDbCvFcZ9js5rGzAgrY5qp+IF+y6Qk5ice3OrdNXJGabHu2+xQqKIi
	tMKTYzzjuxX3RfacAUT91ycDcmMxLVnECJIf2WRo6/nChyZ4SgqnlyVCo57byDhRV5to6DA==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
