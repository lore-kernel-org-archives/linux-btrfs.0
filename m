Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370120;
	b=KGMlZACtmYMP8ijS9dqqrMUZKf/5YiQ3Ue3KR1iGzPJj/G7+FUrEvJ6hcWpOl6boKxDH
	 Bj1wTUl40pMTO4HI2K+TTFCrJVBvbEK1t+U7x5wuHn/PERVQoa3j86XPZ3juxhMNZ/b5s
	 bczmIS/gXJyIR6Cv4H/tOrw92qDUKMHRU66HM0cPOJ1WKAjr5545XSsqIk4sp8/VqQRoH
	 pGsCdurBT9kTHbrELPNewsFZRNU2vy8pzumI2HFYd8CUGJM+Mo9xFxcJlhHhc/oAJjUCK
	 434EOW+r+ycFUmEUMqSDvQLljmRc3hcPdIkpi/YQK3RMNl1j2hjEaUKQqHE80lRyL6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370120;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=zSDoyDt+dvada5nVw0OiipNCa6SfCCp/wE6Gs+a4jkM=;
	b=dB9/jrPgHI/ZMF9BLEM6PrsNJU8VEsTPTvH4jAnIDHSdlSyTuBHPVUHNvx8VFYTB0Vqj
	 uVcAXlq5UvAJblrpVIHCoEsE1C8yNcCgnd6CKiKbNnlymuk80Yk5SVkoEY4oeT89a/0zo
	 IxshBzrawVZzsYs9sxKCtUhcIp830D+PgTgO/E9hNk9nPDsKbK6Z064O3uZl9yhqm4Tf/
	 5gIH3ZmJCTQ3uuk01nFwThy3wH0p++yLxqKf0DtGLj3VK9saSnVbOV+2ohBhvezVoSnmk
	 Ml0nExYzv3jYhSgrCfzBtdV5nHclpfnJYY4kE93SGjM+InUxt+VYXdnU8JMwonwWPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ui3tEBKX;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cIMjhF9g;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60897606A338
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 07:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60897606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ui3tEBKX;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cIMjhF9g
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1BA9C34AEC
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 07:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796370117; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=zSDoyDt+dvada5nVw0OiipNCa6SfCCp/wE6Gs+a4jkM=;
	b=ui3tEBKXOCp9FiLYit/O+Eylcp9odSwnbhQDXVOsf9DShd/MPVs48lLXMn/TE1lDeGX6qC
	LiHzc8RorGDTisR6E8CUFgP+O18V8GLKy4EVrOyRfHo9aYlRIJLwgXbCgkN0oKZx8w+TsI
	l2j+/nXyzX528yAfluTK4F2zTLGkifs=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=cIMjhF9g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796370116; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=zSDoyDt+dvada5nVw0OiipNCa6SfCCp/wE6Gs+a4jkM=;
	b=cIMjhF9gyt3qTvEc6x0SpyQKLDTL1e0cWdoW3NQO5h26XxZXp7aO7p16uAkbOVek2m2jHQ
	aZfnscHyOKXJADIIIOgaxdOf/XjbdAVU+NhWM3gLlhhx4BDQqvpzFPRuYPBg8PyEbIMWg3
	JbzQiacdvkPdYwcXX9WEVuExvELrD9E=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E94681352B
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 07:41:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id bKBtEMJuEmv+JQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 07:41:54 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: avoid memory allocation in split_item()
Date: Fri,  4 Dec 2026 18:11:32 +1030
Message-ID: <e3df0bc4d5311427d30cecb8985fd30afc741c76.1796370063.git.wqu@suse.com>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 1BA9C34AEC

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

- Punch 64K holes for half of the above random 64K extents
  This part will trigger split_item(), and use bpftrace to measure the
  runtime.

The unit is micro seconds, average runtime for around 4K calls.

                            baseline            patched
x86_64 (4K ps 4K bs)        1.14                11.1
arm64 (64K ps 4K bs)        1.86                3.23

So indeed for x86_64, it has a more obvious cost. But still acceptable
IMHO.
For arm64, it can fully benefit from the eb->addr optimization, thus the
cost is much smaller.

Furthermore, considering that the runtime of split_item() is also
depending on the kvmalloc(), the new method should be way more reliable
when the system is under high memory pressure.

Thus I still believe the trade-off is acceptable.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/ctree.c | 107 +++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 89 insertions(+), 18 deletions(-)

diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
index b05fc297ebea..84a9589d6ad1 100644
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -8,6 +8,7 @@
 #include <linux/rbtree.h>
 #include <linux/mm.h>
 #include <linux/error-injection.h>
+#include <linux/min_heap.h>
 #include "messages.h"
 #include "ctree.h"
 #include "disk-io.h"
@@ -3918,6 +3919,76 @@ static noinline int setup_leaf_for_split(struct btrfs_trans_handle *trans,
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
+	/* swap_bytes() can not handle a zero length. */
+	if (eb->addr && len)
+		return swap_bytes(eb->addr + a_offset, eb->addr + b_offset, len);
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
+	/* The whole range must be inside @eb, u64 so the sum can't overflow. */
+	ASSERT((u64)offset + left + right <= eb->len,
+	       "offset=%u left=%u right=%u eb->len=%u",
+	       offset, left, right, eb->len);
+
+	while (left && right) {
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
@@ -3925,7 +3996,6 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 {
 	struct extent_buffer *leaf;
 	int orig_slot, slot;
-	char *buf;
 	u32 nritems;
 	u32 item_size;
 	u32 orig_offset;
@@ -3943,13 +4013,6 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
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
@@ -3969,19 +4032,27 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 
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

