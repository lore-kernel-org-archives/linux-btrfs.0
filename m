Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185356;
	b=WZ6hMzNvkZFgdeHQX7Q10224lTBfRu407sxcsUm8qG4386ta9gpAbVj6lGF6kQP+VFCf
	 X739i3xZ8uRvMLv2Va1247qwdB4svibN1S+cGsxRIHG810RwO4cd5ff6NNLQ5TiGA9KcP
	 PsoWZgJpxbNLNUqSoqguQlCKmaU46IAQhLKuaPGJlbNgTDyv8jvy6c3Wc1HSYr3Yr74+C
	 iZyGtVa1gJJaD2Ta+8wjaQZNmcsaQUYFnoEEsMApRtaga65SKq6kvq0NTsOPyRAfaOJfW
	 kK+fUHJX6TT6bEQBxmayiZPRRXJmwrYQY/KVEHJJcBcjSjI16aN2vVoFbVaHIE6O52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AXjmYTiM3a1g5JG6on4dVdwMVhQtLlUFUe7Mf9C5XX0=;
	b=INyZsW54y2NBD82qdmVp41nfAtZY4SJRdm7bL6Lpk1IH+bcasDnIMBSjw1pwV1T0owqf
	 7ENPsSbORfjByjzaTTi8Er/iQYgjcenszfPP8QRdV4vEoYnxGNV/OZ0CqqJFtY20T21FR
	 9BjXTEfe3+I91YhLkHjC6mCF1u6BAn54ZmtgFZtCw47NoUxStVdreZGbUuSCPfXdlVxG1
	 GR+lRNw8Wb9LsyxGO1QNFqMiUezgDQiTOBeV2CxNNO11JgB++4I+XjfGgamMr23lt3+4/
	 aYr+6ZXUyWRP1sPv+EEBZ9/LrWo7KMluv+B6bPFED+nalSY8lJaUturni25WGX8VLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItfTBcxO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9781E606A31F
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 07:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9781E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItfTBcxO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2178601eec.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185355; x=1798790155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AXjmYTiM3a1g5JG6on4dVdwMVhQtLlUFUe7Mf9C5XX0=;
        b=ItfTBcxODHpgbGisH7ulztY24W3i2pb0z0QgPgOn8gG0LVOZJCTkdl24+zbwU7M7ia
         jmdeoz3bPHcL/ADvvaJNsgZejGIjM4+0DmUyZiqWShl2PNUtRhn9eCXUv+wCGueHfRko
         C56mjDaJZmumOaQGBcDC7jFBXAU1zoS5II4Wx6XnU6iv/2pxoq5wn+Xq3MY54cxuXAmy
         waK5J8JA+Q1DZnmmkKi3daLoTNuuG/GyMe7jFUTlYs0Gw6BF+mcdoUUBkGgJ034Wfq4l
         Iqf2Poo3DHMAua934HhG3UxrcdmtDqj29YWhlVmz3J87rcwvkA7tAwf1+Z/P6zgBgVZ9
         E58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185355; x=1798790155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXjmYTiM3a1g5JG6on4dVdwMVhQtLlUFUe7Mf9C5XX0=;
        b=BSPtVxfgMIA96WCMsGFBhg/sotKQbjQycOi5QI+hq0EUYerfucFHrGMcDCmHIHyYCL
         7VO0So5T5/JopcHRWrhIeRo+srsfgONCMat+JFHS82UAwecsCoafi0TKrnDVs0ct6z4/
         JfGa5e5iLTDpckqsxdekmbrKtWagwwhhEXRDc/mx5X+4v2Q7mymh7L/6+/FvJT50EZdI
         BY1BPAPno6qeZSCzI6vTqVwL9O5Pu2ghW7HeTytsrQnJJCIQKkoubM9QEDUq5T3q0Z0c
         UkV+fnAjSWpkTU1bkd9oY8Kdonpp9FJLQznIhx/HX34ldG47J4bT7XVVISLNdx1v5XB1
         2ycw==
X-Forwarded-Encrypted: i=1; AL+hErHMNOHzGjBkq0llK/cYIEzL0lMhzh2G5YnpzR4NOfRsTtRmnXZzvFw79GWwG8K51W7ne8fauBNVXINAqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6nXJnp5xM+JUqgNHxoHBGHrMEBaTKlUrylw2Viw6h0McF8YHk
	IIo4jwPSe578SiYvPHhQ73cIoJx+i2NHordmuDfth6go1TKulKE257v6pKuD7scS
X-Gm-Gg: AZFdTZe5jFHKRs5nfCvaANv7HD6DQrHNUIeY1XAkYCqd1uj3w3VnG6xULJIpa9Pn5Ai
	uDFatfPFcxbxm6YMGJkWcfVSvYh+NAvIKW8DqV4Z9CZv+Ev0e7Hu4veIHsGpCYAFjDreKVpXJwy
	EpVIA96HXPPalvFf015mno2ZZHNsoWmhlVt2OGCTT1p16reR4+K9ZrPYIXu4VnMVEG0utsp1Wwt
	VcULYlZvOQadM4rBXADyvEQgS98gOiei/WYEBczkZqU7YfySXnL2j5aQt6YRVRKYIPQ8f/IumCD
	yFxzlVtnzdhVOT+Kmvm2Hn3OpHJQkimrugk8ZxW1rsI//TzvrO0OjovQurMxymcSFOE0RFOrpty
	WiGfrvjpZK3L0xrSbua8OkG5dYtZhE87K1E2/5INwgARzWXTqcwAiskXr+AAWddENi8w/3vSgRE
	BG9ZI6ZpcVtIxA278jAybn2y96V/2lPldIvFD9sWXaM9NYP3I70/TsvPozG32pUUirT1H9MLNvg
	1udpfWaQmrm4JVHpe3w3nj6aln/huU6jTiYhe5fGC9N7Te1lBkz2O9yUjsrntFZSs6vTOQ4xBnf
	gcL/YC2rAwQtjcOafKBWM9Frb3dEiYxcBR+Ce2djqOpgBP01SuTPaXr9OTekYw9VYO71z/qvkMm
	B0SwYN916kwpT4F8784A9yBUHG7Rr3tdE9tZILtg6
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr13533334eec.15.1798185354378;
        Thu, 24 Dec 2026 23:55:54 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm34129641eec.3.2026.12.24.23.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:53 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: dsterba@suse.com,
	mason@kernel.org
Cc: fdmanana@suse.com,
	boris@bur.io,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] btrfs: handle folios dirtied without a reservation in reflink and fsync
Date: Fri, 25 Dec 2026 16:55:48 +0900
Message-ID: <20261225075549.2029691-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Writeback doesn't write folios that got dirty without a space reservation,
e.g. by unpin_user_pages_dirty_lock().  It leaves them to the writepage
fixup worker, which reserves the space, so that the next writeback can
write them.

btrfs_remap_file_range_prep() flushes the source and the destination range
and waits for the ordered extents, but not for the worker.  Then a reflink
shares extents with outdated data.  A dedupe compares the data in the page
cache, and then shares extents that have something else, so the data of the
destination file changes.  fsync has the same problem, it returns before
the data of these folios is on the disk.

Move the work of the worker into btrfs_fixup_folio(), and do it for the
whole range before the writeback starts.  Reflink, dedupe and fsync can now
fail with -ENOSPC or -EDQUOT, if there is no space for these folios.

An AI assistant was used to find the bug and to write the fix.

Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested with a source file that has 128 folios that got dirty through a GUP
pin after a writeback, 40 rounds each.  On mainline, 4224 of 5120 blocks
were outdated after a reflink, and 2944 after a dedupe, and 4096 were still
dirty after fsync().  With the patches, 0 each time.

sync still doesn't wait for the worker.  umount does in close_ctree(), but
only after evict_inodes(), so the data of these folios can still be lost.

 fs/btrfs/btrfs_inode.h |  1 +
 fs/btrfs/file.c        |  7 ++++-
 fs/btrfs/inode.c       | 61 ++++++++++++++++++++++++++++++++++++------
 fs/btrfs/reflink.c     | 13 +++++++++
 4 files changed, 73 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 289d29a259..49c2c66e5d 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -606,6 +606,7 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 int btrfs_run_delalloc_range(struct btrfs_inode *inode, struct folio *locked_folio,
 			     u64 start, u64 end, struct writeback_control *wbc);
 void btrfs_queue_writepage_fixup(struct btrfs_inode *inode, struct folio *folio);
+int btrfs_fixup_range(struct btrfs_inode *inode, u64 start, u64 len);
 int btrfs_encoded_io_compression_from_extent(struct btrfs_fs_info *fs_info,
 					     int compress_type);
 int btrfs_encoded_read_regular_fill_pages(struct btrfs_inode *inode,
diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index b012872489..c9f8a942f1 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1643,8 +1643,13 @@ int btrfs_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
 	 *
 	 * So trigger writeback for any eventual new dirty pages and then we
 	 * wait for all ordered extents to complete below.
+	 *
+	 * Folios that were dirtied without a space reservation need one first,
+	 * otherwise writeback leaves them to the fixup worker.
 	 */
-	ret = start_ordered_ops(inode, start, end);
+	ret = btrfs_fixup_range(inode, start, len);
+	if (ret == 0)
+		ret = start_ordered_ops(inode, start, end);
 	if (ret) {
 		if (skip_ilock)
 			up_write(&inode->i_mmap_lock);
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9e3dea620e..b5abc13b61 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2868,20 +2868,16 @@ struct btrfs_writepage_fixup {
 
 /*
  * Do the real fixup work of reserving space for the blocks a folio's fixup
- * state records. Queued by writepage_fixup() when writeback found the bits set.
+ * state records.
  *
  * Since the fixup can be cancelled by a task dirtying with a reservation, we must
  * re-check the state of fixup under the folio lock.
  */
-static void btrfs_writepage_fixup_worker(struct work_struct *work)
+static int btrfs_fixup_folio(struct btrfs_inode *inode, struct folio *folio)
 {
-	struct btrfs_writepage_fixup *fixup =
-		container_of(work, struct btrfs_writepage_fixup, work);
 	struct extent_state *cached_state = NULL;
 	struct extent_changeset *data_reserved = NULL;
 	unsigned long delalloc_bitmap[BITS_TO_LONGS(BTRFS_MAX_BLOCKS_PER_FOLIO)] = { 0 };
-	struct folio *folio = fixup->folio;
-	struct btrfs_inode *inode = fixup->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	const unsigned int blocks_per_folio = btrfs_blocks_per_folio(fs_info, folio);
 	const u32 sectorsize = fs_info->sectorsize;
@@ -2981,12 +2977,61 @@ static void btrfs_writepage_fixup_worker(struct work_struct *work)
 				true);
 	}
 	folio_unlock(folio);
-	folio_put(folio);
-	kfree(fixup);
 	extent_changeset_free(data_reserved);
+
+	return ret;
+}
+
+/* Queued by writepage_fixup() when writeback found a folio with fixup state. */
+static void btrfs_writepage_fixup_worker(struct work_struct *work)
+{
+	struct btrfs_writepage_fixup *fixup =
+		container_of(work, struct btrfs_writepage_fixup, work);
+	struct btrfs_inode *inode = fixup->inode;
+
+	btrfs_fixup_folio(inode, fixup->folio);
+	folio_put(fixup->folio);
+	kfree(fixup);
 	btrfs_add_delayed_iput(inode);
 }
 
+/*
+ * Reserve space for the blocks in a range that were dirtied without a space
+ * reservation, so that the next writeback writes them.
+ *
+ * For callers that need all data on disk and can't wait for the fixup worker.
+ */
+int btrfs_fixup_range(struct btrfs_inode *inode, u64 start, u64 len)
+{
+	struct address_space *mapping = inode->vfs_inode.i_mapping;
+	pgoff_t index = start >> PAGE_SHIFT;
+	u64 last = start + len - 1;
+	struct folio_batch fbatch;
+	int ret = 0;
+
+	if (len == 0)
+		return 0;
+	if (last < start)
+		last = (u64)-1;
+
+	folio_batch_init(&fbatch);
+	while (ret == 0 && filemap_get_folios_tag(mapping, &index, last >> PAGE_SHIFT,
+						  PAGECACHE_TAG_DIRTY, &fbatch)) {
+		for (unsigned int i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+
+			if (folio_test_fixup_pending(folio))
+				ret = btrfs_fixup_folio(inode, folio);
+			if (ret < 0)
+				break;
+		}
+		folio_batch_release(&fbatch);
+		cond_resched();
+	}
+
+	return ret;
+}
+
 /*
  * Queue space reservation fixup work for blocks dirtied without a space reservation.
  *
diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 849a4ee78b..62f0f10192 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -917,6 +917,19 @@ static int btrfs_remap_file_range_prep(struct file *file_in, loff_t pos_in,
 	 */
 	wb_len = calc_remap_wb_len(inode_in, pos_in, *len, remap_flags);
 
+	/*
+	 * Writeback leaves blocks that were dirtied without a space reservation
+	 * to the fixup worker, and we don't wait for that. Reserve the space
+	 * here. Otherwise we would share extents with outdated data, and a
+	 * dedupe would compare data that isn't in them.
+	 */
+	ret = btrfs_fixup_range(inode_in, ALIGN_DOWN(pos_in, bs), wb_len);
+	if (ret < 0)
+		return ret;
+	ret = btrfs_fixup_range(inode_out, ALIGN_DOWN(pos_out, bs), wb_len);
+	if (ret < 0)
+		return ret;
+
 	/*
 	 * Workaround to make sure NOCOW buffered write reach disk as NOCOW.
 	 *

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.43.0

