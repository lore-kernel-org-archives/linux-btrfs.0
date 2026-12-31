Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697528;
	b=PaMUsOIG7Fc0YGN9ySJ6oNo58X5WkoZnOwm6A29yj4K1iRecZUKnjnpHyxS2Qpu5YCrG
	 jfCtQeDK3u9He5PFmVk+mLVLw7tHHaMbf2B4L45+OUqPO7CBWRlsN4IwqZwRUZv33Peis
	 2Rycy2PgFvqB/I6mm1wIHg0MSW4yXN8Mvq7ErSjqltVzDpTakLFXIYK+YwwUEfwEDLmbp
	 /J5DMY3XOMZsrQlN+Xl46aNs08GJ6u5SZeZwZW+6V9PFqoDfTJdaJiNcqMXBrJHxX6swa
	 PVzsoBtPN1orlTTLbQKrFARrGKJgkWB5dnxRtXI/j62uXF61R42barCCfO83/GBevjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=5nwHhoCvvCkmpBQxCihda6NhcanOi1ycJ3XsfXkoWEs=;
	b=Su/kHR0eWh5otChPg5GHVxDlR4W3ae7MyAE+c6tJswjEvTxE95UaLyqXVBtUtkOQE583
	 ifVOH/da4SevmEnbhvODS6uA1gNG7vl5F7/N0tvrMQW7j+9bJ5XSnO0MrJ10bEncbQd2f
	 s9H6Mh1K+6nJ57OAWKVXbV+3EmECRxlfnDvNSknJZDJjDQ76Db/MVZXltiD4A26RLkBmb
	 7lOAmqiEohi84o6YfuskXPzWATn/Rz3GENIk1s4i43F+KUuHxdmrgCJpYhrIqqz7H64Kw
	 yTb5IJwITo4DI3+ImfzVvtJagGF3ARxVpbInpmONXxX5mHoOXbVImej4Xnyq2wvgvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmIMbCVg;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A4F606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmIMbCVg
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so12376639eec.0
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697527; x=1799302327; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5nwHhoCvvCkmpBQxCihda6NhcanOi1ycJ3XsfXkoWEs=;
        b=BmIMbCVgLxPttEaxzXmV1p33NNy/9c8AIj7OuiSDNR72c7GIq6EHIECZ6jEWFgHOau
         4NHFLWnbFqBsWUYddQPPZACOtYON1alABhXK7FKti0JmtqSdvOy5k6xlLO7fpiMrL98F
         JwQ/dQrhycC4Re7WnG7HtOR1MnC71QxV506o16jrJY8/qvnIj4zsNLbBY49yp/4am65j
         UoOBZoWUy86RzreSCjR/5akvK/Zns9oQg4V6Jj6vYv+1DuxRO3G0PO7dCrtdQlJ4kx9b
         lpdK7pyAH5oyCxWSvB/X/xodV4CNrRk5MJ82tny7m6GJPb3u2/T/y69ZvCkHcY5S1Q32
         KHxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697527; x=1799302327;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5nwHhoCvvCkmpBQxCihda6NhcanOi1ycJ3XsfXkoWEs=;
        b=CxZQC+fFN6x5bS8HvltTYdI/xgpDwet4U17dxz9yZ0+LSWXbcj2l1BxHkh384D1Hmw
         4QNay1QnWJsfTcBO4eY4f20M6sNZqyjiFZ/sgBWRAA4h+RASHg7Fn0Vzw15dsbON/oIm
         O4N9UPPjhZX2Cv0vtzlJnzK9MfP5RlKLz/gO//rf+L/42KgVLXAiDCrCU8fNhMDKJtcr
         iokHUZj0Jye/L1dO6Q0ef2D0ZVIHf6r7CDPAiX21TB63wqeeYNkFd9x4Ix6oPmk2+gWg
         6KUFLRj8VWbo/JGE5fTVyQ2YHSDz5AfBsWlDu7maXuYN3x1XtNjihUU7817/dLO4rE0Y
         Tk+A==
X-Gm-Message-State: AB4q+uFzct9ahJIXwWwkNJpp1E+LZzH6lJVApgebhxhxsPZp8UOPR/KW
	gHn/uiRwMBFnehcueB0RdSrRdKBynB33Pg2EjKPTAxYPKfDugjQYFVuR
X-Gm-Gg: AZFdTZeWvXwnm4Vc2/9+CTCPIXmKP3GW9iw3gF4WhoXpvntrae4vfdyE61cd0+ISvkd
	MjX/pxSfAAkj7ZVOHy0kNqFMRtpDoOaXOdjuoW0YcGn3hFwbj/HvdTpVkvtcKTocPC3t3z5iA8I
	PHlMlO9V6MZj2OVndP+uPhwT5TraUW3Nut5afX2BIgQ2D/oVLW+IVVBTJaDaD8oVX7Keq1UdBlh
	mMgmlml56QeH9GBNe6xOoo6VvPBo4550CSF+kRJZCf3+f7fXu4zL0v6T/SUZh5oyaoxqeLSbXcb
	GdDsnFJ0Fj5/G76ZQA0amE8fKDe6kvCKgH0eDBywdJOX10IIv3SrHUcZ85TunqEx+Ok1epTAXjf
	bgvdZLgADFs78bVSuml+WU+6MzXOhUwiaJRrKb8xqk4dCC5k0uUlrL9gsmNnoxenae6E/eoIUPM
	ExoEaQc6QPUAASJGIZJfzBEA2BsMx3fu/8brvZmCBPh7MtHd5VQDJPHvWo7cvSN0LOuuZxUHl7r
	hSgM8QXmHPpjBeVhVPEljkVCgBsS5oEaVUp/qMKE5/RY+y26P/S9+VRVFh70mn3pcQhDArjd/rm
	h0ae8yLrOZemF+Rzt1xNNo83KvD3Vy/FaELNvAvOpiieXbJGGuS69pn6E/Q87twKKpDqcwOr955
	0MLtzdD43z4z1tnXHEw==
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr32426224eec.21.1798697527092;
        Wed, 30 Dec 2026 22:12:07 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm81439380eec.12.2026.12.30.22.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:06 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 0/8] btrfs: fix data loss, wrong reads and scrub crashes with the remap tree
Date: Thu, 31 Dec 2026 03:12:00 -0300
Message-ID: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

These patches fix problems with block groups that were relocated, or are
being relocated, on a filesystem with the remap tree. Of the bugs I
reported on December 29, device replace is not repaired but refused
(patch 7). Scrub still does not check data whose old block group is gone,
and raid5 and raid6 still crash, see below.

1. After a balance has failed half way, for example with ENOSPC, the free
   space of the block group it was working on is offered again, although
   nothing can be allocated there. write() succeeds, and the data is
   dropped in writeback. The space counters and statfs can also underflow,
   there and for block groups that were moved completely.

2. The space of moved extents that are deleted cannot be used before the
   next mount, and is counted wrong until then.

3. If data cannot be copied, the transaction is aborted and the
   filesystem goes read-only. Without the remap tree only the balance
   fails.

4. Checksums are not verified when data is copied, so a balance can
   replace the good raid1 copy with a damaged one.

5. When moved extents are moved again and that balance fails, the space
   they came from cannot be used before the next mount.

6. Scrub reports errors on healthy devices when a range in a remapped
   block group has free space in it. On raid5 and raid6 it can overwrite
   good parity, or crash. Patch 6 skips the parity of these block groups
   and logs that; the scrub summary does not show it.

7. Device replace leaves moved data off the new device, and can write to
   the wrong place if a balance has moved only a part of a block group.
   Patch 7 refuses it. This also affects filesystems where only automatic
   reclaim has moved something, and as removing a device can fail too,
   there may be no way to exchange a failed device online. I would like to
   hear if you prefer something else until replace can copy moved data.

8. A read that goes past the end of a remap item gets its second part
   from the wrong place. Files without checksums return wrong data
   without an error. Scrub hits an assertion when it repairs a range that
   was moved to a place that is not aligned to a stripe. Without
   CONFIG_BTRFS_ASSERT it would write over other data.

I found only after writing patch 8 that Dhruva Gole had already sent the
same fix for btrfs_map_block() on November 3, and that Li Chen's RFC has it
too (links in the patch). That fix alone makes scrub report more false
errors and does not stop the assertion in item 8, so I kept it together
with the scrub changes. If you prefer to take Dhruva's patch, I can rebase
patch 8 on it.

Umer Saleem's patch "btrfs: serialize trimming reservations with
relocation" of December 29 [1] also corrects the metadata reservation
counter that patch 3 corrects in relocation.c. The two conflict there. I
can rebase patch 3 on it.

Patch 3 needs patch 1, as the filesystem goes on with a partially
remapped block group after a failed copy. Patch 8 needs patch 6, or scrub
would report more false errors.

Tested on for-next (791134590b01) with KASAN and lockdep, most cases once:
- balance running out of space, with and without a remount before it is
  resumed, with and without checksums
- deleting files after a balance that succeeded, or ran out of space, and
  writing new ones into the space
- space counters and df after mounting with completely moved block groups,
  also from a read-only device, with one and two copies
- failing writes to the new location, on the first and the second move
- a damaged mirror with raid1, raid5 and raid6; no good copy; nodatasum
  files
- moving undamaged metadata
- balances while files are deleted, or written and fsynced, or while
  scrub runs, with and without damaged blocks on one device; balance
  paused, filesystem unmounted, balance resumed
- raid5 scrub of half-moved block groups, with the parity compared before
  and after
- device replace after a balance, and a replace that was interrupted
  before the balance
The contents of the test files were read back and compared after the
balances, in most tests again after a remount. The tests do not check
whether scrub repaired every damaged block.

fstests with the remap tree, groups balance, volume, replace, scrub,
remount and fiemap, one run on each kernel, without btrfs/060 to 074 and
195: the same 24 tests fail with and without the patches. generic/046
failed with the patches and passed in that run without them, but then
failed in 5 of 5 repeats without them. btrfs/187 passed with an earlier
version of patch 4. Without the raid5 and raid6 profiles, btrfs/060 and
061 passed in one run, and 062 crashed, see below. With the version before,
061 failed once with bad tree blocks. All three crash without the patches.
Without the remap tree, groups scrub and replace, also with that earlier
version: only btrfs/282 fails, as it does without the patches.

Not tested: blocks smaller than a page.

Not fixed here, found while reading the code or testing:
- The old location of moved extents is discarded before the transaction
  that moved them is committed. After a crash in between, the remap tree on
  disk would still point there. I have only read this in the code.
- With raid5 or raid6 metadata, a balance while files are created crashes
  within seconds, with and without the patches: writing a moved tree block
  hits the assertion in rbio_add_bio() (raid56.c:1751), as it gets the old
  address. Reading a moved block that is damaged or on a missing device
  does the same.
- A balance can fail with "error while writing out transaction: -EIO", and
  the filesystem goes read-only. btrfs/101, 164, 176, 184, 194 and 225 hit
  it on the unpatched kernel, and all of them but 101 with the patches.
  One reason may be that add_remap_entry(), move_existing_remap() and
  remove_range_from_remap_tree() change remap items in several steps, and
  release the path in between. btrfs_translate_remap() does not take
  remap_mutex, so a lookup at that moment gets -ENOENT for a block that is
  in use, and the read or write fails (read in the code).
- A metadata balance seems to race with writes of tree blocks. A write can
  be mapped to the old location before the remap item is changed, and
  copy_remapped_data() does not wait for it. If the copy reads first, the
  new location gets the old content of the block. When a block group is
  moved for the first time, this can happen during the whole copy. I have
  only read this in the code. It may be why btrfs check sometimes finds
  bad tree blocks after fsstress with balance and scrub on five devices,
  single profile: in 2 of 274 rounds without the patches and 2 of 482 with
  them.
- Scrub can still report read errors in moved block groups. There were no
  checksum errors. One reason is that an extent can be deleted while scrub
  is reading it. Another may be the lookup of a remap item that is being
  changed, see above.
- Scrub does not check moved data once the old block group has no stripes,
  so a clean scrub says nothing about it.
- With discard=async, stripes of moved block groups that are left over at
  mount time are never removed. If a balance reaches such a block group
  first and async discard is then switched off, it can be completed twice
  (read in the code).
- The worker for async discard does not get past a moved block group that
  cannot be discarded, for example on raid5 (read in the code).
- statfs is wrong for moved extents after a conversion to a profile with
  another number of copies.
- When scrub reports an error in a range that was moved to several places,
  it can name the wrong device or physical address.
- The assertion in free-space-tree.c:742 fails now and then when balance,
  scrub and fsstress run together: twice in those 274 rounds without the
  patches and four times in the 482 with them, and in btrfs/062 with both.
  I do not know the cause.
- btrfs/068 without the remap tree, with raid5 for data and metadata:
  once, with an earlier version of the patches, the filesystem check found
  a tree block that was all zeros. It did not happen again in 641 repeats
  with that version and 638 without the patches, nearly all with only that
  raid5 profile. I do not know the cause, or if the patches have a part in
  it.

An AI assistant (Claude) helped to find these problems, and wrote the
patches and tests.

[1] https://lore.kernel.org/linux-btrfs/20261229083824.1093254-1-umer.saleem.lke@gmail.com/

Ciro Iriarte (8):
btrfs: don't offer the free space of partially remapped block groups
btrfs: free the new location of moved extents at run time
btrfs: don't abort the transaction if copying remapped data fails
btrfs: verify checksums when relocating data with the remap tree
btrfs: free the old location of extents that are moved again
btrfs: scrub: do not read free space of remapped block groups
btrfs: refuse device replace if data was moved with the remap tree
btrfs: do not map past the end of a remap item

 fs/btrfs/bio.c         |  55 ++++++--
 fs/btrfs/block-group.c | 139 ++++++++++++++++++-
 fs/btrfs/block-group.h |   3 +-
 fs/btrfs/dev-replace.c |  17 +++
 fs/btrfs/extent-tree.c |  54 +++++++-
 fs/btrfs/extent-tree.h |   3 +
 fs/btrfs/relocation.c  | 301 +++++++++++++++++++++++++++++++++++++----
 fs/btrfs/scrub.c       |  49 ++++++-
 fs/btrfs/space-info.c  |  12 +-
 fs/btrfs/volumes.c     |  19 +--
 fs/btrfs/volumes.h     |   2 +-
 11 files changed, 586 insertions(+), 68 deletions(-)
