Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513802;
	b=kwo9kwDnU739Zz7rPpJEGW/8NMQ3jPme8U3Yui6kPYa97tMc/Mi06OSwEIdP0zROzwRm
	 7CLmIjQl/fsbiDVJ1l/H1I9p9VDWPPEAKUE4J6DozqoiiQmzLMIhaKpYabKiz4Ekrr8QH
	 //asZ8YIo7XCMP1qWZxyFeGyt+7ycIx8nMBCXhobVzW59phmzoqTABIb6S8ARAwEcTNIw
	 ZPLOQChfY9EGA3aLadrKI7VKwUbBEz/jcWdu3soqZL/ZK8boew5eSi/bXryohtIXWHRoC
	 xnkwURrXAq/WH05wO4A+zXxoazqM6X/F/8Pja4kR4RYAvnDFvkJld5TM8dDLrOleVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RUnh9Q8TfWQlqnRntiA21p9FjxAQFYI+4b5PwN51/0g=;
	b=V/T098sq+tc5lyr6RAWXzBP6dN2MEdV2pHNlv/NN1MuunvT7nWIZc6fdaENbaoYf4YAB
	 3loLgASWTo6fiU+IGHn9vlo25/h2dEd+t/KZlTFrt/Jrjvqzx7iCSkXKpYPlapVFwZHIa
	 7SNVtBaIYCixhUVbcp9C1CSrN9ZBUOXN41C0xna6NFRTHrGYUHWbET68gvXg4h/5+ClUN
	 alwXO5hsa5v7ikLaM/DmqJHL+IHVReLcJnru9JdFemZU/ykzIR+bppX2VlSICRQWBoFKw
	 EOyVXclpJyEP7iagUiK8/ViQkBBfcrG5y8FvI7zIxph6ukM7VLKPj7GLq1grKiDL1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ic5KriBg;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A030D606A323
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A030D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ic5KriBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797513801; x=1829049801;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RUnh9Q8TfWQlqnRntiA21p9FjxAQFYI+4b5PwN51/0g=;
  b=Ic5KriBgX5QPIZeRziFFa3iWn3rWccoYeKU0TR2CGZ7qyQcpHriBoUj9
   yeQXU85Mmk6FcDkMvutJFN+EQs1eqlM0sjsJA9xbi/20pxPNjVEXpXyGv
   55r+zmcoY9uoQ809uJvqdwhBXTI1qphw5UlIWlIFZq3ENkc13qK7OsePZ
   dig+Is7g3Qr+GHUbdGGt5UPfQ9NVKgJCLTVRFtp71w3dFGkgGUQfSUxPj
   4rR0q9hpp/ZXSK0uO4NoZUpD9ln2XEvhQ90O5jJHhieQ1sKvoH0oOmFwm
   EdGfAo4Bg016fipj4joA1LeiFIf/xIjyBRfGDv1EcL1aEiQSOIcMwcSB3
   Q==;
X-CSE-ConnectionGUID: q+PyYfuwRIuJKN/jLKzcDw==
X-CSE-MsgGUID: jOXJArrCRae/h7TDeshSYQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37108760"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:23:19 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:4939]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 3a87f349-b27c-4253-8e05-b97125cd2958; Thu, 17 Dec 2026 13:23:19 +0000 (UTC)
X-Farcaster-Flow-ID: 3a87f349-b27c-4253-8e05-b97125cd2958
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 13:23:18 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 13:23:17 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo
	<wqu@suse.com>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Subject: [PATCH v3] btrfs: don't let metadata overcommit use uncommitted freed dev extents
Date: Thu, 17 Dec 2026 13:22:51 +0000
Message-ID: <20261217132256.3333620-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAL3q7H6BQZ_qm9jabKuvzam3MgR1VBzfVQ3ahZT5vOyNBR+opw@mail.gmail.com>
References: <CAL3q7H6BQZ_qm9jabKuvzam3MgR1VBzfVQ3ahZT5vOyNBR+opw@mail.gmail.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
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

Fix this by tracking, per device, the bytes of device extents deleted in
the running transaction, and not counting them as available when
computing the per-profile available space. btrfs_commit_device_sizes()
hands them over to a second counter, and they are counted as available
again only at the end of the commit, once btrfs_finish_extent_commit()
has unfrozen the deleted block groups (with -o discard=sync they stay
frozen until they are discarded) and space_info->full has been cleared.
Device extents of a chunk allocated in the same transaction are not
counted, since they are not in the commit root and can be allocated
again right away, unless discard=sync or zoned mode keeps the block
group frozen. The counters are reset when a transaction aborts and when
the device item is read at mount.

The per-profile available space then only changes on chunk removal for a
chunk allocated in the same transaction, so btrfs_remove_chunk() only
recomputes it in that case.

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

On 7.3.5 with 8 GiB gp3 EBS volumes, on x86_64 and arm64, the
transaction aborted on all 12 filesystems tried without this patch, and
on none of 11 with it.

Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
---
Changes in v3, for the review by Sashiko:
- Count the freed space as available only at the end of the commit, once
  btrfs_finish_extent_commit() has unfrozen the deleted block groups and
  space_info->full has been cleared, not in btrfs_commit_device_sizes().
  This also keeps the allocations of btrfs_update_per_profile_avail() out
  of the critical section of the commit.
- Don't count device extents of a chunk allocated in the same
  transaction.
- Reset the counters when a transaction aborts and when the device item
  is read at mount.
- Only recompute the per-profile available space in btrfs_remove_chunk()
  when it can have changed.
- Release the counted space on all devices, not only those on the
  alloc_list, so a failed device removal doesn't leave the space freed
  on that device uncounted until the next mount.

Tested on 7.3.5 on x86_64 and arm64 with the script above, with default
mount options and with -o discard=sync: without the patch every run
aborted in the first round (12 runs), with it none did (16 runs). I could
not make v2 fail with discard=sync either (6 runs), so that case is from
reading the code. After a "btrfs device remove" that failed with ENOSPC,
bpftrace showed no space left counted on the device.

The quick, enospc, volume, replace and balance groups of fstests on
x86_64 show no new failures compared to the kernel without the patch.

v2: https://lore.kernel.org/linux-btrfs/20261216143519.2744134-1-uaydin@amazon.de/
v1: https://lore.kernel.org/linux-btrfs/20261216130322.1542973-1-uaydin@amazon.de/

 fs/btrfs/disk-io.c     |  2 +
 fs/btrfs/transaction.c |  8 +++-
 fs/btrfs/volumes.c     | 90 +++++++++++++++++++++++++++++++++++++++---
 fs/btrfs/volumes.h     | 21 ++++++++++
 4 files changed, 115 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e9..02f39d9629ba6 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4985,6 +4985,8 @@ void btrfs_cleanup_one_transaction(struct btrfs_transaction *cur_trans)
 	list_for_each_entry_safe(dev, tmp, &cur_trans->dev_update_list,
 				 post_commit_list) {
 		list_del_init(&dev->post_commit_list);
+		/* The aborted transaction will not free its device extents. */
+		dev->pending_free_bytes = 0;
 	}
 
 	while (!list_empty(&cur_trans->switch_commits)) {
diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index df3a3c78e6810..4410753feabba 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -2635,8 +2635,14 @@ int btrfs_commit_transaction(struct btrfs_trans_handle *trans)
 	if (unlikely(ret))
 		goto scrub_continue;
 
-	if (test_bit(BTRFS_TRANS_HAVE_FREE_BGS, &cur_trans->flags))
+	if (test_bit(BTRFS_TRANS_HAVE_FREE_BGS, &cur_trans->flags)) {
 		btrfs_clear_space_info_full(fs_info);
+		/*
+		 * Only now, with space_info->full cleared, let metadata
+		 * overcommit count the space of the deleted device extents.
+		 */
+		btrfs_release_committed_dev_extents(fs_info, cur_trans->transid);
+	}
 
 	btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
 
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index e7d3f7dd18a67..8d74f419751ad 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3544,10 +3544,26 @@ static int remove_chunk_item(struct btrfs_trans_handle *trans,
 	return btrfs_free_chunk(trans, chunk_offset);
 }
 
+/*
+ * The device extents of a chunk allocated in the running transaction are not
+ * in the commit root of the device tree, so the chunk allocator can use their
+ * space again as soon as the chunk map is removed, unless the block group is
+ * kept frozen to be discarded at commit time (see btrfs_delete_unused_bgs()).
+ */
+static bool dev_extents_reusable_now(const struct btrfs_trans_handle *trans,
+				     const struct btrfs_chunk_map *map)
+{
+	struct btrfs_fs_info *fs_info = trans->fs_info;
+
+	return map->alloc_transid == trans->transid &&
+	       !btrfs_test_opt(fs_info, DISCARD_SYNC) && !btrfs_is_zoned(fs_info);
+}
+
 int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chunk_map *map)
 {
 	struct btrfs_fs_info *fs_info = trans->fs_info;
 	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
+	const bool reusable = dev_extents_reusable_now(trans, map);
 	u64 dev_extent_len = 0;
 	int i, ret = 0;
 
@@ -3577,6 +3593,8 @@ int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chun
 			mutex_lock(&fs_info->chunk_mutex);
 			btrfs_device_set_bytes_used(device,
 					device->bytes_used - dev_extent_len);
+			if (!reusable)
+				device->pending_free_bytes += dev_extent_len;
 			atomic64_add(dev_extent_len, &fs_info->free_chunk_space);
 			btrfs_clear_space_info_full(fs_info);
 
@@ -3696,7 +3714,12 @@ int btrfs_remove_chunk(struct btrfs_trans_handle *trans, u64 chunk_offset)
 		}
 	}
 
-	btrfs_update_per_profile_avail(fs_info);
+	/*
+	 * Otherwise the space of the device extents is still unavailable and
+	 * the per-profile available space did not change.
+	 */
+	if (dev_extents_reusable_now(trans, map))
+		btrfs_update_per_profile_avail(fs_info);
 	mutex_unlock(&fs_info->chunk_mutex);
 	trans->removing_chunk = false;
 
@@ -5650,16 +5673,23 @@ static int alloc_virtual_chunk(struct btrfs_fs_info *fs_info,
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
+		 * Device extents deleted in the running transaction, or in the
+		 * one being committed, can't be allocated yet, so don't count
+		 * them as available.
+		 */
+		used = device->bytes_used + device->pending_free_bytes +
+		       device->committing_free_bytes +
+		       device->per_profile_allocated;
+		if (device->total_bytes > used)
+			avail = device->total_bytes - used;
 		else
 			avail = 0;
 
@@ -6192,6 +6222,7 @@ struct btrfs_chunk_map *btrfs_alloc_chunk_map(int num_stripes, gfp_t gfp)
 
 	refcount_set(&map->refs, 1);
 	RB_CLEAR_NODE(&map->rb_node);
+	map->alloc_transid = 0;
 
 	/*
 	 * Initialize the default stripe len, selftests and some other call
@@ -6233,6 +6264,7 @@ static struct btrfs_block_group *create_chunk(struct btrfs_trans_handle *trans,
 	map->start = start;
 	map->chunk_len = ctl->chunk_size;
 	map->dev_extent_size = ctl->dev_extent_size;
+	map->alloc_transid = trans->transid;
 	map->on_disk_type = type;
 	map->sub_stripes = ctl->sub_stripes;
 	map->num_stripes = ctl->num_stripes;
@@ -7931,6 +7963,9 @@ static void fill_device_from_item(struct extent_buffer *leaf,
 	device->commit_total_bytes = device->disk_total_bytes;
 	device->bytes_used = btrfs_device_bytes_used(leaf, dev_item);
 	device->commit_bytes_used = device->bytes_used;
+	/* The device may be cached from an earlier mount. */
+	device->pending_free_bytes = 0;
+	device->committing_free_bytes = 0;
 	device->type = btrfs_device_type(leaf, dev_item);
 	device->io_align = btrfs_device_io_align(leaf, dev_item);
 	device->io_width = btrfs_device_io_width(leaf, dev_item);
@@ -8790,10 +8825,55 @@ void btrfs_commit_device_sizes(struct btrfs_transaction *trans)
 		list_del_init(&curr->post_commit_list);
 		curr->commit_total_bytes = curr->disk_total_bytes;
 		curr->commit_bytes_used = curr->bytes_used;
+		/*
+		 * The device extents deleted in this transaction stay
+		 * unavailable until btrfs_release_committed_dev_extents() at the
+		 * end of the commit.
+		 */
+		if (curr->pending_free_bytes) {
+			curr->committing_free_bytes += curr->pending_free_bytes;
+			curr->committing_free_transid = trans->transid;
+			curr->pending_free_bytes = 0;
+		}
 	}
 	mutex_unlock(&trans->fs_info->chunk_mutex);
 }
 
+/*
+ * Called at the end of the commit of transaction @transid, after
+ * btrfs_finish_extent_commit() has unfrozen the deleted block groups and
+ * space_info->full has been cleared: the space of the device extents deleted
+ * in that transaction can now be allocated, so count it as available again.
+ *
+ * If a later transaction already handed over its own deleted device extents
+ * (an fsync commit only waits for the previous transaction's super block),
+ * committing_free_transid is that transaction's, and all of the device's
+ * bytes are released at the end of its commit.
+ */
+void btrfs_release_committed_dev_extents(struct btrfs_fs_info *fs_info, u64 transid)
+{
+	struct btrfs_device *device;
+	bool released = false;
+
+	mutex_lock(&fs_info->chunk_mutex);
+	/*
+	 * Not only the alloc_list: a device that is being removed is off it,
+	 * and goes back on it if the removal fails.
+	 */
+	rcu_read_lock();
+	list_for_each_entry_rcu(device, &fs_info->fs_devices->devices, dev_list) {
+		if (device->committing_free_bytes &&
+		    device->committing_free_transid == transid) {
+			device->committing_free_bytes = 0;
+			released = true;
+		}
+	}
+	rcu_read_unlock();
+	if (released)
+		btrfs_update_per_profile_avail(fs_info);
+	mutex_unlock(&fs_info->chunk_mutex);
+}
+
 /*
  * Multiplicity factor for simple profiles: DUP, RAID1-like and RAID10.
  */
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271e8..e0f98f4d89ea2 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -182,6 +182,24 @@ struct btrfs_device {
 	/* bytes used on the current transaction */
 	u64 commit_bytes_used;
 
+	/*
+	 * Bytes of device extents deleted in the running transaction. They are
+	 * still in the commit root of the device tree, which is what the chunk
+	 * allocator searches, so they can't be allocated again until the
+	 * transaction commits. Protected by the chunk mutex.
+	 */
+	u64 pending_free_bytes;
+	/*
+	 * Bytes of device extents deleted in the transaction that is being
+	 * committed (committing_free_transid). They stay unavailable until
+	 * that commit has finished: after the commit roots are switched,
+	 * deleted block groups may still be frozen for discard, and
+	 * space_info->full is only cleared at the end. Protected by the chunk
+	 * mutex.
+	 */
+	u64 committing_free_bytes;
+	u64 committing_free_transid;
+
 	/* Bio used for flushing device barriers */
 	struct bio flush_bio;
 	struct completion flush_wait;
@@ -643,6 +661,8 @@ struct btrfs_chunk_map {
 	u16 verified_stripes;
 	u8 stripe_shift;
 	u32 stripe_len;
+	/* Transaction that allocated the chunk, 0 if read from disk. */
+	u64 alloc_transid;
 	struct btrfs_io_stripe stripes[];
 };
 
@@ -904,6 +924,7 @@ static inline void btrfs_fs_devices_dec_holding(struct btrfs_fs_devices *fs_devi
 }
 
 void btrfs_commit_device_sizes(struct btrfs_transaction *trans);
+void btrfs_release_committed_dev_extents(struct btrfs_fs_info *fs_info, u64 transid);
 
 struct list_head * __attribute_const__ btrfs_get_fs_uuids(void);
 bool btrfs_check_rw_degradable(struct btrfs_fs_info *fs_info,

base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
-- 
2.50.1

