Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534633;
	b=U6QAL2gi4aC/nDxvIhBbxZVACtzyiflieCzBbCmX7WctCe9JWGoT9J4VI4B5OSISFQdw
	 drG0adJs9nn57QM33RDRvXgc/tEhKL59/E1SmyzzoDIn/4DIslzrKj6l/m3plvGdR6QpH
	 6/VYqJLuxRnrOEUpsCsG2xylCzSQpMZnCifa1KntuiTsCsMkgwnxibLtEzn4AbKmR6cqV
	 LIeELKuQFIWfru1xd5HHt63YUuzVlB4j0WARFR5NwaGxObeoI6f/Xk/QUbKP67YesXtFQ
	 sXOvR17JgZG5XIu902q1PhKDJwNW37qK7JC6wKEmTi31gCpgAJHiSwf2kXz69IahNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534633;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=L0y+R2a7SxDoj0e9ElkT2z5Dd/orCZgUQSDqA6qrtKI=;
	b=hWIEtlyt76AIOWfrEuOtjV87NrKBYENwmD3CVPf4OfHNXAY8W2IjH7EnaxICgGCD/0Se
	 4OTDTnEJ8C06nMYyrvziPQN1dkw8+9PvvSUlIxkw1FLK1bvNwhowAn/h4ixuYdb7amEP2
	 fXaPcTrySSr914B13qZ8/yWpxpdulnwAc/vAIPxnjziWIeo9JMPfF+swB9q6KtFW0JzzH
	 3ynBuwqH7XJyy7FW8vOCUXmo/+IDVAUF3wxR0IEzbpLXpWhn8LcQtpHdcbu+0766p+zJU
	 Sqq4mD2Ve9Y+e60ECYUqNY3XXqkZ++B9prT20R0Fux7TXMtIDxkNsxT/JBDNPA7EIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ixLKbIZS;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ixLKbIZS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BF5606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 08:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ixLKbIZS;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ixLKbIZS
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 39F031F45B
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 08:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798534625; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=L0y+R2a7SxDoj0e9ElkT2z5Dd/orCZgUQSDqA6qrtKI=;
	b=ixLKbIZSOvoDecYKiBcp0KAjVLOVhQS5zlPLvCLfHkhO/2UZfa+l6R8fMUaHlLjUYplIpM
	bs1I2DMhqOX9YsOe/nhJa96qXz+BtI1KS/TUlRUe+lGHOAViYKFN6GxB8Dv5KFH5FUkuw9
	23ga/cRMv5jFCSWY2R6FaamC6bgEC3k=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ixLKbIZS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798534625; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=L0y+R2a7SxDoj0e9ElkT2z5Dd/orCZgUQSDqA6qrtKI=;
	b=ixLKbIZSOvoDecYKiBcp0KAjVLOVhQS5zlPLvCLfHkhO/2UZfa+l6R8fMUaHlLjUYplIpM
	bs1I2DMhqOX9YsOe/nhJa96qXz+BtI1KS/TUlRUe+lGHOAViYKFN6GxB8Dv5KFH5FUkuw9
	23ga/cRMv5jFCSWY2R6FaamC6bgEC3k=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3315513490
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 08:57:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jPTqIN91M2uqKwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 08:57:03 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: send: do not zero the page cache
Date: Tue, 29 Dec 2026 19:26:41 +1030
Message-ID: <de48e59e095e565c4a4bdcf64ea0c3d47ac4545d.1798534146.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 39F031F45B
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-14.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[suse.com:dkim];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim]
X-Spam-Level: 
X-Spam-Score: -14.01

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
- Use invalidate_inode_pages2_range() instead of
  truncate_inode_pages_range()
  invalidate_inode_pages2_range() never zeroes the folio content, it
  either drops the whole folio or leaves it untouched, so the page cache
  content is never changed.

  Furthermore, truncate_inode_pages_range() has a very rare error path,
  that for large folios, it will first zero the range inside the folio,
  then try to split the large folio. But if the split failed, the zeroed
  range will stay and cause the same problem, even for bs <= ps cases.

  However invalidate_inode_pages2_range() has a small quirk, it
  can return -EBUSY if a folio can not be dropped.

  But the trade-off should be acceptable, as the core assumption is,
  for read-only subvolumes there should not be other users than send
  itself, so such -EBUSY should be very rare.

- Align the drop range to the max folio size
  Unlike truncate_inode_pages_range(), invalidate_inode_pages2_range()
  drops every folio overlapping the range, including the ones only
  partially covered by the range.

  E.g. 4K page size, 4K sectorsize, all 64K large folios:

  0               64K             128K            192K
  |    Folio 0    |   Folio 64K   |  Folio 128K   |
  |<---Extent A0--->|<---Extent B--->|
                    68K              136K

  After sending Extent A, if we want to drop range [0, 68K),
  invalidate_inode_pages2_range() will drop both the folio at 0 and the
  folio at 64K, aka range [0, 128K).

  Then when sending Extent B, we need to re-read the range [68K, 128K),
  causing unnecessary reads.

  So here, we change the policy of dropping: we only drop the range up
  to @end rounded down to the max folio size, and
  @page_cache_clear_start is always aligned to the max folio size.

  As folios are naturally aligned and never larger than the max folio
  size, no folio can cross the boundary of the dropped range:

  E.g. with 4K page size and 2M max folio size.

  0                  2M                       4M
  |     Folio 0      |        Folio 2M        |
  |<------ Extent A ------->|<-- Extent B --->|
                            3M

  After sending Extent A, @page_cache_clear_start is 0, @end is 3M, then
  we only clear the range [0, 2M), and set @page_cache_clear_start to 2M.

  This should resolve the problem of duplicated reads, meanwhile still
  drop the page cache. The only extra cost is temporary page cache
  usage up to max folio size.

  And this is the best trade-off I can come up with so far.

Fixes: 152555b39ceb ("btrfs: send: avoid trashing the page cache")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v2:
- Use invalidate_inode_pages2_range() instead
  This function tries harder than invalidate_mapping_pages().

- Use a new page cache dropping policy
  To co-operate with large folios, we can no longer just rely one
  page/min_folio_size alignment.

  The new policy is to keep a buffer zone of max folio size, before we
  doing any drop.
  So the dropped range will never cover a folio containing the next
  extent we may have already read.
---
 fs/btrfs/send.c | 60 +++++++++++++++++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 19 deletions(-)

diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
index 768d135c2f8c..f9ae920eb356 100644
--- a/fs/btrfs/send.c
+++ b/fs/btrfs/send.c
@@ -5667,7 +5667,8 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 		 * extent as well.
 		 */
 		sctx->clean_page_cache = (sctx->cur_inode->i_mapping->nrpages == 0);
-		sctx->page_cache_clear_start = round_down(offset, PAGE_SIZE);
+		sctx->page_cache_clear_start = round_down(offset,
+				mapping_max_folio_size(sctx->cur_inode->i_mapping));
 	}
 
 	while (sent < len) {
@@ -5680,17 +5681,17 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 		sent += size;
 	}
 
-	if (sctx->clean_page_cache && PAGE_ALIGNED(end)) {
+	if (sctx->clean_page_cache) {
+		const u64 clear_end = round_down(end,
+				mapping_max_folio_size(sctx->cur_inode->i_mapping));
+
 		/*
-		 * Always operate only on ranges that are a multiple of the page
-		 * size. This is not only to prevent zeroing parts of a page in
-		 * the case of subpage sector size, but also to guarantee we evict
-		 * pages, as passing a range that is smaller than page size does
-		 * not evict the respective page (only zeroes part of its content).
+		 * Use invalidate_inode_pages2_range() to avoid modifying the
+		 * content of the page cache.
 		 *
 		 * Always start from the end offset of the last range cleared.
 		 * This is because the readahead code may (and very often does)
-		 * reads pages beyond the range we request for readahead. So if
+		 * read pages beyond the range we request for readahead. So if
 		 * we have an extent layout like this:
 		 *
 		 *            [ extent A ] [ extent B ] [ extent C ]
@@ -5699,15 +5700,36 @@ static int send_extent_data(struct send_ctx *sctx, struct btrfs_path *path,
 		 * may also trigger reads for pages of extent B. If we are doing
 		 * an incremental send and extent B has not changed between the
 		 * parent and send snapshots, some or all of its pages may end
-		 * up being read and placed in the page cache. So when truncating
-		 * the page cache we always start from the end offset of the
-		 * previously processed extent up to the end of the current
-		 * extent.
+		 * up being read and placed in the page cache. So when
+		 * invalidating the page cache we always start from the end
+		 * offset of the previously processed range.
+		 *
+		 * And we only drop the range up to @end rounded down to the max
+		 * folio size, so the dropped range never covers part of a
+		 * folio, which may still contain data of the next extent.
+		 *
+		 * E.g. 4K page size, 4K block size, 2M max folio size
+		 *
+		 * 0                            2M                         4M
+		 * |         Folio 0            |          Folio 2M        |
+		 * |<------------------ Extent A ------>|<---- Extent B -->|
+		 *                                      3M
+		 *
+		 * After sending extent A, @page_cache_clear_start is 0, @end is
+		 * 3M. If we just drop [0, 3M), the folio at 2M will also be
+		 * dropped, meaning we need to re-read part of extent B when
+		 * sending it.
+		 *
+		 * But if we round down @end to the max folio size, then we only
+		 * drop the range [0, 2M). So the folio at 2M will still be
+		 * cached, and no re-read.
 		 */
-		truncate_inode_pages_range(&sctx->cur_inode->i_data,
-					   sctx->page_cache_clear_start,
-					   end - 1);
-		sctx->page_cache_clear_start = end;
+		if (clear_end > sctx->page_cache_clear_start) {
+			invalidate_inode_pages2_range(sctx->cur_inode->i_mapping,
+					sctx->page_cache_clear_start >> PAGE_SHIFT,
+					(clear_end - 1) >> PAGE_SHIFT);
+			sctx->page_cache_clear_start = clear_end;
+		}
 	}
 
 	return 0;
@@ -6793,9 +6815,9 @@ static void close_current_inode(struct send_ctx *sctx)
 	 * through readahead, see the comments at send_extent_data().
 	 */
 	if (sctx->clean_page_cache && sctx->page_cache_clear_start < i_size)
-		truncate_inode_pages_range(&sctx->cur_inode->i_data,
-					   sctx->page_cache_clear_start,
-					   round_up(i_size, PAGE_SIZE) - 1);
+		invalidate_inode_pages2_range(sctx->cur_inode->i_mapping,
+					      sctx->page_cache_clear_start >> PAGE_SHIFT,
+					      -1);
 
 	iput(sctx->cur_inode);
 	sctx->cur_inode = NULL;
-- 
2.98.0

