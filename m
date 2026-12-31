Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712048;
	b=4SnRICwMrVpLwMY11kHnsmE4CmH6LF3S1yE+rxESf+8R0Vny1qFv9qFza52hFa8viGxK
	 wbT7UP/9zQdh0ErSqbNVA/gBXZdDRNz1imdladCgcemburF0sES7WpHX5/0Y75M1/XHr1
	 z0UqeOVDkDdPLyOIpZmifkVG/cMyZSQ0/sNG/OUpXcIek1sudUOhnioH34Cl/71otjivf
	 x/HGDZO2VDQM70ANq1gPIsk7K0Ey/NPx+YZN9PnBNLIPuHJ0QPSw7fwkcbbnKWYDTCKDX
	 EqA1eCQ8+jd59xd6F+sp/aeVEl7Z5T46soGkcUqqiV1AvdPmTk30EehOL3MSnG23RxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HSbeeotoTBDN5f8bZN/N7Lp4hdV4rp+m8krLOOVYX0o=;
	b=pm0MzkDBZLIu/faTpTgdfr5XLyBtNNI0fFPktxst6uvK1bwR3nH1Y5DG56rx3cN2zQo3
	 d0soA9NXuhXqZPkbdqu8MyVBgYMkdsnqF+dk+jN0PxCzyQ6/HBx8c/BGQbgyI23Kc4Bbi
	 tNaR9AkuRLCaNF0t7HARiDepPLlQz6RWEJnwfO9bJm1a36RYs5DO8g/FI3n/JM3zJWjIo
	 5GizOSZ4qUXfT0qGnmOuBvOyXeddiTIsaoSVIIXobcNA8wkQJQ6EVRykLUkQQ1lF+Dd2j
	 Xdd1a4m0LIwdX1JonTLHOUn8VBq4MbEbszgNbYU9jKxnooyUZke+GDwsJ/xloKjskvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aa4LA3yS;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F760606A687
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 10:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F760606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aa4LA3yS
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7324cbf47c8so3847968eaf.0
        for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 02:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712047; x=1799316847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSbeeotoTBDN5f8bZN/N7Lp4hdV4rp+m8krLOOVYX0o=;
        b=Aa4LA3ySPbbDMEJtnMKPdv8Gc84NNNim6gzoL6cAU8PhP1g+n/sSLm23Ni3D8UeCoT
         dabY2/XSoxMw3LhHgvLZ5c46qR1Hil3lxo3bq/0Tehst06LxjcgbZYiFxki0PTqgCYh1
         esxf8IWotOz0Ht2ebE/60mxsqnhDNdghic9zmehHg4wYrNJEt3tkeottP9JljCe0lZAG
         UoYyA3hWeqiJm4fKoanF9l2rBVYqpVSopltL2WWYWw7F7ddJbJb4KRalwW5CVD7hNROa
         yT+hGvZli8QmVt5XO6UROWWGo+JGjVRl3gOpNUtkr5WPhAYfNtioZ4GZbAia8d5XOCZx
         iR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712047; x=1799316847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSbeeotoTBDN5f8bZN/N7Lp4hdV4rp+m8krLOOVYX0o=;
        b=2bmL1DqnZWIdx1KPi+9FUvfJYY+jZeCUkoZhfC4UJ8RLKVUNWHRAGgvKN8AIAa40V7
         3p4WOthZmj1uaREOsUGmtUI3nR/lA4VclDJCvWcmQOUaVqyJuqtImZbbQ7Tn5ofAVksi
         AMOhz6OxCxA5tuEqFHWEzex/VeuKk6lRHIgOMRg36kAb7vmsqoXulwfkr6NeTCjMi3Ai
         Otips8ZYfNqBBMG9aO8MLOEto9iDtFFrkWQZKlt8KB0NsetLOh3mNRHBiIAwvu9dRGx0
         n4OSMpOGP76/RLL1kAhFqPtn79hYarBoHL+kv6BHUPFXWNWuMFlRTcSP1YwnN6CkrHV0
         1eMA==
X-Gm-Message-State: AB4q+uFqnvtBjjZxjYiRMengZ5cNUEGJtjyGSVyB+P97iNP9q1iC7gfx
	rW+TXV6YYrN06Iux71R6kl+tEQDNBKrj6GxsFmrJ9Jso38y5Rk4jEnijiY8e3KIbRSyG2Q==
X-Gm-Gg: AZFdTZeu49Kw85V/Bc8Vn9p6zMs+6iZBtepaTtGxGdgH6PbEPXbbSMQuPL31N8cSNRZ
	w3ERiBscxaJUgDpCbH2YAXsTC1tp9Wlul3zc+k5/2T61+gVrSg3VUwWdlRjfmNzUHLXL8xFiJ7B
	6+eQ3YQxqBMzp05hDXp7X2KZYNOCLTmRffSOxAbbjIwd/DiAC5mPId0mdg4yHZnnqGarigkKIeY
	XteR7kYl77jMY/42N229he7bHF/u6QYx8srwRIqC16G4RGgqQZYqcLzKAkBcSxxuUlA2MRlAapw
	r/T9abGJTxBj3HnQkJA6Nft75bPzJRCcmdC9dnVBtZpUTzKdgS6Pn5XKT+b0Lb//pCFZILJMWv0
	F7PhlVtyPkTr5YYVi4mYo/CkprmOKfOkUZSrJqAK8mSA+luuHZFnnAUdPbVsII90SzC/r+GPw+J
	lPamJvHpVotICUt2iA3VgZL/YAbvAW0zOHvWcKeWmZd4lNH3Q44a6C0SqlN6KGeEJdiYhjiipM9
	xfsE6ToMtfhumQu13GVb1WzwAvjfg0xnqfVFzdAJKMtQGh9RKkjRNoa5YsSJJyQLS4p3Co6hOMg
	xhT/pfRHhNV13hRj6P6ePZv3zbFREJFdd2fPrurLAH/rS2YuJajWkE8k6szgsRjPMovNejOD/Jv
	xk/pcj8h71CgppQ==
X-Received: by 2002:a05:6820:1347:b0:714:6714:59ff with SMTP id 006d021491bc7-73abd9e101cmr23161871eaf.13.1798712046956;
        Thu, 31 Dec 2026 02:14:06 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm27603264eaf.6.2026.12.31.02.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:06 -0800 (PST)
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
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] btrfs: zoned: drop freed tree blocks when removing a block group
Date: Thu, 31 Dec 2026 10:13:28 +0000
Message-ID: <20261231101330.3556192-2-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
References: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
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

On a zoned filesystem, a metadata balance after some fsyncs can destroy the
filesystem. The balance reports success, but the next mount fails:

  block group 2147483648 is removed before metadata write out
  bad tree block start, mirror 1 want 2148188160 have 0
  open_ctree failed: -EIO

Sometimes the mount works, but files are gone or can not be read.

A freed tree block stays dirty on a zoned filesystem, to be written as
zeros. Since commit 2aae747a4938 ("btrfs: remove now unneeded
btrfs_redirty_list_add") a transaction commit does not do that for the
blocks of a log tree. A relocation removes their block group, but they stay
in memory and are written into the next block group at the same logical
address. This moves its write pointer past the allocated space. The tree
blocks allocated there afterwards are skipped, because they are behind the
write pointer, and the super block points to blocks that are not on disk.

Many kernels need a sync(1) at the wrong moment for that. It happens reliably
since commit ecc05eda9a34 ("btrfs: zoned: flush active metadata block group
at btree_writepages() start"), because every commit now writes the old
blocks, too.

Drop the freed blocks before the zones of the relocated block group are
reset. It is read-only and empty, and the transaction is committed, so
nothing points to them. A block that is dirty but was not freed can not be
there. If there is one, keep the block group and let the relocation fail.

btree_writepages() waits for an active zone without
fs_info->zoned_meta_io_lock, and the block group can be relocated in that
time. Check afterwards that the block is still at the write pointer, so that
the zones of a new block group are not activated for it. Look the block group
up again for the following blocks, because a new one can have the same
address.

A dropped block may still be marked with PAGECACHE_TAG_TOWRITE from a writer
that stopped before it. Clear that, too, or a later writer could activate a
new block group for a clean block.

Filesystems lost by "balance -m" after 1 to 40 fsyncs, null_blk, 20 runs
each:

          | DUP | RAID1
  --------+-----+------
  before  | 16  | 14
  after   | 0   | 0

Unpatched 7.3.9 lost 31 and 6.18.71 lost 26 of 40 filesystems in this test.

Fixes: 2aae747a4938 ("btrfs: remove now unneeded btrfs_redirty_list_add")
CC: stable@vger.kernel.org # 6.12+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2:
- Look the block group up again if it was removed (Sashiko).
- Visit only dirty blocks. The caller holds the lock, patch 3 needs that.
- Clear PAGECACHE_TAG_TOWRITE of dropped blocks (Sashiko).

"btrfs: zoned: fix race when pivoting the active metadata block group" from
Kyrylo Biryuk adds the same check as the second hunk in check_bg_is_active().
If it goes in first, drop that hunk here. The others are needed in any case.
https://lore.kernel.org/linux-btrfs/20261221085439.mp-90865885@gmail.com/

 fs/btrfs/extent_io.c | 98 ++++++++++++++++++++++++++++++++++++++------
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/volumes.c   |  9 ++++
 fs/btrfs/zoned.c     | 14 ++++++-
 4 files changed, 109 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 37ef5aa3d78e4..be39ce9d03c1b 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -4247,38 +4247,112 @@ void btrfs_clear_buffer_dirty(struct btrfs_trans_handle *trans,
 /*
  * On a zoned filesystem a freed tree block is kept dirty and flagged as
  * EXTENT_BUFFER_ZONED_ZEROOUT so a later writeback zeroes it out and advances
- * the zone write pointer. Such buffers still dirty when the filesystem is torn
- * down can no longer be written back and are stale; if left dirty they hang the
- * final iput() of the btree inode. Drop their dirty state, and the deferred
- * zero-out along with it.
+ * the zone write pointer. Drop the dirty state of the freed blocks in a range
+ * of the buffer tree, and the deferred zero-out along with it.
  */
-void btrfs_zoned_release_dirty_metadata(struct btrfs_fs_info *fs_info)
+static void drop_freed_metadata_range(struct btrfs_fs_info *fs_info,
+				      unsigned long index, unsigned long end)
 {
 	struct eb_batch batch;
-	unsigned long index = 0;
 
-	if (!btrfs_is_zoned(fs_info))
-		return;
+	lockdep_assert_held(&fs_info->zoned_meta_io_lock);
 
-	btrfs_zoned_meta_io_lock(fs_info);
 	eb_batch_init(&batch);
-	while (buffer_tree_get_ebs_tag(fs_info, &index, ULONG_MAX,
-				       PAGECACHE_TAG_DIRTY, &batch)) {
+	while (buffer_tree_get_ebs_tag(fs_info, &index, end, PAGECACHE_TAG_DIRTY, &batch)) {
 		struct extent_buffer *eb;
 
 		while ((eb = eb_batch_next(&batch)) != NULL) {
 			btrfs_tree_lock(eb);
 			if (test_and_clear_bit(EXTENT_BUFFER_ZONED_ZEROOUT,
-					       &eb->bflags))
+					       &eb->bflags)) {
 				clear_extent_buffer_dirty(eb);
+				/* Set by a writer that stopped before this block. */
+				buffer_tree_clear_mark(eb, PAGECACHE_TAG_TOWRITE);
+			}
 			btrfs_tree_unlock(eb);
 		}
 		eb_batch_release(&batch);
 		cond_resched();
 	}
+}
+
+/*
+ * Freed blocks that are still dirty when the filesystem is torn down can no
+ * longer be written back and are stale; if left dirty they hang the final iput()
+ * of the btree inode. Drop them.
+ */
+void btrfs_zoned_release_dirty_metadata(struct btrfs_fs_info *fs_info)
+{
+	if (!btrfs_is_zoned(fs_info))
+		return;
+
+	btrfs_zoned_meta_io_lock(fs_info);
+	drop_freed_metadata_range(fs_info, 0, ULONG_MAX);
 	btrfs_zoned_meta_io_unlock(fs_info);
 }
 
+/*
+ * Drop the freed tree blocks of a block group before its zones are reset.
+ *
+ * A transaction commit does not write the freed blocks of log trees. If they
+ * outlive the content of the zones, they are written over what is allocated
+ * there next, and move the write pointer past blocks that were not written.
+ *
+ * Nothing in the block group may be in use and nobody may allocate from it any
+ * more. So a block that is dirty but was not freed can not exist. If there is
+ * one, return an error and leave all blocks alone, because the zones must not
+ * be reset then.
+ *
+ * The caller holds fs_info->zoned_meta_io_lock, so that nobody starts to write
+ * one of the blocks.
+ */
+int btrfs_zoned_drop_freed_metadata(struct btrfs_block_group *bg)
+{
+	struct btrfs_fs_info *fs_info = bg->fs_info;
+	const u64 last = btrfs_block_group_end(bg) - 1;
+	const unsigned long end = last >> fs_info->nodesize_bits;
+	unsigned long index = bg->start >> fs_info->nodesize_bits;
+	struct eb_batch batch;
+	int ret = 0;
+
+	if (!btrfs_is_zoned(fs_info) || (bg->flags & BTRFS_BLOCK_GROUP_DATA))
+		return 0;
+
+	lockdep_assert_held(&fs_info->zoned_meta_io_lock);
+
+	/* Look at all of them first, so that nothing has changed on error. */
+	eb_batch_init(&batch);
+	while (!ret && buffer_tree_get_ebs_tag(fs_info, &index, end,
+					       PAGECACHE_TAG_DIRTY, &batch)) {
+		struct extent_buffer *eb;
+
+		while ((eb = eb_batch_next(&batch)) != NULL) {
+			if (likely(test_bit(EXTENT_BUFFER_ZONED_ZEROOUT, &eb->bflags)))
+				continue;
+			btrfs_err_rl(fs_info,
+	"zoned: tree block %llu in unused block group %llu is dirty but not freed",
+				     eb->start, bg->start);
+			ret = -EUCLEAN;
+			break;
+		}
+		eb_batch_release(&batch);
+		cond_resched();
+	}
+	if (unlikely(ret))
+		return ret;
+
+	drop_freed_metadata_range(fs_info, bg->start >> fs_info->nodesize_bits, end);
+
+	/* Nothing is left to write. The write pointer never moves back. */
+	spin_lock(&bg->lock);
+	bg->meta_write_pointer = max(bg->meta_write_pointer, bg->start + bg->alloc_offset);
+	spin_unlock(&bg->lock);
+
+	/* Wait for the writes that were started before. */
+	btrfs_btree_wait_writeback_range(fs_info, bg->start, last);
+	return 0;
+}
+
 void set_extent_buffer_dirty(struct extent_buffer *eb)
 {
 	bool was_dirty;
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b70..1b7fc6e8f1eda 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -416,6 +416,7 @@ void extent_clear_unlock_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 void btrfs_clear_buffer_dirty(struct btrfs_trans_handle *trans,
 			      struct extent_buffer *buf);
 void btrfs_zoned_release_dirty_metadata(struct btrfs_fs_info *fs_info);
+int btrfs_zoned_drop_freed_metadata(struct btrfs_block_group *bg);
 
 static inline void btrfs_clear_folio_dirty_tag(struct folio *folio)
 {
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f58002..5fa969c52a83d 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3729,6 +3729,15 @@ static int btrfs_relocate_chunk_finish(struct btrfs_fs_info *fs_info,
 	u64 length;
 	int ret;
 
+	btrfs_zoned_meta_io_lock(fs_info);
+	ret = btrfs_zoned_drop_freed_metadata(bg);
+	btrfs_zoned_meta_io_unlock(fs_info);
+	if (unlikely(ret)) {
+		btrfs_dec_block_group_ro(bg);
+		btrfs_put_block_group(bg);
+		return ret;
+	}
+
 	btrfs_discard_cancel_work(&fs_info->discard_ctl, bg);
 	length = bg->length;
 	btrfs_zone_finish_relocated(bg);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 3703450f92276..fbda8dd3f1404 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2221,6 +2221,9 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 			ret_fin = btrfs_zone_finish_one_bg(fs_info);
 			btrfs_zoned_meta_io_lock(fs_info);
 
+			/* Without the lock, a relocation can drop the block. */
+			if (block_group->meta_write_pointer != ctx->eb->start)
+				return false;
 			if (ret_fin != 1 || !btrfs_zone_activate(block_group))
 				return false;
 		}
@@ -2250,6 +2253,9 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 				btrfs_put_block_group(tgt);
 				*active_bg = NULL;
 			}
+			/* As above, do not activate zones that are not ours any more. */
+			if (block_group->meta_write_pointer != ctx->eb->start)
+				return false;
 		}
 		if (!btrfs_zone_activate(block_group))
 			return false;
@@ -2281,8 +2287,14 @@ int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 	if (!btrfs_is_zoned(fs_info))
 		return 0;
 
+	/*
+	 * check_bg_is_active() may have released fs_info->zoned_meta_io_lock for
+	 * an earlier block. If the block group was removed in that time, a new one
+	 * can have the same address.
+	 */
 	if (block_group) {
-		if (block_group->start > eb->start ||
+		if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &block_group->runtime_flags) ||
+		    block_group->start > eb->start ||
 		    btrfs_block_group_end(block_group) <= eb->start) {
 			btrfs_put_block_group(block_group);
 			block_group = NULL;
-- 
2.56.1

