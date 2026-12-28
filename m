Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448585;
	b=1NNL/0J1+cjGMLKFY8HnRtGUQs5lk2pp+VgbEPICoBiaE/vFHrTj4x6KGH6Eb+qlExzw
	 O5IF5QUWuXJNRiiX7NFKq3Wk7e3tniWt9SPgs4jSG/9uys1nmRhaFEgVUNO6V5CRtgENb
	 vej0etAGo5KjSggNxeghHCthxoTRXy7Nd+nUegK0Y1gZ9cwFKb7/51gK+XLC3bXSzH/PO
	 cbWguZwMMnlGZSaZQ+OWTIBlL23/g23KMGy0x3hhHHlUIhVDTfWpSWZ7rpJVintXrg38X
	 SDDlOXa8NihTXkhdDIKzpR+XEQcgWjqs3TvIEJhOZgyjkLLLt6W+MKuYcBCtKD1wj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448585;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=K4WFzRvmgemLkXt5QsAnBoulcTJEnDfH9fkrw4bMnvo=;
	b=NQnn2OVQSf1DA3YLiE4u2J+afPrnPQWLOLc9TriVxysBr/uTaxHn5G4KSFKcxJ8eAQax
	 Z1v6C81msGpjbRee3Flt80izPKxLpO0KRMgO5p+Ygo0XC8rL5pbwbCf6FZSD5QeLhyZbh
	 aPqArBZZ6MaUAvPOEIIPetNnJUFniVcdJl47liFxuqSvDlCv7d3OgxFiowusDHvWTDfCs
	 OZKHHp3b5nPIYYSl4Zx011Mj/j33Esgiof57MeW6K+mlcLbxIVBhrN/G518ebVbiW2XnG
	 EdBvQiPa2a9jRSpE0bNZooYKINmYEPhf9+SEd3kQpMfTTwtfQchw5isGuTaN4p3GDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=QO+fxiuX;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Lyr6FXmO;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834CC606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=QO+fxiuX;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Lyr6FXmO
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 30DB81FDD5
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798448582; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=K4WFzRvmgemLkXt5QsAnBoulcTJEnDfH9fkrw4bMnvo=;
	b=QO+fxiuXOt8P6tZtbVZI1fosPsJIu3sd8207FuJk1YHbOGqDXQkLk2vz4vTF+SFc9xviAj
	K9A4XaTUnzpiAmwkJl8Mbvt0aDX0++Zg3o6heGtjSFgGNlHSxeb6KStJgEFGmPJQzyuQG/
	6ZGqAnwXPRhH7xPOgg8lDELyxquOCV8=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798448581; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=K4WFzRvmgemLkXt5QsAnBoulcTJEnDfH9fkrw4bMnvo=;
	b=Lyr6FXmOQhr3Pdg/yHW02vai6Pi106knvfpKrMso+0AdxLUZqwlorZPWBHrCKlNkOiUUO5
	SeUJeQ3UPp2j1EFCiUL5AS7dG2aAGENXh98iCGMOtFnlFEK282xfsldnaN40VZSzt+hnG1
	8mDvnZ7qPoiuhAF3fm4mIha3xfSTwco=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 22075132EA
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:02:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4/NJHMMlMmuJJgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:02:59 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: send: do not zero the page cache
Date: Mon, 28 Dec 2026 19:32:41 +1030
Message-ID: <ed2a78974140cbf33dd7730981efe0bea27ee79d.1798448548.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

[FSTESTS FAILURE]
If running btrfs with bs > ps, e.g. 16K sectorsize and 4K page size,
several test cases have a random chance to fail:

  FSTYP         -- btrfs
  PLATFORM      -- Linux/x86_64 btrfs-vm 7.4.0-rc7-custom+ #161 SMP PREEMPT_DYNAMIC Mon Dec 28 18:22:02 ACDT 2026
  MKFS_OPTIONS  -- -K -s 16k /dev/mapper/test-scratch1
  MOUNT_OPTIONS -- /dev/mapper/test-scratch1 /mnt/scratch

  btrfs/007    2s ... [failed, exit status 1]- output mismatch
      --- ~/xfstests/tests/btrfs/007.out	2022-05-11 11:25:30.729999998 +0930
      +++ ~/xfstests/results//btrfs/007.out.bad	2026-12-28 18:23:43.021584962 +1030
      @@ -1,3 +1,4 @@
       QA output created by 007
       *** test send / receive
      -*** done
      +failed: '~/xfstests/src/fssum -r /mnt/test/btrfs-test-007/base.fssum /mnt/scratch/base'
      ...
  Ran: btrfs/007
  Failures: btrfs/007
  Failed 1 of 1 tests

And btrfs/025 fails reliably:

 btrfs/025    0s ... - output mismatch
     --- ~/xfstests/tests/btrfs/025.out	2022-05-11 11:25:30.733333330 +0930
     +++ ~/xfstests/results//btrfs/025.out.bad	2026-12-28 19:09:36.137656287 +1030
     @@ -1,6 +1,6 @@
      QA output created by 025
      129b8eaee8d3c2bcad49bec596591cb3  SCRATCH_MNT/foo
     -42b6369eae2a8725c1aacc0440e597aa  SCRATCH_MNT/mysnap1/foo
     +bc4754890728db9bdaee27c41e51fecd  SCRATCH_MNT/mysnap1/foo
      129b8eaee8d3c2bcad49bec596591cb3  SCRATCH_MNT/mysnap2/foo
      42b6369eae2a8725c1aacc0440e597aa  SCRATCH_MNT/mysnap1/foo
      129b8eaee8d3c2bcad49bec596591cb3  SCRATCH_MNT/mysnap2/foo
     ...

[CAUSE]
Send will drop the page cache populated by itself, as there is very
little chance the range will be utilized. It uses
truncate_inode_pages_range() to drop the cache.

For send_extent_data(), we only check if the @end is page aligned, then
call truncate_inode_pages_range().
But for bs > ps cases, the page aligned range may not be aligned to
block size, so it will zero out the unaligned range inside the folio.

Those zeroed ranges will stay uptodate, and will be returned to the user
space, leading to the above fssum data mismatch of btrfs/007.

The same problem can happen on close_current_inode(), where the end
range is only rounded up to PAGE_SIZE, causing the failure of btrfs/025.

[FIX]
Use invalidate_mapping_pages() instead of truncate_inode_pages_range(),
which never touches the content of the page cache, so it's way safer
than truncate_inode_pages_range().

And replace the page size alignment with the minimal folio size
alignment.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
This doesn't need a fixes tag, as this only affects bs > ps cases, which
is still an experimental feature, not worth backporting.
---
 fs/btrfs/send.c | 38 ++++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
index 768d135c2f8c..7a2af2e8b1f5 100644
--- a/fs/btrfs/send.c
+++ b/fs/btrfs/send.c
@@ -5602,6 +5602,7 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 			    const u64 offset, const u64 len)
 {
 	const u64 end = offset + len;
+	const u32 min_folio_size = btrfs_min_folio_size(sctx->send_root->fs_info);
 	struct extent_buffer *leaf = path->nodes[0];
 	struct btrfs_file_extent_item *ei;
 	u64 read_size = max_send_read_size(sctx);
@@ -5667,7 +5668,7 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 		 * extent as well.
 		 */
 		sctx->clean_page_cache = (sctx->cur_inode->i_mapping->nrpages == 0);
-		sctx->page_cache_clear_start = round_down(offset, PAGE_SIZE);
+		sctx->page_cache_clear_start = round_down(offset, min_folio_size);
 	}
 
 	while (sent < len) {
@@ -5680,13 +5681,10 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 		sent += size;
 	}
 
-	if (sctx->clean_page_cache && PAGE_ALIGNED(end)) {
+	if (sctx->clean_page_cache && IS_ALIGNED(end, min_folio_size)) {
 		/*
-		 * Always operate only on ranges that are a multiple of the page
-		 * size. This is not only to prevent zeroing parts of a page in
-		 * the case of subpage sector size, but also to guarantee we evict
-		 * pages, as passing a range that is smaller than page size does
-		 * not evict the respective page (only zeroes part of its content).
+		 * Use invalidate_mapping_pages() to avoid modifying the content
+		 * of the page cache.
 		 *
 		 * Always start from the end offset of the last range cleared.
 		 * This is because the readahead code may (and very often does)
@@ -5699,14 +5697,14 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 		 * may also trigger reads for pages of extent B. If we are doing
 		 * an incremental send and extent B has not changed between the
 		 * parent and send snapshots, some or all of its pages may end
-		 * up being read and placed in the page cache. So when truncating
-		 * the page cache we always start from the end offset of the
-		 * previously processed extent up to the end of the current
-		 * extent.
+		 * up being read and placed in the page cache. So when
+		 * invalidating the page cache we always start from the end
+		 * offset of the previously processed extent up to the end of
+		 * the current extent.
 		 */
-		truncate_inode_pages_range(&sctx->cur_inode->i_data,
-					   sctx->page_cache_clear_start,
-					   end - 1);
+		invalidate_mapping_pages(sctx->cur_inode->i_mapping,
+					 sctx->page_cache_clear_start >> PAGE_SHIFT,
+					 (end - 1) >> PAGE_SHIFT);
 		sctx->page_cache_clear_start = end;
 	}
 
@@ -6792,10 +6790,14 @@ static void close_current_inode(struct send_ctx *sctx)
 	 * because they haven't changed but we may have read some of their pages
 	 * through readahead, see the comments at send_extent_data().
 	 */
-	if (sctx->clean_page_cache && sctx->page_cache_clear_start < i_size)
-		truncate_inode_pages_range(&sctx->cur_inode->i_data,
-					   sctx->page_cache_clear_start,
-					   round_up(i_size, PAGE_SIZE) - 1);
+	if (sctx->clean_page_cache && sctx->page_cache_clear_start < i_size) {
+		const u32 min_folio_size =
+			btrfs_min_folio_size(inode_to_fs_info(sctx->cur_inode));
+
+		invalidate_mapping_pages(sctx->cur_inode->i_mapping,
+			sctx->page_cache_clear_start >> PAGE_SHIFT,
+			(round_up(i_size, min_folio_size) - 1) >> PAGE_SHIFT);
+	}
 
 	iput(sctx->cur_inode);
 	sctx->cur_inode = NULL;
-- 
2.98.0

