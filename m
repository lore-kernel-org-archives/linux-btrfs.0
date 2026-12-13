Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=174.142.148.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158628;
	b=dcsLEbB0UfqXpRpaDf6vDwSye/QnQBV9QG1y+T09dafo/WBdXEkYLeq4dHOUZ//HUARs
	 0fFR4A1NmRrREcRyzkQuYZOFFeccHBFXcQOUn2LRLkmdw7WPn2gwFgNVlUyf8koBYbc/5
	 RjELLWFc8SPNRoYmQn/LGZdsuuZ9UHGCDtt8eVurZ4yIH1LO6W+iWeWoDedTBwCwd7Ltl
	 0iBksUuh6/X11KF2NYVnMyZggcOq4elShonVDBYjLwU8ilTjklF/iVKM0V4D3oejNaUNT
	 MpXm/ZPqLOcKVQIrXboFHStEZR++qmXmHuN7g3BbXqUHP9jc5hInO47OtHRLbPWUetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158628;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uTfpT8VeGX+LLOi6Abltpez2PH2ZQ5pgcWS9P/SLDjs=;
	b=3JfnqytYZaXFvwfnzucKzd8/9XQduWhmuDx0ZInLnajBKBoOdlwBZ2VlQEyybRkYUR0C
	 Bnu2uQ0UuutlaxInfCY0GXlDSv/QXttDcYkZS3PXTD79m3yhDBXosfbosI2lrW/omdG9V
	 scX9ezgSWf/UnhjT9pDO8mbdK94ryFaRd54UMdbKOxwy66KGt0JzdwnhVQ/BqIyh/iMwt
	 3L+cSmMov/EjBxtwYFmuZm9RzE7MtgjQV+1HO4bjnvAr4J29uSOxEiTQUdtHGRzJH8bNa
	 ECyQ7g4EjD2P8iaJg24dQbJKzL9qeyycIwq/gGqZQNCxSalmhxs0JUjdLi7PifHLdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=umail.furryterror.org;
	spf=pass smtp.mailfrom=drax.hungrycats.org;
	arc=none smtp.remote-ip=174.142.148.226
Received: from drax.kayaks.hungrycats.org (drax.kayaks.hungrycats.org [174.142.148.226])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2B2F606A31D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 10:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=umail.furryterror.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=drax.hungrycats.org
Received: by drax.kayaks.hungrycats.org (Postfix, from userid 1002)
	id 9718A1D610ED; Sun, 13 Dec 2026 05:43:41 -0500 (EST)
Date: Sun, 13 Dec 2026 05:43:41 -0500
From: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
To: Torstein Eide <torsteine+linux@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Miroslav Cimerman <mc@raidlab.org>
Subject: Re: [PATCH v3] btrfs: end the repair when a repair read fails at
 submission
Message-ID: <ax523e2-5VCzCtbU@hungrycats.org>
References: <V2_MSGID>
 <20261212184520.3529835-1-torsteine+linux@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212184520.3529835-1-torsteine+linux@gmail.com>

On Sat, Dec 12, 2026 at 07:45:20PM +0100, Torstein Eide wrote:
> ### Fix
> 
> In btrfs_bio_end_io(), end a repair bio as a failed repair:
> 
> 1. The repair ends, and the original read gets the error.
> 2. The other mirrors are not tried. Their csum lookups read the same
>    csum tree, so they fail too.

Miroslav Cimerman posted a fix for the same NULL end_io crash on
November 23:

    https://lore.kernel.org/all/20261123175633.2058431-1-mc@raidlab.org/

It keeps btrfs_end_repair_bio() in the path, so a repair bio that fails
to submit counts as a failed read of that mirror and the next mirror is
still tried.  Giving up is enough for a failed csum-tree read, because
every mirror's lookup reads the same tree, but with the raid stripe
tree only one mirror may fail to map, and the others can still repair
the read.  I used a give-up fix like this one before Miroslav's patch
was posted, and switched to his for that reason.

Miroslav's notes say the btrfs_lookup_bio_sums() failure path was not
tested, and that is your generic/475 case.  I tested his patch on that
path, with injected csum lookup failures in repair reads on raid1,
raid1c3, raid5 and raid6, and with injected map failures on raid1c3
with the raid stripe tree: no oops or hang, and the read returned -EIO,
or the data from another mirror where one was left.  generic/475 with
-d dup -m dup also passes on current misc-next with his patch: every
iteration hit failed csum lookups in repair reads.

Both patches still special-case the repair bio by bi_pool, which is
what Qu objected to.  The systematic fix would be to make
btrfs_end_repair_bio() the repair bio's end_io, and send every repair
completion through btrfs_bio_end_io(), submit failures included.  A
flag in struct btrfs_bio would mark the repair bio, and the data read
completion would check its csum, where the device for the error stats
is known, and pass a mismatch to btrfs_bio_end_io() as an error.  Then a
failed read and a failed submission look the same to
btrfs_end_repair_bio(), and the bi_pool checks in btrfs_check_read_bio()
and the submit path go away.  Two traps: the repair bio is reused for
each mirror, so pending_ios and status must be reset before each
attempt, and the next mirror's submission has to be queued rather than
made from the end_io, or a failure on every mirror nests once per
mirror.  That could be a follow-up on top of Miroslav's fix, which is
small enough for stable.
