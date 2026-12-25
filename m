Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162900;
	b=W3cjzAySzSQcP5O6kavC+p1IxlQHqx2pRitM/6p90wMREBF9d3KE1VYFelEaVA13Yxmq
	 o/8Y3a5RAWGOrmb+AOAsl7u+gRPElG4uSVQpJohMATpiZe/5xkReop8TarMdw/qoGXS0r
	 koLt8vk1xUeGgZiXxzMn6OTH+bP3y8FdyOFhgF1QKXJrxwETABf/3L8IcLKAPScBvJK0A
	 2+NAmgFKy9seXgp5pz0Eoevm2c8DIyhpSutR29W57XuP0LQQUyLHM6Bv8MQasYbnI2BR7
	 cJ7hxStXSOvBvzKAomyK0KDSsf6Nl+oXu5oUy6eokN7H/9cPBa9dU+CCizOyHj3HaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162900;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sY6JGgmGtx0SzXrAK+3xmQARa1iW5eN3YuEi7zfIdvE=;
	b=emTho+dbHn1T54irbs0jcl/pfpomew5FMBCHVZHWSLTlak948CVvFS90SyDoP97QGGer
	 ZiNpVAK9xkrTlkaDdpDoD7pkvtOFlW+ck7I6coLFDVxT20Qz2bZRZ1n/lA8NvF9NAt+7d
	 JTQLo3N+mADmyWfcOJXurCamIYe/3jzOjVsCqfDrvBV2jl//2NwjBklSX55wWcINWmNUa
	 lWnOR9QYsAJxu9Mq0Jw2PpypBhgcorYBH3EhAd46tOeCbKoc5lKb+5RBz2SgRc5Y8MZQh
	 p9FWTyNzTokFHe39MbJZiA9kuCMAFN1unXmqtaux5mcsQEdj/J2SJSnYpL4aqE9sbRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=WHIjqXiX;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54DD606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=WHIjqXiX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798162898;
	bh=/t/HIKmJ9VLcI2w0/jnkEK4TzVfWB1WpSt3d7ZkaAjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WHIjqXiXNgcj8Ape107adO1QunXM8Je34jKu5cFwG+IIGmZN/fnEluGORaTD4p1km
	 0Mjl05tXK/ggAPQc0/F4JW9OffW+kfMUM961woB2VyqjXxsLgw0g9OPQFFSh1ZuKHd
	 8VGegUOXe/PrkjsRe9ktaq3pE+S/Ax8dcARiibGovFumiWce12f24g0xc1HV/jDwOi
	 6Nb7LUjwQBBxUITSUogj/1+X820fh2kb2G36CZkEnGyXXRUgMLCHdhVMbbgApzhesL
	 HkWIcl4/Tv+nNq1Xt/8YSpnVEhfAdHdORwO6bW9wF+UywzF1rPiPvPtrAnDnnjc69R
	 MSVIo8TLBpXnA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id A3F37310;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id 673AAC02331;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v3 3/3] fs: btrfs: limit the total number of symlinks per path lookup
Date: Fri, 25 Dec 2026 10:41:37 +0900
Message-ID: <20261225014137.437401-4-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225014137.437401-1-mizo@atmark-techno.com>
References: <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225014137.437401-1-mizo@atmark-techno.com>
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

U-Boot can resolve a path that Linux rejects with ELOOP when several
path components are symlinks. btrfs_lookup_path() passes the remaining
limit by value, so each component can use the full allowance again
once the previous recursive lookup returns.

Share a single counter across all components and recursive calls in
each lookup. Decrement it for every symlink followed. This matches
how Linux applies MAXSYMLINKS and bounds the work spent following
symlinks even when the recursion stays shallow.

Suggested-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v3:
- Drop the wrapper and pass the address of a local symlink_limit
  from each of the four callers to btrfs_lookup_path().
- Define BTRFS_MAX_SYMLINKS for the limit shared by all four callers.

Changes in v2:
- New patch to count symlinks across all path components.

 fs/btrfs/btrfs.c | 14 ++++++++++----
 fs/btrfs/ctree.h |  2 +-
 fs/btrfs/inode.c |  9 +++++----
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/btrfs.c b/fs/btrfs/btrfs.c
index f5f6d638ffd..263db098f00 100644
--- a/fs/btrfs/btrfs.c
+++ b/fs/btrfs/btrfs.c
@@ -15,6 +15,8 @@
 #include "crypto/hash.h"
 #include "disk-io.h"
 
+#define BTRFS_MAX_SYMLINKS 40
+
 struct btrfs_fs_info *current_fs_info;
 
 int btrfs_probe(struct blk_desc *fs_dev_desc,
@@ -54,13 +56,14 @@ int btrfs_opendir(const char *dirname, struct fs_dir_stream **dirsp)
 	struct btrfs_root *root;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	*dirsp = NULL;
 	ASSERT(fs_info);
 
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				dirname, &root, &ino, &type, 40);
+				dirname, &root, &ino, &type, &symlink_limit);
 	if (ret < 0)
 		return ret;
 	if (type != BTRFS_FT_DIR)
@@ -181,12 +184,13 @@ int btrfs_exists(const char *file)
 	struct btrfs_root *root;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	ASSERT(fs_info);
 
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				file, &root, &ino, &type, 40);
+				file, &root, &ino, &type, &symlink_limit);
 	if (ret < 0)
 		return 0;
 
@@ -202,10 +206,11 @@ int btrfs_size(const char *file, loff_t *size)
 	u64 isize;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				file, &root, &ino, &type, 40);
+				file, &root, &ino, &type, &symlink_limit);
 	if (ret < 0) {
 		debug("Cannot lookup file %s\n", file);
 		return ret;
@@ -231,11 +236,12 @@ int btrfs_read(const char *file, void *buf, loff_t offset, loff_t len,
 	loff_t real_size;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	ASSERT(fs_info);
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				file, &root, &ino, &type, 40);
+				file, &root, &ino, &type, &symlink_limit);
 	if (ret < 0) {
 		error("Cannot lookup file %s", file);
 		return ret;
diff --git a/fs/btrfs/ctree.h b/fs/btrfs/ctree.h
index cd3fd669f9a..8e5a459977c 100644
--- a/fs/btrfs/ctree.h
+++ b/fs/btrfs/ctree.h
@@ -1226,7 +1226,7 @@ int btrfs_next_dir_entry(struct btrfs_root *root, u64 ino, u64 *offset,
 /* inode.c */
 int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			struct btrfs_root **root_ret, u64 *ino_ret,
-			u8 *type_ret, int symlink_limit);
+			u8 *type_ret, int *symlink_limit);
 int btrfs_read_extent_inline(struct btrfs_path *path,
 			     struct btrfs_file_extent_item *fi, char *dest);
 int btrfs_read_extent_reg(struct btrfs_path *path,
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index e08c51a534d..4b5d1882769 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -243,7 +243,7 @@ out:
  */
 int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			struct btrfs_root **root_ret, u64 *ino_ret,
-			u8 *type_ret, int symlink_limit)
+			u8 *type_ret, int *symlink_limit)
 {
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_root *next_root;
@@ -300,12 +300,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 				return PTR_ERR(next_root);
 			root = next_root;
 			ino = btrfs_root_dirid(&root->root_item);
-		} else if (type == BTRFS_FT_SYMLINK && symlink_limit >= 0) {
+		} else if (type == BTRFS_FT_SYMLINK && *symlink_limit >= 0) {
 			/* Child inode is a symlink */
 
 			char *target;
 
-			if (symlink_limit == 0) {
+			if (*symlink_limit == 0) {
 				error("%s: Too much symlinks!", __func__);
 				return -EMLINK;
 			}
@@ -319,9 +319,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			}
 			target[ret] = '\0';
 
+			(*symlink_limit)--;
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
-						symlink_limit - 1);
+						symlink_limit);
 			free(target);
 			if (ret < 0)
 				return ret;
-- 
2.47.3

