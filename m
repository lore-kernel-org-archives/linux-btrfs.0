Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431731;
	b=lSgu0WPeCZbaCPzx5lIqhfYrKSPBWsVdktGGjAfSAvBGs7LWDZK4us+m0OswSmlJN5EB
	 ZnLMC3I9LFbu+SN5hVHFR6IWghFo1yYWUBxuLD47b6CDcGPcBtjeYCLcYnZshwUwd4LOL
	 fP6YPCnxmLeX+/YkUczs2Ml1vCOJpRGuRLwbaG4Ck9OBpnuY8bJETZND5mzQed0pxHj0e
	 7CK/X5jwuVzANDnEfs3qrpylvGq54/Rz42bFdDdO2G8+9HS0n5YRAwp53AtlGVb+g1UWK
	 sL3o2EKwUrXSllI+2x+G6+HSL8iRIcJF4j++hxB/T5G5+n/DhqeII1vUsF6amDHrZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431731;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=H4E9jPFn6dcDOvzr4jrfIahVIMkRGPmB1VG0Ls8Yjvk=;
	b=AiSPzvqMxyqXJIcVY4IFGYoRAxaQ+h+kyT6jpUd15AgDDUpPinWK3sm4IH/3NuwIcsYt
	 DjHfMBLJQVYQAfWtx9BoSpVvkRsdl7qCK8WK7WxGQFjCirWJ0yUwY9IWj6DAzVJSzrZ/F
	 ymLSPvweGX7fdsgMc5ERE8qeZzp95OkoFi1hhpTPEIeZahY0bdVgLiysfsru4rsCjeshK
	 +KKbW0waO2cmUtzjD0oGBmE7dGpecDYCgY07Cy8iiIJqXZi+OiLM+F9c19Wn6/ymh/xLY
	 WH6W/S7YuSJ86EATUToNfgz+qLhyb8oIwiXK+aQRo1Sf5W59aUA+84mlwqycd6psmUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=s1Rj5e9t;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311CF606A31D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 14:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=s1Rj5e9t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797431731; x=1828967731;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H4E9jPFn6dcDOvzr4jrfIahVIMkRGPmB1VG0Ls8Yjvk=;
  b=s1Rj5e9tY7TPTXPYwotkni9qw2Y3pg0LhQxG0UDfk0q4jkAnv03oH2Qa
   GYBaSLNKmpbWRaBNjXDl9Jac1oZ0hOZRVyFNyNYlWLBkmTqYeD9Y3mHr4
   uL34AAPb5QM+AnUqBZxRHITndVonXIdN2cHm91lkIJ/XykdMPrXQzj7IT
   wac9EWopJZNdrQEYAyJ9a3j9G3PW79rplHqtYgFAH9JJZo+bUFg4FVGJQ
   bgBJofxQfSAdOgmB8RzoSfGCqKTrs1ncoOn41RTeJJZ9DMuXgjlvNPt88
   QBZIYrYz/2lhTaUcnfmgOmRLTcXZ1HB/LCEFi+79ixYsKhjze58Kc6KhD
   w==;
X-CSE-ConnectionGUID: WVAPRFloRiC7bjjDl+WP+A==
X-CSE-MsgGUID: X3Vda9AOSqCyB0okCzWqEQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37076353"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:35:29 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:11895]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 2d773c09-5c76-4416-9ca0-a3dda6e3f36e; Wed, 16 Dec 2026 14:35:29 +0000 (UTC)
X-Farcaster-Flow-ID: 2d773c09-5c76-4416-9ca0-a3dda6e3f36e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 14:35:28 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 14:35:27 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo
	<wqu@suse.com>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Subject: [PATCH v2] btrfs: don't let metadata overcommit use uncommitted freed dev extents
Date: Wed, 16 Dec 2026 14:35:14 +0000
Message-ID: <20261216143519.2744134-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAL3q7H4mCu1bBoe7D04apPHVRmX13UMCCaDDsao29MPSEotTGg@mail.gmail.com>
References: <CAL3q7H4mCu1bBoe7D04apPHVRmX13UMCCaDDsao29MPSEotTGg@mail.gmail.com>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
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
the running transaction, not counting them as available when computing
the per-profile available space, and recomputing it in
btrfs_commit_device_sizes(), which runs after the commit roots have been
switched.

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
Changes in v2:
- Make the reproducer a complete script that can be copied into a file
  and run after setting DEV and MNT. It generates the seed tree itself
  with a temporary Python file, as suggested by Filipe Manana.
- Show the output of the script without the patch.
- No code changes.

I'll write an fstests test case for this and send it separately.

v1: https://lore.kernel.org/linux-btrfs/20261216130322.1542973-1-uaydin@amazon.de/

 fs/btrfs/volumes.c | 25 +++++++++++++++++++++----
 fs/btrfs/volumes.h |  8 ++++++++
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index e7d3f7dd18a67..a303125b83c09 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3577,6 +3577,7 @@ int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chun
 			mutex_lock(&fs_info->chunk_mutex);
 			btrfs_device_set_bytes_used(device,
 					device->bytes_used - dev_extent_len);
+			device->pending_free_bytes += dev_extent_len;
 			atomic64_add(dev_extent_len, &fs_info->free_chunk_space);
 			btrfs_clear_space_info_full(fs_info);
 
@@ -5650,16 +5651,21 @@ static int alloc_virtual_chunk(struct btrfs_fs_info *fs_info,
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
+		 * Device extents deleted in the running transaction can't be
+		 * allocated before it commits, so don't count them as available.
+		 */
+		used = device->bytes_used + device->pending_free_bytes +
+		       device->per_profile_allocated;
+		if (device->total_bytes > used)
+			avail = device->total_bytes - used;
 		else
 			avail = 0;
 
@@ -8773,6 +8779,7 @@ int btrfs_get_dev_stats(struct btrfs_fs_info *fs_info,
 void btrfs_commit_device_sizes(struct btrfs_transaction *trans)
 {
 	struct btrfs_device *curr, *next;
+	bool freed = false;
 
 	ASSERT(trans->state == TRANS_STATE_COMMIT_DOING, "state=%d" , trans->state);
 
@@ -8790,7 +8797,17 @@ void btrfs_commit_device_sizes(struct btrfs_transaction *trans)
 		list_del_init(&curr->post_commit_list);
 		curr->commit_total_bytes = curr->disk_total_bytes;
 		curr->commit_bytes_used = curr->bytes_used;
+		/*
+		 * The commit roots have been switched, so the device extents
+		 * deleted in this transaction can now be allocated.
+		 */
+		if (curr->pending_free_bytes) {
+			curr->pending_free_bytes = 0;
+			freed = true;
+		}
 	}
+	if (freed)
+		btrfs_update_per_profile_avail(trans->fs_info);
 	mutex_unlock(&trans->fs_info->chunk_mutex);
 }
 
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271e8..ca03999f92e59 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -182,6 +182,14 @@ struct btrfs_device {
 	/* bytes used on the current transaction */
 	u64 commit_bytes_used;
 
+	/*
+	 * Bytes of device extents deleted in the running transaction. They are
+	 * still in the commit root of the device tree, which is what the chunk
+	 * allocator searches, so they can't be allocated again until the
+	 * transaction commits. Protected by the chunk mutex.
+	 */
+	u64 pending_free_bytes;
+
 	/* Bio used for flushing device barriers */
 	struct bio flush_bio;
 	struct completion flush_wait;

base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
-- 
2.50.1

