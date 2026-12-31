Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712043;
	b=Mm45f6a68ugwVhnJ7DDEyZo4tHUYvTC4cEZ5tugiwu30aC0yXPqzr8Vl0C6ScLsFmA64
	 1vcxVKebelYavyVTGdzGasNWgRGlAAor/9h2OBM/RtH3mCLBeI21Ga2W4s2vchB271hCl
	 cm3nFUDg+SK+Ebo7zX/26StL2hlOK1GdXZiLunzgHqngwpZgZ37I5mhY3thOF/riEUD7i
	 ppZSKBHaQ73IVGtUkB3HBN0jEiqRlgZLwFEhXPNhYmVFY+N9+XUaZibid99u4nnDb423P
	 2XyPM1wbl28UT64q9mBBEkXoHScvpYcrlGB1KHnBE7Ws7vCa5wRqinOniDDeQRWYW/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qM0MrwJ20zMw/bLLdimrwMelRnY3xefET+DQ+KdZzOw=;
	b=Y931DPoiq6gSRrWW5vXh9OLrQlZ5ohVlpjf+A+JdaeIduDC3OATVk5w03KLyFz3F3BjH
	 9IAe6m1fe9+pYpqAh+kPm9E82v7saDLoXt3CkCa1rpcEFvY+XymJ441EgKR3ewrAby0nl
	 B3VBp4kaX760q4n1ut0T66rQ5gargLIJI31IVeq581NeyHLWmm+/ZtfrfJwLEow1vqG2C
	 VKBwCsg+uz8qnXt2YyDGnM1d3qGz35uAtWklGfA50J6jsvGE9DZX2Dq308m863NSRuO+x
	 P20QlldaaVtVF7Yrq1j6PJ3UeEnSDbR86lkraHHtxstNTifVrX1ZUZMLi+S8TGHExGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEqVRdNI;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124AD606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 10:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEqVRdNI
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70059e4dab6so4098247eaf.3
        for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 02:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712042; x=1799316842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qM0MrwJ20zMw/bLLdimrwMelRnY3xefET+DQ+KdZzOw=;
        b=LEqVRdNI42/2nIWvWIp4Z3upPy0uWn5h1t7PFu/Vv5YfoO92neOd50+KNHWikuRwud
         xKeXPt2LGJhWcxAvw331iNfLK3GkBagwv2N/0bdaxOnIstgzp09K/vOdRfj/URONGBu/
         Mqv3ELjFSa0C4nTBpETH6Qk4phqFT5Yu4Gdpg4f1DqsHt/VWNrOvmiKKM0K8zlEEQqqg
         Uk4iCCH6SCO8QAfJS6+tFlSHn9G8bjWW0aMhIxJuFo2vqQeCx8r3Pif9ypZm/030es/X
         cHRQq4nnKOfZe4qu0bskmTTb5SqrtWMAyqLVs/JbJ/fMw/eMfk98zOplzzNWT2W8G3Ys
         /YwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712042; x=1799316842;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qM0MrwJ20zMw/bLLdimrwMelRnY3xefET+DQ+KdZzOw=;
        b=G7dsMlRVmamC37NUeWfdTob4EvrD8SO3NJkYBFVxLixfWyT4nZ/BOJIxMDEGi2Qmqn
         0ZWQtQNI2pJN08Mq2SQYuvqOorQAssiJM2JMm9RnX9NWahS5xwUf3WqCmoeqRjHeCdHZ
         vqsoM51ePEWCuqNjCTDYdLC90TAszb/crqY7Zffpls+rQm5Sb1s+q2suBunBbRQ66mwR
         GaA/BiO01+oJermZOACB2PguEKtINvB4gbMkoD1jzltBGKb3kmMqe/ReEpWHaYHxeCRL
         kjjEEpr86da+SRfv0NXSeFa4WfBZzlei+5YvT8qt2od83uUKEVYwhxt5//LSTK1Ne1Ha
         lEBQ==
X-Gm-Message-State: AB4q+uEcqGsEFCFI9P37dT5SUOlPNHj345OQlfFZ3ezCVtDBHpNUw1to
	kDZnI2VS7+1ZATcYc+WY8c3a2j2zuOb843uuRmvLWQDK4CoOqk8h86rDzMoTidLO+xK1dQ==
X-Gm-Gg: AZFdTZcuN997PkJuuyPJMnO+hWh4Ugcoe40gcMc2xCglwHaVyrO/s34966VM4XbMoGK
	zjmBTTNSVDZK8a+TLdoytR13/qRjwL4LUTW/iJqO20XANs9FFYdYlmhd/qj2Bx5a27zVbk5HqN9
	sGHO7THgR7buBLZCUVHxmab5CyVXvwlkWCrB0vi1uollEgHkeXOmgsnbYZ1LCOjnVZHLhPMQ2Hw
	Aq04ZFtIuRiJyULMHWIDKiFvLt77Br/sFKVYntDXiU/q4EFRjOER/fA2Z7fvJeZzoK17tA8Y7vq
	OrLPRgzd4zh1RG1dyeG2QEzUFOMDKE4nlEvIYP5BtVEtGyh9Japmuwm89RXU1209WP3vSZ/2EkX
	dKMe5oKfByt2ckjW0ZOk6yR+u2dMYwlrsVj6xoCLmUjSCKfPsTMUUktllmdE6kXtDbdr7M9FIvj
	ditkMvkMUbZ5xeEPpKqL10gMTHSXSoQFEDD8pcmfeIuiFsrQH3yOEkavceFBXFZOVgNN4B4iwzG
	hu1mqtfRqFldO1iie98jLJf3J0scl0DV4I3zf27wdbqE9XULbvolQk4KJG+f4ncpfAxeAnP/oFB
	Lrz51vYp5b84m9eeL4XMAFNXkWxWV8a52NhOxtj7b4ct2N2/zsTNWwe3/cSLJgN2U8oXu2pEZm2
	xFigl/TmdHQvxaA==
X-Received: by 2002:a4a:e915:0:b0:71b:187f:21c3 with SMTP id 006d021491bc7-73ac5aee904mr23056955eaf.42.1798712041916;
        Thu, 31 Dec 2026 02:14:01 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm27603264eaf.6.2026.12.31.02.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:01 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	boris@bur.io,
	hch@lst.de,
	josef@toxicpanda.com,
	illofspeed@gmail.com,
	mc@raidlab.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>
Subject: [PATCH v2 0/3] btrfs: zoned: fix loss of the filesystem by a balance after fsyncs
Date: Thu, 31 Dec 2026 10:13:27 +0000
Message-ID: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some fsyncs followed by a metadata balance destroy a healthy zoned
filesystem. The balance reports success, but the next mount fails, because a
tree block that the super block points to was never written. Or the mount
works, but some files are gone or unreadable. 6.12, 6.18, 7.2, 7.3 and 7.4 are
affected.

To reproduce it (needs CONFIG_BLK_DEV_ZONED_LOOP, v6.16 or later):

  modprobe zloop
  mkdir -p /var/tmp/zloop/0 /mnt/zoned
  echo "add id=0,capacity_mb=8192,zone_size_mb=256,conv_zones=0,base_dir=/var/tmp/zloop" \
        > /dev/zloop-control
  mkfs.btrfs -f /dev/zloop0
  mount /dev/zloop0 /mnt/zoned
  for i in $(seq 30); do touch /mnt/zoned/f$i; sync /mnt/zoned; done
  btrfs balance start -m /mnt/zoned
  umount /mnt/zoned
  mount /dev/zloop0 /mnt/zoned

The balance prints "Done, had to relocate 3 out of 5 chunks", then the last
mount fails:

  mount: /mnt/zoned: can't read superblock on /dev/zloop0.

  BTRFS error (device zloop0): bad tree block start, mirror 1 want 2148188160 have 0
  BTRFS warning (device zloop0): couldn't read tree root
  BTRFS error (device zloop0): open_ctree failed: -EIO

To clean up: echo "remove id=0" > /dev/zloop-control; rm -r /var/tmp/zloop

The same happens on a zoned null_blk device.

Patch 1 fixes it: freed blocks of the tree log outlive their block group and
are written into the next one at the same address. Drop them first.

Patch 2 makes the commit fail if a tree block can not be written any more.
Until now it was skipped without an error.

Patch 3 fixes a related loss of fsynced files after a power cut, when the
disk is nearly full. No balance is needed. It was only reproduced with a
delay added to one writer for the test.

The bug is from 2aae747a4938 ("btrfs: remove now unneeded
btrfs_redirty_list_add"), v6.8. It happens reliably since ecc05eda9a34
("btrfs: zoned: flush active metadata block group at btree_writepages()
start"), which is in 6.18.57 and 7.2.6, too. Before that it needs a sync(1) at
the wrong moment, 11 of 20 runs on 6.12.123. All metadata profiles are hit,
RAID does not help.

Changes since v1 [1]
--------------------

The Sashiko review [2] was very useful.

- Patch 1: btree_writepages() could go on with a block group that a
  relocation had removed, and write blocks of the next one at the same address
  through it. Look the block group up again. This was seen only with a delay
  added to one writer, and also without the series.
- Patch 1: visit only dirty blocks, not every block of the block group, and
  clear PAGECACHE_TAG_TOWRITE of the dropped blocks.
- Patch 2: only comments changed.
- Patch 3: drop the freed blocks and reset the block group instead of skipping
  it. With v1 a nearly full filesystem ran out of space after about half as
  many files as without the series.
- Patch 3: wait for writes in flight before the reset. With v1 one of them
  failed in a test without any added delay. That race is older than the series.
- Rebased to the current for-next.

Tests
-----

After every run of the first two rows all files were compared by checksum, and
btrfs check was run.

  This base and v2, null_blk                         | before  | after
  ---------------------------------------------------+---------+--------
  Lost or damaged: 13 cases (profiles, usage filter, |         |
  device remove, conversion, full balance, sync)     | 177/260 | 0/260
  - of these DUP and RAID1, balance -m               | 30/40   | 0/40
  Log lost after a power cut, one writer delayed     | 5/16    | 0/16
  Abort, writer delayed while a block group goes     | 15/15   | 0/40
  Files until the disk is full, median of 20 runs    | 5392    | 5308
  btrfs/380 (new), 5 runs                            | 5 fail  | 0 fail
  btrfs quick group of xfstests, 303 tests           | 55 fail | 53 fail

The 53 also fail without the series. The other two are btrfs/013 and 380.

On a KASAN and lockdep kernel, the race of patch 1 aborted in 3 of 3 runs
before and in 0 of 12 after. Stress tests (fsync, balance, snapshots, scrub)
and zone resets during a device replace gave no KASAN or lockdep report. The
stress tests abort transactions with -EAGAIN about equally often before and
after (17 and 19 of 27 rounds), that is another bug.

Older kernels lose filesystems in the same tests: 7.4 in 17 of 20 runs, 7.3.9
in 185 of 260, 6.18.71 in 157 of 220, and 6.12.123 in 16 of 36 with a sync(1)
meanwhile. Everything ran in VMs with null_blk or zloop, not on a real zoned
device. The new xfstest will be sent separately.

Notes
-----

- Another way would be to let the commit write the freed log blocks again, as
  before 2aae747a4938. In tests that aborted transactions with -EAGAIN during a
  balance. Dropping them in free_log_tree() deadlocks, as Johannes found [3].
- Every fsync is still a full commit after the first one, because the hole
  stays. This series does not change that.
- Two posted patches touch the same functions:
  - "btrfs: zoned: fix race when pivoting the active metadata block group"
    (Kyrylo Biryuk [4]) adds the same check as the second hunk of patch 1 in
    check_bg_is_active(). Whichever goes in second can drop its copy, the other
    hunks are still needed.
  - "[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and
    unmount" (Miroslav Cimerman [5]) keeps a late zone finish work from
    finishing a block group after its reset. Patch 3 does not cover that race,
    and does not make it more frequent. They merge with a three-way merge.
  With both applied on top, the reproducer is still fixed, and 0 of 20
  filesystems were lost.
- Stable: I can send backports when the fix is in Linus' tree. 7.4, 7.3.11,
  7.2.15, 6.18.71 and 6.12.123 also lack 4f07b5c0da3e ("btrfs: zoned: remove
  obsolete non-data block group activation helper"), which this base has.
  Without it a scrub of a nearly full filesystem hangs on 6.18.71 in 3 of 3
  runs, with and without this series.

Workaround: unmount and mount right before a metadata balance (60 of 60 runs
fine on 7.3.9). A sync is not enough.

The bug was found, analysed and fixed with the help of an LLM.

[1] https://lore.kernel.org/linux-btrfs/20261228170716.3821026-1-gdgaidarov+lkml@gmail.com/
[2] https://sashiko.dev/#/patchset/20261228170716.3821026-1-gdgaidarov%2Blkml%40gmail.com
[3] https://lore.kernel.org/linux-btrfs/d96120ef-31cb-4e7c-a871-2aa9881db6fd@wdc.com/
[4] https://lore.kernel.org/linux-btrfs/20261221085439.mp-90865885@gmail.com/
[5] https://lore.kernel.org/linux-btrfs/20261221032424.399036-3-mc@raidlab.org/

George Gaidarov (3):
  btrfs: zoned: drop freed tree blocks when removing a block group
  btrfs: zoned: do not commit a tree block that was never written
  btrfs: zoned: do not reset a block group with unwritten tree blocks

 fs/btrfs/extent_io.c | 107 ++++++++++++++++++++++++++++++++++++-------
 fs/btrfs/extent_io.h |   1 +
 fs/btrfs/volumes.c   |   9 ++++
 fs/btrfs/zoned.c     |  55 +++++++++++++++++++++-
 4 files changed, 154 insertions(+), 18 deletions(-)


base-commit: 1dde469a00192a3331d783f5101a427a7add71b2
-- 
2.56.1

