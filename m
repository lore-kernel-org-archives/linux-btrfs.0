Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426216;
	b=MmttUrNMYxnZjc0a+EX26cGZhXSQ5OzFlKruRoV4i8raHSQNhEGHd9cjVomStxJctulP
	 iCse1dqg9FWmCmUOq7q3rgbHEH5R7SnzlA4u24YqXGBFHvHHohDodbCSWsZcOUZ4SNTKH
	 EEbNvlRsJnTY4w/FGM2VPHe6S1Oefh7b9HXj2qEjOHX1Hgk98w2Xb3t87Zk1hJsapFgjl
	 eCco1KlaThHKCcPDAZHLHoZ4UqeoivJmn4p3SVDlVCwuZcPLS3Uf6EVryiec/511GI4at
	 qc7jImt9vX15cgEGv5mmTS26mGoMC9SVw8e24UwdJqL0VGZrOHKEe/61ACKxCnvH3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426216;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tEoOEJ8k+bllUEdl416PJnCd6jmXE7my3pBjobOdLr0=;
	b=36HEUfQ5IyijXbsR9HR8F7zZoZeLVxyI84ViWnKBvyO5IAPEvKXsmKJ5d5dxm18VVh7z
	 oYhU4G12Aj3+Ar9/8w8Xbd0D7Fo2a+cOcEC6HE4xWD5spq8cIw5KINAvxg4UTItwsuc9i
	 o37WiXI/KUBmSzMe0K9wUFsW+GZpSsICYiyNlgiWk7fRVfmNTP0lKKTDAoC+0X2FQamq9
	 atZTVKjmJdELUWFgiesH0bbKOpylGZ1KwYVg1+B2moEl3xkLPXoz4PytfcW11iT4ou8D0
	 aEuuGb7Lg6lnXRyhXXGtpQBiNQ4IYOL4fHdKlvkT3uDQnTWcwUvZXUNOocSaomcqoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=ruS81AJ5;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57543606A327
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 13:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57543606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=ruS81AJ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797426216; x=1828962216;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tEoOEJ8k+bllUEdl416PJnCd6jmXE7my3pBjobOdLr0=;
  b=ruS81AJ5LjkLksxe5oo+adnY1Mkq6ZRuLAtj6NwucxGbDOafR40QrsTV
   TCH12AMHlKix3rZMNNtXWwux8ihA5c8pEHomEtLa+r0fjbc6bLHmsFxLp
   YDHNLjXS0Fip1wuac2tvZb0YhqoZjstWk+bAXA2oWKeLjqsQuoY2u8bmj
   gCKnGGrHxEt58yDrM3ve6g3dRkW4KUsy30cUPdG500Z4FvNMpPjmStOeO
   FAZ+x9uTtoqCLWPfJjvj7YsWGIGogvrbHVqUCzK3Fx9a4gqsHbI/xx9C+
   eItnqTo/cjFGyOkvWqoOKQD2st/HnriTRreNKEknXFdU6ysaPw3yRSpqV
   g==;
X-CSE-ConnectionGUID: rSvhzl4WTsWt4zZZX1Wwsg==
X-CSE-MsgGUID: Mujs3FQtTNW50rXM9rQrCg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37061466"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:03:33 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:31973]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id 88662896-1a1c-40b5-9659-4073dd13de81; Wed, 16 Dec 2026 13:03:33 +0000 (UTC)
X-Farcaster-Flow-ID: 88662896-1a1c-40b5-9659-4073dd13de81
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 13:03:33 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 13:03:31 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, David Sterba <dsterba@suse.com>,
	"Chris Mason" <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, Qu
 Wenruo <wqu@suse.com>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Subject: [PATCH] btrfs: don't let metadata overcommit use uncommitted freed dev extents
Date: Wed, 16 Dec 2026 13:03:10 +0000
Message-ID: <20261216130322.1542973-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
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

Reproducer, as root, on a 4 GiB image file:

  # Seed tree: 20000 files, 70% of them smaller than 3000 bytes, the
  # rest 4K to 160K. Metadata is 39 MiB used of 64 MiB after mkfs.
  mkfs.btrfs -f -m single --rootdir $SEED $IMG
  mount -o noatime $(losetup -f --show $IMG) $MNT
  # Repeat until the transaction aborts (5 rounds at most):
  avail=$(df -B1 --output=avail $MNT | tail -1)
  fallocate -l $((avail - 128 * 1024 * 1024)) $MNT/fill
  dd if=/dev/urandom of=$MNT/fill2 bs=1M count=512
  rm -f $MNT/fill $MNT/fill2; sync; sleep 15
  fio --name=f --directory=$MNT --rw=randwrite --bs=4k --size=128M \
      --fsync=1 --runtime=15 --time_based

On 7.3.5 kernels with an 8 GiB gp3 EBS volume, the transaction aborted
on all 8 filesystems tried (4 on x86_64, 4 on arm64), within 3 rounds.
With this patch none of the 8 aborted in 5 rounds, and the metadata
space_info got a new 256 MiB block group instead.

Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
---
Notes:
- The seed tree for the reproducer, generated with a fixed seed:

  import os, random, sys
  root = sys.argv[1]
  rnd = random.Random(1)
  text = b"".join(b"line %d of some compressible text\n" % i for i in range(4096))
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

- With an image made the same way from a copy of /usr and /etc, the
  stock module aborted on 21 of 24 filesystems and this patch on 0 of 24.
- Tested on 7.3.5. The patch applies to for-next and builds there; I did
  not run the reproducer on a for-next kernel.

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

