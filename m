Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477673;
	b=X6y8d7Y021hc9qnq1cSqL7uuZzQrAI+1osiUiRh31eMfR+TmwghKD6bICPnjQLAl1fZM
	 IsxPTUozKW4/jIFWHAOSZq0XhcK0GrwD5qVSuFj4GfIc2Ah+Z0TIf0F/w6IszmgO2+fGo
	 CpGuXfCN+Yi4lfEtLrK3ouVP7QgJnBrmTjWZpvp+0zyXjDZU+CIHLQyi/o7ahO8KQa8pa
	 fY6MnVNb5JV8J+hQhp1Llr0rh0fhZ1Ok1uBjoVylc9IEEyv2OrT4BM4LZYijjcL+nJkbe
	 TUqDL0etdqN/jUyf7YY5oAoSnDYrM1PI/vhYtkdIxw04kouDNR1Vh/ltEJtLeWK2dFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xfQQvcoPmvhCfJV1aYBpQO3YJ1oSpyO/YD0u4n66ROQ=;
	b=3YA+2yunDboN8VWjOOOXsQwLjOdXiaAKADCgAYmZKEfOgn9NUJJL+XLHftpqa9AxYGbF
	 OV41CqsSvKwO34beh12n+wH3sedaIpfQcfsQyTWWIopaKrUIuU4ucbqtUYINIvvA+S6Jh
	 6zQj3ZS+SOLc+G9oUlzzKTwgrPCrU+Pr6UiwdToOpNNfl3d+uX9R3bTuonzXfe9ghxa6v
	 EpyNOt42bbnjomcO3HzNHhfQb+cw8FdEnVFKXqgEQcrws1degMKvXZppoO7DJx8KkCwpf
	 IebLbYS+os9ocvmKftFHJ9R2cd+tj9wq6ewkWi4GRbvs6vugbfM0BLPYRj6gUYYLndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Myr5589m;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738D9606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 17:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Myr5589m
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-57ed36fe509so2914557b6e.3
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477672; x=1799082472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xfQQvcoPmvhCfJV1aYBpQO3YJ1oSpyO/YD0u4n66ROQ=;
        b=Myr5589m2haA9rIyiLnkFzgNq4lprp2rReDr5xNwPiT5ZHpnAx0wRASWf5i3kRelWW
         n8TwFvRYKnn/60zCrImXTBXKI5gwJzCOoqr0WNChpSWFmIhkm/utNqTnHMu4+iGNXhki
         NibmEhQJfg6EikBgzmndkXCWiieClYGtpCFmfWgW3Tgkh1d93TGtbXB68g0N69zMu+sO
         kQG3rGanO2xNPUMWO+Ovt6NkSLGPycqf8yLM0Z94XgWqztkHe3rp79wsOPKUtDh9A4cX
         hdKzCOOPL+yAhbGUhkqRTr+t31RswKd4bvjS+qY6dpvTYh5TlAAQntTUpex644tleKkO
         xRgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477672; x=1799082472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfQQvcoPmvhCfJV1aYBpQO3YJ1oSpyO/YD0u4n66ROQ=;
        b=heNFS5TMbxAxtlFEQCJDPjExDIwm8JGdskBOu8Gc4u/bvPA8uXRORfvbuqphUZFssA
         L72rB4cUvB6OFpQpC7cxfn3U0c1l7/9/EAAsTuA9uZva4RFdRCEZfimXjwIjk0pfgLRq
         zUv4zI24zkjDB+xQ8T+wjSOAQxZIS6zdcx4dzKyKuml4aTO/zlBlq3RRF+Lu2jf0zVIf
         0hi8Ng3bp+DGKBNcQHYhOIgIAUCTDjecfS1EnvUsaF7k66/atA9u00CtlMW6FLH9k/RU
         JHWXbgA5+qBSwIh4+ka/M087uDONL3XMC6FUXkRdyja2XioBtVjEzYfr4va5eKN/6KAu
         Mkww==
X-Gm-Message-State: AB4q+uGuG840nye8EG7PkzLw+ej/AuSP9i63Qa4Icn4gZ97+Y9oLzf1X
	MlxSTPVqOpWKAMdGpqPdKuoqJ3J+kCzl1arfGQdiWZMVh6t2fI4oyw0pj61O+A4Ipr4eQw==
X-Gm-Gg: AZFdTZecCc9AR9P6YXDgoC8y4DHOK95TlMGgJKwtNdPvp9IuNKorS8p6W01hk92gbSe
	3AzUaFvrPLFGp8FfQIzqhYMWjFKEze+1iE4k9Jd0ypnmNzBhOZY8ZXP3xwD3CRlpy6aqOCjOak/
	IjVwZG21EyZsVwj+DccDRws3K4VEID1CCIKeC4gH+f966zOvP1YiWby6NVkVmV3URMFzo4z6UOl
	Vy3GCSnP0k063joTO0Ot2j0FDheES65tO+VSiDIkOxWakbdU5ztyfKJI5IKwxzrGUez0Fr4QalL
	I847S2FHIVjm+bWWyMYQC47u4lGVePjYOVXRbxBolhcn72nqB/MVXb8CeZgbEmh+9w33pdeC97x
	V42G/i/pP5jXs+ypg1ycJ0wdGLkV/3Bu288w4NGydOp4+mF0pHtGthn+ndvpylvKYkXMD39IvMo
	EHB7imomuy/QkU2j9vCr0U3eD99brXhpM/cH8vtQHSX+4VUeJSyo9EBCDfAcJVRvHDSP/JWjWJi
	oFRZ1i2U9Zhd/iQumrfWsPGy6s6JiQwbazuOcas1/1Evdg1KNndN4JUmSipTK+Nh2/l+uGJkfCq
	8A3ekpQ6bR2W1VIUGAfEZVGoBPjjehnFftopj0z3fRbl7vnPt+2BnSZgYeJfOsMfpD3P/V9GmLn
	2cgVPF73Tj/PpRA==
X-Received: by 2002:a05:6808:1308:b0:586:59a8:f46e with SMTP id 5614622812f47-5899dccf05amr17708863b6e.32.1798477672298;
        Mon, 28 Dec 2026 09:07:52 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm19673737b6e.3.2026.12.28.09.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:07:51 -0800 (PST)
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
Subject: [PATCH 0/3] btrfs: zoned: fix loss of the filesystem by a balance after fsyncs
Date: Mon, 28 Dec 2026 17:07:13 +0000
Message-ID: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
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

Tests
-----

After every run all files were compared by checksum, and btrfs check was run.

  Lost or damaged, of all runs                       | before  | after
  ---------------------------------------------------+---------+--------
  DUP and RAID1, this base                           | 27/40   | 0/40
  DUP, 7.4                                           | 17/20   | 0/20
  13 cases (profiles, usage filter, device remove,   |         |
  conversion, full balance, sync), for-next, Dec 8   | 196/260 | 0/260
  the same on 7.3.9                                  | 185/260 | 0/260
  11 of these cases on 6.18.71                       | 157/220 | 0/220
  6.12.123, sync(1) meanwhile                        | 16/36   | 0/60
  1.2 GB of data, 20000 small files, 7.3.9           | 22/40   | 0/100

On this base, a KASAN and lockdep kernel with the race of patch 1 forced aborted
in 3 of 3 runs before and 0 of 12 after. Older versions of the series, on
for-next of Dec 8: 182 xfstests on zoned null_blk without a new failure, stress
tests (fsync, balance, snapshots, scrub) with KASAN and lockdep, and 120
simulated power cuts without a lost file.

The new xfstest will be sent separately. Everything ran in VMs with
null_blk, zloop or the ZNS emulation of QEMU, not on a real zoned device.

Notes
-----

- Another way would be to let the commit write the freed log blocks again, as
  before 2aae747a4938. In tests that aborted transactions with -EAGAIN during a
  balance. Dropping them in free_log_tree() deadlocks, as Johannes found [1].
- Every fsync is still a full commit after the first one, because the hole
  stays. This series does not change that.
- Two posted patches touch the same functions. With both applied as well, the
  reproducer is still fixed:
  - "btrfs: zoned: fix race when pivoting the active metadata block group"
    (Kyrylo Biryuk [2]) adds the same check as the second hunk of patch 1 in
    check_bg_is_active(). Whichever goes in second can drop its copy, the first
    hunk is still needed.
  - "[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and
    unmount" (Miroslav Cimerman [3]) changes the condition next to the check of
    patch 3. They merge with a three-way merge. Its comment that nothing is left
    to write to an unused block group holds with patch 3 only.
- Stable: I have tested backports and can send them when the fix is in Linus'
  tree. 7.4, 7.3.11, 7.2.15, 6.18.71 and 6.12.123 also lack 4f07b5c0da3e
  ("btrfs: zoned: remove obsolete non-data block group activation helper"),
  which this base has. Without it a scrub of a nearly full filesystem
  hangs on 6.18.71 in 3 of 3 runs, with and without this series. With it
  no run hung (12 runs each). I will ask for it for stable.

Workaround: unmount and mount right before a metadata balance (60 of 60 runs
fine on 7.3.9). A sync is not enough.

The bug was found, analysed and fixed with the help of an LLM. The
results above are from real runs.

[1] https://lore.kernel.org/linux-btrfs/d96120ef-31cb-4e7c-a871-2aa9881db6fd@wdc.com/
[2] https://lore.kernel.org/linux-btrfs/20261221085439.mp-90865885@gmail.com/
[3] https://lore.kernel.org/linux-btrfs/20261221032424.399036-3-mc@raidlab.org/

George Gaidarov (3):
  btrfs: zoned: drop freed tree blocks when removing a block group
  btrfs: zoned: do not commit a tree block that was never written
  btrfs: zoned: do not reset a block group with unwritten tree blocks

 fs/btrfs/block-group.c | 13 -------
 fs/btrfs/extent_io.c   | 82 ++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/extent_io.h   |  1 +
 fs/btrfs/volumes.c     |  7 ++++
 fs/btrfs/zoned.c       | 36 ++++++++++++++++++-
 fs/btrfs/zoned.h       | 13 +++++++
 6 files changed, 138 insertions(+), 14 deletions(-)


base-commit: 305eb10105bde570fac046b2635206a66cf6501a
-- 
2.56.1

