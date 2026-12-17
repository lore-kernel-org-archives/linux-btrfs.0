Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538285;
	b=MZNQjnY3WL2u9/5lj/UbPYbGCgR+UB39gZkGPKmYcgdSQYtyQOxUmdW6FmjCzxH8TY+l
	 WpC12guu2QMoLGJYAzzIEdSSYtcAVNVobJeXs3TQP7bacLP0HxpK01NRPmkHYrVx0em/b
	 vk9N8J+1KbS0zMmczyC1N8C2B2OXiiFESHrzBw7jEsFgeIe51Tqsd6bbtPab55bVZkTrg
	 QnqovrHofSXoXvNsR+Xvk+H1IOLnZLGfDE7rjtK4TdxyP2I6Z01j2Gr2sAbeituRT4KO5
	 sxKnktpEsK1xscchOM8hkTvx8fqdDYNL0Rb1Zvf6obYHMtGoIn39/yVFwf9yXBJ/CPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538285;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YZg5C4o9ViBiLf9Vssh5MZv3V8psQvs/Nfwve+R4IGM=;
	b=zv8K1Up52cfcsBjeMu7VPbjQA3KEAZybGpodrOwVVSYtrq0L7bvZ5/kjwmoT+Ym7BWHF
	 3ObycdMsZQUUZCa+JSM/BhdLHUkL4eXXbzM1q4Z2tIOBfUa7C8xFpeGFTVJZ1t4RFGjT4
	 /7yt0HPdKhJ/sMSZZSzyjsuJCmGTn0uDE4QYi2m0lj+6a1akScSuCpifNO/y+/xgvtxl/
	 Q1wTEs4plSXyNvOUx+3Yyf6L9lLH6QIWSOtJZBHZYDWOteu8aSsKFgckqEVMnSv9o59c4
	 Gh26vb4pkLXnzpcFJOKinoIcs84DvrK1whKl0p2BYMeEx+rCbsTBZozsAc0zBKWC22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=rjGqpZy2;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D676606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 20:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D676606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=rjGqpZy2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797538284; x=1829074284;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YZg5C4o9ViBiLf9Vssh5MZv3V8psQvs/Nfwve+R4IGM=;
  b=rjGqpZy2gFYi9XchFYDxp1JyyFl8WorP6o/tcFU949EE97vCLVKPUHEK
   wTcJ2xe1MZfWopWqVPv1X8vTVWDCPv4Z6AuttxLIarEzzI1jtfb2ogMgP
   VCzYPPvZQSFebS2oH/CJDEXPsbLMpsRojdiTUHNoJHTwx5QxdAlar7k27
   ogGWR7zjKunk241AZe21/X+oXY6OmeBz+E+gCFtS3BoIsgV+rv2SPV0v6
   4/LLmyOVXiEf+KL9J3lMLB+tyXaQaRRyCuL0R7aToz1C/UpMn21MEUA1/
   uRrD13LfWWud4rAC1SWPqtlXslQbtoQliHeDPN6UaIjc5o/d5Fg7JLOe9
   w==;
X-CSE-ConnectionGUID: uhickDApRni0+24ff/uERQ==
X-CSE-MsgGUID: HMRQm312TJyofTVyLp0ljQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37229531"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:11:22 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3608]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 3c54eb99-bd19-4c6d-8f99-aab2743ce65a; Thu, 17 Dec 2026 20:11:21 +0000 (UTC)
X-Farcaster-Flow-ID: 3c54eb99-bd19-4c6d-8f99-aab2743ce65a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:11:21 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:11:20 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo
	<wqu@suse.com>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Subject: [PATCH v4] btrfs: don't let metadata overcommit use uncommitted freed dev extents
Date: Thu, 17 Dec 2026 20:11:10 +0000
Message-ID: <20261217201111.4005072-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217132256.3333620-1-uaydin@amazon.de>
References: <20261217132256.3333620-1-uaydin@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When a chunk is removed, btrfs_remove_dev_extents() deletes its device
extent items and subtracts their length from device->bytes_used right
away. The per-profile available space, which calc_available_free_space()
uses to decide how much metadata can be overcommitted, is computed from
device->bytes_used, so the space counts as unallocated at once.

The chunk allocator can't use that space yet. find_free_dev_extent()
searches the commit root of the device tree, where the deleted device
extents stay until the transaction commits.

So if the metadata space_info is close to full when chunks are removed,
reservations are granted by overcommitting against space that no chunk
allocation can get in this transaction. Their allocations use up the
remaining free metadata space, the next metadata chunk allocation fails
with -ENOSPC, and the delayed refs run by the commit of that transaction
can't COW the extent tree, so the transaction is aborted.

We hit this on a 4 GiB filesystem made with "mkfs.btrfs -m single
--rootdir", which leaves 64 MiB of metadata block groups with about 40
MiB used. In one case we traced on a 7.2 kernel, the device was filled
with data, the data was deleted, and the cleaner removed 23 empty data
block groups (3.2 GiB) in one transaction while fio did 4 KiB writes
with fsync. Before the removal, log tree reservations
(BTRFS_RESERVE_NO_FLUSH) failed, every fsync fell back to a transaction
commit, and pinned metadata stayed below 15 MiB. After the removal the
per-profile available space was 3467640832 bytes while all the device
extents were still in the commit root. The log tree reservations then
overcommitted, pinned metadata grew to 21 MiB in 1.4 seconds, used +
pinned + reserved reached the 64 MiB total, find_free_dev_extent() found
no hole for a new metadata chunk, and the commit started by fsync
aborted. The same happens on a 7.3 kernel:

  WARNING: extent-tree.c:3429 at __btrfs_free_extent.isra.0+0x1c8/0xe50 [btrfs], CPU#0: fio/147390
  BTRFS error (device loop0 state A): Transaction 38 aborted (-ENOSPC)
  BTRFS info (device loop0 state A): space_info METADATA (sub-group id 0) has -8519680 free, is full
  BTRFS info (device loop0 state A): space_info total=67108864, used=41795584, pinned=25214976, reserved=98304, may_use=8519680, readonly=0 zone_unusable=0

The call trace is __btrfs_free_extent() <- run_delayed_tree_ref() <-
btrfs_run_delayed_refs() <- btrfs_commit_transaction() <-
btrfs_sync_file().

Fix this by keeping the space of the deleted device extents out of the
per-profile available space until find_free_dev_extent() can allocate
it, which needs both:

- The transaction that deleted the device extents has committed, so
  they are no longer in the commit root. This is not needed for a chunk
  allocated in the same transaction.
- CHUNK_ALLOCATED is cleared for them. That happens when the block
  group is removed, unless it is frozen for discard (-o discard=sync,
  zoned mode), FITRIM or scrub, then it happens when it is unfrozen,
  which can be after the commit.

btrfs_remove_dev_extents() puts the chunk map on a new list,
fs_info->freed_chunk_maps, and adds the size of its device extents to a
new per-device counter, pending_free_bytes, that alloc_virtual_chunk()
counts as used. The map is released, and the per-profile available
space recomputed, when the second of the two events above happens: at
the end of the commit of that transaction or of a later one (an fsync
commit only waits for the previous transaction's super block, so it can
finish first), or when CHUNK_ALLOCATED is cleared. space_info->full is
cleared again under the chunk mutex at that point, as a chunk allocation
that failed meanwhile may have set it. A device replace moves the
counter and the maps' stripes to the target device, and the list is
emptied when the mapping tree is freed.

btrfs_remove_chunk() no longer recomputes the per-profile available
space, as it doesn't change there anymore.

fs_info->free_chunk_space still counts the space right away. Metadata
overcommit only uses it when the per-profile values are not available
(zoned mode), and the reclaim heuristics use it as the space that will
be free.

Reproducer:

  $ cat test.sh
  #!/bin/bash

  DEV=/dev/sdi
  MNT=/mnt/sdi
  SEED=/tmp/seed

  # Seed tree for mkfs --rootdir: 20000 files, 70% of them smaller than
  # 3000 bytes, so mkfs makes 64 MiB of metadata block groups, about
  # 60% used.
  if [ ! -d $SEED ]; then
      cat > /tmp/gen_seed.py <<'EOF'
  import os, random, sys
  root = sys.argv[1]
  rnd = random.Random(1)
  text = b"".join(b"line %d of some compressible text\n" % i
                  for i in range(4096))
  for d in range(400):
      path = os.path.join(root, "d%03d" % (d // 20), "d%04d" % d)
      os.makedirs(path)
      for f in range(50):
          if rnd.random() < 0.7:
              size = rnd.randrange(0, 3000)
          else:
              size = rnd.randrange(4096, 160 * 1024)
          data = text[: size // 2] + os.urandom(size - size // 2)
          with open(os.path.join(path, "f%02d" % f), "wb") as fp:
              fp.write(data)
  EOF
      python3 /tmp/gen_seed.py $SEED
      rm -f /tmp/gen_seed.py
  fi

  mkfs.btrfs -f -b 4G -m single --rootdir $SEED $DEV > /dev/null
  mount -o noatime $DEV $MNT
  btrfs filesystem df $MNT | grep Metadata
  # Only look at kernel messages from this run.
  start=$(dmesg | wc -l)

  for ((i = 1; i <= 5; i++)); do
      echo "*** Round $i: filling and emptying the filesystem ***"
      avail=$(df -B1 --output=avail $MNT | tail -1)
      fallocate -l $((avail - 128 * 1024 * 1024)) $MNT/fill
      # This one stops with ENOSPC once the device is full.
      dd if=/dev/urandom of=$MNT/fill2 bs=1M count=512 2> /dev/null
      rm -f $MNT/fill $MNT/fill2
      sync
      # Let the cleaner remove the empty data block groups.
      sleep 15

      echo "*** Round $i: 4K random writes with fsync ***"
      fio --name=f --directory=$MNT --rw=randwrite --bs=4k --size=128M \
          --fsync=1 --runtime=15 --time_based --output=/dev/null
      rm -f $MNT/f.*

      msgs=$(dmesg | tail -n +$((start + 1)))
      if echo "$msgs" | grep -q 'Transaction .* aborted'; then
          echo "*** Transaction aborted ***"
          echo "$msgs" | grep -m1 'WARNING: .*__btrfs_free_extent'
          echo "$msgs" | grep -m1 'Transaction .* aborted'
          echo "$msgs" | grep -m1 -A1 'space_info METADATA'
          break
      fi
  done

  umount $MNT

DEV must be a device of at least 4 GiB, and python3 and fio are needed.
Without this patch the transaction aborts in the first round:

  $ ./test.sh
  Metadata, single: total=64.00MiB, used=38.62MiB
  *** Round 1: filling and emptying the filesystem ***
  *** Round 1: 4K random writes with fsync ***
  fio: io_u error on file /mnt/sdi/f.0.0: No space left on device: (...)
  rm: cannot remove '/mnt/sdi/f.0.0': Read-only file system
  *** Transaction aborted ***
  WARNING: extent-tree.c:3429 at __btrfs_free_extent.isra.0+0x1fb/0xd50 [btrfs], CPU#1: fio/25659
  BTRFS error (device sdi state A): Transaction 20 aborted (-ENOSPC)
  BTRFS info (device sdi state A): space_info METADATA (sub-group id 0) has -16908288 free, is full
  BTRFS info (device sdi state A): space_info total=67108864, used=40812544, pinned=26001408, reserved=294912, may_use=16908288, readonly=0 zone_unusable=0

With this patch all 5 rounds complete, and the metadata space_info gets
a new block group instead.

On 7.3.5 with 8 GiB gp3 EBS volumes, on x86_64 and arm64, with default
mount options and with -o discard=sync, the script aborted the
transaction in the first round in all 16 runs without this patch, and
in none of 16 runs with it.

Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
---
Changes in v4, for the review of v3 by Sashiko:
- Track the space per removed chunk instead of per device, and count it
  as available only once find_free_dev_extent() can allocate it: after
  the commit of the transaction that deleted the device extents, and
  after CHUNK_ALLOCATED is cleared, which for a block group frozen by
  discard, FITRIM or scrub only happens when it is unfrozen. This
  replaces the checks for discard=sync and zoned mode, so a remount
  can't make them disagree, and an fsync commit that finishes before the
  previous transaction's discards can no longer count the space of its
  still frozen block groups.
- For a chunk allocated in the same transaction, count the space only
  once CHUNK_ALLOCATED is cleared, not before btrfs_remove_block_group().
- Clear space_info->full again under the chunk mutex when the space
  becomes available, so a chunk allocation that failed meanwhile can't
  leave it set.
- Take the chunk mutex in the abort path.
- Move the counted space to the target device when a device replace
  finishes.

Tested on 7.3.5 on x86_64 and arm64 with the script above, with default
mount options and with -o discard=sync: without the patch every run
aborted in the first round (4 runs), with it none did (16 runs).

To check the accounting, bpftrace read pending_free_bytes of every
device and the list of chunk maps when unmounting, after removing about
40 chunks while running fio with fsync, in five cases: default mount
options, -o discard=sync, fstrim in a loop, scrub in a loop, and a
device replace (3 runs). Every counter was back to 0 and the list was
empty. After a "btrfs device remove" that failed with ENOSPC, nothing
was left counted on the device either.

The quick, enospc, volume, replace and balance groups of fstests on
x86_64 show no new failures compared to the kernel without the patch.

v3: https://lore.kernel.org/linux-btrfs/20261217132256.3333620-1-uaydin@amazon.de/
v2: https://lore.kernel.org/linux-btrfs/20261216143519.2744134-1-uaydin@amazon.de/
v1: https://lore.kernel.org/linux-btrfs/20261216130322.1542973-1-uaydin@amazon.de/

 fs/btrfs/block-group.c |   5 +-
 fs/btrfs/dev-replace.c |   1 +
 fs/btrfs/disk-io.c     |   7 ++
 fs/btrfs/fs.h          |   2 +
 fs/btrfs/relocation.c  |   1 +
 fs/btrfs/transaction.c |   9 ++-
 fs/btrfs/volumes.c     | 159 ++++++++++++++++++++++++++++++++++++++---
 fs/btrfs/volumes.h     |  38 ++++++++++
 8 files changed, 212 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f08..4eea8adbc4418 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1337,8 +1337,10 @@ int btrfs_remove_block_group(struct btrfs_trans_handle *trans,
 	remove_map = (atomic_read(&block_group->frozen) == 0);
 	spin_unlock(&block_group->lock);
 
-	if (remove_map)
+	if (remove_map) {
 		btrfs_remove_chunk_map(fs_info, map);
+		btrfs_release_unallocated_dev_extents(fs_info, map);
+	}
 
 out:
 	/* Once for the lookup reference */
@@ -4482,6 +4484,7 @@ void btrfs_unfreeze_block_group(struct btrfs_block_group *block_group)
 		ASSERT(map);
 
 		btrfs_remove_chunk_map(fs_info, map);
+		btrfs_release_unallocated_dev_extents(fs_info, map);
 
 		/* Once for our lookup reference. */
 		btrfs_free_chunk_map(map);
diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 8516227c01fe6..bf9fbb3621c3b 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -959,6 +959,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		btrfs_dev_replace_update_device_in_mapping_tree(fs_info,
 								src_device,
 								tgt_device);
+		btrfs_move_freed_dev_extents(fs_info, src_device, tgt_device);
 	} else {
 		if (scrub_ret != -ECANCELED)
 			btrfs_err(fs_info,
diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e9..8486478b814db 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -2887,6 +2887,7 @@ void btrfs_init_fs_info(struct btrfs_fs_info *fs_info)
 	INIT_LIST_HEAD(&fs_info->space_info);
 	INIT_LIST_HEAD(&fs_info->tree_mod_seq_list);
 	INIT_LIST_HEAD(&fs_info->unused_bgs);
+	INIT_LIST_HEAD(&fs_info->freed_chunk_maps);
 	INIT_LIST_HEAD(&fs_info->reclaim_bgs);
 	INIT_LIST_HEAD(&fs_info->fully_remapped_bgs);
 	INIT_LIST_HEAD(&fs_info->zone_active_bgs);
@@ -4986,6 +4987,12 @@ void btrfs_cleanup_one_transaction(struct btrfs_transaction *cur_trans)
 				 post_commit_list) {
 		list_del_init(&dev->post_commit_list);
 	}
+	/*
+	 * The transaction will not commit, and nothing allocates chunks after
+	 * an abort. Release the device extents it deleted, the chunk maps of
+	 * block groups that are still frozen are released when unfrozen.
+	 */
+	btrfs_release_committed_dev_extents(fs_info, cur_trans->transid);
 
 	while (!list_empty(&cur_trans->switch_commits)) {
 		struct btrfs_root *root;
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index de6ddb4745846..58a613937a42d 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -616,6 +616,8 @@ struct btrfs_fs_info {
 	struct mutex transaction_kthread_mutex;
 	struct mutex cleaner_mutex;
 	struct mutex chunk_mutex;
+	/* See struct btrfs_chunk_map::freed_list, protected by chunk_mutex. */
+	struct list_head freed_chunk_maps;
 	struct mutex remap_mutex;
 
 	/*
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab321b..591472011d16f 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -4877,6 +4877,7 @@ int btrfs_last_identity_remap_gone(struct btrfs_chunk_map *chunk_map,
 	write_lock(&trans->fs_info->mapping_tree_lock);
 	btrfs_chunk_map_device_clear_bits(chunk_map, CHUNK_ALLOCATED);
 	write_unlock(&trans->fs_info->mapping_tree_lock);
+	btrfs_release_unallocated_dev_extents(trans->fs_info, chunk_map);
 
 	btrfs_remove_bg_from_sinfo(bg);
 
diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index df3a3c78e6810..d5543250ed90f 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -2635,8 +2635,15 @@ int btrfs_commit_transaction(struct btrfs_trans_handle *trans)
 	if (unlikely(ret))
 		goto scrub_continue;
 
-	if (test_bit(BTRFS_TRANS_HAVE_FREE_BGS, &cur_trans->flags))
+	if (test_bit(BTRFS_TRANS_HAVE_FREE_BGS, &cur_trans->flags)) {
 		btrfs_clear_space_info_full(fs_info);
+		/*
+		 * The device extents deleted in this transaction are no longer
+		 * in the commit root, let metadata overcommit count their space
+		 * unless their block group is still frozen.
+		 */
+		btrfs_release_committed_dev_extents(fs_info, cur_trans->transid);
+	}
 
 	btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
 
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index e7d3f7dd18a67..41a02b7af8c29 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3551,6 +3551,20 @@ int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chun
 	u64 dev_extent_len = 0;
 	int i, ret = 0;
 
+	/* Keep the space counted as used until it can be allocated again. */
+	if (map->num_stripes > 0) {
+		mutex_lock(&fs_info->chunk_mutex);
+		ASSERT(list_empty(&map->freed_list));
+		/* Device extents of this transaction aren't in the commit root. */
+		map->freed_transid = (map->alloc_transid == trans->transid) ?
+				     0 : trans->transid;
+		map->freed_stripes = 0;
+		map->freed_alloc = true;
+		refcount_inc(&map->refs);
+		list_add_tail(&map->freed_list, &fs_info->freed_chunk_maps);
+		mutex_unlock(&fs_info->chunk_mutex);
+	}
+
 	/*
 	 * First delete the device extent items from the devices btree.
 	 * We take the device_list_mutex to avoid racing with the finishing phase
@@ -3573,8 +3587,8 @@ int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chun
 			return ret;
 		}
 
+		mutex_lock(&fs_info->chunk_mutex);
 		if (device->bytes_used > 0) {
-			mutex_lock(&fs_info->chunk_mutex);
 			btrfs_device_set_bytes_used(device,
 					device->bytes_used - dev_extent_len);
 			atomic64_add(dev_extent_len, &fs_info->free_chunk_space);
@@ -3584,9 +3598,10 @@ int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chun
 				list_add_tail(&device->post_commit_list,
 					      &trans->transaction->dev_update_list);
 			}
-
-			mutex_unlock(&fs_info->chunk_mutex);
 		}
+		device->pending_free_bytes += map->dev_extent_size;
+		map->freed_stripes++;
+		mutex_unlock(&fs_info->chunk_mutex);
 	}
 	mutex_unlock(&fs_devices->device_list_mutex);
 
@@ -3696,7 +3711,10 @@ int btrfs_remove_chunk(struct btrfs_trans_handle *trans, u64 chunk_offset)
 		}
 	}
 
-	btrfs_update_per_profile_avail(fs_info);
+	/*
+	 * No need to update the per-profile available space: the space of the
+	 * device extents is still counted in pending_free_bytes.
+	 */
 	mutex_unlock(&fs_info->chunk_mutex);
 	trans->removing_chunk = false;
 
@@ -5650,16 +5668,21 @@ static int alloc_virtual_chunk(struct btrfs_fs_info *fs_info,
 	/* Go through devices to collect their unallocated space. */
 	list_for_each_entry(device, &fs_devices->alloc_list, dev_alloc_list) {
 		u64 avail;
+		u64 used;
 
 		if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA,
 					&device->dev_state) ||
 		    test_bit(BTRFS_DEV_STATE_REPLACE_TGT, &device->dev_state))
 			continue;
 
-		if (device->total_bytes > device->bytes_used +
-				device->per_profile_allocated)
-			avail = device->total_bytes - device->bytes_used -
-				device->per_profile_allocated;
+		/*
+		 * Deleted device extents that can't be allocated yet are not
+		 * available either.
+		 */
+		used = device->bytes_used + device->pending_free_bytes +
+		       device->per_profile_allocated;
+		if (device->total_bytes > used)
+			avail = device->total_bytes - used;
 		else
 			avail = 0;
 
@@ -6192,6 +6215,8 @@ struct btrfs_chunk_map *btrfs_alloc_chunk_map(int num_stripes, gfp_t gfp)
 
 	refcount_set(&map->refs, 1);
 	RB_CLEAR_NODE(&map->rb_node);
+	map->alloc_transid = 0;
+	INIT_LIST_HEAD(&map->freed_list);
 
 	/*
 	 * Initialize the default stripe len, selftests and some other call
@@ -6233,6 +6258,7 @@ static struct btrfs_block_group *create_chunk(struct btrfs_trans_handle *trans,
 	map->start = start;
 	map->chunk_len = ctl->chunk_size;
 	map->dev_extent_size = ctl->dev_extent_size;
+	map->alloc_transid = trans->transid;
 	map->on_disk_type = type;
 	map->sub_stripes = ctl->sub_stripes;
 	map->num_stripes = ctl->num_stripes;
@@ -6556,6 +6582,22 @@ void btrfs_mapping_tree_free(struct btrfs_fs_info *fs_info)
 		cond_resched_rwlock_write(&fs_info->mapping_tree_lock);
 	}
 	write_unlock(&fs_info->mapping_tree_lock);
+
+	/*
+	 * Chunk maps of removed chunks can still be on the list after an error,
+	 * for example if their block group could not be removed. The devices'
+	 * pending_free_bytes are reset when the device items are read at mount.
+	 */
+	mutex_lock(&fs_info->chunk_mutex);
+	while (!list_empty(&fs_info->freed_chunk_maps)) {
+		struct btrfs_chunk_map *map;
+
+		map = list_first_entry(&fs_info->freed_chunk_maps,
+				       struct btrfs_chunk_map, freed_list);
+		list_del_init(&map->freed_list);
+		btrfs_free_chunk_map(map);
+	}
+	mutex_unlock(&fs_info->chunk_mutex);
 }
 
 static int btrfs_chunk_map_num_copies(const struct btrfs_chunk_map *map)
@@ -7931,6 +7973,8 @@ static void fill_device_from_item(struct extent_buffer *leaf,
 	device->commit_total_bytes = device->disk_total_bytes;
 	device->bytes_used = btrfs_device_bytes_used(leaf, dev_item);
 	device->commit_bytes_used = device->bytes_used;
+	/* The device may be cached from an earlier mount. */
+	device->pending_free_bytes = 0;
 	device->type = btrfs_device_type(leaf, dev_item);
 	device->io_align = btrfs_device_io_align(leaf, dev_item);
 	device->io_width = btrfs_device_io_width(leaf, dev_item);
@@ -8794,6 +8838,105 @@ void btrfs_commit_device_sizes(struct btrfs_transaction *trans)
 	mutex_unlock(&trans->fs_info->chunk_mutex);
 }
 
+/*
+ * Count the space of the deleted device extents of @map as available again and
+ * drop the map from fs_info->freed_chunk_maps. The caller must then call
+ * update_freed_space_avail().
+ */
+static void release_freed_chunk_map(struct btrfs_chunk_map *map)
+{
+	for (int i = 0; i < map->freed_stripes; i++)
+		map->stripes[i].dev->pending_free_bytes -= map->dev_extent_size;
+	list_del_init(&map->freed_list);
+	btrfs_free_chunk_map(map);
+}
+
+static void update_freed_space_avail(struct btrfs_fs_info *fs_info)
+{
+	lockdep_assert_held(&fs_info->chunk_mutex);
+
+	/*
+	 * A chunk allocation that failed before the space became allocatable
+	 * may have set space_info->full after it was last cleared. Clear it
+	 * under the chunk mutex, as btrfs_chunk_alloc() sets it, so that a
+	 * metadata chunk can be allocated from the space counted as available
+	 * now.
+	 */
+	btrfs_clear_space_info_full(fs_info);
+	btrfs_update_per_profile_avail(fs_info);
+}
+
+/*
+ * Called at the end of the commit of transaction @transid, and when it aborts:
+ * the device extents deleted in it are no longer in the commit root of the
+ * device tree. Neither are those deleted in earlier transactions, even if their
+ * commit hasn't finished yet (an fsync commit only waits for the previous
+ * transaction's super block), because a transaction can only start once the
+ * previous one has switched its commit roots.
+ */
+void btrfs_release_committed_dev_extents(struct btrfs_fs_info *fs_info, u64 transid)
+{
+	struct btrfs_chunk_map *map;
+	struct btrfs_chunk_map *tmp;
+	bool released = false;
+
+	mutex_lock(&fs_info->chunk_mutex);
+	list_for_each_entry_safe(map, tmp, &fs_info->freed_chunk_maps, freed_list) {
+		if (map->freed_transid > transid)
+			continue;
+		map->freed_transid = 0;
+		if (!map->freed_alloc) {
+			release_freed_chunk_map(map);
+			released = true;
+		}
+	}
+	if (released)
+		update_freed_space_avail(fs_info);
+	mutex_unlock(&fs_info->chunk_mutex);
+}
+
+/*
+ * Called after CHUNK_ALLOCATED was cleared for the device extents of @map,
+ * which happens when its chunk map is removed from the mapping tree.
+ */
+void btrfs_release_unallocated_dev_extents(struct btrfs_fs_info *fs_info,
+					   struct btrfs_chunk_map *map)
+{
+	mutex_lock(&fs_info->chunk_mutex);
+	if (!list_empty(&map->freed_list)) {
+		map->freed_alloc = false;
+		if (map->freed_transid == 0) {
+			release_freed_chunk_map(map);
+			update_freed_space_avail(fs_info);
+		}
+	}
+	mutex_unlock(&fs_info->chunk_mutex);
+}
+
+/*
+ * Called when a device replace finishes: the target device takes over the
+ * deleted device extents of the source device that can't be allocated yet.
+ * Chunk maps that are still in the mapping tree were already updated.
+ */
+void btrfs_move_freed_dev_extents(struct btrfs_fs_info *fs_info,
+				  struct btrfs_device *srcdev,
+				  struct btrfs_device *tgtdev)
+{
+	struct btrfs_chunk_map *map;
+
+	lockdep_assert_held(&fs_info->chunk_mutex);
+
+	write_lock(&fs_info->mapping_tree_lock);
+	list_for_each_entry(map, &fs_info->freed_chunk_maps, freed_list) {
+		for (int i = 0; i < map->freed_stripes; i++)
+			if (map->stripes[i].dev == srcdev)
+				map->stripes[i].dev = tgtdev;
+	}
+	write_unlock(&fs_info->mapping_tree_lock);
+	tgtdev->pending_free_bytes += srcdev->pending_free_bytes;
+	srcdev->pending_free_bytes = 0;
+}
+
 /*
  * Multiplicity factor for simple profiles: DUP, RAID1-like and RAID10.
  */
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271e8..a95ad2fc596e9 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -182,6 +182,13 @@ struct btrfs_device {
 	/* bytes used on the current transaction */
 	u64 commit_bytes_used;
 
+	/*
+	 * Bytes of deleted device extents that the chunk allocator can't use
+	 * yet, see struct btrfs_chunk_map::freed_list. Protected by the chunk
+	 * mutex.
+	 */
+	u64 pending_free_bytes;
+
 	/* Bio used for flushing device barriers */
 	struct bio flush_bio;
 	struct completion flush_wait;
@@ -643,6 +650,31 @@ struct btrfs_chunk_map {
 	u16 verified_stripes;
 	u8 stripe_shift;
 	u32 stripe_len;
+	/* Transaction that allocated the chunk, 0 if read from disk. */
+	u64 alloc_transid;
+	/*
+	 * Once btrfs_remove_dev_extents() deleted the device extents of the
+	 * chunk, the map is on fs_info->freed_chunk_maps until the chunk
+	 * allocator can use their space again, and until then the space is
+	 * counted in pending_free_bytes of the stripes' devices. That needs
+	 * both:
+	 *
+	 * - The transaction that deleted the device extents (freed_transid)
+	 *   has committed, because find_free_dev_extent() searches the commit
+	 *   root of the device tree. Not needed if the chunk was allocated in
+	 *   the same transaction, then freed_transid is 0.
+	 * - CHUNK_ALLOCATED is cleared for the device extents (freed_alloc is
+	 *   false). Usually that happens when the block group is removed, but
+	 *   a block group frozen for discard, trim or scrub keeps its chunk map
+	 *   until it is unfrozen.
+	 *
+	 * Protected by the chunk mutex.
+	 */
+	struct list_head freed_list;
+	u64 freed_transid;
+	/* Number of stripes counted in pending_free_bytes. */
+	u16 freed_stripes;
+	bool freed_alloc;
 	struct btrfs_io_stripe stripes[];
 };
 
@@ -904,6 +936,12 @@ static inline void btrfs_fs_devices_dec_holding(struct btrfs_fs_devices *fs_devi
 }
 
 void btrfs_commit_device_sizes(struct btrfs_transaction *trans);
+void btrfs_release_committed_dev_extents(struct btrfs_fs_info *fs_info, u64 transid);
+void btrfs_release_unallocated_dev_extents(struct btrfs_fs_info *fs_info,
+					   struct btrfs_chunk_map *map);
+void btrfs_move_freed_dev_extents(struct btrfs_fs_info *fs_info,
+				  struct btrfs_device *srcdev,
+				  struct btrfs_device *tgtdev);
 
 struct list_head * __attribute_const__ btrfs_get_fs_uuids(void);
 bool btrfs_check_rw_degradable(struct btrfs_fs_info *fs_info,

base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
-- 
2.50.1

