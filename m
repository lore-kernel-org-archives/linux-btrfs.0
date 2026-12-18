Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586600;
	b=DXbWu0zcg5ZylFQKvE3fn5AzCR2WoLMLwFO/jg1olcS5HJhdTj9r0NdyKQHfPtx/22nH
	 ktk499SXDPONO4RkoYf2rsIPns2shWPEQi+wAImBHw8+5o+xP8ep6kagEIv0V5mziBYlW
	 CLORWvtM/tZJmr3XdgcOVnE3/pRiiZKPoMixdwJfXzf+YAPu5hT4Bmyzo7IadV/mFKp/l
	 kuEK9HWJaaMsvA4izFf3QhOKduVsZKGs9pYnNO6cepDPrOVbSJvKQca3Iv1Bkyr1mTzw2
	 fISOtdvdifG0TtBnrpCG9BqGvsPcTpTIpLtHTL65g6hhDnzoXOGKu9azwKUOtGghQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586600;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Dws3m6FeI4gSQ7UXs5p7fhGEFUgvnHxRKGzvnFUaoXo=;
	b=el2qJ0AfovHcak69uFFDSgQCtPUtEQ/cCpsE2ln5wj0dLbNzdez+qmAczUtYzSDSVt4P
	 UYhAWsHqgpW42OxhJ8qEye3jyK2uiSZgl4sHJFYrHdXpgMNPfFE2aIZApr9781T6EFzYd
	 VjIzPgEvhCqaYTuHArAFIfda4l28kJ+d1SgrFLhlVubX6z0tWhFn+ZGVG1QMgINlT6mUt
	 pFaIjDvjAVhCNWKFRlJd0zBXmvnb1EAMJL63ndFr/UUX/1PWMgxxc+42KhRiFKC0ovO9z
	 1fW2uTv7wwBwdS/IjA3guXeuIJzT3fQHGRGnhTiLJy9M53A8TxMT4eylhdPpqKgZluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hxm/WO7X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A99606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 09:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxm/WO7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513F51F000DA
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 09:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586600;
	bh=Dws3m6FeI4gSQ7UXs5p7fhGEFUgvnHxRKGzvnFUaoXo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hxm/WO7X9hiHE3/w5IXEFTUc0UHGbrFQzkXihdrW+tfmt97ObJ9+rACKk+OzczGOq
	 TeRD5HPeYNoV5KpnuF7vOCk0hffbUyVwlGzAX/7I+K34QcoW6QVYtJj2Tadw22cgrv
	 XrlcofRp/xAq/HQjdRlD5uNTFmSSd2P816aMp88nbYm2XoZjSUCliK6wjiib9hGE22
	 01fcZ56NkTEaZkFSIFt7OxHenVJx/Rx08cgVJaX2gTNOlLBJ5fvYYssxqyHCaNPEto
	 WZG7d8Nc8eZXO3i7AegasJtwXzGF+g79O3VXcnTd9cDG2D2rpnOJs/8BCsKcm15g+o
	 hmXuMVMfHMaCg==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c51a145899so442883e87.1
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 01:36:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwejRsBYu5ki1cS15oBNPTAdW0cdpBev1ias4Hjz39eKmHJQ5aTs3So69IYIJ7Cg7fyjJvSPUN9/J5GQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcRR909mWlzf3ojHVsAxoNHGUYRZAh05cFmQIiotwIDC3V9vjs
	99Y98CUFqKtcW1V7fbAvxQrRUL0RGzm4cWGYTY32yGB6ch5ZDX25LrCApCaANsiF9PyVsaXpNvp
	SqHOKxmMq+pCh7wVfx5pJM0V6XLeCwj4=
X-Received: by 2002:a05:6512:2c8a:b0:5be:41da:5c68 with SMTP id
 2adb3069b0e04-5c5555a3ad1mr1476957e87.39.1797586598763; Fri, 18 Dec 2026
 01:36:38 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217132256.3333620-1-uaydin@amazon.de> <20261217201111.4005072-1-uaydin@amazon.de>
 <3fe1535f-c417-47fe-a24c-87bf68ef705c@gmx.com>
In-Reply-To: <3fe1535f-c417-47fe-a24c-87bf68ef705c@gmx.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 18 Dec 2026 09:36:02 +0000
X-Gmail-Original-Message-ID: <CAL3q7H59Jijkdh7S8Des8Dzbe7fQq0U1ctq-C9mOUGc+_zU1Fw@mail.gmail.com>
X-Gm-Features: Aa3M54r9iQniGCyEI7P-JPSveiE8ahCPgAwaWfg5yrQFlQFb1RTAKWWFvrqmmgI
Message-ID: <CAL3q7H59Jijkdh7S8Des8Dzbe7fQq0U1ctq-C9mOUGc+_zU1Fw@mail.gmail.com>
Subject: Re: [PATCH v4] btrfs: don't let metadata overcommit use uncommitted
 freed dev extents
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: Umut Ulas Aydin <uaydin@amazon.de>, linux-btrfs@vger.kernel.org, 
	Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	Qu Wenruo <wqu@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:12=E2=80=AFPM Qu Wenruo <quwenruo.btrfs@gmx.com> =
wrote:
>
>
>
> =E5=9C=A8 2026/12/18 06:41, Umut Ulas Aydin =E5=86=99=E9=81=93:
> > When a chunk is removed, btrfs_remove_dev_extents() deletes its device
> > extent items and subtracts their length from device->bytes_used right
> > away. The per-profile available space, which calc_available_free_space(=
)
> > uses to decide how much metadata can be overcommitted, is computed from
> > device->bytes_used, so the space counts as unallocated at once.
> >
> > The chunk allocator can't use that space yet. find_free_dev_extent()
> > searches the commit root of the device tree, where the deleted device
> > extents stay until the transaction commits.
> >
> > So if the metadata space_info is close to full when chunks are removed,
> > reservations are granted by overcommitting against space that no chunk
> > allocation can get in this transaction. Their allocations use up the
> > remaining free metadata space, the next metadata chunk allocation fails
> > with -ENOSPC, and the delayed refs run by the commit of that transactio=
n
> > can't COW the extent tree, so the transaction is aborted.
> >   fs/btrfs/block-group.c |   5 +-
> >   fs/btrfs/dev-replace.c |   1 +
> >   fs/btrfs/disk-io.c     |   7 ++
> >   fs/btrfs/fs.h          |   2 +
> >   fs/btrfs/relocation.c  |   1 +
> >   fs/btrfs/transaction.c |   9 ++-
> >   fs/btrfs/volumes.c     | 159 ++++++++++++++++++++++++++++++++++++++--=
-
> >   fs/btrfs/volumes.h     |  38 ++++++++++
> >   8 files changed, 212 insertions(+), 10 deletions(-)
>
> I understand this is a real bug, with real consequence, but the fixes
> are getting out-of-control after v3.
>
> V3 is still more or less acceptable sized, but now I must doubt if this
> can be done in a different way that involves less code changes.

So, 23 minutes after I replied to v3 pointing out the issues Sashiko
found (which are valid), we get v4, which doubles in size.

Even for a very experienced btrfs developer, that's impossible:
reading Sashiko's report, thinking about it, coming up with the code
and testing (even if just testing the reproducer from the changelog,
not to mention fstests which takes at least a couple of hours to run).

So this code was provided by AI...
AI is a great tool and has helped a lot finding bugs and writing code,
but really, we really shouldn't just dump whatever the AI provides.
AI can make mistakes too (This v4 also has problems found by Sashiko),
and even when it doesn't, it can provide overly large, complex or ugly
solutions to a problem...

All of a sudden we get a lot of people providing patches for
non-trivial problems without having ever contributed any patches at
all.
Stop the madness, please.

I also dislike that this significantly increases the size of the chunk
map structure, which we keep in memory constantly, leading to a
non-negligible memory increase on very large file systems.

Here are the v4 problems found by Sashiko:

https://sashiko.dev/#/patchset/20261217201111.4005072-1-uaydin%40amazon.de

So please take your time looking at it. Use AI more wisely, don't just
dump what Sashiko reports to your AI and then immediately send back a
v5 with what the AI gave you without thinking it through (and ideally
also run fstests).

Thanks.




>
> Thanks,
> Qu
>
