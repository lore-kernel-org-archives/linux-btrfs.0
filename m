Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674904;
	b=yAb+3i/itdXdd+/zjO1rym2/4UwEfwYnkK5ee/ZyyHGR3agrnlQAAChJVBKdFqgcQjxH
	 REcUzXC6bKQSymfqmzfKPVp52bxDPgUlBc5wwFR/RABOGCeH10ocEb+Xx3vH0K4MORt3l
	 tKbmk6aCOog1WgrszPOeFYKtjmUewHM4S1Z1N7Vf6MfRQS/F7wPcI8Tk9MJA2Bk4T3NW4
	 4FShzcwbUotonW/9oFFyHZceXhRfhqwqeVHifAiZXKZ13Do2K4zzLWQyTX44b+xNYLrcH
	 p1Yo80FDsQeL7H8Li6hQGBensL59lcpgs91QP46QCDEoJ1CpwSp+/6RZyVZsEfxl/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674904;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SLtZyFZKKEyx2Vp8S08swUvuKUzz6AQX8/hULZuLTDk=;
	b=44oVZD1oY5SWQs185MtSnKHc5h3OHaSbpWOuZAd792KtHvFfD1rxjggGPA3v0hdZCPC8
	 rVddMyEIaOFjBnrmAx+BC5sJLCiH+++e83+gfiwUEPDJHPFktut/NmTpLKZxB88Fks/JI
	 99A9WI3ux2/3R6LIMySqiVAPHRmdt/BlHiZCnCrQ9EOA9pkvm1mKQZBwgRjIHndp11Ht4
	 rp2u6Yz5duxrwtFsFMb7txy2ZnroD+FCn3oS5yHjGZVFqaSqACpLLuRQNbtbHvpmmAEbS
	 NYF3n6lWFI/1AixnlGDVUHkjmnpechwYN1KxLbTr9W0ttfS2DGAGgTlglull7z2jKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=cbFKjORR;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA17B606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 23:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA17B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=cbFKjORR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798674900; x=1798934100;
	bh=SLtZyFZKKEyx2Vp8S08swUvuKUzz6AQX8/hULZuLTDk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cbFKjORRznLJRNTGoSeeXztxo5RlfEqMP6tY2IcGPiVR9gUmFWsrrqqk8BI9T6SXd
	 ot25XRaYRgYUo6jZkj4DSXXoSS1WupeHg3+qolK2pzfVvHP/3z00EC9WzSaLob2VK4
	 w9dA69iLNskodBqzz6fUhjwizAzO/lepXtnBH83e1+qwGZJ0uh8AmoIBZEvi+1r7yR
	 wBLbzT0tVpxooQ5WNWSTaV32762P0afPCrXiH3SrQJo8KliH2gdmlpsNYv83qSW27+
	 d1NeBN3XAz8Y3z0iRj5WM4/LGdsmr+WIzMre/qvEZ2COZKkWfbhtX5TAwZE29+NGDY
	 XsL6XUZKgKcqQ==
Date: Wed, 30 Dec 2026 23:54:57 +0000
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Message-ID: <r8S6AX8OOI-gzHsydA3x7DlIOyNrwwlGXv61IwGqz0eqcwRxFemXwQK6qHTe6vn1Tn-X9kTm7aIPnokyRnjtIM_HD3bCQywAdRyzNu6Fdig=@raidlab.org>
In-Reply-To: <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com>
References: <20261229125517.90320-1-mc@raidlab.org> <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 3cd6dfbc281038bce7c6d24ec8bf756999e1c9bd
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

Hi,

Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:

> Firstly sashiko is still complaining, and they look valid to me.

Yes I know, I have them addressed in v3, I just did not send it yet.

> Also I'm wondering why you didn't go a more straightforward solution, by
> just validating the log tree bytenr from every super block.
>
> By that, we can locate the device with the newest non-zero tree log, and
> rely that tree log instead.

That wouldn't be enough. It would work only if just one device had a log
root. If a device missed a later, e.g. a second fsync, each superblock
would have a log root:

=09=09disk0=09=09=09disk1
commit 42=09gen 42, log 0=09=09gen 42, log 0
fsync A=09=09gen 42, log A=09=09gen 42, log A
fsync B=09=09write FAILS=09=09gen 42, log B
power cut
=09=09gen 42, log A=09=09gen 42, log B

If the mount uses log A of disk0, data that fsync B confirmed are lost.

There is no reliable way to check which of log A and log B is newer,
bytenr of log A can be higher than log B, because the free space where B
is put could be on lower address than root of A. Checking inside the
tree does not always help. It can happen that log trees differ only in
the data and addresses.

> Furthermore, if there are corruption/crafted super blocks, and their
> tree log don't match each other, by doing such check we can reject them
> and abort the mount.

Such a check would reject mounts that are fine today. The log_root can
differ between superblocks with the same generation even when a basic
power cut happens during an fsync (without any failed write). The fsync
had not returned yet, so rejecting the mount in this case would not be
right.

> So is there any special design trade-off let you go this path?

The only cost I see is the commit when a device fails or is missing.
Additionally, older kernels pick the newer generation automatically, so
that is nice as well. Do you see other trade-offs that I might be
missing?

Are you okay with this approach? Just want to make sure before I send
v3.

Thanks,
Miroslav
