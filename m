Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388331;
	b=aBiX1Ibur1ukdEhoO/G3E97LcidqsJhPcuidqEi1LFpQStxmrbTMLkxHQluJWyxTVPfK
	 /BGTfYjivQG/XwLED2ZiJMmpUiUEPL4HQRYltgwuL6MJo8aShzndCCce9vuoizGCQpfOo
	 Gko9k3cqrjeloHmVnFikGWs44lBS/2WzLe1l70LZvI4EbmB1NtXw/C+xHYQ1KcY6WA6wo
	 8pLj90zlUlL6h+/yJVa6piDGif9u3gxt2H/TL1bjRV7cvvHsSp/RWmJvcHbCHMyQqKf73
	 Tm0ko8k2OxU4tnWKs9d2TTIgqRYOwcJfXLo6AUBPipvMq4+de5Q9BYlHrlBBQOzfpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SToNC0tem51hdtLpdyj9h68GkKLFyYTQNZdOcu72F+w=;
	b=Ig8n+mOqCnNUPgkv9Ju8gv2zzAYJHq77TMcxORD8RXW1E1xuqlOxnemQjM1+/PSGNSvy
	 TZW/V1zu85/iS1bbW2EoK0XT9kX34LOv82eAuf0Bear/dPzfukrMJ46wq9S3Znu/6rm7V
	 qT1DuKPKaWM4RBe9M/L+iMOUuXca2Pzi3vm5OSh7en6jpIFjAxWU7oxPDLn+6ysUOqukG
	 8m79s60fhEvAnM5Zy2SJuyKSCzWqPd4XztbqBbQG7nVWhrTyB5pgRtxqiSD6yJS5nw89u
	 IJpxGreev3Dh9BfpGUNbFGJgkG3gLH7YXmK/8wI0XWwDWUyHLZEq7HADi3rUlkyIhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4BzsGZh;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D972D606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D972D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4BzsGZh
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso31622515ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388330; x=1798993130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SToNC0tem51hdtLpdyj9h68GkKLFyYTQNZdOcu72F+w=;
        b=S4BzsGZhwujIPOUvG1h7PfqcrCuP8XE0+qjFCXTq43jlb8k1126f66KN8CiAwYMBBG
         Ti21gc2omOHi39h9QrRnE6XywvtRugQm6eKco5i6v/K9OGtX431IDfx4E0Qw/QxrBl15
         0j2Nxlj+GVWqRMgTNtXvy9YAW/tQBs5HOQu+ZFbLuouWAeCDndwshMPNYEQWdyMQqMkN
         hycrhaBh0zPorFeM8A12CZej+4GEmuYrM/33Zg6HxHIyADV/dIIP+/PRyub+Wy+lVvdX
         3gVp6dSpcEfSJYVBZY465YWlqKYHOBfGxcl5lmIjdOKxZB5MEeWa7QbTcl2N90gF5uCq
         0//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388330; x=1798993130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SToNC0tem51hdtLpdyj9h68GkKLFyYTQNZdOcu72F+w=;
        b=FtfMvx3enHox8eCX9QKXrTRAq/2tHyKLHI0s/Eq1vawDxdYU/KhH4o373ftCI4u6TA
         6FoUAT8zDW9pG455kL9xIVdJmFA/DxBYZf9EPyTNCl114lqgqzy8N8xIfRpUBrfRSk22
         FIVjdJ4/3uTSrW/JRiCUy5VNY6zqSkluk29m5b83V0swVZwX/gLVPh82rEI4l37bKn7o
         zEemvDcGS2vrhQ7zhx8Tceftiyx6ud4U/6zsUXL12MLjKhWHsoq02nXcXUIZK2G9b0Q3
         8iz+GadQ+rhCpC/byLad8xVabSszKG1EjXvZHqavH2pJ7cR+Ozkma/+2G51WIX207y9u
         a26w==
X-Gm-Message-State: AB4q+uFPixv38EST5JPuEk4QmXkCtvk/qbViKepMa0g/T4qAbkFktE2F
	+gAScU7ilCxyYFAxsGbkI+Kl2tt0kTiekQ6QQAl2446PoT6+zyrWGtTD3xene6P+
X-Gm-Gg: AZFdTZeBuQXKrKBBjU/DdipfVlGbkWA9pcVEv2jnaM88tpNppEv4plc5XuwejdiXcqX
	anVqESOR2PF0a/pij3Wan8lNSi8+Z50OOSBCXzrvuog3RiTguRa8jwk8nosEYgPgG3oiKSIbLHJ
	iEK5fDfFNz63ozJZH5cejTg95lU4tCt7AgylQbxHERrmnKwwJw1uUTiW5YBhyd4kUhuEEoAA5Wi
	JcGnuMMX8hUXu6IrFP75I2yov5MHLsA3lOHMx2DsK3Pi5GaC0SkIDTb8KtsDueNqZdA3s8W6Z6r
	OzojJZiuL5unMYnSJKvNkFSYYt4gHA5PDl+fkeJoXCrCmMJG4Z1vdJ2JWVSRwTCHUrKzCnvErGa
	qUiIl8iB1HiPKU78dgHHgVtzj8hfCZYknl71CK+X4RrV36BjMZZCp4bsyjiKkHTLxxaogLhYCGb
	hY9WzyzP0XJzW+nQuw6otlTQeAmOZk5+j7+Tuv5c5k/B40DmmbyK4lMXWisviBp4GhOvmnJR10J
	2vfsNV3ZMe2AUkW+tFOpafEktSEt+UidmdP3RhEb/WZg2XQ+TmBsC9lj72QZFTXbvCq+5PTDbHD
	o0ZWKzYt/cLbBiUfi7d01cY1CxkPqeuVtzfJw6U4wwTKBW8wl5YwFz5v2w==
X-Received: by 2002:a17:903:228e:b0:2f0:3d6d:a089 with SMTP id d9443c01a7336-2f7720fd508mr140360925ad.1.1798388329814;
        Sun, 27 Dec 2026 08:18:49 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f58d8ad179sm165619275ad.67.2026.12.27.08.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:18:49 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v2] btrfs: fix qgroup reserved space underflow race
Date: Sun, 27 Dec 2026 21:18:43 +0500
Message-ID: <20261227161843.23146-1-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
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

qgroup_reserve_data() sets EXTENT_QGROUP_RESERVED on the range before
it adds the newly reserved bytes to the qgroup reserved counter. The
paths that free reserved space clear the bits before subtracting the
bytes from the counter.

A buffered write reserves space in copy_one_range() before it locks
the folio and the extent. Writeback of an earlier write on the same
range can finish in between, clear the bits and free the reservation;
the write then dirties the folio with no reservation. The next write
sets the bits again, and writeback that completes the range before
the counter update clears them and frees bytes that were never added.
On CONFIG_BTRFS_DEBUG kernels this triggers the qgroup data reserved
space underflow warning, and the reservation stays leaked until
unmount reports "qgroup reserved space leaked".

Use a per-inode mutex, qgroup_rsv_lock, for the bit and counter
updates. qgroup_reserve_data() counts the missing bytes, reserves
them, then sets the bits under the lock, so a concurrent qgroup free
or release cannot clear uncharged bits and a partly reserved range is
only charged for the missing bytes. The bits changed are checked
against the pre-scan count with WARN_ON_ONCE. The disabled-mode clear
in __btrfs_qgroup_release_data() also takes the lock. Since
reservation failures now happen before bits are set,
qgroup_unreserve_range() is removed.

qgroup_free_reserved_data() clears and releases each recorded range
under its own lock hold instead of holding the lock across the whole
changeset. Per-entry accounting also fixes the error path: bytes
cleared before a failure are now subtracted instead of being lost.

Propagate the write nowait flag to btrfs_qgroup_reserve_data() and
btrfs_check_data_free_space(). NOWAIT reservations use mutex_trylock()
and return -EAGAIN on contention, and return -EDQUOT without calling
try_flush_qgroup(). DIO NOCOW/PREALLOC writes that did not reserve
qgroup space, including NOWAIT writes and split ordered extents, skip
btrfs_qgroup_free_data() instead of taking the lock.

The reserve path still holds the mutex across the pre-scan and bit
update, and the per-entry clear/bit-set helpers can still allocate
extent state under it. Buffered RWF_NOWAIT teardown still uses
mutex_lock(), and NOWAIT allocations can still sleep. The separate
unlocked window in copy_one_range(), the pre-existing unlocked
EXTENT_CLEAR_ALL_BITS clears, quota mode transition races, and the
unlocked destroy leak check are left for follow-ups.

Fixes: 524725537023 ("btrfs: qgroup: Introduce btrfs_qgroup_reserve_data function")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261223171714.1737730-1-cucdylandeng@gmail.com/
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
Changes in v2:
 - Charge the qgroup before setting EXTENT_QGROUP_RESERVED, counting
   only the missing bytes, so a concurrent release cannot clear bits
   that were not accounted yet.
 - Clear and release each recorded range under its own lock hold in
   qgroup_free_reserved_data(), also fixing the error path.
 - Take qgroup_rsv_lock for the disabled-mode clear.
 - Propagate nowait to qgroup reservations, use mutex_trylock() and
   return -EDQUOT without calling try_flush_qgroup(); skip the qgroup
   free on DIO NOCOW/PREALLOC paths that did not reserve space.
 - Document the remaining limitations in the commit message.

 fs/btrfs/btrfs_inode.h    |   3 +
 fs/btrfs/delalloc-space.c |   6 +-
 fs/btrfs/delalloc-space.h |   2 +-
 fs/btrfs/direct-io.c      |   5 +-
 fs/btrfs/file.c           |   9 +-
 fs/btrfs/inode.c          |  14 +--
 fs/btrfs/ordered-data.c   |  30 ++++--
 fs/btrfs/ordered-data.h   |   3 +-
 fs/btrfs/qgroup.c         | 222 +++++++++++++++++++++-----------------
 fs/btrfs/qgroup.h         |   3 +-
 10 files changed, 172 insertions(+), 125 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 289d29a25915..dc20e39f9487 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -176,6 +176,9 @@ struct btrfs_inode {
 	/* held while logging the inode in tree-log.c */
 	struct mutex log_mutex;
 
+	/* serializes qgroup reserved space accounting with extent bits */
+	struct mutex qgroup_rsv_lock;
+
 	/*
 	 * Counters to keep track of the number of extent item's we may use due
 	 * to delalloc and such.  outstanding_extents is the number of extent
diff --git a/fs/btrfs/delalloc-space.c b/fs/btrfs/delalloc-space.c
index 77781852e417..0e44f9253f3e 100644
--- a/fs/btrfs/delalloc-space.c
+++ b/fs/btrfs/delalloc-space.c
@@ -140,7 +140,7 @@ int btrfs_alloc_data_chunk_ondemand(const struct btrfs_inode *inode, u64 bytes)
 
 int btrfs_check_data_free_space(struct btrfs_inode *inode,
 				struct extent_changeset **reserved, u64 start,
-				u64 len, bool noflush)
+				u64 len, bool noflush, bool nowait)
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	enum btrfs_reserve_flush_enum flush = BTRFS_RESERVE_FLUSH_DATA;
@@ -159,7 +159,7 @@ int btrfs_check_data_free_space(struct btrfs_inode *inode,
 		return ret;
 
 	/* Use new btrfs_qgroup_reserve_data to reserve precious data space. */
-	ret = btrfs_qgroup_reserve_data(inode, reserved, start, len);
+	ret = btrfs_qgroup_reserve_data(inode, reserved, start, len, nowait);
 	if (ret < 0) {
 		btrfs_free_reserved_data_space_noquota(inode, len);
 		extent_changeset_free(*reserved);
@@ -495,7 +495,7 @@ int btrfs_delalloc_reserve_space(struct btrfs_inode *inode,
 {
 	int ret;
 
-	ret = btrfs_check_data_free_space(inode, reserved, start, len, false);
+	ret = btrfs_check_data_free_space(inode, reserved, start, len, false, false);
 	if (ret < 0)
 		return ret;
 	ret = btrfs_delalloc_reserve_metadata(inode, len, len, false);
diff --git a/fs/btrfs/delalloc-space.h b/fs/btrfs/delalloc-space.h
index 6119c0d3f883..6ecd10e4ef0c 100644
--- a/fs/btrfs/delalloc-space.h
+++ b/fs/btrfs/delalloc-space.h
@@ -12,7 +12,7 @@ struct btrfs_fs_info;
 int btrfs_alloc_data_chunk_ondemand(const struct btrfs_inode *inode, u64 bytes);
 int btrfs_check_data_free_space(struct btrfs_inode *inode,
 			struct extent_changeset **reserved, u64 start, u64 len,
-			bool noflush);
+			bool noflush, bool nowait);
 void btrfs_free_reserved_data_space(struct btrfs_inode *inode,
 			struct extent_changeset *reserved, u64 start, u64 len);
 void btrfs_delalloc_release_space(struct btrfs_inode *inode,
diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index ca0311e352a5..11712d857e0e 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -157,7 +157,8 @@ static struct extent_map *btrfs_create_dio_extent(struct btrfs_inode *inode,
 
 	ordered = btrfs_alloc_ordered_extent(inode, start, file_extent,
 					     (1U << type) |
-					     (1U << BTRFS_ORDERED_DIRECT));
+					     (1U << BTRFS_ORDERED_DIRECT),
+					     dio_data->data_space_reserved);
 	if (IS_ERR(ordered)) {
 		if (em) {
 			btrfs_free_extent_map(em);
@@ -457,7 +458,7 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 	if (write && !(flags & IOMAP_NOWAIT)) {
 		ret = btrfs_check_data_free_space(BTRFS_I(inode),
 						  &dio_data->data_reserved,
-						  start, data_alloc_len, false);
+						  start, data_alloc_len, false, false);
 		if (!ret)
 			dio_data->data_space_reserved = true;
 		else if (!(BTRFS_I(inode)->flags &
diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 7dd2a7c9a471..238e9d8dbe26 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1123,7 +1123,8 @@ static ssize_t reserve_space(struct btrfs_inode *inode,
 	size_t reserve_bytes;
 	int ret;
 
-	ret = btrfs_check_data_free_space(inode, data_reserved, start, *len, nowait);
+	ret = btrfs_check_data_free_space(inode, data_reserved, start, *len,
+					  nowait, nowait);
 	if (ret < 0) {
 		int can_nocow;
 
@@ -1908,7 +1909,7 @@ static vm_fault_t btrfs_page_mkwrite(struct vm_fault *vmf)
 	 * being processed by btrfs_page_mkwrite() function.
 	 */
 	ret = btrfs_check_data_free_space(inode, &data_reserved, page_start,
-					  reserved_space, false);
+					  reserved_space, false, false);
 	if (ret < 0) {
 		size_t write_bytes = reserved_space;
 
@@ -3106,7 +3107,7 @@ static int btrfs_zero_range(struct inode *inode,
 		btrfs_punch_hole_lock_range(inode, lockstart, lockend,
 					    &cached_state);
 		ret = btrfs_qgroup_reserve_data(BTRFS_I(inode), &data_reserved,
-						alloc_start, bytes_to_reserve);
+						alloc_start, bytes_to_reserve, false);
 		if (ret) {
 			btrfs_unlock_extent(&BTRFS_I(inode)->io_tree, lockstart,
 					    lockend, &cached_state);
@@ -3264,7 +3265,7 @@ static long btrfs_fallocate(struct file *file, int mode,
 				break;
 			}
 			ret = btrfs_qgroup_reserve_data(BTRFS_I(inode),
-					&data_reserved, cur_offset, range_len);
+					&data_reserved, cur_offset, range_len, false);
 			if (ret < 0) {
 				btrfs_free_extent_map(em);
 				break;
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..267a98a5b492 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1091,7 +1091,7 @@ static void submit_one_async_extent(struct async_chunk *async_chunk,
 	btrfs_free_extent_map(em);
 
 	ordered = btrfs_alloc_ordered_extent(inode, start, &file_extent,
-					     1U << BTRFS_ORDERED_COMPRESSED);
+					     1U << BTRFS_ORDERED_COMPRESSED, true);
 	if (IS_ERR(ordered)) {
 		btrfs_drop_extent_map_range(inode, start, end, false);
 		ret = PTR_ERR(ordered);
@@ -1236,7 +1236,7 @@ static int cow_one_range(struct btrfs_inode *inode, struct folio *locked_folio,
 	btrfs_free_extent_map(em);
 
 	ordered = btrfs_alloc_ordered_extent(inode, file_offset, &file_extent,
-					     1U << BTRFS_ORDERED_REGULAR);
+					     1U << BTRFS_ORDERED_REGULAR, true);
 	if (IS_ERR(ordered)) {
 		btrfs_drop_extent_map_range(inode, file_offset, cur_end, false);
 		ret = PTR_ERR(ordered);
@@ -1934,7 +1934,7 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 	ordered = btrfs_alloc_ordered_extent(inode, file_pos, &nocow_args->file_extent,
 					     is_prealloc
 					     ? (1U << BTRFS_ORDERED_PREALLOC)
-					     : (1U << BTRFS_ORDERED_NOCOW));
+					     : (1U << BTRFS_ORDERED_NOCOW), true);
 	if (IS_ERR(ordered)) {
 		if (is_prealloc)
 			btrfs_drop_extent_map_range(inode, file_pos, end, false);
@@ -5112,7 +5112,7 @@ int btrfs_truncate_block(struct btrfs_inode *inode, u64 offset, u64 start, u64 e
 	block_end = block_start + blocksize - 1;
 
 	ret = btrfs_check_data_free_space(inode, &data_reserved, block_start,
-					  blocksize, false);
+					  blocksize, false, false);
 	if (ret < 0) {
 		size_t write_bytes = blocksize;
 
@@ -8122,6 +8122,7 @@ struct inode *btrfs_alloc_inode(struct super_block *sb)
 	ei->file_extent_tree = NULL;
 
 	mutex_init(&ei->log_mutex);
+	mutex_init(&ei->qgroup_rsv_lock);
 	spin_lock_init(&ei->ordered_tree_lock);
 	ei->ordered_tree = RB_ROOT;
 	ei->ordered_tree_last = NULL;
@@ -10067,7 +10068,8 @@ ssize_t btrfs_do_encoded_write(struct kiocb *iocb, struct iov_iter *from,
 	ret = btrfs_alloc_data_chunk_ondemand(inode, disk_num_bytes);
 	if (ret)
 		goto out_unlock;
-	ret = btrfs_qgroup_reserve_data(inode, &data_reserved, start, num_bytes);
+	ret = btrfs_qgroup_reserve_data(inode, &data_reserved, start, num_bytes,
+					false);
 	if (ret)
 		goto out_free_data_space;
 	ret = btrfs_delalloc_reserve_metadata(inode, num_bytes, disk_num_bytes,
@@ -10111,7 +10113,7 @@ ssize_t btrfs_do_encoded_write(struct kiocb *iocb, struct iov_iter *from,
 
 	ordered = btrfs_alloc_ordered_extent(inode, start, &file_extent,
 				       (1U << BTRFS_ORDERED_ENCODED) |
-				       (1U << BTRFS_ORDERED_COMPRESSED));
+				       (1U << BTRFS_ORDERED_COMPRESSED), true);
 	if (IS_ERR(ordered)) {
 		btrfs_drop_extent_map_range(inode, start, end, false);
 		ret = PTR_ERR(ordered);
diff --git a/fs/btrfs/ordered-data.c b/fs/btrfs/ordered-data.c
index ec8ca1ee7967..87b8eb3aaf45 100644
--- a/fs/btrfs/ordered-data.c
+++ b/fs/btrfs/ordered-data.c
@@ -148,7 +148,8 @@ static inline struct rb_node *ordered_tree_search(struct btrfs_inode *inode,
 static struct btrfs_ordered_extent *alloc_ordered_extent(
 			struct btrfs_inode *inode, u64 file_offset, u64 num_bytes,
 			u64 ram_bytes, u64 disk_bytenr, u64 disk_num_bytes,
-			u64 offset, unsigned long flags, int compress_type)
+			u64 offset, unsigned long flags, int compress_type,
+			bool qgroup_reserved)
 {
 	struct btrfs_ordered_extent *entry;
 	int ret;
@@ -177,11 +178,21 @@ static struct btrfs_ordered_extent *alloc_ordered_extent(
 	 * the qgroup reserved amount in the ordered extent, so that later after
 	 * completing the ordered extent, when running the data delayed ref it
 	 * creates, we free the reserved data with btrfs_qgroup_free_refroot().
+	 *
+	 * For a NOCOW write that did not reserve qgroup space (NOWAIT DIO, or a
+	 * split of an already accounted ordered extent), skip the free so that
+	 * NOWAIT paths do not take the qgroup reservation lock.
 	 */
-	if (is_nocow)
-		ret = btrfs_qgroup_free_data(inode, NULL, file_offset, num_bytes, &qgroup_rsv);
-	else
-		ret = btrfs_qgroup_release_data(inode, file_offset, num_bytes, &qgroup_rsv);
+	if (is_nocow) {
+		if (qgroup_reserved)
+			ret = btrfs_qgroup_free_data(inode, NULL, file_offset,
+						     num_bytes, &qgroup_rsv);
+		else
+			ret = 0;
+	} else {
+		ret = btrfs_qgroup_release_data(inode, file_offset, num_bytes,
+						&qgroup_rsv);
+	}
 
 	if (ret < 0)
 		return ERR_PTR(ret);
@@ -299,7 +310,8 @@ static void insert_ordered_extent(struct btrfs_ordered_extent *entry)
  */
 struct btrfs_ordered_extent *btrfs_alloc_ordered_extent(
 			struct btrfs_inode *inode, u64 file_offset,
-			const struct btrfs_file_extent *file_extent, unsigned long flags)
+			const struct btrfs_file_extent *file_extent, unsigned long flags,
+			bool qgroup_reserved)
 {
 	struct btrfs_ordered_extent *entry;
 
@@ -323,7 +335,7 @@ struct btrfs_ordered_extent *btrfs_alloc_ordered_extent(
 					     file_extent->num_bytes,
 					     file_extent->disk_bytenr + file_extent->offset,
 					     file_extent->num_bytes, 0, flags,
-					     file_extent->compression);
+					     file_extent->compression, qgroup_reserved);
 	} else {
 		entry = alloc_ordered_extent(inode, file_offset,
 					     file_extent->num_bytes,
@@ -331,7 +343,7 @@ struct btrfs_ordered_extent *btrfs_alloc_ordered_extent(
 					     file_extent->disk_bytenr,
 					     file_extent->disk_num_bytes,
 					     file_extent->offset, flags,
-					     file_extent->compression);
+					     file_extent->compression, qgroup_reserved);
 		WRITE_ONCE(inode->last_alloc,
 			file_extent->disk_bytenr + file_extent->disk_num_bytes - 1);
 	}
@@ -1254,7 +1266,7 @@ struct btrfs_ordered_extent *btrfs_split_ordered_extent(
 		return ERR_PTR(-EINVAL);
 
 	new = alloc_ordered_extent(inode, file_offset, len, len, disk_bytenr,
-				   len, 0, flags, ordered->compress_type);
+				   len, 0, flags, ordered->compress_type, false);
 	if (IS_ERR(new))
 		return new;
 
diff --git a/fs/btrfs/ordered-data.h b/fs/btrfs/ordered-data.h
index 8d5d5ba1e02f..8de1b93337c3 100644
--- a/fs/btrfs/ordered-data.h
+++ b/fs/btrfs/ordered-data.h
@@ -191,7 +191,8 @@ struct btrfs_file_extent {
 
 struct btrfs_ordered_extent *btrfs_alloc_ordered_extent(
 			struct btrfs_inode *inode, u64 file_offset,
-			const struct btrfs_file_extent *file_extent, unsigned long flags);
+			const struct btrfs_file_extent *file_extent, unsigned long flags,
+			bool qgroup_reserved);
 void btrfs_add_ordered_sum(struct btrfs_ordered_extent *entry,
 			   struct btrfs_ordered_sum *sum);
 struct btrfs_ordered_extent *btrfs_lookup_ordered_extent(struct btrfs_inode *inode,
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..a4d8bd59863a 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -4179,69 +4179,6 @@ btrfs_qgroup_rescan_resume(struct btrfs_fs_info *fs_info)
 	}
 }
 
-#define rbtree_iterate_from_safe(node, next, start)				\
-       for (node = start; node && ({ next = rb_next(node); 1;}); node = next)
-
-static int qgroup_unreserve_range(struct btrfs_inode *inode,
-				  struct extent_changeset *reserved, u64 start,
-				  u64 len)
-{
-	struct rb_node *node;
-	struct rb_node *next;
-	struct ulist_node *entry;
-	int ret = 0;
-
-	node = reserved->range_changed.root.rb_node;
-	if (!node)
-		return 0;
-	while (node) {
-		entry = rb_entry(node, struct ulist_node, rb_node);
-		if (entry->val < start)
-			node = node->rb_right;
-		else
-			node = node->rb_left;
-	}
-
-	if (entry->val > start && rb_prev(&entry->rb_node))
-		entry = rb_entry(rb_prev(&entry->rb_node), struct ulist_node,
-				 rb_node);
-
-	rbtree_iterate_from_safe(node, next, &entry->rb_node) {
-		u64 entry_start;
-		u64 entry_end;
-		u64 entry_len;
-		int clear_ret;
-
-		entry = rb_entry(node, struct ulist_node, rb_node);
-		entry_start = entry->val;
-		entry_end = entry->aux;
-		entry_len = entry_end - entry_start + 1;
-
-		if (entry_start >= start + len)
-			break;
-		if (entry_start + entry_len <= start)
-			continue;
-		/*
-		 * Now the entry is in [start, start + len), revert the
-		 * EXTENT_QGROUP_RESERVED bit.
-		 */
-		clear_ret = btrfs_clear_extent_bit(&inode->io_tree, entry_start, entry_end,
-						   EXTENT_QGROUP_RESERVED, NULL);
-		if (!ret && clear_ret < 0)
-			ret = clear_ret;
-
-		ulist_del(&reserved->range_changed, entry->val, entry->aux);
-		if (likely(reserved->bytes_changed >= entry_len)) {
-			reserved->bytes_changed -= entry_len;
-		} else {
-			WARN_ON(1);
-			reserved->bytes_changed = 0;
-		}
-	}
-
-	return ret;
-}
-
 /*
  * Try to free some space for qgroup.
  *
@@ -4301,15 +4238,52 @@ static int try_flush_qgroup(struct btrfs_root *root)
 	return ret;
 }
 
+#define QGROUP_RSV_SCAN_CHUNK	BIT_ULL(20)
+
+/*
+ * Count the bytes in [@start, @start + @len) that have EXTENT_QGROUP_RESERVED
+ * set. Holes in the extent state tree are not counted, i.e. they count as
+ * missing. The read-only scan is chunked to bound how long we hold the extent
+ * io tree spinlock.
+ */
+static u64 qgroup_count_reserved_data_bytes(struct btrfs_inode *inode,
+					    u64 start, u64 len)
+{
+	const u64 end = start + len - 1;
+	u64 cur = start;
+	u64 reserved = 0;
+
+	while (cur <= end) {
+		u64 scan_start = cur;
+		u64 chunk_end;
+
+		if (end - cur >= QGROUP_RSV_SCAN_CHUNK - 1)
+			chunk_end = cur + QGROUP_RSV_SCAN_CHUNK - 1;
+		else
+			chunk_end = end;
+
+		reserved += btrfs_count_range_bits(&inode->io_tree, &scan_start,
+						   chunk_end,
+						   chunk_end - cur + 1,
+						   EXTENT_QGROUP_RESERVED,
+						   false, NULL);
+		if (chunk_end == end)
+			break;
+		cur = chunk_end + 1;
+	}
+	return reserved;
+}
+
 static int qgroup_reserve_data(struct btrfs_inode *inode,
 			struct extent_changeset **reserved_ret, u64 start,
-			u64 len)
+			u64 len, bool nowait)
 {
 	struct btrfs_root *root = inode->root;
 	struct extent_changeset *reserved;
 	bool new_reserved = false;
 	u64 orig_reserved;
 	u64 to_reserve;
+	u64 missing;
 	int ret;
 
 	if (btrfs_qgroup_mode(root->fs_info) == BTRFS_QGROUP_MODE_DISABLED ||
@@ -4326,26 +4300,56 @@ static int qgroup_reserve_data(struct btrfs_inode *inode,
 			return -ENOMEM;
 	}
 	reserved = *reserved_ret;
-	/* Record already reserved space */
-	orig_reserved = reserved->bytes_changed;
-	ret = btrfs_set_record_extent_bits(&inode->io_tree, start,
-					   start + len - 1, EXTENT_QGROUP_RESERVED,
-					   reserved);
-
-	/* Newly reserved space */
-	to_reserve = reserved->bytes_changed - orig_reserved;
+
+	if (nowait) {
+		if (!mutex_trylock(&inode->qgroup_rsv_lock)) {
+			ret = -EAGAIN;
+			goto out;
+		}
+	} else {
+		mutex_lock(&inode->qgroup_rsv_lock);
+	}
+
+	/*
+	 * Charge the qgroups before setting EXTENT_QGROUP_RESERVED so that a
+	 * concurrent release can never clear bits and subtract bytes that were
+	 * not accounted yet. With @qgroup_rsv_lock held, no qgroup path can
+	 * change the bits, so the number of missing bytes is stable until we
+	 * set them below.
+	 */
+	missing = len - qgroup_count_reserved_data_bytes(inode, start, len);
 	trace_btrfs_qgroup_reserve_data(&inode->vfs_inode, start, len,
-					to_reserve, QGROUP_RESERVE);
-	if (ret < 0)
-		goto out;
-	ret = qgroup_reserve(root, to_reserve, true, BTRFS_QGROUP_RSV_DATA);
-	if (ret < 0)
-		goto cleanup;
+					missing, QGROUP_RESERVE);
+	if (missing > 0) {
+		ret = qgroup_reserve(root, missing, true, BTRFS_QGROUP_RSV_DATA);
+		if (ret < 0) {
+			mutex_unlock(&inode->qgroup_rsv_lock);
+			goto out;
+		}
 
-	return ret;
+		/* Record already reserved space */
+		orig_reserved = reserved->bytes_changed;
+		ret = btrfs_set_record_extent_bits(&inode->io_tree, start,
+						   start + len - 1,
+						   EXTENT_QGROUP_RESERVED,
+						   reserved);
+		/*
+		 * For non-locking bits btrfs_set_record_extent_bits() only fails
+		 * by panicking (btrfs_panic() -> BUG()), so it cannot return an
+		 * error here and no rollback is needed.
+		 */
+		if (ret < 0) {
+			mutex_unlock(&inode->qgroup_rsv_lock);
+			goto out;
+		}
+
+		/* Newly reserved space */
+		to_reserve = reserved->bytes_changed - orig_reserved;
+		WARN_ON_ONCE(to_reserve != missing);
+	}
+	mutex_unlock(&inode->qgroup_rsv_lock);
+	return 0;
 
-cleanup:
-	qgroup_unreserve_range(inode, reserved, start, len);
 out:
 	if (new_reserved) {
 		extent_changeset_free(reserved);
@@ -4360,26 +4364,34 @@ static int qgroup_reserve_data(struct btrfs_inode *inode,
  * This function will either reserve space from related qgroups or do nothing
  * if the range is already reserved.
  *
+ * @nowait: if true, do not wait for the inode's qgroup reservation lock, do
+ *	    not flush or commit the transaction on -EDQUOT, and return -EAGAIN
+ *	    if the lock is contended.
+ *
  * Return 0 for successful reservation
- * Return <0 for error (including -EQUOT)
+ * Return <0 for error (including -EDQUOT and -EAGAIN when @nowait is true)
  *
- * NOTE: This function may sleep for memory allocation, dirty page flushing and
- *	 commit transaction. So caller should not hold any dirty page locked.
+ * NOTE: This function may sleep for memory allocation even when @nowait is
+ *	 true (extent_changeset_alloc() and GFP_NOFS extent-state allocations).
+ *	 Non-NOWAIT calls may also sleep for dirty page flushing and transaction
+ *	 commit. So caller should not hold any dirty page locked.
  */
 int btrfs_qgroup_reserve_data(struct btrfs_inode *inode,
 			struct extent_changeset **reserved_ret, u64 start,
-			u64 len)
+			u64 len, bool nowait)
 {
 	int ret;
 
-	ret = qgroup_reserve_data(inode, reserved_ret, start, len);
+	ret = qgroup_reserve_data(inode, reserved_ret, start, len, nowait);
 	if (ret <= 0 && ret != -EDQUOT)
 		return ret;
+	if (nowait)
+		return ret;
 
 	ret = try_flush_qgroup(inode->root);
 	if (ret < 0)
 		return ret;
-	return qgroup_reserve_data(inode, reserved_ret, start, len);
+	return qgroup_reserve_data(inode, reserved_ret, start, len, nowait);
 }
 
 /* Free ranges specified by @reserved, normally in error path */
@@ -4395,7 +4407,7 @@ static int qgroup_free_reserved_data(struct btrfs_inode *inode,
 	const u64 aligned_start = round_down(start, sectorsize);
 	const u64 aligned_len = round_up(start + len, sectorsize) - aligned_start;
 	u64 freed = 0;
-	int ret;
+	int ret = 0;
 
 	extent_changeset_init_bytes_only(&changeset);
 
@@ -4427,20 +4439,29 @@ static int qgroup_free_reserved_data(struct btrfs_inode *inode,
 		 * EXTENT_QGROUP_RESERVED, we won't double free.
 		 * So not need to rush.
 		 */
+		/*
+		 * Keep the clear and the matching qgroup release under the same
+		 * lock hold, but release the mutex between entries so that a
+		 * single call does not hold it across the whole range_changed
+		 * list.
+		 */
+		mutex_lock(&inode->qgroup_rsv_lock);
 		ret = btrfs_clear_record_extent_bits(&inode->io_tree, free_start,
 						     free_start + free_len - 1,
 						     EXTENT_QGROUP_RESERVED,
 						     &changeset);
-		if (ret < 0)
-			goto out;
+		if (ret < 0) {
+			mutex_unlock(&inode->qgroup_rsv_lock);
+			break;
+		}
 		freed += changeset.bytes_changed;
+		btrfs_qgroup_free_refroot(root->fs_info, btrfs_root_id(root),
+					  changeset.bytes_changed,
+					  BTRFS_QGROUP_RSV_DATA);
+		mutex_unlock(&inode->qgroup_rsv_lock);
 	}
-	btrfs_qgroup_free_refroot(root->fs_info, btrfs_root_id(root), freed,
-				  BTRFS_QGROUP_RSV_DATA);
-	if (freed_ret)
+	if (ret == 0 && freed_ret)
 		*freed_ret = freed;
-	ret = 0;
-out:
 	extent_changeset_release(&changeset);
 	return ret;
 }
@@ -4454,9 +4475,12 @@ static int __btrfs_qgroup_release_data(struct btrfs_inode *inode,
 	int ret;
 
 	if (btrfs_qgroup_mode(inode->root->fs_info) == BTRFS_QGROUP_MODE_DISABLED) {
-		return btrfs_clear_record_extent_bits(&inode->io_tree, start,
-						      start + len - 1,
-						      EXTENT_QGROUP_RESERVED, NULL);
+		mutex_lock(&inode->qgroup_rsv_lock);
+		ret = btrfs_clear_record_extent_bits(&inode->io_tree, start,
+						     start + len - 1,
+						     EXTENT_QGROUP_RESERVED, NULL);
+		mutex_unlock(&inode->qgroup_rsv_lock);
+		return ret;
 	}
 
 	/* In release case, we shouldn't have @reserved */
@@ -4464,6 +4488,7 @@ static int __btrfs_qgroup_release_data(struct btrfs_inode *inode,
 	if (free && reserved)
 		return qgroup_free_reserved_data(inode, reserved, start, len, released);
 	extent_changeset_init_bytes_only(&changeset);
+	mutex_lock(&inode->qgroup_rsv_lock);
 	ret = btrfs_clear_record_extent_bits(&inode->io_tree, start, start + len - 1,
 					     EXTENT_QGROUP_RESERVED, &changeset);
 	if (ret < 0)
@@ -4480,6 +4505,7 @@ static int __btrfs_qgroup_release_data(struct btrfs_inode *inode,
 	if (released)
 		*released = changeset.bytes_changed;
 out:
+	mutex_unlock(&inode->qgroup_rsv_lock);
 	extent_changeset_release(&changeset);
 	return ret;
 }
diff --git a/fs/btrfs/qgroup.h b/fs/btrfs/qgroup.h
index a29b4e216f25..d213f40937d6 100644
--- a/fs/btrfs/qgroup.h
+++ b/fs/btrfs/qgroup.h
@@ -399,7 +399,8 @@ int btrfs_verify_qgroup_counts(const struct btrfs_fs_info *fs_info, u64 qgroupid
 
 /* New io_tree based accurate qgroup reserve API */
 int btrfs_qgroup_reserve_data(struct btrfs_inode *inode,
-			struct extent_changeset **reserved, u64 start, u64 len);
+			struct extent_changeset **reserved, u64 start, u64 len,
+			bool nowait);
 int btrfs_qgroup_release_data(struct btrfs_inode *inode, u64 start, u64 len, u64 *released);
 int btrfs_qgroup_free_data(struct btrfs_inode *inode,
 			   struct extent_changeset *reserved, u64 start,
-- 
2.47.3

