Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843359;
	b=1TEqPSAyANJoyx0Se7KPzJm3FdrYuhLs+0OAbgVM8BNc1FdV7KCbcac/s5+hf6ZBdCqI
	 SSC8KhKG2VqtIt7CI2WTL7N7l3/mLxPgQfgem4lXsBlq35kLftpolkoTZrAGsmkXVjYgg
	 5XQOYnn+Nt13kjFyT6/YaCHo/HWbbo9dbK/xhwZlXN7OnFr49HWjx6zDA1BUHPKMulXOU
	 Fk0j3v40U0oLn+ShSOvUaGdgx6yvkHBP0fVfp1Jsh53MnfJMR+fl2mmI7wTx1gRnZHi2/
	 N9XXWSc7j3JTcdOkEgc+oF6wROQXJaD7puUD2y4ULBIk9qpjrRQ3+JoIiLGe/h9GI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5TOyZ/20+gOQu/fx4hM/MflHUciMa2G12pm0KwRBEUM=;
	b=sAwAIkHVitlQ+L3uul/2KGqFkfU9ybVlYqMZfoBeFku8IADtiqhBQOfjp/6Jn6T0rN16
	 Ks2TI1CPrR86ULpU2O/YE7qdKxz/+jJ6cPg0M61OnXea0kiMlMBEnVJHvb6yC9MLU3vZt
	 l3s6agtjgqtZT5rIutNo13K5VL0pIHEhXuw9uW09olI16N1IUE2IgB9QxDFef5C9dyf0C
	 vABOdzSyGyiHyVv2p9W9I3wpcnlZ28XG6VIPdUq1IotYS6jOw3D/p1447ZGtzQfMQXcOQ
	 o/oTuCEw24tJ2Aljme0MzYhhALGFuBL1YiKKymOAzpvha4ubgyw+1NCPu+u7mPwGH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PenbXGL/";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA42606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PenbXGL/
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c530a7692bcso564851566b.2
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 00:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843357; x=1798448157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5TOyZ/20+gOQu/fx4hM/MflHUciMa2G12pm0KwRBEUM=;
        b=PenbXGL/PYMHqIFw92kf2Jy1JfzvhGJRIvEPg8xSAecMwfmx676M7iGdR9atmBae8y
         FcJzpLu/AnMBS7m4gpzVDkOc67LvlKW2gbDqz6VAcR9WUyRO0a3D+lClp8DGlA2oZveH
         EFBmx9aeEJk1Db8dRHFMTYTnGec6iiuAziI3skhjrUd/zKehZWKMZaPOy3p9xcHBm8sY
         5h6GCfQxSm3Fy22Yy+gYLUH3FZxUVk9mpv94CDT+zCiFzwqhxBhqur/o46/V/KS+PvpR
         OAN7MSQFuFkqDb2DtJc8s8k84nUqvdYZVaoJEDimFyXrEzHm+SHepWe7G9Dir7+d/nwM
         +Vvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843357; x=1798448157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5TOyZ/20+gOQu/fx4hM/MflHUciMa2G12pm0KwRBEUM=;
        b=2df72OmduqhVpbYMx/Ck/eCgB+pEpznboNNojKC6LOsMjfCR0JaVXl4hC0tHTCvzzq
         6mQlNEmlWb66izgsFCL28Jh5UHeucq4LNC4G2HKjXnDLRuuJ20MTmS7fpkvKkz8U7zh/
         t27yXs+Rv3TkcVDWBr5d6UFeUkP9HDI8n6tE/1FbrOvmvYKaXCTYCQEkVLfr3btBaWnv
         LWjbIBEiACqQOxv6eFl5w/dakSfo4NG3Wo2kvpPiQXw03PcfSmMItS0VZumqUgMHVE0h
         2LiFb8Ncl//f+XMi3waQFQM4U0PcSkjiloN3uH2G51Esm73WBAQNMeunF3Ih3mn9YZng
         lFNA==
X-Gm-Message-State: AB4q+uFX1LtPA2IKK7TgX1QaXfsSAEkitHbfULqB1h6BcVT8MeAlGnPC
	rwCq6gNwiZheUymkYbPJDlZVNUqWhnDghxectqXItsqwIyhUFKMv0BkV9vDVIQ==
X-Gm-Gg: AZFdTZfsAokc0w1qhGRz+94z7JR3ylfej3XzO/L+y1Z8ADXau2tHwv2PovfoO8WEvP8
	FiyNXp5xU+z6D/9qOyrUzCooVonEk1rGcOV6iZ7+zzYJB6oCjXjCkTOhs4/fRoe0WDj7JFooOEz
	VwuJNv+Ee9kmA8p8lp+YQl/1wmjSSUXUs4SeNKLT61SVGFEU6fZ3hrH4epwEmla1j0jH5sZjnW1
	+ieVNpJQ9E4c3lyM03HxAwyeDXaqCDtXpOMtYbBCtp4Ef+pH1a2+bthh7nL108k4Y22EtI0n5dP
	skQqMwKowLgrH0zcW2nNTKuKy/YLAzKpnRJptbk1GlmTTo1DPrunxyAMCue7xzMboHpV6vWHExw
	HMVuQuU2RG8vSVGf0nxbgqDlW8SuDLqYoWrW9kBZCRYBbzR2fnJOiFuYXVaj4ksD7yV9OieV+Ro
	mPhzBastRisBM3rJuEz+S0KP3WZQEcH6rwlmQLynpfmfl+0sZNwkmHS2mZ8l3Ri8AvlrSCOE+Cm
	kvh70Br1uoNeteYFJlkkBBigQzCZMmdDlib4PLcDsdn0iTJVjtGhwVoxnaB7BLlMHmO8JXZn1dr
	ppX+7QLzdSXM0JWCeTxZI1CRRmxiN/41f7qXmFFNI14c3rcjvmKKaHo2B1AKBmxmRyt00WamofY
	G7sJibuJ+saqN3cimeYXN9d4cnEu9L9HbixQ0S6JBxSelmvU=
X-Received: by 2002:a17:907:3e8c:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c599c6558d3mr384374466b.15.1797843357174;
        Mon, 21 Dec 2026 00:55:57 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm159645266b.4.2026.12.21.00.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:55:56 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] btrfs: zoned: fix race when pivoting the active metadata block group
Date: Mon, 21 Dec 2026 09:55:55 +0100
Message-ID: <20261221085439.mp-90865885@gmail.com>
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

check_bg_is_active() drops zoned_meta_io_lock while it waits for the
writeback of the tracked active metadata (or system) block group and
attempts to finish it. After retaking the lock, it clears *active_bg
only if it still points to that block group, activates the block group
it wants to write to, and asserts that *active_bg is NULL before taking
it over.

btree_writepages() can run in several contexts at the same time (the
flusher, transaction commits, relocation), and each of them takes
zoned_meta_io_lock on its own. While the lock is dropped, another writer
can pivot away from the same block group and make a third block group
the active one. The first writer then finds *active_bg pointing to that
block group and trips the assertion, here in fstests generic/127 on
zoned null_blk with btrfs for-next
(github.com/btrfs/linux 25ded2c60db9):

  assertion failed: *active_bg == NULL, in fs/btrfs/zoned.c:2257
  kernel BUG at fs/btrfs/zoned.c:2257!
  Workqueue: writeback wb_workfn (flush-btrfs-6)
  RIP: 0010:btrfs_check_meta_write_pointer.cold+0x1f/0x21 [btrfs]
  Call Trace:
   write_meta_extent_buffer+0x22/0x80 [btrfs]
   btree_writepages+0x172/0x5b0 [btrfs]
   do_writepages+0xd0/0x170
   __writeback_single_inode+0x57/0x620
   writeback_sb_inodes+0x262/0x880
   __writeback_inodes_wb+0x4c/0xf0
   wb_writeback+0x21b/0x450
   wb_workfn+0x435/0x560

The assertion needs CONFIG_BTRFS_ASSERT. Without it, the code would
overwrite *active_bg, which would leak the reference held for the other
block group and could leave that block group active but no longer
tracked, so that no later pivot would finish it. That effect was not
observed.

The writer also does not hold its own reference to the block group it
pivots away from: once another writer has dropped the *active_bg
reference, the block group could go away while it is still being waited
on and finished. This was not observed either.

Take a reference on the block group for the duration of the pivot, and
if another writer has set *active_bg while the lock was dropped, start
over from that state. Before that, check that the extent buffer was not
written in the meantime: another writer may have activated our block
group, written the extent buffer and even finished the block group,
which must then not be activated again. Return false in that case, so
the caller skips the extent buffer with -EBUSY. A restart only happens
after another writer completed a pivot while the lock was released, so
each restart follows progress made by another writer.

For a transaction commit, starting over in check_bg_is_active() is not
enough. btree_writepages() flushes the active block groups before its
walk, so that a commit can pivot away from them. A block group that
another writer made active while the lock was released, for this or an
earlier extent buffer, was not covered by that flush and usually still
has dirty extent buffers. The commit cannot pivot away from a block
group with unsent IO, so it gets -EAGAIN and the transaction is aborted.

On -EAGAIN, flush the currently tracked metadata and system block
groups again. Retry if the flush submitted metadata or the tracked
groups changed. Stop if neither happened. This recovers when the
earlier flush missed dirty buffers. A zone finish already in progress
in another writer is waited for by do_zone_finish() itself, not by this
retry. In the generic/127 runs below, the patch without this retry
(only its zoned.c part) aborted the transaction with -EAGAIN in 10 of
10 runs, in 23 of 50 passes; with the retry, in none.

The retry is not limited by a count, because giving up aborts the
transaction. It is only repeated after progress: the flush submitted at
least one extent buffer, which moves the write pointer of a tracked
block group forward, or another writer changed the tracked block
groups, which takes a pivot or an activation of its own and can only
happen while this writer has released zoned_meta_io_lock. When neither
happened, the loop ends and -EAGAIN is returned as before. This is an
argument from the code, not a proof that the loop ends.

Tested on btrfs for-next (github.com/btrfs/linux 25ded2c60db9, 7.4-rc7)
in a VM, with a debug kernel with lockdep and BTRFS_ASSERT, in fstests
generic/127 on a fresh zoned null_blk device (8 GiB, 64 MiB zones, 14
max active zones, -m dup), up to five passes of the test per run, ten
runs per kernel. Without this patch all 10 runs crashed at the
assertion, 7 of them in the first pass; an earlier round on the same
base crashed in 5 of 5. With this patch none of the 10 runs crashed and
all 50 passes were run. 3 of the 50 passes failed with a transaction
abort with -ENOSPC in btrfs_finish_one_ordered(), which this patch does
not address. Without the patch only 5 passes completed before the crash,
none with this abort, so these runs cannot show whether it also happens
there.

The analysis, the patch and this message were drafted with LLM
assistants (Claude; reviews by Gemini, GPT and Codex). I reviewed the
change and checked the test results against the logs.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
Base: btrfs for-next of github.com/btrfs/linux, 25ded2c60db9
(2026-12-18, 7.4-rc7), debug kernel with lockdep and BTRFS_ASSERT,
zoned null_blk in a VM, not hardware. All arms of a round on one build,
btrfs.ko swapped per arm.
  generic/127, fresh device, up to 5 passes per run, 10 runs per arm:
      unpatched         10 of 10 runs crash at zoned.c:2257, in pass
                        1 (7 runs), 2 (2 runs) or 4 (1 run)
      this patch        0 of 10 runs crash; 3 of 50 passes end in a
                        -ENOSPC transaction abort; no lockdep report
      this patch without the btree_writepages() retry (separate build
      of the same tree, later round)
                        0 of 10 runs crash; 10 of 10 runs and 23 of 50
                        passes end in a -EAGAIN transaction abort
      this patch with "btrfs: skip chunk allocation flush states when
      the space info is full" and "btrfs: zoned: reserve the data
      relocation block group after log replay"
                        0 of 10 runs crash; 1 of 50 passes ends in a
                        -ENOSPC transaction abort
  fstests quick on zoned null_blk, 2 runs unpatched and 2 with all
  three patches: 38 of 947 fail in every run (447 not run), the same
  tests except that generic/263 fails only in the first unpatched run
  and generic/615 in the other three; no lockdep report. generic/449,
  5 runs with all three patches: all pass.
On the for-next of 2026-12-08 (d175eb4783a2), generic/127 crashed in 10
of 10 runs unpatched and in none of 20 runs with this patch.

The retry relies on the flush of the active block groups at the start of
btree_writepages() (flush_active_meta_bg()). v6.6, v6.12 and v6.18 were
released without it. 6.18.y has it by now, and this patch applies to
v6.18.64 and v7.3.6 with line offsets only (not built or tested there).
I have not checked 6.6.y and 6.12.y. Where it does not apply, I will
send a backport.

Related postings:
- "[REF 3/3] btrfs: zoned: finish active block groups when metadata
  activation fails" <20261206161017.50644-4-waautomata@gmail.com>
  (2026-12-06) also holds a reference on the block group across the
  unlock and starts over after the pivot (item 5 of its message). It
  does not check whether the extent buffer was written while the lock
  was released, and it does not retry the btree_writepages() walk of a
  commit after -EAGAIN. It also changes how block groups are finished
  when an activation fails, which this patch does not touch.
- Three patches of Johannes Thumshirn's v8 series change the same code:
  "[v8 08/27] btrfs: zoned: only take the metadata IO lock for append
  only block groups"
  <20261125102956.266389-9-johannes.thumshirn@wdc.com>,
  "[v8 11/27] btrfs: zoned: use plain mutex lock in check_bg_is_active"
  <20261125102956.266389-12-johannes.thumshirn@wdc.com> and
  "[v8 13/27] btrfs: zoned: remove btrfs_zoned_meta_io_(un)lock"
  <20261125102956.266389-14-johannes.thumshirn@wdc.com>.
  08/27 adds a flush_active_meta_bgs() of its own. If they go in first,
  this patch needs a rebase, which I will send.

 fs/btrfs/extent_io.c | 80 +++++++++++++++++++++++++++++++++++++++-----
 fs/btrfs/extent_io.h |  8 +++++
 fs/btrfs/zoned.c     | 28 +++++++++++++++-
 3 files changed, 107 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 37ef5aa3d..f0e501560 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2575,6 +2575,7 @@ static int write_meta_extent_buffer(struct btrfs_eb_write_context *ctx,
 		btrfs_schedule_zone_finish_bg(ctx->zoned_bg, eb);
 		ctx->zoned_bg->meta_write_pointer += eb->len;
 	}
+	ctx->submitted = true;
 	write_one_eb(eb, wbc);
 	return 0;
 }
@@ -2626,6 +2627,52 @@ static void flush_active_meta_bg(struct address_space *mapping,
 	}
 }
 
+static void put_flushed_meta_bgs(struct btrfs_eb_write_context *ctx)
+{
+	if (ctx->flushed_meta_bg)
+		btrfs_put_block_group(ctx->flushed_meta_bg);
+	if (ctx->flushed_system_bg)
+		btrfs_put_block_group(ctx->flushed_system_bg);
+	ctx->flushed_meta_bg = NULL;
+	ctx->flushed_system_bg = NULL;
+}
+
+/*
+ * Flush the active metadata and system block groups, and remember them, so
+ * active_meta_bgs_changed() can tell whether another writer changed them while
+ * zoned_meta_io_lock was released.
+ *
+ * Return: true if any extent buffer was submitted for writeback.
+ */
+static bool flush_active_meta_bgs(struct address_space *mapping,
+				  struct writeback_control *wbc,
+				  struct btrfs_eb_write_context *ctx)
+{
+	struct btrfs_fs_info *fs_info = inode_to_fs_info(mapping->host);
+
+	put_flushed_meta_bgs(ctx);
+	ctx->flushed_meta_bg = fs_info->active_meta_bg;
+	ctx->flushed_system_bg = fs_info->active_system_bg;
+	if (ctx->flushed_meta_bg)
+		btrfs_get_block_group(ctx->flushed_meta_bg);
+	if (ctx->flushed_system_bg)
+		btrfs_get_block_group(ctx->flushed_system_bg);
+
+	ctx->submitted = false;
+	if (ctx->flushed_meta_bg)
+		flush_active_meta_bg(mapping, wbc, ctx, ctx->flushed_meta_bg);
+	if (ctx->flushed_system_bg)
+		flush_active_meta_bg(mapping, wbc, ctx, ctx->flushed_system_bg);
+	return ctx->submitted;
+}
+
+static bool active_meta_bgs_changed(const struct btrfs_fs_info *fs_info,
+				    const struct btrfs_eb_write_context *ctx)
+{
+	return ctx->flushed_meta_bg != fs_info->active_meta_bg ||
+	       ctx->flushed_system_bg != fs_info->active_system_bg;
+}
+
 int btree_writepages(struct address_space *mapping, struct writeback_control *wbc)
 {
 	struct btrfs_eb_write_context ctx = { .wbc = wbc };
@@ -2669,14 +2716,8 @@ int btree_writepages(struct address_space *mapping, struct writeback_control *wb
 	 * transaction commit with -EAGAIN.
 	 */
 	if (btrfs_is_zoned(fs_info) && wbc->sync_mode == WB_SYNC_ALL &&
-	    !wbc->for_sync) {
-		if (fs_info->active_meta_bg)
-			flush_active_meta_bg(mapping, wbc, &ctx,
-					     fs_info->active_meta_bg);
-		if (fs_info->active_system_bg)
-			flush_active_meta_bg(mapping, wbc, &ctx,
-					     fs_info->active_system_bg);
-	}
+	    !wbc->for_sync)
+		flush_active_meta_bgs(mapping, wbc, &ctx);
 retry:
 	if (wbc->sync_mode == WB_SYNC_ALL)
 		buffer_tree_tag_for_writeback(fs_info, index, end);
@@ -2688,6 +2729,28 @@ int btree_writepages(struct address_space *mapping, struct writeback_control *wb
 			ctx.eb = eb;
 
 			ret = write_meta_extent_buffer(&ctx, wbc);
+			/*
+			 * Zoned: the active block groups may have dirty extent
+			 * buffers that the flush above did not cover, e.g. when
+			 * another writer made another block group active while
+			 * zoned_meta_io_lock was released, here or for an earlier
+			 * extent buffer. A transaction commit cannot pivot away
+			 * from such a block group and gets -EAGAIN. Flush the
+			 * active block groups again and retry if the flush
+			 * submitted an extent buffer or they changed. Stop if
+			 * neither happened. This does not wait for a zone finish
+			 * that another writer has in progress.
+			 */
+			while (ret == -EAGAIN) {
+				bool changed = active_meta_bgs_changed(fs_info, &ctx);
+				bool submitted = flush_active_meta_bgs(mapping, wbc, &ctx);
+
+				if (!changed && !submitted &&
+				    !active_meta_bgs_changed(fs_info, &ctx))
+					break;
+				ctx.eb = eb;
+				ret = write_meta_extent_buffer(&ctx, wbc);
+			}
 			if (ret == -EBUSY) {
 				ret = 0;
 			} else if (ret) {
@@ -2719,6 +2782,7 @@ int btree_writepages(struct address_space *mapping, struct writeback_control *wb
 
 	if (ctx.zoned_bg)
 		btrfs_put_block_group(ctx.zoned_bg);
+	put_flushed_meta_bgs(&ctx);
 	btrfs_zoned_meta_io_unlock(fs_info);
 	return ret;
 }
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb2..5225df424 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -143,6 +143,14 @@ struct btrfs_eb_write_context {
 	struct extent_buffer *eb;
 	/* Block group @eb resides in. Only used for zoned mode. */
 	struct btrfs_block_group *zoned_bg;
+	/*
+	 * Zoned mode: the active metadata and system block groups as of the
+	 * last flush of them in btree_writepages(), with a reference held.
+	 */
+	struct btrfs_block_group *flushed_meta_bg;
+	struct btrfs_block_group *flushed_system_bg;
+	/* Set when an extent buffer was submitted for writeback. */
+	bool submitted;
 };
 
 static inline unsigned long offset_in_eb_folio(const struct extent_buffer *eb,
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 3703450f9..501af3b85 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2210,6 +2210,7 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 	struct btrfs_block_group *block_group = ctx->zoned_bg;
 	struct btrfs_fs_info *fs_info = block_group->fs_info;
 
+again:
 	if (test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags))
 		return true;
 
@@ -2241,7 +2242,12 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 					return false;
 			}
 
-			/* Pivot active metadata/system block group. */
+			/*
+			 * Pivot active metadata/system block group. Hold our own
+			 * reference, as another writer can drop the one of
+			 * *active_bg while the lock is released.
+			 */
+			btrfs_get_block_group(tgt);
 			btrfs_zoned_meta_io_unlock(fs_info);
 			wait_eb_writebacks(tgt);
 			do_zone_finish(tgt, true);
@@ -2250,6 +2256,26 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 				btrfs_put_block_group(tgt);
 				*active_bg = NULL;
 			}
+			btrfs_put_block_group(tgt);
+
+			/*
+			 * Another writer may have activated our block group,
+			 * written @ctx->eb and even finished the block group
+			 * while the lock was released. Do not activate it
+			 * again; the caller skips the extent buffer.
+			 */
+			if (block_group->meta_write_pointer != ctx->eb->start)
+				return false;
+
+			/*
+			 * Another writer may have pivoted to some other block
+			 * group while the lock was released. Start over from
+			 * that state, so we neither overwrite its *active_bg
+			 * (leaking a reference) nor activate a block group that
+			 * is not tracked.
+			 */
+			if (*active_bg)
+				goto again;
 		}
 		if (!btrfs_zone_activate(block_group))
 			return false;

base-commit: 25ded2c60db9cd2ec50c505c0d6700b51deb2690
-- 
2.47.3

