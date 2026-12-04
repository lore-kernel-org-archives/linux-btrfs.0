Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427408;
	b=jZXwkvU+f5haCrGQFjdwoeGYl6/hte5Q9+pLtAO6TwWdFJiew9WMr8iFU2O8b+H9LDFi
	 4arhXh+oAq5vYjqk9IF7soVJWSiVwjzimDszUCcqh1MD5HzgBB0FKjAqNRItWzt/3StzB
	 zU7UuPr169jvuUhT3s/BkbIG9X5XdelGAaUgehwTkKqt5Ep4JESWasQWG8r2/B5inBKk7
	 02YMRucrimCmWrpT4TvSxuwVgKb0qYyvlXIFUWS4xuj/kTRXBBKcBAKGDHvjDtzntmrI/
	 m6Lgl/Rmx1VO5jrSVXwqhh9RnMRHY5oWZjDLd4rYgplK15uaqE35VjEzczuDxIJ5Amw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427408;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=KyQ1olWIcadgf/SZ7SnelMJlOgaPGaScnUxUhpQNnh8=;
	b=mekOaxjt/jq+IPJw+0vuVU6wiai4RKPJaoMvfX+o6HcAt2iJkB3W7/Ythw6YhGjhG+oY
	 qK+b9XSsBO2yHhIHmqfVQ/n78jtqS7YdUixBKGl3+tpqDzqoA9Fm6Evdnwyij/s2BOBtc
	 8I2cGFwEeBjPwTJqOlCZ6Yt4ybWpnY5iVX58cnNks/ggZReWil5rnxSiIVsYdGC5GE5NQ
	 HTUsWh1HpYrWGHdXKIhvk/jsKDeZbcv5TSQqFBqhhcu+rykjD6lCPrqM3Ah7l5eJUHUkD
	 pUnTbY0dB2ut6E6pFMKoFT97yHjaY0TSA5PZIreOhyTNG2Wz0wewwzwOM0BL0SmKBfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hQN1g68v;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iWYtZrQu;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AAF606A68E
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97AAF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hQN1g68v;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iWYtZrQu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 300923475D
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796427399; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=KyQ1olWIcadgf/SZ7SnelMJlOgaPGaScnUxUhpQNnh8=;
	b=hQN1g68vwe2PVVrXcfMeKI1l+9x8CkaWhIum6osqngm3J2MFZaN0YhyXPqGPMzBp52M0B4
	EjUN6vPpm5AzMaCbVMEvuVGX5IGPre1MYI071nvBTP//HPs+Di65NUv3a+AV7CBMydKI9k
	vPVM9cUqSEEZaNUGVXdNCW0/X/lchcw=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=iWYtZrQu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796427398; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=KyQ1olWIcadgf/SZ7SnelMJlOgaPGaScnUxUhpQNnh8=;
	b=iWYtZrQubNQ+n222r5aRBw7K37WRzKZv+vKeChu691jb4jVz2N9hh6SzXL2QZWZom3SXDf
	k3s4hiFSwJNmdJaSv8VpRMTuuHe4YPwZ1dKrZzcUzkCvu0Nv8CyBu7vNMpjyt3/VQIhhfx
	LfCemwQ/bHxSOMB+UwUn0I3sW1KI/JE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 120F01352B
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:36:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +Hj3GIROE2sxXwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 23:36:36 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3] btrfs: avoid memory allocation in split_item()
Date: Sat,  5 Dec 2026 10:06:18 +1030
Message-ID: <91fe909d4e6f39e0c0dec57480e7b79c746290c0.1796427372.git.wqu@suse.com>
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
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 300923475D

split_item() allocates a temporary buffer, as large as the item being
split (up to almost a node size), only to rotate the data of the two parts
of the item.

That allocation has proved to fail more common than one would assume.
Before commit b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree
split_item()"), the allocation can fail due to high order allocation for
64K node size.

Even after that commit, it can fail due to pending fatal signals, and
that only got fixed by recent patch "btrfs: add __GFP_NOFAIL to the
kvmalloc in split_item". But that still relies on __GFP_NOFAIL, which
can introduce latency spike if memory pressure is high.

Avoid the memory allocation completely by doing a block-by-block
rotation, so that we only need on 64 bytes on-stack buffers without allocating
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
dense  x86_64 (4K ps 4K bs)      1.14                2.17
sparse x86_64 (4K ps 4K bs)      2.23                5.75

dense  arm64 (64K ps 4K bs)      1.86                1.96
sparse arm64 (64K ps 4K bs)      3.05                3.98

The cost is there, but still not reaching 10us, thus it shouldn't
really be observable.

Furthermore, considering that the runtime of split_item() is also
depending on the kvmalloc(), the new method should be more
deterministic when the system is under high memory pressure.

Thus I still believe the trade-off is acceptable.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v3:
- Use one single 64 bytes buffer instead of two
  Almost all bytes swapping code use only one buffer, this also enlarge
  the cover for tiny left/right optimization.

  This also means an update to the benchmark, which makes the patched
  version even better.

- Move the buf declaration closer to where it is utilized
  To avoid the 64*2 on-stack memory for memswap_extent_buffer() branch.

- Update the comment on the kvmalloc() failure case
  It won't fail now, but at the cost of high latency if memory pressure
  is high.

- Update the comment on the performance when memory pressure is high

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
index b05fc297ebea..ee9be6964a89 100644
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -3918,6 +3918,91 @@ static noinline int setup_leaf_for_split(struct btrfs_trans_handle *trans,
 	return ret;
 }
 
+#define MEMSWAP_CHUNK	(64)
+
+static void memswap_extent_buffer(struct extent_buffer *eb,
+				  unsigned long a_offset, unsigned long b_offset,
+				  unsigned long len)
+{
+
+	while (len) {
+		u8 buf[MEMSWAP_CHUNK];
+		const unsigned long cur = min_t(unsigned long, len,
+						MEMSWAP_CHUNK);
+
+		read_extent_buffer(eb, buf, a_offset, cur);
+		memcpy_extent_buffer(eb, a_offset, b_offset, cur);
+		write_extent_buffer(eb, buf, b_offset, cur);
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
+			u8 buf[MEMSWAP_CHUNK];
+
+			read_extent_buffer(eb, buf, offset, left);
+			memmove_extent_buffer(eb, offset, offset + left, right);
+			write_extent_buffer(eb, buf, offset + right, left);
+			return;
+		}
+		/* The same optimization for tiny right part. */
+		if (right <= MEMSWAP_CHUNK) {
+			u8 buf[MEMSWAP_CHUNK];
+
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

