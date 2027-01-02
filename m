Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864940;
	b=w90Ck7wltiKVQo8ubaN5ag39s6/4Lj1+5nYBh64c86YtCjFYH52kQzUUTT4nz6aBz0fs
	 eBYceDosHldT5FbhvG0YcBPfCLK3ZozojJT2iVBn/bQAeVa9g3EVTzTC3Fdr1JYndr6Mb
	 lHJErL1K5B76pIreoj+LnLelVHKj0GHhExjkSDoV6nGScXlHdJ50T4B2aorYWDJhmeY5q
	 4vZzLx0zp58hS25PmjoVgdlQQtqczzpY7HE2eKkA/v8dPvTqAL4DbfAKBZQKZsA5JzTyc
	 vaNjrq8XwccN5zRtSEZNhf83aXQgIcRNqLsuddlRhZ+e4sBd1AKugYDTmIAcy3qcRtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NcN05qYfqixiFPWwFcUPYi/CWPUWVeNTZOpkqpfDK+4=;
	b=BzdZPc5qznbBdZYdK5SkjH6+mtHo0xFSAX/knIWwc60Qm022isJ2dfaN+fa8M+/Cz+s1
	 0oZeznqdnUg8Ro3OrgyIC+9NETCJ7eSOyIC4p6jWNW751OHf60CG9hJP4WOZS12hezXuV
	 j/b9RgATmg+fkyDRa90P0QIiAqWGDU7xLaZpZzaOqqqYpCioFKQ4A0cagt0Apv51V7dLt
	 T7CM/xmN+DwfcJ0EXRAkLa/QVl0KQhkXTp6hIH4jop2f3lkEvvv0NEbk+ga4oibLmNUc4
	 fMhSFgcAn0mz1B7XxhwV95JNuDuadvU1jkMMh6FZ4mnffq1zzsy6LpFkppLThR4S9QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3FZdr+w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970A1606A31F;
	Sat,  2 Jan 2027 04:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3FZdr+w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864940;
	b=gs8+uPkzeFITo1UXZOUDS5HPtqaR6ber1DyStNGExmDn4RBJMDUPIQhAzvbv2m1AE+qf
	 ucRs2OfWGK6TXBZy7ISGuipTdmAR9td5QkOqsA3glom/vQa7xARtGNpV/XfvKwADMZTuA
	 R5DLxNgFn6KU3+gye82BjEcvxTxbl3/WK/gveIcxzEI6ZNOsOakeNXDLoi5orsvVKl2b4
	 A1ao3UlJOEEGZy2E3c+ectcjTUYnLaA1/YKDCfeCyHYpaBF2M0qo5rkJulG6ct4LELjN7
	 xN4s7bAIlHICGSVcvCAVZtGMpcDmNHoQWkGmEhcxarYKrUh17L8KhbsBkK4Pe8FC+Ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=NcN05qYfqixiFPWwFcUPYi/CWPUWVeNTZOpkqpfDK+4=;
	b=QJnjBwIcTmq78doLpYvR483SmTfErXl1PHEcTgO/0wpxkqYyMsWyK5zY1yA31RtJjcsg
	 3jaVu2Sdi0ululHPr2cb5shjwKS69QcYp9Bhqwt927deheP5T0oRKETWuIntAmQ/xI/k6
	 K3n3kgvcLbjSZYdNS0dX+PZC1USx2Y51mZGN1QWXux4N/Hq+cGAocIFKKyOxs8gW0yFL6
	 V4dpVJyvTVZZ7UbJ1j1K7x+50Iwb0fHvbtJEEv7IE8yj+kNK8G2tBu7Rn86JVNMS8p0uK
	 vB7JcXa3AFO8u7ekKKuRlnhnsqTfonSqmlFzuQRIalET6gSAoVYOhdDoDS6NmLk4+pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF4391F000CA;
	Sat,  2 Jan 2027 04:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864940;
	bh=NcN05qYfqixiFPWwFcUPYi/CWPUWVeNTZOpkqpfDK+4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=C3FZdr+wHOrfk5hzRABDfNwgOi53SXZe6UlZVlmY2mYrNH+PR/5s+JM5OZZo35Jpo
	 simGK1xVCbrOOXwHXA4hbQwdrVHeJSgNT9RrD5r4hLi7oYR+5ZxpGoFXTRSsjjkfTs
	 bVbhLJQ4TPHaVhPWVO6VOcl4VU5QGmGpV50E+2YeS1ptX92TN4pjq3Pmi+i5mfniyd
	 ZySqQXfeIGLpy7T9rjbOclfv8jgzATjAxO31qBqVrDfbrYQ3wzhbJYzojvohClakbS
	 RSfbTRXxVJX3Hkn7cxdNSF8YRcQcQlMTwE54uikb6lAgtQbUT9bqlejfrWYyxa31Pu
	 k6XKAF6xWluoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CC0D59441;
	Sat,  2 Jan 2027 04:42:19 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:42:20 -0600
Subject: [PATCH v2] btrfs: tree-log: avoid O(n^2) ordered extent scan in
 log_extent_csums()
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-btrfs-log-csums-cursor-v2-1-4a43204c7876@gmail.com>
X-B4-Tracking: v=1; b=H4sIACuAOGsC/x3MMQqAMAxA0atIZgO1DkWvIg61jRpQK4mKIN7d4
 viG/x9QEiaFtnhA6GLltGXYsoAw+20i5JgN1lhnKlPhcMiouKQJg56rYjhFk2AzeGpcdHX0EXK
 8C418/+Ouf98PtClqomgAAAA=
To: fdmanana@suse.com, dsterba@suse.com
Cc: linux-kernel@vger.kernel.org, mason@kernel.org, 
 linux-btrfs@vger.kernel.org, Josef Bacik <josef@bacik.io>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864939; l=4706;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=stRQZyr3MKUeU14Grsw9rfPmq35rtXybKmWwF/xPcFw=;
 b=C09xMRc9kejlIsvR3hPb/f/D0AXhqwbP2K0wTz+iwsZ1gNfrSOedVCW3RjSXk5P5Tg0yklYkh
 xlbgOUIWLASB9tXhIZgFKnSUVmJQ//jdvXESM6uufIE6/GQlPgB8q0W
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

On the fast-fsync path, btrfs_get_ordered_extents_for_logging() builds
ctx->ordered_extents from inode->ordered_tree in strictly ascending,
non-overlapping file_offset order, and btrfs_log_changed_extents() sorts
the collected extent_maps (up to SZ_16K) in ascending em->start order
via list_sort(..., extent_cmp).

Despite both lists being sorted in ascending file-offset order,
log_extent_csums() restarts list_for_each_entry() from the head of
ctx->ordered_extents for every extent_map, resulting in O(N * M)
traversal when many ordered extents are pending during fast fsync.

Maintain a two-pointer cursor across calls from
btrfs_log_changed_extents() -> log_one_extent() -> log_extent_csums(),
advancing the cursor past entries with ordered_end <= em->start so each
ordered extent is skipped at most once (O(N + M) total). Entries
spanning past em_end remain at the cursor for subsequent extent_maps,
and ctx->ordered_extents itself is left intact for post-loop cleanup.

Compiled with W=1 (0 warnings) and boot-tested on Linux 7.4.0 x86_64 KVM
with Btrfs fast-fsync stress tests and CONFIG_PROVE_LOCKING=y (0
warnings).

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
Changes since v1:
- Resend via b4 to prevent Gmail line-wrapping of diff hunk headers.
- Drop obsolete clm@fb.com Cc (replaced with mason@kernel.org).
---
 fs/btrfs/tree-log.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a27fbee6c..0fd77a95a 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5090,7 +5090,8 @@ static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
 			    const struct extent_map *em,
-			    struct btrfs_log_ctx *ctx)
+			    struct btrfs_log_ctx *ctx,
+			    struct list_head **ordered_cur)
 {
 	struct btrfs_ordered_extent *ordered;
 	const u64 em_end = btrfs_extent_map_end(em);
@@ -5105,12 +5106,19 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 	    em->disk_bytenr == EXTENT_MAP_HOLE)
 		return 0;
 
-	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
+	if (*ordered_cur == &ctx->ordered_extents)
+		goto out_csum_root;
+
+	ordered = list_entry(*ordered_cur, struct btrfs_ordered_extent,
+			     log_list);
+	list_for_each_entry_from(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
 		int ret;
 
-		if (ordered_end <= mod_start)
+		if (ordered_end <= em->start) {
+			*ordered_cur = ordered->log_list.next;
 			continue;
+		}
 		if (em_end <= ordered->file_offset)
 			break;
 
@@ -5144,6 +5152,7 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 		mod_start = ordered_end;
 	}
 
+out_csum_root:
 	/* If we're compressed we have to save the entire range of csums. */
 	if (btrfs_extent_map_is_compressed(em)) {
 		ASSERT(mod_start == em->start);
@@ -5161,7 +5170,8 @@ static int log_one_extent(struct btrfs_trans_handle *trans,
 			  struct btrfs_inode *inode,
 			  const struct extent_map *em,
 			  struct btrfs_path *path,
-			  struct btrfs_log_ctx *ctx)
+			  struct btrfs_log_ctx *ctx,
+			  struct list_head **ordered_cur)
 {
 	struct btrfs_drop_extents_args drop_args = { 0 };
 	struct btrfs_root *log = inode->root->log_root;
@@ -5198,7 +5208,7 @@ static int log_one_extent(struct btrfs_trans_handle *trans,
 	btrfs_set_stack_file_extent_ram_bytes(&fi, em->ram_bytes);
 	btrfs_set_stack_file_extent_compression(&fi, compress_type);
 
-	ret = log_extent_csums(trans, inode, em, ctx);
+	ret = log_extent_csums(trans, inode, em, ctx, ordered_cur);
 	if (ret)
 		return ret;
 
@@ -5387,6 +5397,7 @@ static int btrfs_log_changed_extents(struct btrfs_trans_handle *trans,
 {
 	struct btrfs_ordered_extent *ordered;
 	struct btrfs_ordered_extent *tmp;
+	struct list_head *ordered_cur = ctx->ordered_extents.next;
 	struct extent_map *em, *n;
 	LIST_HEAD(extents);
 	struct extent_map_tree *tree = &inode->extent_tree;
@@ -5442,7 +5453,7 @@ static int btrfs_log_changed_extents(struct btrfs_trans_handle *trans,
 
 		write_unlock(&tree->lock);
 
-		ret = log_one_extent(trans, inode, em, path, ctx);
+		ret = log_one_extent(trans, inode, em, path, ctx, &ordered_cur);
 		write_lock(&tree->lock);
 		btrfs_clear_em_logging(inode, em);
 		btrfs_free_extent_map(em);

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-btrfs-log-csums-cursor-9bae97d73dad

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


