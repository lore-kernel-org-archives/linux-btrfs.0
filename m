Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629731;
	b=iQ9Y/7GQcjhVkIoGHA4T/ovOh8uQZam/LvmyzJe2zbClFkowEy93ZfLv1lJ61njc000y
	 kOR1NKdZVWedILeqSYzU0PKM+WOrA/K3ZWJ5m4RuhBdCHg94xEPgHNhGRb8cZDpOK+u3G
	 esIR79ncBVnl2+zA9sQ4nI+USk1iRzHSnk0lgxyd3KmQslFUODSsfIHwLW8EPX1Ktc/c8
	 vAMkV6VgB25PXItCJzoY2/hGN8MiIDhTe+M3/xnz1+tDVBnmMGNtiuVtPdMzWnGj4xTuN
	 pvszOjV+fCqbSUk2bKC33077oO3og3rb/gL9p++OyCP7gIWimT00BPtVo22Hpmp6KJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629731;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=LIJeXoxYrwPY4GetXMuedq0l7/KSiCuCbifD+0zPhY8=;
	b=3kHYQJsWXBKx9QSbRqZlkxRfJBKwNYhiY5o0AO1ta3TEgI9jiLIIwjYfG8mZgoOiT09I
	 Xs5858vma49nLEyWmcWZH265qyVgYNo7MkHEx8l5fAhYMC3ezmaA7Ntseum6VGsr/lKMb
	 9J9yJMm8BESqknll8lLXjvZLUYywFYN38gjRGHFgAxw8spvbdAP1BuIsMugtUvqvCMugG
	 RbHkXKsMZMEbcZdJIfv3CNHUShKvSty8Dbw0ttkvKShS0AKpTRQ5QUWwJ85L/3BxesWCZ
	 +5DgXdHR9zK5NMwbnm9+dLqcec1YZIUesRtBzbWfE6KsbYPBRPXrGrLl9wQefcHtyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Imot72x2;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF64A606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 21:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF64A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Imot72x2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797629730; x=1829165730;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=LIJeXoxYrwPY4GetXMuedq0l7/KSiCuCbifD+0zPhY8=;
  b=Imot72x2pKTcWqU1XkNQjMEXyP+s9zpi1VrBk8dI/vG72dUWbVyoxsya
   zslgmRbNOiEc7PxLuw0ebjprpms9CJ4aPa8pG+5HBBSQHC000gBI6ghoi
   ER5yRoSmNwK6gYiCFwx5tshPpoK9lw4khGijgk6/mtC+Cn6JazkDaEo07
   wyE+fv2zxeJAmzjtGnsvDXlFZBAqQRmTAKlQpHrCGNZhcfvhnXgWg2IsV
   BPauwqT6OCxKR7fxaiywb4boTkIubsHLVv5rjI9CMiQ0YclQX4bdmf1AG
   SRDkppCSMAeWTILvX0qRt6uad4ouYS+KYgwlDeaxfnIC2Ol1UQPpaJkRw
   A==;
X-CSE-ConnectionGUID: PPXBvpH5SNOeqbS23KMkLw==
X-CSE-MsgGUID: m8hOxgw7RhedjVRtk58rsg==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="37316108"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 21:35:28 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:12601]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id cbe17d45-8649-4d88-b1be-afbca4dfcca6; Fri, 18 Dec 2026 21:35:27 +0000 (UTC)
X-Farcaster-Flow-ID: cbe17d45-8649-4d88-b1be-afbca4dfcca6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 21:35:27 +0000
Received: from dev-dsk-mpohlack-1b-9a8e21ca.us-west-2.amazon.com
 (10.153.208.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Fri, 18 Dec 2026
 21:35:27 +0000
From: Martin Pohlack <mpohlack@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: <dsterba@suse.com>, <mason@kernel.org>, Martin Pohlack
	<mpohlack@amazon.de>
Subject: [PATCH] btrfs: account freed device extents in free_chunk_space at commit
Date: Fri, 18 Dec 2026 21:34:52 +0000
Message-ID: <20261218213452.3398141-1-mpohlack@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

btrfs_remove_dev_extents() added the freed length to free_chunk_space
immediately, but chunk allocation searches the commit root of the device
tree, which still holds the extent until the transaction commits. The
counter therefore overstated allocatable space and fed
btrfs_can_overcommit(). Accumulate the freed bytes in the transaction and
add them in btrfs_commit_device_sizes(), after the commit roots switch.

Add a sanity test for the invariant.

Signed-off-by: Martin Pohlack <mpohlack@amazon.de>
---
 fs/btrfs/Makefile                      |   2 +-
 fs/btrfs/tests/btrfs-tests.c           |   3 +
 fs/btrfs/tests/btrfs-tests.h           |   1 +
 fs/btrfs/tests/freed-devextent-tests.c | 186 +++++++++++++++++++++++++
 fs/btrfs/transaction.h                 |   2 +
 fs/btrfs/volumes.c                     |   9 +-
 6 files changed, 201 insertions(+), 2 deletions(-)
 create mode 100644 fs/btrfs/tests/freed-devextent-tests.c

diff --git a/fs/btrfs/Makefile b/fs/btrfs/Makefile
index b15122aa26f95..0cdb9c1018107 100644
--- a/fs/btrfs/Makefile
+++ b/fs/btrfs/Makefile
@@ -44,7 +44,7 @@ btrfs-$(CONFIG_BTRFS_FS_RUN_SANITY_TESTS) += tests/free-space-tests.o \
 	tests/extent-io-tests.o tests/inode-tests.o tests/qgroup-tests.o \
 	tests/free-space-tree-tests.o tests/extent-map-tests.o \
 	tests/raid-stripe-tree-tests.o tests/delayed-refs-tests.o \
-	tests/chunk-allocation-tests.o
+	tests/chunk-allocation-tests.o tests/freed-devextent-tests.o
 
 ifeq ($(CONFIG_BLK_DEV_ZONED),y)
 btrfs-$(CONFIG_BTRFS_FS_RUN_SANITY_TESTS) += tests/zoned-tests.o
diff --git a/fs/btrfs/tests/btrfs-tests.c b/fs/btrfs/tests/btrfs-tests.c
index cebc9a17b94db..b7df5c03d94ab 100644
--- a/fs/btrfs/tests/btrfs-tests.c
+++ b/fs/btrfs/tests/btrfs-tests.c
@@ -292,6 +292,9 @@ int btrfs_run_sanity_tests(void)
 			ret = btrfs_test_chunk_allocation(sectorsize, nodesize);
 			if (ret)
 				goto out;
+			ret = btrfs_test_freed_devextent(sectorsize, nodesize);
+			if (ret)
+				goto out;
 		}
 	}
 	ret = btrfs_test_extent_map();
diff --git a/fs/btrfs/tests/btrfs-tests.h b/fs/btrfs/tests/btrfs-tests.h
index a168551381059..76a6e7405f004 100644
--- a/fs/btrfs/tests/btrfs-tests.h
+++ b/fs/btrfs/tests/btrfs-tests.h
@@ -48,6 +48,7 @@ int btrfs_test_raid_stripe_tree(u32 sectorsize, u32 nodesize);
 int btrfs_test_extent_map(void);
 int btrfs_test_delayed_refs(u32 sectorsize, u32 nodesize);
 int btrfs_test_chunk_allocation(u32 sectorsize, u32 nodesize);
+int btrfs_test_freed_devextent(u32 sectorsize, u32 nodesize);
 struct inode *btrfs_new_test_inode(void);
 struct btrfs_fs_info *btrfs_alloc_dummy_fs_info(u32 nodesize, u32 sectorsize);
 void btrfs_free_dummy_fs_info(struct btrfs_fs_info *fs_info);
diff --git a/fs/btrfs/tests/freed-devextent-tests.c b/fs/btrfs/tests/freed-devextent-tests.c
new file mode 100644
index 0000000000000..e75d374df4ec9
--- /dev/null
+++ b/fs/btrfs/tests/freed-devextent-tests.c
@@ -0,0 +1,186 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/sizes.h>
+#include <linux/fs.h>
+#include "btrfs-tests.h"
+#include "../ctree.h"
+#include "../fs.h"
+#include "../disk-io.h"
+#include "../transaction.h"
+#include "../accessors.h"
+#include "../extent_io.h"
+#include "../space-info.h"
+#include "../volumes.h"
+
+/*
+ * Repro for g1_freed_devextent_before_commit. The real
+ * btrfs_remove_dev_extents() deletes the device extent item from the dev tree
+ * of the running transaction and at once adds its length to
+ * fs_info->free_chunk_space (volumes.c:3556-3559). Chunk allocation searches
+ * the commit root of the dev tree (find_free_dev_extent(), volumes.c:1872,
+ * path->search_commit_root), which still holds the extent until the commit.
+ * btrfs_can_overcommit() grants metadata reservations against free_chunk_space.
+ * The test builds a dev root with one device extent, a commit root that is a
+ * copy of it, runs the real removal, and asserts the intended invariant: the
+ * bytes counted as unallocated are allocatable (not covered by a device extent
+ * in the commit root).
+ */
+int btrfs_test_freed_devextent(u32 sectorsize, u32 nodesize)
+{
+	struct btrfs_fs_info *fs_info;
+	struct btrfs_root *root = NULL;
+	struct btrfs_device *dev;
+	struct btrfs_chunk_map *map = NULL;
+	struct btrfs_space_info *meta = NULL, *data = NULL;
+	struct super_block *sb = NULL;
+	struct btrfs_transaction transaction;
+	struct btrfs_trans_handle trans;
+	struct btrfs_path *path = NULL;
+	struct btrfs_key key;
+	struct btrfs_dev_extent *de;
+	struct extent_buffer *commit;
+	const u64 phys = SZ_1M, len = SZ_1G;
+	u64 granted = SZ_256M, i, allocatable = 0;
+	int ret = 0;
+
+	test_msg("running freed device extent vs commit root tests");
+
+	fs_info = btrfs_alloc_dummy_fs_info(nodesize, sectorsize);
+	if (!fs_info) {
+		test_std_err(TEST_ALLOC_FS_INFO);
+		return -ENOMEM;
+	}
+	root = btrfs_alloc_dummy_root(fs_info);
+	if (IS_ERR(root)) {
+		test_std_err(TEST_ALLOC_ROOT);
+		ret = PTR_ERR(root);
+		root = NULL;
+		goto out;
+	}
+	root->root_key.objectid = BTRFS_DEV_TREE_OBJECTID;
+	root->root_key.type = BTRFS_ROOT_ITEM_KEY;
+	root->root_key.offset = 0;
+	fs_info->dev_root = root;
+	root->node = alloc_test_extent_buffer(fs_info, nodesize);
+	commit = alloc_test_extent_buffer(fs_info, 2 * nodesize);
+	if (IS_ERR(root->node) || IS_ERR(commit)) {
+		test_std_err(TEST_ALLOC_EXTENT_BUFFER);
+		ret = -ENOMEM;
+		goto out;
+	}
+	btrfs_set_header_level(root->node, 0);
+	btrfs_set_header_nritems(root->node, 0);
+
+	mutex_init(&fs_info->fs_devices->device_list_mutex);
+	spin_lock_init(&fs_info->fs_devices->per_profile_lock);
+	for (i = 0; i < BTRFS_NR_RAID_TYPES; i++)
+		fs_info->fs_devices->per_profile_avail[i] = U64_MAX;
+	fs_info->fs_devices->total_rw_bytes = 100ULL * SZ_1G;
+
+	dev = btrfs_alloc_dummy_device(fs_info);
+	if (IS_ERR(dev)) {
+		ret = PTR_ERR(dev);
+		goto out;
+	}
+	dev->devid = 1;
+	dev->fs_info = fs_info;
+	dev->bytes_used = len;
+	INIT_LIST_HEAD(&dev->post_commit_list);
+
+	path = btrfs_alloc_path();
+	sb = kzalloc_obj(*sb);
+	meta = kzalloc_obj(*meta);
+	data = kzalloc_obj(*data);
+	if (!path || !sb || !meta || !data) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	fs_info->sb = sb;
+	spin_lock_init(&meta->lock);
+	INIT_LIST_HEAD(&meta->tickets);
+	INIT_LIST_HEAD(&meta->priority_tickets);
+	meta->fs_info = fs_info;
+	meta->flags = BTRFS_BLOCK_GROUP_METADATA;
+	spin_lock_init(&data->lock);
+	INIT_LIST_HEAD(&data->tickets);
+	INIT_LIST_HEAD(&data->priority_tickets);
+	data->fs_info = fs_info;
+	data->flags = BTRFS_BLOCK_GROUP_DATA;
+	data->chunk_size = SZ_1G;
+	list_add(&data->list, &fs_info->space_info);
+	list_add(&meta->list, &fs_info->space_info);
+	/* The one metadata chunk is full; no unallocated space at all. */
+	meta->total_bytes = SZ_256M;
+	meta->bytes_used = SZ_256M;
+	atomic64_set(&fs_info->free_chunk_space, 0);
+
+	btrfs_init_dummy_transaction(&transaction, fs_info);
+	INIT_LIST_HEAD(&transaction.dev_update_list);
+	btrfs_init_dummy_trans(&trans, fs_info);
+	trans.transaction = &transaction;
+
+	/* The device extent exists in the committed dev tree. */
+	key.objectid = dev->devid;
+	key.type = BTRFS_DEV_EXTENT_KEY;
+	key.offset = phys;
+	ret = btrfs_insert_empty_item(&trans, root, path, &key, sizeof(*de));
+	if (ret) {
+		test_err("setup: insert dev extent failed: %d", ret);
+		goto out;
+	}
+	de = btrfs_item_ptr(path->nodes[0], path->slots[0], struct btrfs_dev_extent);
+	btrfs_set_dev_extent_length(path->nodes[0], de, len);
+	btrfs_release_path(path);
+	copy_extent_buffer_full(commit, root->node);
+	root->commit_root = commit;
+
+	map = btrfs_alloc_chunk_map(1, GFP_KERNEL);
+	if (!map) {
+		test_std_err(TEST_ALLOC_CHUNK_MAP);
+		ret = -ENOMEM;
+		goto out;
+	}
+	map->num_stripes = 1;
+	map->stripes[0].dev = dev;
+	map->stripes[0].physical = phys;
+
+	/* Real code under test: free the chunk's device extents. */
+	ret = btrfs_remove_dev_extents(&trans, map);
+	if (ret) {
+		test_err("btrfs_remove_dev_extents failed: %d", ret);
+		goto out;
+	}
+
+	/* Is the freed range still covered by a dev extent in the commit root? */
+	path->search_commit_root = true;
+	path->skip_locking = true;
+	ret = btrfs_search_slot(NULL, root, &key, path, 0, 0);
+	if (ret == 0)
+		allocatable = 0;
+	else
+		allocatable = len;
+	btrfs_release_path(path);
+	ret = 0;
+
+	if (atomic64_read(&fs_info->free_chunk_space) > (s64)allocatable) {
+		bool granted_ok = btrfs_can_overcommit(meta, granted, BTRFS_RESERVE_NO_FLUSH);
+
+		test_err("free_chunk_space=%lld counts freed device extent but only %llu bytes are allocatable from the commit root; btrfs_can_overcommit(%llu)=%d",
+			 (long long)atomic64_read(&fs_info->free_chunk_space),
+			 allocatable, granted, granted_ok);
+		ret = -EINVAL;
+	}
+out:
+	if (map)
+		btrfs_free_chunk_map(map);
+	btrfs_free_path(path);
+	if (root && root->commit_root) {
+		free_extent_buffer(root->commit_root);
+		root->commit_root = NULL;
+	}
+	kfree(data);
+	kfree(meta);
+	kfree(sb);
+	btrfs_free_dummy_root(root);
+	btrfs_free_dummy_fs_info(fs_info);
+	return ret;
+}
diff --git a/fs/btrfs/transaction.h b/fs/btrfs/transaction.h
index 684b46e5f2e9a..987b1fbef77e6 100644
--- a/fs/btrfs/transaction.h
+++ b/fs/btrfs/transaction.h
@@ -75,6 +75,8 @@ struct btrfs_transaction {
 	wait_queue_head_t commit_wait;
 	struct list_head pending_snapshots;
 	struct list_head dev_update_list;
+	/* Device extent bytes freed in this transaction, protected by chunk_mutex. */
+	u64 freed_dev_bytes;
 	struct list_head switch_commits;
 	struct list_head dirty_bgs;
 	struct list_head dropped_roots;
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 88a337e3d38e7..f793cfb8dd589 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3577,7 +3577,12 @@ int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct btrfs_chun
 			mutex_lock(&fs_info->chunk_mutex);
 			btrfs_device_set_bytes_used(device,
 					device->bytes_used - dev_extent_len);
-			atomic64_add(dev_extent_len, &fs_info->free_chunk_space);
+			/*
+			 * The freed range is allocatable only once the commit
+			 * root of the device tree no longer has the extent, so
+			 * account it in btrfs_commit_device_sizes().
+			 */
+			trans->transaction->freed_dev_bytes += dev_extent_len;
 			btrfs_clear_space_info_full(fs_info);
 
 			if (list_empty(&device->post_commit_list)) {
@@ -8783,6 +8788,8 @@ void btrfs_commit_device_sizes(struct btrfs_transaction *trans)
 	 * released.
 	 */
 	mutex_lock(&trans->fs_info->chunk_mutex);
+	atomic64_add(trans->freed_dev_bytes, &trans->fs_info->free_chunk_space);
+	trans->freed_dev_bytes = 0;
 	list_for_each_entry_safe(curr, next, &trans->dev_update_list,
 				 post_commit_list) {
 		list_del_init(&curr->post_commit_list);
-- 
2.50.1

