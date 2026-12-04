Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376050;
	b=q707Ar7+YeRm4dOZrnZSSoJNqGcCmfnRlm6It2be4jLul4SeeVQ/JDMsQogc0mP12Cmz
	 UNzIop/JzK3XJMr6YU/Zycg6xjg4xQ5viJFEEF0B6jCxz/3JhBP13yhwk87qzE91gLmxF
	 6CHryiHQ1dZUt0XzTev+mtpp0Z/Ee0fHlI+YIb4mubwqyTKVXVvLuPgdEeZ8huxkwkEt4
	 Nx2man6bTQuU43Dyr3FeND9r/KE4awyz1YCO2XGPP8lA8zjX/a6BuDJ+/AK6qBYWeejy3
	 Fn6/gxh5vVnp64u4TTEXDkrLFN0jlj4TWOIJ3M65cloPuzb15Hv2mKTOkHNBd+wlRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376050;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=xWjHKVv1TXH3MF/CMcHzLET3t2+iPrIgc1oz1CjD0Vw=;
	b=xzcCHPPvVHFgnCGEc79Nq+EXQt9+JIyuc2tISd1N+4IWu3ZP9oFK/AuhoqSwfGtlXzhH
	 Sj1O2L91XHQBgTsPXBdUbvXiIoN1Uy8tzKMhvpuQoeQvbnBRsJuJjvgrYi4MVoU/LgHyh
	 quV0pFCJCTOJI3TTxKfumXBvArg8zl/3YZaMvET1uQEy2RnNNcljwH8plBnmM4duaO8GY
	 DgvZq+1GnIhm6dZwXU/b5ySa7NDsB9AVTcLxClU/5gvYouUAfzdrCNFgKfVQ1LX3wTkDO
	 wYzEIzUNB2cS4Su747VPpKKl6vobSWf2DdRKX0NS+ZvNlCQzTp571qu1fcapi1yLGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="vLThPJP/";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=AkMtzjmT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5044606A339
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 09:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5044606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=vLThPJP/;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=AkMtzjmT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D81915D294
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 09:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796376048; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xWjHKVv1TXH3MF/CMcHzLET3t2+iPrIgc1oz1CjD0Vw=;
	b=vLThPJP/6zGqLgGOBphNlphWp5gtcL1wy2cQKHJ0Rz/x1ZvUkLlg/9u41SgyCaa869IHVu
	QmZ0CpGRi9VjGwQlNQZM4Qwz3QHv78nwy3d6TLoJE3KgLdNSmSZWaXsyDEAmTIqdn+GY86
	M7DWdk9A0IMItZ1oHkZAdSGaGQ+k4Lo=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=AkMtzjmT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796376047; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xWjHKVv1TXH3MF/CMcHzLET3t2+iPrIgc1oz1CjD0Vw=;
	b=AkMtzjmTjdgicW1oZvIDgBCoboYLz3DG87bAZjbHT/Qm1QiQ5bAGfcCMNfq3H/yW3IhLP6
	Qz7r/mzhcp0v4fq6LsV+pQ35W0Npnppbvrq1wGXsOxXv9pHlQcRzw5MsB9YnpthnTp5bj/
	7WIYL2garhfJx/3SlFZsHSS9mrOwh8M=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 79BEC1352B
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 09:20:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +nb1Me2FEmvXDAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 09:20:46 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: avoid memory allocation in split_item()
Date: Fri,  4 Dec 2026 19:50:23 +1030
Message-ID: <5f88019f485ed995ddc45d3cf783e7163264e386.1796376015.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	URIBL_BLOCKED(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCPT_COUNT_ONE(0.00)[1];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: D81915D294

split_item() allocates a temporary buffer, as large as the item being
split (up to almost a node size), only to rotate the data of the two parts
of the item.

That allocation has proved to fail more common than one would assume.
Before commit b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree
split_item()"), the allocation can fail due to high order allocation for
64K node size.

Even after that commit, it can fail due to pending fatal signals.

Avoid the memory allocation completely by doing a block-by-block
rotation, so that we only need two 32 bytes on-stack buffers without allocating
extra memory.

This is a rotation of two adjacent ranges of different sizes, which can be
done in place by repeatedly swapping two equal-length ranges:

 - If |A| <= |B|, split B into [B1][B2] with |B1| == |A|, swap A and B1,
   then rotate the remaining [A][B2].

 - If |A| > |B|, split A into [A1][A2] with |A1| == |B|, swap A1 and B,
   then rotate the remaining [A2][A1].

The new helper memrotate_extent_buffer() will handle such rotation.

Since this is a typical more-IO-for-less-memory trade-off, the runtime is
affected, but not huge.

The workload is:

- Create a bunch of 64K extents
  Done by direct IO, with data checksum.

- Punch 64K holes for some of the above 64K extents, in random order
  This part will trigger split_item(), and use bpftrace to measure the
  runtime. Two patterns are tested:

  * dense:  1GiB file, a random half of the extents are punched
            (around 4K split_item() calls, mostly on small items)
  * sparse: 4GiB file, 1 of every 32 extents is punched
            (around 2K split_item() calls, mostly on large items)

The unit is micro seconds, average runtime of one split_item() call.

                                 baseline            patched
dense  x86_64 (4K ps 4K bs)      1.14                4.31
sparse x86_64 (4K ps 4K bs)      2.23                12.1

dense  arm64 (64K ps 4K bs)      1.86                2.90
sparse arm64 (64K ps 4K bs)      3.05                7.75

The cost is there, but still at the lower end of 10us, thus it shouldn't
really be obvserable.

Furthermore, considering that the runtime of split_item() is also
depending on the kvmalloc(), the new method should be way more reliable
when the system is under high memory pressure.

Thus I still believe the trade-off is acceptable.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v2:
- Drop the swap_bytes() call
  That call is not really optimizaed, and shouldn't really be utilized
  as a generic call.

- Drop direct (eb->addr) checks
  The later extent buffer accessors all have such check already.

- Add tiny left/right optimization
  So if either left/right part is very tiny (smaller than 32 bytes), it
  would be better to do read, memmove, then write, other than doing
  small swaps again and again.

- Update the benchmark result
  I incorrectly compared the worst case against the best baseline for
  x86_64.
  Now attach the result for all combinations.
---
 fs/btrfs/ctree.c | 121 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 103 insertions(+), 18 deletions(-)

diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
index b05fc297ebea..fa43ca30e23b 100644
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -3918,6 +3918,91 @@ static noinline int setup_leaf_for_split(struct btrfs_trans_handle *trans,
 	return ret;
 }
 
+#define MEMSWAP_CHUNK	(32)
+
+static void memswap_extent_buffer(struct extent_buffer *eb,
+				  unsigned long a_offset, unsigned long b_offset,
+				  unsigned long len)
+{
+	u8 buf_a[MEMSWAP_CHUNK];
+	u8 buf_b[MEMSWAP_CHUNK];
+
+	while (len) {
+		const unsigned long cur = min_t(unsigned long, len,
+						MEMSWAP_CHUNK);
+
+		read_extent_buffer(eb, buf_a, a_offset, cur);
+		read_extent_buffer(eb, buf_b, b_offset, cur);
+		write_extent_buffer(eb, buf_b, a_offset, cur);
+		write_extent_buffer(eb, buf_a, b_offset, cur);
+		a_offset += cur;
+		b_offset += cur;
+		len -= cur;
+	}
+}
+
+/*
+ * memrotate_extent_buffer - swap two adjacent ranges of an extent buffer
+ *
+ * @eb: extent buffer containing both ranges
+ * @offset: offset inside @eb of the first range
+ * @left: length of the first range, A
+ * @right: length of the second range, B, which immediately follows A
+ *
+ * Change the layout of [@offset, @offset + @left + @right) from [A][B] to
+ * [B][A] in place.
+ *
+ * If @left <= @right, split B into [B1][B2] where |B1| == |A|:
+ *
+ *   [ A ][ B1 ][ B2 ]   swap A and B1
+ *   [ B1 ][ A ][ B2 ]   B1 is final, rotate the remaining [A][B2]
+ *
+ * If @left > @right, split A into [A1][A2] where |A1| == |B|:
+ *
+ *   [ A1 ][ A2 ][ B ]   swap A1 and B
+ *   [ B ][ A2 ][ A1 ]   B is final, rotate the remaining [A2][A1]
+ */
+static void memrotate_extent_buffer(struct extent_buffer *eb,
+				    u32 offset, u32 left,
+				    u32 right)
+{
+	u8 buf[MEMSWAP_CHUNK];
+
+	/* The whole range must be inside @eb, u64 so the sum can't overflow. */
+	ASSERT((u64)offset + left + right <= eb->len,
+	       "offset=%u left=%u right=%u eb->len=%u",
+	       offset, left, right, eb->len);
+
+	while (left && right) {
+		/*
+		 * Tiny left part optimization. Read out the buffer and memmove()
+		 * the remaining. This has way less extent buffer helpers calls.
+		 */
+		if (left <= MEMSWAP_CHUNK) {
+			read_extent_buffer(eb, buf, offset, left);
+			memmove_extent_buffer(eb, offset, offset + left, right);
+			write_extent_buffer(eb, buf, offset + right, left);
+			return;
+		}
+		/* The same optimization for tiny right part. */
+		if (right <= MEMSWAP_CHUNK) {
+			read_extent_buffer(eb, buf, offset + left, right);
+			memmove_extent_buffer(eb, offset + right, offset, left);
+			write_extent_buffer(eb, buf, offset, right);
+			return;
+		}
+		if (left <= right) {
+			memswap_extent_buffer(eb, offset, offset + left, left);
+			offset += left;
+			right -= left;
+		} else {
+			memswap_extent_buffer(eb, offset, offset + left, right);
+			offset += right;
+			left -= right;
+		}
+	}
+}
+
 static noinline int split_item(struct btrfs_trans_handle *trans,
 			       struct btrfs_path *path,
 			       const struct btrfs_key *new_key,
@@ -3925,7 +4010,6 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 {
 	struct extent_buffer *leaf;
 	int orig_slot, slot;
-	char *buf;
 	u32 nritems;
 	u32 item_size;
 	u32 orig_offset;
@@ -3943,13 +4027,6 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 	orig_offset = btrfs_item_offset(leaf, path->slots[0]);
 	item_size = btrfs_item_size(leaf, path->slots[0]);
 
-	buf = kvmalloc(item_size, GFP_NOFS | __GFP_NOFAIL);
-	if (!buf)
-		return -ENOMEM;
-
-	read_extent_buffer(leaf, buf, btrfs_item_ptr_offset(leaf,
-			    path->slots[0]), item_size);
-
 	slot = path->slots[0] + 1;
 	nritems = btrfs_header_nritems(leaf);
 	if (slot != nritems) {
@@ -3969,19 +4046,27 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 
 	btrfs_set_header_nritems(leaf, nritems + 1);
 
-	/* write the data for the start of the original item */
-	write_extent_buffer(leaf, buf,
-			    btrfs_item_ptr_offset(leaf, path->slots[0]),
-			    split_offset);
-
-	/* write the data for the new item */
-	write_extent_buffer(leaf, buf + split_offset,
-			    btrfs_item_ptr_offset(leaf, slot),
-			    item_size - split_offset);
+	/*
+	 * Old leaf, Item X owns both parts:
+	 *
+	 *    |Item X|                       |++++++++|******************|
+	 *       |                           ^
+	 *       '---------------------------'
+	 *
+	 * New leaf, Item X points to part "++", the new Item X + 1 part "**"
+	 *
+	 *    |Item X|Item X + 1|            |******************|++++++++|
+	 *       |         |                 ^                  ^
+	 *       |         '-----------------'                  |
+	 *       '----------------------------------------------'
+	 *
+	 * So we need to rotate the two parts inside the eb.
+	 */
+	memrotate_extent_buffer(leaf, btrfs_item_ptr_offset(leaf, slot),
+				split_offset, item_size - split_offset);
 	btrfs_mark_buffer_dirty(trans, leaf);
 
 	BUG_ON(btrfs_leaf_free_space(leaf) < 0);
-	kvfree(buf);
 	return 0;
 }
 
-- 
2.56.1

