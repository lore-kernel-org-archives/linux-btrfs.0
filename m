Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126916;
	b=1jkPE/4OOSIMSSa2JXHyw4feHeX9CE1G8vfRP9eLNKk2NMowOL9qryJQe03QVjPbNMeB
	 /TnOAThjAi16wgYETrwc/x2DgQKFZP14rIkgceFJfceBcSPo7kOM/I8hxvLXV1FyGF8FT
	 Ba+YVXPFcAHHtyR+8a21HTadruaXR+FaXDRjQvhZQi3svxsla1m4mTm2rFYQ974WeVhPs
	 Ipxt3eKvcjl3p8YxamtKen1CjbV0M9EFefdQ2HOySqDIZItalhsCU9dR9nlpWeevJkxWj
	 M8s/DPlQ+PZPYeTWDHgGvf8L2Kfw4Ixa21KYqjHX40U6xyPCQRDq+PFi/w3sXnLGtYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=haN7ogHl0T6OlpqEDmzLBz5I1m/CbpnTD4JDACq4/7A=;
	b=I9BtiGszDFhWYmbC0jE4t423mscQdI2gukznZod9TIrD7JQCEIjPiAyeMVSDhAAaJVZb
	 CEbiOLfQxu30EDH53FlJW2Bd7YJBrD4lvglKuAjhJUQ5YJSr6TjBamhC+1/4J8Y48GmVM
	 u7jBT7upY13ksshjY9HN2zdQpToNIYc4v7zPJTfBG8yVV+sE4iW9Go/IPioqAS8rfIfeW
	 LmKJKDGjVcU8MNWc8OdeP2OOC+zTV0E5baxJ+UYVhpohrLoKksuvQjLxh2KFzjVFT8KA4
	 GoB7Ej+hbaC2BhkxdB5h347lWax23EI4GPc8+THbzimS15GVNXjg35t9+bBNoaHEsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sznMuq/h";
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED047606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 15:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED047606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sznMuq/h
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso2140261e87.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 07:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126914; x=1798731714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=haN7ogHl0T6OlpqEDmzLBz5I1m/CbpnTD4JDACq4/7A=;
        b=sznMuq/htzi0YsB4DuilrZiMJkoOoeURGR1fNfnerM2M0Vjbiu5Vz4hy+v/d63b6lZ
         98IC+Ai3coht2qTgtSP4h37d96+YOoMz+6Y1pAqAOOiDH3+hTaWHaBxWAVo2kjMwe8iZ
         VajAXBPtygXgQ5fjmp2YyPjBqM7WaixZfBEYUdJq1NT+Owqe+Gc5rdsq/kNZOMkEmmt7
         HrQ1CzRA+8h+CvMRrIY5A0nvJ8pjNuQwXu+GEwtprOvLv3bP7HPVSNpq4W52kJeqK/x2
         pXnk/I0G+cBfRC6AaFCja1ZghMM6WzZnb4fWHALHZ4rnSYlpIqQXziC6wYGOMMQ3uU8S
         lKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126914; x=1798731714;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haN7ogHl0T6OlpqEDmzLBz5I1m/CbpnTD4JDACq4/7A=;
        b=GAH9qUTIP9iGSTsAJXgBkB2zlloDUsFTg6gHaNrX4aOO/gTLEqEh/TnzSxPfgBYz2a
         rbdDnNxm2qiFuylN6dKprvb7InrZi3UT23NvD1+8SGWETa3/vRQIg5QGTjItXxUqn46y
         ELVYi7cnx9DgN8C/1gTK92ikOSwOfT/Y+pebKF0sKAKE+wf1GuJIfq/Yhnn9n135W2xt
         5iLB+nrvcElpRWWalLDuX2JmPC2muoXvEg/ESfMyhfpWiO7pMTVhjRG4Djf0KJweUvGW
         /Vcaex3/HoFw/U1sv9gTo1o5E3bXS+3eqaSz9MRjzvj8dY42e5LFvacEbgaCjdbEON4W
         4kmw==
X-Gm-Message-State: AB4q+uE8e3kCfH1mgUGwzrGF0s+Zewrrz0W7sB6UDlVQXmJIK/X/RvVN
	Kf+cc8K2wkof7OxYizKMl3lZFSZ9GOvCECI/5ZmnOFLhpcVOv+kr8Y1Z/l6Skw==
X-Gm-Gg: AZFdTZeM8VfY3weT2S1imwuage13DlIik/uKNvIwTSnkRWBUl+5dcpH1Iu6td/0rCEL
	wEjEQ70rMbZJUZjN4hKLwOYKnciLY4SwupRtbWB/TMtvepEsPW6NUENhRVDXz6AeBzXIpMXTjYV
	tB0mE6to/qVvDqpU/HTPwNks3MeLPrb4Cd/VOajqIgJW6/PVqPg+eG5/6Gpj63uVLERO0YIV1rz
	ym6jBJO4l5AZAHl2hHCQ8Jp64jJOFRyuyH0Xy/ctaYAq8rkoFoRsYEBhBZdhEtjim3pEwRUz+O7
	5jS3R8MxyY68cNO5d8gHPZmWIIZYj4wzOuqyAxDtVba4Fu6JW+xWFJ/QwJG3oFRuyDJydqNOyhS
	01jME0EWxcPeMu22tih9DKlrXAf6+pKxvs7GNflUJI/sP4mZC99iJoLnOwyFqN/6VSEAGv/PYB/
	ZGXImA0l3c9h2lnGXuoDxgwRdogkSsmue0exsoP3aL2hjjOm87CzVoPwtX5Kvp8MVmuUdFpBPzY
	H5gZDszSAVo1stYC+PWckR9yOS99AW1nYtFEL86NvYhSqxkLrX/OyBed8WUp+oeNaCjXnit0Jjr
	+vsBWszZTeEiqlyBsOUG5P+V/1l9sEamhfVO69D4dckEFGIpH2xGySevuR6VjQy6ccE+HW05Ikn
	bfczpfb5HrO8BygzazYt0riBkAQ==
X-Received: by 2002:a05:6512:3d15:b0:5bf:aa60:26ac with SMTP id 2adb3069b0e04-5c5a40126c9mr2186253e87.67.1798126913566;
        Thu, 24 Dec 2026 07:41:53 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm32273351fa.5.2026.12.24.07.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:41:53 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 0/3] btrfs: zoned: untracked active block groups and zone finish waits
Date: Thu, 24 Dec 2026 16:41:47 +0100
Message-ID: <20261224144517.m2r-98020228@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Three patches for zoned filesystems that run out of active zones.
Several postings of the last weeks are about the same states; "Related
work" below says how these patches relate to them.

 1  don't ask for a free active zone for an active stripe. A block
    group whose activation failed on a later stripe can not be
    activated later when the device of an earlier stripe has no active
    zone left, although that stripe's zone is already active.
 2  pivot away from an untracked active block group. A commit aborts
    with -EAGAIN when a new metadata or system block group needs an
    active zone that a block group from before the mount holds.
 3  don't wait for a zone finish that nobody can do. A data write
    sleeps forever when no active block group can be finished with a
    zone for data as the result. Now it fails with -ENOSPC.

Patch 2 needs patch 1 when metadata is on several devices. Patch 3 is
independent of both and can be taken alone. It also takes
zone_active_bgs_lock in btrfs_reset_device_zone(), which closes a small
window in patch 2 (see there). Its message says which wait it does not
end.

Prerequisite: "btrfs: zoned: fix race when pivoting the active metadata
block group" (<20261221085439.mp-90865885@gmail.com>), posted on its
own. Patch 2 needs it. In the tests below "unpatched" is plain for-next;
every kernel with one of these patches also has the prerequisite.

Related work

- "[REF,1/3] btrfs: zoned: avoid partial zone activation leak on
  failure" (<20261206161017.50644-2-waautomata@gmail.com>) checks all
  stripes before it activates any, and that check skips a zone that is
  already active, as patch 1 does. With it applied patch 1 is not
  needed, and patch 2 works on top of either. Patch 1 does not undo a
  partial activation. The leak that [REF,1/3] deals with is also the
  one case I know in which the wake-up that patch 3 adds to
  btrfs_reset_device_zone() matters.
- "[REF,2/3] btrfs: zoned: track active metadata and system block groups
  on mount" (<20261206161017.50644-3-waautomata@gmail.com>), "[REF,3/3]
  btrfs: zoned: finish active block groups when metadata activation
  fails" (<20261206161017.50644-4-waautomata@gmail.com>) and "[v4,2/4]
  btrfs: zoned: recover active non-data block group roles on mount"
  (<c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>)
  address the state of patch 2. Its message says how it differs: it does
  nothing at mount and acts only where the write would fail. I have not
  run it together with [REF,2/3]. [v4,2/4] also accounts the rest of an
  early finished block group as zone_unusable; patch 2 finishes block
  groups through the same do_zone_finish() and does not change that
  accounting.
- "[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal
  and unmount" (<20261221032424.399036-3-mc@raidlab.org>) and "[PATCH
  v4 3/3] btrfs: zoned: finish raid stripe tree zones once all data is
  written" (<20261221032424.399036-4-mc@raidlab.org>) change what waits
  for zone_finish_work and, with the raid stripe tree, when the zones
  of a data block group are finished. They do not change
  btrfs_zone_activate() or check_bg_is_active(). This series applies on
  top of them without changes and builds; I have not run the two
  together. With [v4,3/3] such a data block group stays on the active
  list until the work has finished it, so patch 3 still counts it as a
  block group that can be finished and the writer waits for it.

Testing

Base: btrfs for-next (25ded2c60db9, 7.4-rc7), debug kernel with
lockdep and BTRFS_ASSERT, null_blk in a VM, not hardware. The patches
apply unchanged to for-next 5933424074d0. "This series" is with the
pivot race fix named above. 10 runs per kernel, each after a fresh boot,
unless stated.

  Patch 2, its reproducer (one device), runs with the -EAGAIN abort:
      unpatched             10 of 10
      patches 1-2           0 of 10
      this series           0 of 10
    RAID1 metadata on three devices, one pivot needed: unpatched 10 of
    10, patches 1-2 0 of 10. In those ten runs the pivot finished the
    block group that holds an active zone on the third device.
  Patches 1 and 2, RAID1 metadata on three devices, two pivots needed,
    runs with the -EAGAIN abort, when the first pivot frees the device
    of the second stripe of the new block group (no partial activation):
      unpatched             10 of 10
      patch 2 without 1     0 of 10
      patches 1-2           0 of 10
    and when it frees the device of the first stripe, so that the
    activation takes that zone, fails on the second stripe and is
    tried again after the second pivot (these kernels carried a
    print-only hook that logs the activation state and changes no
    decision):
      unpatched             10 of 10
      patch 2 without 1     10 of 10
      patches 1-2           0 of 10
      this series           0 of 10
  Patch 3, its reproducer (8 max active zones, btrfs-progs 7.3), runs
    that hang:
      unpatched             3 of 3
      this series           0 of 10: dd returns, the sync of the file
                            reports -ENOSPC, "btrfs check" is clean
  fstests quick group (8 GiB, 64 MiB zones, 14 max active zones, -m
    dup), 947 tests, 2 runs per kernel, failed tests:
      unpatched             37 and 38
      this series           38 and 38
    No test fails only with this series. generic/615 fails in one of
    the two unpatched runs and in both runs with it.
  The first 364 tests of the quick group, then generic/013 five times,
    3 runs per kernel: no -EAGAIN abort, unpatched or with this series
    (the harness marked one of the three runs with this series invalid;
    it has no such abort either).
  In all ten fstests runs, unpatched and with this series, btrfs/057
    fails: its 1 GiB filesystem runs out of metadata space and goes
    read-only. This series does not change that.
  No lockdep report in any of these runs.

Not tested on this base: patch 3 with a reservation of -1 or -2, where
the write keeps waiting with and without the patch, and the wait while
a relocation is marked as running and its end when the relocation is
cancelled. For both I only have the code.

Stable: no patch is marked for stable. Patches 2 and 3 have a
stable+noautosel tag, the messages say why. Patch 1 has a Fixes tag
only: the state it fixes was found by review and then seen in the test
above.

Disclosure: LLM assistants helped with the analysis, the patch and
message drafts, the reviews and running the tests. I reviewed every
change and checked the numbers against the logs.

Kyrylo Biryuk (3):
  btrfs: zoned: don't ask for a free active zone for an active stripe
  btrfs: zoned: pivot away from an untracked active block group
  btrfs: zoned: don't wait for a zone finish that nobody can do

 fs/btrfs/extent-tree.c |   8 +-
 fs/btrfs/relocation.c  |  15 ++
 fs/btrfs/zoned.c       | 427 ++++++++++++++++++++++++++++++++++++++---
 fs/btrfs/zoned.h       |   7 +
 4 files changed, 434 insertions(+), 23 deletions(-)


base-commit: 25ded2c60db9cd2ec50c505c0d6700b51deb2690
prerequisite-patch-id: bee35f330c744597a6580a2de26de00c71821092
