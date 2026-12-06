Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593518;
	b=qEfGoa5/LF5u+wkfb+8BAWjJzf+hflLnMfa3Sa5vkRUxXsvmaygp7CmaCjiKotlLCATo
	 6clT0rMxgoPapom2yuqPcgov8m8yUJWy339LD45ePcFq+wGHOeO7cDJZL0BqZ58l95OrM
	 ctFEA6TthMd7HetH19n6dC7JVDOPDKurq1jaUhM/rmW4XxRuDiA3XNJ1pDxqmnxi+y1Q4
	 1vcuQ5aqZf3ZSdcKuxpWFrSb2sMcKGMloBxmmvdYg2jBWCpyiez0oWgY0I4PF8pd4ngPc
	 +/eXmt7gbO2EHkX9u3Q6beGAt8goklGQEvHjtNWok1+AeQ07CWU88WZZxhaI49uAevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=deiFWOByzPiA1oTqfxpexhZxWoZnvVimVblwdSFKhe4=;
	b=emizjPBgcnK6bBi79pEPrF+HgO1xAT69N4+/FvPSsPdMnqOw4699WmQ13Xni/l/DIko5
	 pXwGL9ReXW3U960POMDiB8egOcilQkqbhnXc+2Wb38WFJjv2jgfZuqLvceU9jFn/2SSpK
	 P03+5qRczbpP2RloWacS1Z/RyiIyPS2ztmfRDWAR2iN8hxlhilxQ8laahSzIhPr2MYRBu
	 dcgaVVPN5gFzr/mWgnFwlofGtQ281MkfniCc7fgPgul8t6udJ82Iy8DAQR35jPLMRLuau
	 1qw3w2suKSfvCElxyH9ZDfTFmLWzSatM5EgMKxSZNU3mjQ+WUdWJvNimF+a52locEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1zc6wek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DE7606A324
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1zc6wek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC541F00A14
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593517;
	bh=deiFWOByzPiA1oTqfxpexhZxWoZnvVimVblwdSFKhe4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g1zc6wekm668QoxDbL+FS3yerhJf5ylkStPl/yM/1meuNbC6bjqrg1qFVtnRydR+e
	 Acp7X4m2mRi39UZ+31xLjPZZUHblmnO4Wk9v3r7ey2OQaPaRG8g3VE/hdpxZrvYBl6
	 EB+USKwI2X/umW4e74eD+XDx+BkpsfV13QcbvnkbNZgvZ3VEIb+C+6vpPZ32/wH7m7
	 L4NRhVHKMM2fT3a9dBTixQ1+ASR7ApWmQTyxefSVSi+K1sH/aUwImytxWxkz4/Pi8u
	 NwqYWUU1iDCDZuywnCi3wf5lTNq6D7cOFGyXrgu5zVNNdw5XfBE3Qnpnt+/gaS8nqy
	 I/l6gPzaG7P5Q==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ada7d53082so28195571fa.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 13:45:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2v9AYGnAO+iL++JjlNGLEbMYUIrBA1jPmQ/yopZTdLxW5OiUXUd4oxcCgpnKzz6EzHHjHUroTtyjFMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaTye0udQxBb5H5iQ4OzLHCbbGJI9ws5w2UgfDnQg/utcoL3lU
	OhyJzKf5NDBytUgPOrzZT0Utl/iiedaiItdKRE8KqSTNpzOr1SAwWj55K7kh+MuxJQQYOG7ceQx
	FRAn8Bc5UEDfWMqoynHoQG3vuAs1fJ7o=
X-Received: by 2002:a05:651c:a322:b0:3af:b27a:e9c8 with SMTP id
 38308e7fff4ca-3aff0e55e0dmr21692631fa.10.1796593516004; Sun, 06 Dec 2026
 13:45:16 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me> <c8977978-218c-4b76-af55-c0116e22bd9d@suse.com>
In-Reply-To: <c8977978-218c-4b76-af55-c0116e22bd9d@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 21:44:39 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5b7B933pfu8bj3WkEU7-d2ey-AGn8Hx3t0VNLOVH6=9Q@mail.gmail.com>
X-Gm-Features: Aa3M54ppK-WkiYacQgb8aJs-SeilvGKw6TliHIBho8-l7RCA3W2eZaxmIEKCXps
Message-ID: <CAL3q7H5b7B933pfu8bj3WkEU7-d2ey-AGn8Hx3t0VNLOVH6=9Q@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] btrfs: fix two nbytes over-counts, do not split
 COW direct writes
To: Qu Wenruo <wqu@suse.com>
Cc: ernest.borowski.git@proton.me, linux-btrfs@vger.kernel.org, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 9:41=E2=80=AFPM Qu Wenruo <wqu@suse.com> wrote:
>
>
>
> =E5=9C=A8 2026/12/7 04:44, Ernest Borowski via B4 Relay =E5=86=99=E9=81=
=93:
> > v3 adds two nbytes over-count fixes before the direct IO patch of v1
> > and v2. Both make "btrfs check" report "nbytes wrong" and date back to
> > commit 2766ff61762c ("btrfs: update the number of bytes used by an
> > inode atomically").
> >
> > Patch 1: a reflink whose source starts with a hole drops destination
> > extents across several transactions; the bytes dropped in a
> > transaction that inserts no extent were never subtracted.
> >
> > Patch 2: a shrinking truncate failing with -EDQUOT can leave extent
> > items past EOF, and a later write past EOF then over-counts nbytes.
> > btrfs/232 failed 11 of 360 runs without it and 0 of 384 with the
> > series.
> >
> > Patch 3: the direct IO change from v2, updated as listed below.
>
> I didn't see any logical relationship between patch 1~2 and 3.
>
> Don't add unnecessary patches to an unrelated patch.

Yep, it doesn't make any sense, as there are no dependencies and they
are about different problems...

Sashiko also found problems with these, plus the fstests patchset:

https://sashiko.dev/#/patchset/20261206-btrfs-cow-dio-extent-split-v3-0-cb9=
e447989c9%40proton.me
https://sashiko.dev/#/patchset/20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5=
a845%40proton.me

From a very quick and superficial glance, the review comments seem valid.
>
> >
> > Tests on fstests@: btrfs/366 (patch 3), btrfs/367 (patch 1) and
> > btrfs/368 (patch 2). Each fails without its patch and passes with it.
> >
> > Tested on btrfs for-next 14c2fa7e3d in QEMU with KASAN, lockdep and
> > CONFIG_BTRFS_ASSERT: 953 tests (the quick group without btrfs/142 and
> > 143, which hang here, plus btrfs/366 to 368) across 16 VMs. Only
> > btrfs/366 to 368 differed between the kernels; no KASAN, lockdep or
> > assertion reports.
> >
> > A COW write still stops at a compressed extent and falls back to
> > buffered IO. A full-block write does not read the old data, so it
> > could extend past compressed extents. Is that worth a follow-up?
> >
> > ---
> > Changes in v3:
> > - New patch 1: update nbytes in every round of
> >    btrfs_replace_file_extents().
> > - New patch 2: do not enforce qgroup limits on truncate transactions.
> > - Patch 3: cap a COW mapping at fs_info->max_extent_size.
> > - Patch 3: after a short allocation, cap the later mappings of the same
> >    write at that length (a 128 MiB rewrite into 4 KiB free space holes:
> >    35318 extent map lookups, against 294169 in v2 and 32768 unpatched).
> > - Patch 3: cond_resched() in the extent map walk.
> > - Patch 3: extent counts instead of throughput in the commit message.
> > - Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-sp=
lit-v2-1-03c41b39af5b@proton.me
> >
> > Changes in v2:
> > - Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
> > - Shorter commit message; no code change.
> > - Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
> >    in 6.16).
> > - Rebased onto for-next 14c2fa7e3d.
> > - Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-sp=
lit-v1-1-7d0b7e2b2bc6@proton.me
> >
> > ---
> > Ernest Borowski (3):
> >        btrfs: update nbytes for every round of btrfs_replace_file_exten=
ts()
> >        btrfs: do not enforce qgroup limits on truncate transactions
> >        btrfs: do not split COW direct writes at old extent boundaries
> >
> >   fs/btrfs/direct-io.c | 83 +++++++++++++++++++++++++++++++++++++++++++=
+++++++--
> >   fs/btrfs/file.c      | 14 +++++++++
> >   fs/btrfs/inode.c     | 12 ++++++--
> >   3 files changed, 104 insertions(+), 5 deletions(-)
> > ---
> > base-commit: 14c2fa7e3ddfa035a7c1521050bd8d94c3d37f05
> > change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
> >
> > Best regards,
> > --
> > Ernest Borowski <ernest.borowski.git@proton.me>
>
>
