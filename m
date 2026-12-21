Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823485;
	b=hpxT7UVrkSfJ97cLkcOKyLgXIOLdnfGoi60bdzctjUdSMoOyIyvxmKpYzjs0B8u8vml5
	 3NuzfKt9NA/p3sEv7IODHHwPWzghRQe+DfDecaJjjG3zcRhjMg8bzTIweN0JJzDDeG7+d
	 Imk/OwEezH4qQOdQotq5suiAFYcK8Jn0q4sTYjgoyEBXgJ9nCFT/vujrQoBhMojPMjTlv
	 QNYVD5P6Aoplpxucprtd7NxbBe1PoTLvVUyfbv6BmDif4oJZPBKWGr7BeehNNf9nq1CmX
	 xkLUF64qrJ/UXxTS8KkmGo2IwBj0w4cE2y5cP/K8+l0+N2Jm4lqFwyu31lEbQ+ERazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823485;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0dI52gh/vJ/5inKIcD98KYL4EK9wP4/R1nt1ZtGX9X8=;
	b=j+VfyqYyA6L2JHhSdp4JWr4chiqk5zSSzITvjVGoWboxwXUi2E6iw/QOmeoVGeqBk0ux
	 Vrojyp3edICYflWy3Y26D56a1WLink8foOltUAbYUSE/u8Ff90dA/RqfndmIADeIGGIoc
	 pcgk5Rq93y8fSpwHxqUxC3w+9ucSqb/gh880pu3La1td9rDikbUaqm6RykiqTex6psDfN
	 OwNMF/yTNf53g/c5pCT8IWaOgKXnlwNd99SRvavTgH9XEe/qmklv8/XaJhlkABzfOZ3fT
	 goRky8sy5rEQ+gvIjVHOQJJXuEOfWek7VGd3NWKykUbQCsUMrQass5CWZRWz+IBfRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ddUcumGd;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8147B606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 03:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8147B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ddUcumGd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797823481; x=1798082681;
	bh=0dI52gh/vJ/5inKIcD98KYL4EK9wP4/R1nt1ZtGX9X8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ddUcumGdNiHJAqPsDWQFQNQhNIb+7k7nJC6h5AMJANpHZ1N2vcUVf6nspu7oaRP18
	 qgM7hGoHrAUsMC5z/oSWLbaPQWojTSlcqPlaFO2EKrRYBswE/tm+URgIKcm7SxncL7
	 q7ISWD2+QoCHLEbktsggIPZCWUZoKds9WqR9AtXJ3y6dlLKx7IgwUB+I/h9v6JHaUN
	 fcUv94IxbCIUKgEyq+p9//EZ6MBJ1JBn6eAA6zWgByDtCUAgvd2NfqTVbGDtGBhbNZ
	 IysbffvS0bsk8/tZF49w9qKo+5J1o5oOOtyqcZKXKKOHHgrj+zQcbmhhS1882GNMwd
	 ZvTbdVMM8loww==
X-Pm-Submission-Id: 4jt3XR3njsz2SchC
From: Miroslav Cimerman <mc@raidlab.org>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v4 3/3] btrfs: zoned: finish raid stripe tree zones once all data is written
Date: Mon, 21 Dec 2026 03:24:24 +0000
Message-ID: <20261221032424.399036-4-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221032424.399036-1-mc@raidlab.org>
References: <20261221032424.399036-1-mc@raidlab.org>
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

btrfs_zone_finish_endio() finishes the zones of a data block group when
the ordered extent that ends at its capacity completes. It assumes that
all other data of the block group is written by then. Without the raid
stripe tree that holds: btrfs_finish_ordered_zoned() moves an extent to
the address where zone append wrote it, so the extent at the end of the
block group is the last one the device wrote.

With the raid stripe tree, an extent keeps its allocated address, and
the stripe tree records where each copy was written. The extent at the
end can then complete while zone append writes of other extents are
still queued. They reach a finished zone and fail:

  C allocated at 14M, D at 15M, the capacity is 16M
  D completes, btrfs_zone_finish_endio() finishes the zones
  C's zone append writes reach the full zones and fail

For such a block group, finish the zones from zone_finish_work, like the
metadata path does. The work waits until the allocators are done and
delalloc_bytes of the block group drops to zero. delalloc_bytes counts
every extent that zone append writes to the block group until its
ordered extent finishes or it is freed.

Let btrfs_wait_block_group_reservations() accept a zoned block group
with less than a sector left. Like a read-only one, it takes no new
allocations. After "btrfs: zoned: don't rewind alloc_offset past a later
allocation", its alloc_offset no longer moves back. So no second extent
can end at the capacity and queue the work again. Assert that
delalloc_bytes does not underflow. An underflow would skip zero, and the
work would wait forever.

The wait cannot run in btrfs_zone_finish_endio(). Its caller releases
the delalloc bytes of its own extent only afterwards.

Relocation used to wait for the zone finish through the ordered extents.
It now waits for the work, through "btrfs: zoned: wait for zone finish
works at removal and unmount".

Fixes: 568220fa9657 ("btrfs: zoned: support RAID0/1/10 on top of raid stripe tree")
CC: stable@vger.kernel.org # 6.7+
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v4:
- Read ro and alloc_offset under the lock in the assertion (Sashiko).
- The check in btrfs_reset_unused_block_groups() moved to 2/3, because
  the metadata work needs it too. There it calls work_busy() only on an
  initialized work (Sashiko).
- Kept the Reviewed-by from Johannes. Apart from the 2 changes above,
  only line breaks changed.

 fs/btrfs/block-group.c | 30 ++++++++++++++++++++++++---
 fs/btrfs/inode.c       |  6 ++++++
 fs/btrfs/zoned.c       | 47 +++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 1078ed583daf..e3cb4e0470a3 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -419,13 +419,29 @@ void btrfs_wait_block_group_reservations(struct btrfs_block_group *bg)
 {
 	struct btrfs_space_info *space_info = bg->space_info;
 
-	ASSERT(bg->ro);
+	/*
+	 * A zoned block group with less than a sector left takes no new
+	 * allocations either.
+	 */
+	if (IS_ENABLED(CONFIG_BTRFS_ASSERT)) {
+		spin_lock(&bg->lock);
+		if (!bg->ro) {
+			ASSERT(btrfs_is_zoned(bg->fs_info), "bg=%llu",
+			       bg->start);
+			ASSERT(bg->alloc_offset + bg->fs_info->sectorsize >
+			       bg->zone_capacity,
+			       "bg=%llu alloc_offset=%llu sectorsize=%u zone_capacity=%llu",
+			       bg->start, bg->alloc_offset,
+			       bg->fs_info->sectorsize, bg->zone_capacity);
+		}
+		spin_unlock(&bg->lock);
+	}
 
 	if (!(bg->flags & BTRFS_BLOCK_GROUP_DATA))
 		return;
 
 	/*
-	 * Our block group is read only but before we set it to read only,
+	 * No more extents are allocated from our block group, but before that,
 	 * some task might have had allocated an extent from it already, but it
 	 * has not yet created a respective ordered extent (and added it to a
 	 * root's list of ordered extents).
@@ -3738,8 +3754,16 @@ void btrfs_free_reserved_bytes(struct btrfs_block_group *cache, u64 num_bytes,
 	bg_ro = cache->ro;
 	cache->reserved -= num_bytes;
 	btrfs_maybe_reset_size_class(cache);
-	if (is_delalloc)
+	if (is_delalloc) {
+		ASSERT(cache->delalloc_bytes >= num_bytes,
+		       "bg=%llu delalloc_bytes=%llu num_bytes=%llu",
+		       cache->start, cache->delalloc_bytes, num_bytes);
 		cache->delalloc_bytes -= num_bytes;
+		/* See btrfs_zone_finish_rst_workfn(). */
+		if (!cache->delalloc_bytes)
+			wake_up_var_locked(&cache->delalloc_bytes,
+					   &cache->lock);
+	}
 	spin_unlock(&cache->lock);
 
 	if (bg_ro)
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index b7bfe02b48ed..77cf2bc1f671 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -3188,7 +3188,13 @@ static void btrfs_release_delalloc_bytes(struct btrfs_fs_info *fs_info,
 	ASSERT(cache);
 
 	spin_lock(&cache->lock);
+	ASSERT(cache->delalloc_bytes >= len,
+	       "bg=%llu delalloc_bytes=%llu len=%llu",
+	       cache->start, cache->delalloc_bytes, len);
 	cache->delalloc_bytes -= len;
+	/* See btrfs_zone_finish_rst_workfn(). */
+	if (!cache->delalloc_bytes)
+		wake_up_var_locked(&cache->delalloc_bytes, &cache->lock);
 	spin_unlock(&cache->lock);
 
 	btrfs_put_block_group(cache);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 7f3ce392867d..0af7dd8a98f5 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -18,6 +18,7 @@
 #include "bio.h"
 #include "transaction.h"
 #include "sysfs.h"
+#include "raid-stripe-tree.h"
 
 /* Maximum number of zones to report per blkdev_report_zones() call */
 #define BTRFS_REPORT_NR_ZONES   4096
@@ -2605,7 +2606,8 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 	 * new allocation) and the IO for the last usable block is completed, we
 	 * don't need to wait for the other IOs. This holds because we ensure
 	 * the sequential IO submissions using the ZONE_APPEND command for data
-	 * and block_group->meta_write_pointer for metadata.
+	 * and block_group->meta_write_pointer for metadata. With the raid
+	 * stripe tree, zone_finish_work waits for the other IOs first.
 	 */
 	if (!fully_written) {
 		if (test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC, &block_group->runtime_flags)) {
@@ -2896,6 +2898,33 @@ bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
 	return ret;
 }
 
+static void btrfs_zone_finish_rst_workfn(struct work_struct *work)
+{
+	struct btrfs_block_group *bg =
+		container_of(work, struct btrfs_block_group, zone_finish_work);
+	int ret;
+
+	/*
+	 * No more data can be allocated here. Once the allocators are done,
+	 * delalloc_bytes counts every extent that zone append writes to the
+	 * block group until its ordered extent finishes or it is freed.
+	 * Waiting with btrfs_wait_ordered_roots() instead could wait for a
+	 * folio that a writer holds while it waits for this zone finish.
+	 */
+	btrfs_wait_block_group_reservations(bg);
+	spin_lock(&bg->lock);
+	wait_var_event_spinlock(&bg->delalloc_bytes, !bg->delalloc_bytes,
+				&bg->lock);
+	spin_unlock(&bg->lock);
+
+	ret = do_zone_finish(bg, true);
+	if (ret)
+		btrfs_warn(bg->fs_info,
+			   "zoned: failed to finish zones of block group %llu: %d",
+			   bg->start, ret);
+	btrfs_put_block_group(bg);
+}
+
 int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical, u64 length)
 {
 	struct btrfs_block_group *block_group;
@@ -2920,6 +2949,22 @@ int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical, u64 leng
 	    block_group->start + block_group->zone_capacity)
 		goto out;
 
+	/*
+	 * With the raid stripe tree, an extent keeps the address it was
+	 * allocated at, and zone append writes it wherever the device puts it.
+	 * The extent at the end can complete while other extents of the block
+	 * group are still being written, so finish the zones from a work that
+	 * waits for them.
+	 */
+	if (btrfs_need_stripe_tree_update(fs_info, block_group->flags)) {
+		/* For the work */
+		btrfs_get_block_group(block_group);
+		INIT_WORK(&block_group->zone_finish_work,
+			  btrfs_zone_finish_rst_workfn);
+		queue_work(system_dfl_wq, &block_group->zone_finish_work);
+		goto out;
+	}
+
 	/*
 	 * The data of the ordered extent is written. A failure to finish the
 	 * zones does not change that, so only report it.
-- 
2.53.0

