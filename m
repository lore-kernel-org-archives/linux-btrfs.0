Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=174.142.148.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461483;
	b=tUDAQ+IdPp5E+Qi2E4jlpqslA+bJctrGkNJ25sJII4UhWPKs0HMaZiXRVCfHTNgGJt7K
	 UXkLK7aWXU38coZR9l+DUtY5WW0j5EF3xeQfrQeptROPG7UjlPJXi3nnMc+1OibZBf5Ei
	 9h/YOALC00QMkTKiRlNrA+QSUxCeNzR4QC6szAYQdF60TfSPGL8NEr66JTFLan/uTuLj/
	 Gb8Yz0DsaIB2in0ON6rlPdGzVw66GFgP1OZU/0LA1U+lIIvE20cb8h6uDy03WtGAVbeRk
	 l/rrpyXvg0UV7dUBhBQSoEewQ9xl14xZczVW3Jr0fwQ6ALtVhwR40TaVl01SnKLyL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461483;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2ew8tijqDCft1BzBje1BwSN617B8p8zf5y6/Ugr90p0=;
	b=BrbYDgM8cvzpoaK9SVhWJU6FxgjE6dy/RlX6y/xITMr9F5cyVC4+CP38Im42GIp87XxB
	 3dneelM/HflK+VuDIlM/cKOqrGLUrMJoDiDarj3k7lvj1VCSn+e088IemF5q4vbMgpKBb
	 RxVOrQOiyM8nU8ubfmnsW9vfNGL4RCDrulmKAoWiuVWUiNiReWCqlWVIGtp85SQMnl1D0
	 US8lB8PusHlNq6Hn90fXA8ZRAUhedRMHmW9OcSGGFGWAhF5nQ5eZRUBSsgpxjvAce/IPN
	 73OylsF0+sSBcizK6FxyXTXdB45Bz9Eijb4oFFcN0d/LQGTbTzCqYvpgsAHNpeBtv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=umail.furryterror.org;
	spf=pass smtp.mailfrom=drax.hungrycats.org;
	arc=none smtp.remote-ip=174.142.148.226
Received: from drax.kayaks.hungrycats.org (drax.kayaks.hungrycats.org [174.142.148.226])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D81B9606A322
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 09:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=umail.furryterror.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=drax.hungrycats.org
Received: by drax.kayaks.hungrycats.org (Postfix, from userid 1002)
	id 267001D3C833; Sat, 05 Dec 2026 04:04:36 -0500 (EST)
Date: Sat, 5 Dec 2026 04:04:36 -0500
From: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
To: J <introspect10n@proton.me>
Cc: "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: Re: ENOSPC and unable to add a device to rectify
Message-ID: <axPTpBvTjVRtBXoP@hungrycats.org>
References: <OSQwcN1gmKVXtPaSdif2uQ5SMhZXhCr7EH6MktXula8Rlm9ih59PtjSeBRjAyacotcymleVpyPvAhSFTrgwnkGbg14MFmq8D5dGqkzS9crk=@proton.me>
 <aw6JvG7p5ELDfkY1@hungrycats.org>
 <5TV5o3kdDmIkt6i5HtPx4Hzh9rWM10agflDOkXqd8IvXZrrL4BsONHwxCKwWL-_qCu6qZa5FUAlBfZelJYLKvpfKLuFGwpbI8IC07Wa-1W0=@proton.me>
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
In-Reply-To: <5TV5o3kdDmIkt6i5HtPx4Hzh9rWM10agflDOkXqd8IvXZrrL4BsONHwxCKwWL-_qCu6qZa5FUAlBfZelJYLKvpfKLuFGwpbI8IC07Wa-1W0=@proton.me>

On Fri, Dec 04, 2026 at 04:17:17PM +0000, J wrote:
> OK - So like I said - hosed - right?

Most likely.  Keep it read-only until you have recovered what data
you can.

One thing about the copies: rescue=all turns off data checksum
verification, so bad data copies without any error.  Try mounting with
`-o ro,rescue=nologreplay,subvol=/`,
and if that fails,
`-o ro,rescue=nologreplay,rescue=ibadroots,subvol=/`.  Both keep data
checksums on, unless the kernel logs "failed to load root csum".  If one
mounts, copy with it, and compare what you've already copied against it.
If only rescue=all works, check the copies against your backups where
you can.

> Has this problem been addressed already?  Or is it newly discovered?

I discovered it accidentally while looking at your report.  6.14 was
released over a year ago, and the bug is still there, so I'm guessing
it's not covered by existing fstests, and not reported or diagnosed
before.

At first I noticed the pattern of the parent transid failures was
inconsistent with any firmware- or cable-related failure I've previously
seen.  The transid was changing over time in some blocks.  That evidence
pointed to something that was actively corrupting metadata between one of
your logs and the next--not the kind of passive disk failure I'd expect
from a spinning drive.  The absence of any lower-layer IO errors also
pointed to something happening inside btrfs itself.

I then noticed the mount options included clear_cache, which is not
an appropriate tool for a filesystem that already has space_cache=v2.
Then I asked my LLM agent to check what happens when clear_cache is used
with space_cache=v2, and it found a regression (882af9f13e83 "btrfs:
handle free space tree rebuild in multiple transactions") that has
behavior consistent with your logs.

Today I confirmed the regression.  A/B test result:  with 882af9f13e83
in place, mount -o clear_cache,commit=1 destroys a test filesystem
every time.  With 882af9f13e83 reverted, it comes out clean every time.

> is there a fix for attempting to mount with clear_cache if the device
> has space_cache_v2?

The lower risk option for a -stable fix, by far, is to revert
882af9f13e83.  That avoids both bugs from 882af9f13e83:  it makes the
entire free space tree rebuild in a single transaction, and doesn't
leave a partially rebuilt FST on disk.

A more ambitious option is to set BTRFS_FS_CREATING_FREE_SPACE_TREE only
while the rebuild holds a transaction handle, so commits between segments
run their delayed refs, and to clear FREE_SPACE_TREE_VALID at the start,
so an interrupted rebuild is redone at the next mount.

It's a 110+ line patch to fix it that way (so far), because it also has to
keep track of which block groups have been rebuilt to avoid delayed refs
failing consistency checks when they run in block groups that haven't been
rebuilt yet, and all that change needs plenty of regression testing.

The kernel rebuilds the free space tree when you ask it to, and on
6.14 and later that can do this kind of damage.  Don't use clear_cache
again, on this filesystem or the new one (check /etc/fstab and any
saved commands).

clear_cache is never needed in normal operation:

 - space_cache=v2 has no failure mode that clear_cache can correct.
   Benefit is always zero, risk is always non-zero.

 - space_cache=v1 does have failure modes that clear_cache can correct,
   but you should convert to space_cache=v2 instead, so that your
   filesystem is ready when v1 support is finally dropped.  Conversion
   builds the entire new tree and removes the entire old cache in a
   single transaction each.

 - nospace_cache doesn't have any cache to clear.

 - if you are mounting a filesystem that converted to space_cache=v2
   in 2016 and was not mounted by a kernel after v4.9, you might hit
   the "FREE_SPACE_TREE && !FREE_SPACE_TREE_VALID" case, which does
   the equivalent of clear_cache and triggers the same kernel bug.
   Technically possible, but quite unlikely, and rare enough to not be
   considered normal in 2026.  If you are in this exact situation, clear
   the space cache from btrfs-progs before mounting with a new kernel,
   or mount once with kernel 6.12 to rebuild it safely.

`btrfs check --clear-space-cache v2` and `btrfs rescue clear-space-cache
v2` use the old method with a single transaction, so they don't have
6.14's problems.  These commands can be used in recovery situations to
wipe out the old free space tree.  A new free space tree is then built
by the kernel on the next mount with `-o space_cache=v2`, in a single
transaction, so it doesn't trigger the bug.

> So what gives?  How can I be out of space when under Overall it says:
> Free (estimated): 289.79GiB

The important lines are these ones:

> Data,RAID5: Size:26.57TiB, Used:26.29TiB (98.94%)
> Metadata,RAID1C4: Size:243.00GiB, Used:241.56GiB (99.41%)
> Unallocated:
>    /dev/dm-3	   1.00MiB
>    /dev/dm-1	   1.00MiB
>    /dev/dm-2	   1.00MiB
>    /dev/dm-0	   1.00MiB

Unallocated tells us there was no unallocated space on any device (the
first 1 MiB cannot be allocated, so "1 MiB free" means "completely
full").  You were almost out of metadata space.  With ~1.5 GiB free,
0.5 GiB of that was reserved for emergency use, and the rest was
only enough to balance a block group with a small number of extents.
Some metadata-intensive operations like snapshot delete and balance
would already have been failing due to lack of metadata space.

The exact details of extent sizes on the filesystem matter here.
Balance can only repack data with ~97% efficiency, and this one was up
past 98% used.  RAID5 makes that efficiency a little lower, because raid56
tries to allocate some extents on stripe boundaries, but in the process
it leaves more of the space unused in each block group.  This space gets
consumed by normal writes that can fragment extents, but a balance can't
do that, so it's unusable for recovering unallocated space.

As a rule of thumb, raid56 filesystems should be kept below 94% full
for both balance and allocation inefficiencies.  Specific use cases
may need more or less.

So that means:

1. You couldn't add 1, 2, or 3 drives to get more metadata space -
   you _must_ have added 4 or more.  You could have gotten stuck there
   if you didn't have enough metadata space before adding the first
   new drive.

2. You probably couldn't balance data to get more unallocated space
   to allocate for metadata, because the data block groups you already
   have are already too tightly packed.  That means that the 287
   GiB of space you had allocated for data could only be used for
   data, not metadata.

3. You probably weren't running maintenance balances, or you would
   have noticed item 2 already when they started failing.  Running
   them could have left behind enough free metadata space to handle
   more data.

4. You might have needed more than 1 GiB of free metadata space to balance
   one data block group, even if you did have enough free space in data
   block groups for the data.

These problems mean that the best approach would have been to move data
to some other storage device, in increments of about 1%, then try a data
balance.  You might have needed to repeat that up to 6 times depending
on how much fragmentation there was.

If you want a targeted data removal approach, python3-btrfs's
show_block_group_data_extent_filenames.py can locate all the files in a
single block group.  Removing all of them (possibly in multiple passes due
to snapshots and reflinks making files accessible via multiple names)
deallocates the block group, with minimal metadata space required,
and none of balance's extra finicky space requirements.

Once data balances were working, and after you had freed up 1 GiB of space
on every drive, you could have added more devices and started a data
balance (never balance metadata).  After there's a few GiB unallocated
on every device, the balance will become self-sustaining, freeing enough
space on old drives to be able to create new block groups with all the
drives, despite less efficient data packing.  You can add drives in any
numbers this way to a btrfs, even one at a time.

To keep the allocator healthy, on your new filesystem, after every
mount, run:

   echo 75 | tee /sys/fs/btrfs/*/allocation/data/bg_reclaim_threshold

to have the kernel reclaim free space automatically (or run python-btrfs's
`btrfs-balance-least-used -u 75 /mnt/titan` or
`btrfs balance start -dusage=75 /mnt/titan` once a day on a scheduled job).

> I have logs + a messed up device

The logs may confirm the analysis, especially the clear_cache mount
that was unmounted at 18:42:19 on the 29th, and anything before it,
if you have those.

On the other hand, the logs are most likely to confirm that metadata
was unrecoverably trashed.  If that's true, they won't help with a
solution, since the problem is easy to understand and reproduce.
