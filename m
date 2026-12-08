Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693381;
	b=p2vl36zjDeg7L1gAUoG/gjNTwkbxpMDrM5CmLFAbIcCW0mR9pseINsOUYHoWs3DLiT5E
	 HmHrRexXVenXTARd9owWOx3fv4iBTus5yB3nc0XAE5XPdOwL84G66CN0iFynH04KurFb1
	 Q0+gqsVXGXc9ynu2cIjOy81HroWQi5A20U2h2tLlBP95+sfpQalPqVSkzt7I73TE3A9UL
	 pAO8IB9ar+9Pbp+s/Kju9wAyN10GOftHhQeJIL6HzDaVZVWVS9VsLuwFdFdx/WSLum3hD
	 24g+paM/SFEKRJBD9pIwES5pqIi6UU5W5RjO9ypGS4PLB2zocWzZJMIZl3GDTfjHnXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693381;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KpmXvfBLW+bJmaQZBlk0BhGu5rQBZtlBHBImXk7g6Ak=;
	b=OEsL5CSVs4Ji46xkPR8LTMm5UN6J9hpW4AxlurSVR5n8zb8BzzVDahp2vrGUnuQskVPx
	 XmASnq3nalYNPN5HXZht7EkdgxlEdHatEQhvqqVSWY28z6W5I6PGBwSAwlemFKRczAVd9
	 sIwuoPvEoVce+gTEMkG4Gd55WZFq3xqlVXHRfteHUnwgsQPe0Y/K1WlmiM8D+3nZZ6DwN
	 Gmp6VlAKzeMKKlUNlFwGn01i7BjZxLFQdWTQQfuEDnzHg5zNgKL5+Jo9xCImFDwdiQpCI
	 C7RqMBhtftOrtwe4SBl7GCa/9JgcJcYBgzGrVs0rziT3/UTrppMNAmWMhUnqb4dDMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=vgnqf2bra5ajfmcvi53d5dz7fu.protonmail2 header.b=Qn2yICe7;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397E2606A31D;
	Tue,  8 Dec 2026 01:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=vgnqf2bra5ajfmcvi53d5dz7fu.protonmail2 header.b=Qn2yICe7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=vgnqf2bra5ajfmcvi53d5dz7fu.protonmail2; t=1796693376;
	x=1796952576; bh=KpmXvfBLW+bJmaQZBlk0BhGu5rQBZtlBHBImXk7g6Ak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Qn2yICe7SPAjyannfRuJvcuLw88qcuv9u60d2lZgCYd5n3dSlzCl185y1k7AER8NT
	 JuRS/ZhuqVKTgvMafX2/EAt+JRSngqbxivJKC5KZW7c807cZokI6xSEDX87lXq7FIg
	 AvPn0ivmU5jc6WQQgBLBrOkETLB+Cm8uCW/cM5VZ7wLAEDIJutBddytRQOzMGR5+7q
	 poyeQiBRjsAxaC7lHsK/aBGXQsph5+AHPy2osp2IuNetSVoNXHDVO14PJ60W+UrMXP
	 Fb9P1VYwTB/r2qsg/fb9K0QkmG7GAGesu5hkixkLBMzloYWVOjwDd/S/5nsB0S/9nO
	 Hqk7KSeyTpW7Q==
Date: Tue, 08 Dec 2026 01:29:32 +0000
To: Filipe Manana <fdmanana@kernel.org>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/3] btrfs: fix two nbytes over-counts, do not split COW direct writes
Message-ID: <179669337022.405848.1469195507326342985.b4-reply@b4>
In-Reply-To: <CAL3q7H5b7B933pfu8bj3WkEU7-d2ey-AGn8Hx3t0VNLOVH6=9Q@mail.gmail.com>
References: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me> <c8977978-218c-4b76-af55-c0116e22bd9d@suse.com> <CAL3q7H5b7B933pfu8bj3WkEU7-d2ey-AGn8Hx3t0VNLOVH6=9Q@mail.gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 7342275db8de8bd029a371f03a4bff36719ff33c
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
Content-Transfer-Encoding: quoted-printable

Hi Qu, Filipe,

On Sun, Dec 06, 2026 at 09:45:19PM +0000, Filipe Manana wrote:
> On Sun, Dec 6, 2026 at 9:41 PM Qu Wenruo <wqu@suse.com> wrote:
> > I didn't see any logical relationship between patch 1~2 and 3.
> >
> > Don't add unnecessary patches to an unrelated patch.
>
> Yep, it doesn't make any sense, as there are no dependencies and they
> are about different problems...

Right, none of the three depends on the others, and each one fixes a
different bug.  v4 sends them as separate submissions:

  https://patch.msgid.link/20261208-btrfs-replace-extents-nbytes-v4-1-97d44=
bb7ceb1@proton.me
  https://patch.msgid.link/20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8=
@proton.me
  https://patch.msgid.link/20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58=
f78dd@proton.me

> Sashiko also found problems with these, plus the fstests patchset:

I went through them:

- Patch 2, btrfs_dirty_inode(): it can still fail with EDQUOT after the
  truncate has committed.  The truncate itself is complete by then.
  The timestamps and mode bits that setattr_copy() sets reach the inode
  item only at its next update, and the truncate returns an error
  although it succeeded.  v4 adds a patch before this one that lets
  this inode update use the global reserve after a size change, as the
  truncate transactions do.  The same patch skips the ACL update after
  a truncate.  A truncate only clears the setuid and setgid bits, which
  the ACL does not hold, and that update could fail at the limit in the
  same way.

- Patch 2, btrfs_truncate_block(): on a compressed inline extent it
  can still fail with EDQUOT.  With the patch, this call comes after
  disk_i_size has been lowered, so when it fails, the file keeps the
  new size with the old data past it.  v4 adds another patch before
  this one that keeps the old size in that case, and fstests v3 adds
  btrfs/369 for that bug.

- Patch 3: when a zoned allocation is cut short at the end of a zone,
  the short length caps every later mapping of the same write.  A
  mapping still never ends before the end of the old extent it starts
  in, so this is no worse than without the patch, but the cap is wrong
  in that case.  v4 sets it only on non-zoned filesystems, and its
  commit message has new item counts, because the btrfs/366 helper I
  counted them with also matched the key pointers of internal nodes.

The fstests findings are valid, and v3 of that series addresses them
along with your comments:

  https://patch.msgid.link/20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38=
@proton.me

Thanks,
Ernest

