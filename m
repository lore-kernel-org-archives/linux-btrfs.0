Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850471;
	b=vXtVXyWZDzS0oq2zzzRjF5iAhGQIy0ayzE8P81++ylH1BNvNjdcBA3SwMjoxb2u3ZxxN
	 Scy8ZvEJ5tzbCuoXJWn0Zs7F9JCR3PBQjZ1qO7dwBKmuFDkLVnXw9BltnTw5YCu9y6ACe
	 cR+yeVU4wzeImm04pYIGW3/VagH/YWlg59ePgIB4is0W8NZ665oRXuIWBl751LoQaOjsR
	 CZBjwNjkrohJbmNqt2y+3EEFavvGLXyVqYMxpM1hYLr9t2U6GPK6tSu/+m8Qrk7HHfbQD
	 GXw/NM1SMpY7Fd9LGAFmzNZLnm4MXk7w36T2DQLI7mjo87CR8N68QZ4+gPmLx4LFjsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850471;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=2U0Ld8a8yKvt8EJjVgwcOwuO7xtLAp/kabO/m5HqVek=;
	b=HBWTCG2VCXs5xl3KzKngrWRQRr6TRAT8zfl9TBIN5RU09RinE4OfkeupW7q0PqjfSemg
	 2raU8mwqx0I9apr/6EIXReMZW0VxzXB2leY7NWtS5QeQeYdlPtLyaeXY7+mml6cpgyctD
	 thLGnWxtw/ieFv2rLvEhReaOL1WutjB4f9pp5YPk6+egO6UgyQAtEyDb9IfGapyXUer2U
	 WD9R9vSQlUdk3GD67KeXLHyqewbAgfr47s6zY38c/JEHbkgG3qxzqUdaWqRSWLaxUAbGz
	 FozKF9kQGTonBMweL0juV6rvlh475GlEGZq8g1hTw5SiQeEDAShQE9GGy/9DZPbF2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=K+7fNMVz;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FBC606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 21:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=K+7fNMVz
DKIM2-Signature:  i=1; m=1; t=1796850468;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:swW5z8G9QNBDfPH/XU34GzsBs+Q0
   Nc3s7k5hCb1+mIwYBhOUTO4t46bMbRzOeCgJL2NEAgm7xN7Az1tKfJnQTo6QSsPp0dHOWmKJSz+
   gGUoXdXOFsXM7oDwWTbOlro1TUcRS+iuMS3AjJftq/9fXEMXCP5JF1Dz/7+FbYFjpmST3fvQVob
   5uHhKjy5ZIyhvXoACaoH0+V8NNv5O52Ieb0RqjK2xvyMwqh1cedM/PZ3rhZN341VZVnvGln65Pu
   a5ZX8b/ogpGSQn3LIyBxxgAkMCXNLkL3o0YpbgDTRr9NxJml8IiJUjL0G+zJMrvRz4DfXEpPEoE
   L6nPXmMoCutGrw==;
Message-Instance:  m=1;
 h=sha256:
   +63rmw9cip+WqoSccocolMJ8l15dg8yhakbezqWIfo4=:
   9ikN5HHbFdvJ0KmAnBsPoVxx7Cd+yeSCdJPfAhy2PmU=,
  sha512:
   eOcAi9KhGGVj2mNJBY2OID1jpEIloRZF4puMba53Bb3vpl3LEfkAjCW0c3tFElwMTjJxWz3aEb2jfsIa8eRsmw==:
   /EZU/26Dt2AbY7W0hVhg2DIqehlqJtgc0C7Yu0Z+cdvRjW3DKmY5oylps1AFW6bgXTuqWCQf1O9V/exiq58F2w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796850459; x=1797455259; i=quwenruo.btrfs@gmx.com;
	bh=2U0Ld8a8yKvt8EJjVgwcOwuO7xtLAp/kabO/m5HqVek=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=K+7fNMVzxmJlse9ZqTaHpfjJp3AMOwmXTO8A/dKEtZHiLVUU7jYIRxbCApuQYwXP
	 aL3tG089Gat8hEkUSl7VHtCPAQ+hnD3zA7lIHKBjkCxZPRejr8vQMyAIXiu4glXsk
	 Ih4VnqT9KdHAAS5E/W9/4FltgoBRWVkQBQUf9upplKfGXTfkvdCLebSaYrOdLLoZZ
	 ct3w03aiDBYLdjdk2llmbTnZ9WBMBb49AI3ql3ftSYPRAj0m4nKQa9fvtOSOJqkAo
	 BDktKLyjaSmrRVUV9R5cFpuFd//htrYc05rhomU5tTsA8hGlbmuEiqNZlUnVtBfB3
	 N2AWm6/Z6CnDSBAUXQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MXGvG-1xwqJw1D9a-00SEuN; Wed, 09
 Dec 2026 22:07:38 +0100
Message-ID: <d6828f05-ff3b-4028-888e-c7175422a51c@gmx.com>
Date: Thu, 10 Dec 2026 07:37:33 +1030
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
Subject: Re: [PATCH v6 0/2] btrfs: do not split COW direct writes at old
 extent boundaries
To: ernest.borowski.git@proton.me, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>,
 stable@vger.kernel.org
References: <20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:BfJb1avc/q/mnCrrk55M7/eYbQp55yivqfzN9q3e7Ztq07DRMJ4
 +BVIGIsRcNe+7WUq4CSHoJoLotgf/QAdLoq14LNg1q1N0KYs4oKk0FjEdsNz6CGGZy6LMQc
 Q+qobp+IJ/0/EAd4kVkTQ3F9cwUV5hKkxGo5YIz4DDU00lR97tz9+DLgAk2svPRkD1jj7Km
 wsHvQ+VotHOeul7oTdHmg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:F/BbiG4JcZE=;DUOHLjx334ejA9a/j1jNIsUU51n
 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



=E5=9C=A8 2026/12/10 05:09, Ernest Borowski via B4 Relay =E5=86=99=E9=81=
=93:
> Patch 1 lets a COW direct write map past the end of the extent it starts
> in, so that rewriting a fragmented file allocates large extents again.
> Patch 2 lets such a write start on a compressed extent instead
> of falling back to buffered IO, as I offered in the v5 thread.
>=20
> Test btrfs/366, in the fstests series sent after v1, covers patch 1.
> At 16 KiB and 64 KiB node sizes the test fails without the patch and
> passes with it.

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will merge to for-next soon.

Thanks,
Qu

>=20
> ---
> Changes in v6:
> - When a mapping goes past its first extent map, look for preallocated
>    extents only when the inode has BTRFS_INODE_PREALLOC,
>    as should_nocow() does for buffered writes. Other inodes no longer
>    fill the extent map tree with maps that the new extent drops right
>    away.
> - On an inode with the flag, one write looks at each extent map once.
>    A later mapping of the same write resumes the scan where the previous
>    one stopped. A single 128 MiB direct write into free space in 4 KiB
>    holes (v5 measured 1 MiB writes) took 17.2 s with v5 (329 million
>    btrfs_get_extent() calls). It now takes 0.36 s with the flag (45184
>    calls) and 0.34 s without it, against 0.67 s without the patch.
> - New patch 2: a COW direct write that starts on a compressed extent
>    no longer falls back to buffered IO.
> - Link to v5: https://patch.msgid.link/20261208-btrfs-cow-dio-extent-spl=
it-v5-1-c90a64922702@proton.me
>=20
> Changes in v5:
> - Stop capping later mappings at the length of a short allocation, and
>    drop the zoned special case with it (Qu). With free space in 4 KiB
>    holes, a 128 MiB rewrite now looks up extent maps 137422 times instea=
d
>    of 34553 and takes 0.21 to 0.25 s instead of 0.18 to 0.19 s (3 runs
>    each).
> - Compressed extents no longer end a COW mapping, since the write
>    replaces whole blocks and never reads them (Qu). Only a preallocated
>    extent ends it now. The inline extent check is gone too, since
>    the tree checker only allows an inline extent at offset 0.
> - Keep only the first paragraph of the function comment, and add a short
>    comment at the preallocated check (Qu).
> - Rebased onto for-next 37494188799.
> - Link to v4: https://patch.msgid.link/20261208-btrfs-cow-dio-extent-spl=
it-v4-1-8da2b58f78dd@proton.me
>=20
> Changes in v4:
> - Sent on its own, without the nbytes fixes of v3.
> - On a zoned filesystem, do not cap the later mappings of a write after
>    a short allocation, since the allocation may only have filled the res=
t
>    of the active zone.
> - Commit message: re-measured file extent item counts. The v3 counts
>    also included key pointers in internal nodes.
> - Rebased onto for-next c1cd84c09d57.
> - Link to v3: https://patch.msgid.link/20261206-btrfs-cow-dio-extent-spl=
it-v3-3-cb9e447989c9@proton.me
>=20
> Changes in v3:
> - Cap a COW mapping at fs_info->max_extent_size.
> - After a short allocation, cap the later mappings of the same write
>    at that length (in a 128 MiB rewrite into 4 KiB free space holes,
>    35318 extent map lookups against 294169 in v2 and 32768 unpatched).
> - cond_resched() in the extent map walk.
> - Extent counts instead of throughput in the commit message.
> - Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-spl=
it-v2-1-03c41b39af5b@proton.me
>=20
> Changes in v2:
> - Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
> - Shorter commit message; no code change.
> - Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
>    in 6.16).
> - Rebased onto for-next 14c2fa7e3d.
> - Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-spl=
it-v1-1-7d0b7e2b2bc6@proton.me
>=20
> ---
> Ernest Borowski (2):
>        btrfs: do not split COW direct writes at old extent boundaries
>        btrfs: let COW direct writes start on a compressed extent
>=20
>   fs/btrfs/direct-io.c | 88 ++++++++++++++++++++++++++++++++++++++++++++=
++++++--
>   1 file changed, 85 insertions(+), 3 deletions(-)
> ---
> base-commit: 37494188799bfe4da990920396a7e2f9cefcf0d9
> change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
>=20
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

