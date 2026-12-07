Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654313;
	b=E5BMEX4hVwZEmdtu9Ic5fBFwo5HzuIcSH9mLwKkLhrOUfW/egfWdJ/edcM5ba0b27sSx
	 j4NQ7UYDS9NPaFg8kdmiu/v7Bh2LqrNKfH4XbLUcaHnSkR9oQ//Us6lmu/UfKHPEGbjA9
	 iJ6Oktx9gKWSycL9BDr6YOeWEFe36lbhm0FVdf2QIqVtx8IdS1JTXk1TpJPvCZE8ozGQ3
	 IF4IvfTc2tT/MbByu0G2v4JYpJox1nwbyOhfMGOAh3smiDRm+QLaq6gdvFn1HEXRrJOtM
	 PGpEyi01fOHoLa51OPxflg8dgJskiw7PqX8YblvbjfeSHVdq5ObSkoqY0VQbGo9BLNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654313;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=uxHJd+LjbOIfn8WUI06YnmY0iiaXmb6Wg+/aVDbmHqA=;
	b=45XIQXC392++tigjrXalvHOwCWKpxpc9y3HXVi29qiZq/jz6y2RRRlNkMIv60EVazuve
	 YHwvKk9EoMcB0MHgEdETI3n2bhLe7eBnrWt70xpU7QhsaXsMYG8PIFSKOqzWj4hCbCjK3
	 FN1xQ9hru3KogGhc77oJyZsUcJZ3Xm9GJQ4etB7ZZ4Cgchoe24dh/sGmbqIFUFk03RIpr
	 cn2sTk6FjenH3sbr8dedVy7vJE62PgV1tinnxq4mkkPh9gr0kpl4N78GRohKHqutkbl0m
	 1wmQnMqAwvOMH4SFSp5iVl8BrZM3pG2jREhxvDt/RBx4fi0tzALzzch7secVFDe1B+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=Tux5JxwA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53B2606A326
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53B2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=Tux5JxwA
ARC-Seal: i=1; a=rsa-sha256; t=1796654300; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GI4+wexA0ty2Yo6e6jJuTdiyTe4CTPtAzlZTkJO8GUzLc7pQHmrviT9k2zkXtNaKAm1Jx3892iVCYbluxfL4KxiWn8s+VMrd4g4IBhzCOpSZRLgxxa4HUMHz2X8/kuWQBD5p8xsS64QgJU5pPbxA5UZGhtNq06PocFomSMXzMlo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654300; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uxHJd+LjbOIfn8WUI06YnmY0iiaXmb6Wg+/aVDbmHqA=; 
	b=YByM51a0x4V0n53t5imArOhMcZ/586bTi7DYDLVf/tXDCFar1IRHisyJBDfZ3dqhoy59+YM8GFI4fVASsw+yX+3I5een03vpd1jSbsNJESsoDVbG0c9rpepctMDTh68xKoK3ik/xlVyUoBL1iCrlE/4CWjBmFCNfysPH6QYQN/8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=Tux5JxwARHXs+DnHvQt8wnls3NqwJPY96oMfK/iDsdPmUICADg5tO4cJ9PxIkqIum53JwMPfFCNET8gWvphYtFr8OGXys6xp26qJX/3uk64+83Ik5xi5yKkwt3VYgRy4co1O9Gcbst9rgTKy5nV4sbjuKlFPVduXeQvWVmmSAQQ=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=uxHJd+LjbOIfn8WUI06YnmY0iiaXmb6Wg+/aVDbmHqA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654297295158.82034993795173;
	Mon, 7 Dec 2026 06:38:17 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [RFC PATCH 4/6] btrfs: place inline data only on sufficiently replicated metadata
Date: Mon,  7 Dec 2026 22:38:01 +0800
Message-ID: <fb43f7577871332340d1f0bc233a887e18374f7e.1796633338.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <linux-cover.1796633338.git.me@linux.beauty>
References: <linux-cover.1796633338.git.me@linux.beauty>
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
X-ZohoMailClient: External

An inline extent has the replication of the metadata leaf containing the
file. A one-KiB write on data DUP with metadata SINGLE can therefore
leave just one copy after fdatasync. The same mismatch is possible with
three-copy DUP data and a narrower metadata profile.

Check the number of complete metadata copies before inlining buffered,
compressed or cloned file data. Use ordinary data extents when the
metadata profile cannot hold the configured data width. This also covers
legacy DUP. Existing inline extents retain their original placement
until they are rewritten.

Signed-off-by: Li Chen <me@linux.beauty>
---
 fs/btrfs/block-group.c | 34 ++++++++++++++++++++++++++++++++++
 fs/btrfs/block-group.h |  1 +
 fs/btrfs/defrag.c      |  4 +++-
 fs/btrfs/inode.c       |  2 +-
 fs/btrfs/reflink.c     |  3 ++-
 5 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 5e5adff3fd462..d6dff35fcb9d4 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -181,6 +181,40 @@ u64 btrfs_get_alloc_profile(struct btrfs_fs_info *fs_info, u64 orig_flags)
 	return btrfs_reduce_alloc_profile(fs_info, flags);
 }
 
+/* Inline file bytes follow the containing metadata leaf, including in the log. */
+bool btrfs_can_inline_data(struct btrfs_fs_info *fs_info)
+{
+	struct btrfs_space_info *sinfo;
+	u64 data, metadata;
+	unsigned int copies;
+	bool allow = false;
+
+	if (!(READ_ONCE(fs_info->avail_data_alloc_bits) & BTRFS_BLOCK_GROUP_DUP3) &&
+	    !READ_ONCE(fs_info->balance_ctl))
+		return true;
+	data = btrfs_data_alloc_profile(fs_info);
+	if (!(data & BTRFS_BLOCK_GROUP_DUP))
+		return true;
+	copies = btrfs_dup_stripes(data);
+	metadata = btrfs_metadata_alloc_profile(fs_info);
+	if (btrfs_bg_type_to_factor(metadata) < copies)
+		return false;
+
+	/* A leaf can still reside in an older group during profile conversion. */
+	sinfo = btrfs_find_space_info(fs_info, BTRFS_BLOCK_GROUP_METADATA);
+	if (!down_read_trylock(&sinfo->groups_sem))
+		return false;
+	for (int i = 0; i < BTRFS_NR_RAID_TYPES; i++) {
+		if (list_empty(&sinfo->block_groups[i]))
+			continue;
+		allow = btrfs_raid_array[i].ncopies >= copies;
+		if (!allow)
+			break;
+	}
+	up_read(&sinfo->groups_sem);
+	return allow;
+}
+
 void btrfs_get_block_group(struct btrfs_block_group *cache)
 {
 	refcount_inc(&cache->refs);
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index a22ce87bf207b..7d36fd9aea620 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -372,6 +372,7 @@ void check_system_chunk(struct btrfs_trans_handle *trans, const u64 type);
 void btrfs_reserve_chunk_metadata(struct btrfs_trans_handle *trans,
 				  bool is_item_insertion);
 u64 btrfs_get_alloc_profile(struct btrfs_fs_info *fs_info, u64 orig_flags);
+bool btrfs_can_inline_data(struct btrfs_fs_info *fs_info);
 void btrfs_put_block_group_cache(struct btrfs_fs_info *info);
 int btrfs_free_block_groups(struct btrfs_fs_info *info);
 int btrfs_rmap_block(struct btrfs_fs_info *fs_info, u64 chunk_start,
diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index c6482aefa2a53..c7d21c9b0b469 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -5,6 +5,7 @@
 
 #include <linux/sched.h>
 #include "ctree.h"
+#include "block-group.h"
 #include "disk-io.h"
 #include "transaction.h"
 #include "locking.h"
@@ -977,7 +978,8 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		 * regular ones through max_inline= mount option.
 		 */
 		if (em->disk_bytenr == EXTENT_MAP_INLINE &&
-		    em->len <= inode->root->fs_info->max_inline)
+		    em->len <= inode->root->fs_info->max_inline &&
+		    btrfs_can_inline_data(inode->root->fs_info))
 			goto next;
 
 		/* Skip holes and preallocated extents. */
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 6df570bf6bf43..24b52ff40cee9 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -586,7 +586,7 @@ static bool can_cow_file_range_inline(struct btrfs_inode *inode,
 	if (IS_ENCRYPTED(&inode->vfs_inode))
 		return false;
 
-	return true;
+	return btrfs_can_inline_data(fs_info);
 }
 
 /*
diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 7576107e81284..c6388ead642bd 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -5,6 +5,7 @@
 #include <linux/iversion.h>
 #include "ctree.h"
 #include "fs.h"
+#include "block-group.h"
 #include "messages.h"
 #include "compression.h"
 #include "delalloc-space.h"
@@ -226,7 +227,7 @@ static int clone_copy_inline_extent(struct btrfs_inode *inode,
 	int ret;
 	struct btrfs_key key;
 
-	if (new_key->offset > 0) {
+	if (new_key->offset > 0 || !btrfs_can_inline_data(fs_info)) {
 		ret = copy_inline_to_page(inode, new_key->offset,
 					  inline_data, size, datal, comp_type,
 					  &trans);
