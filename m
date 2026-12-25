Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160520;
	b=IWG4WGucv2BtgrHo8kv5rpAv36GfrtU8WaDV4/ezmOP5+zG/FUxV1wHlp5P3koCagi57
	 ZNpuvdRyK0NH7ZxTu8hoT6kGqsqYaBmikBVUbC77V0bs1mq0ykV+laBvobt8G7ysFhIgf
	 x3m9TdbCE9NyC2a6ef86Jnf2GFPDXIJ2emZwHJTKzGqAoXGnrVXukJr/bWKlsvPO5aHc/
	 Ji3u1K15PPZUnB1nelbmP/Z7LePcZJreZW6aBejvO6dofAR6g7g16Ps8pgqHchr3wdJiT
	 x/YtxKWdK3voWiU8UP+3lso72xSzVNQo5v8DHIF+gCgYLejGnu2c+Rsi/SSjbDgaLTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160520;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W7Lt59CPFHyWouj5JQDbeXlDv5nNX7Ci6zS32M9OTtg=;
	b=xeNbxY0T6iMKiwOZ5mYxxdgj7kIIin4IHAr5vU24Lo5SWerrXe4nrXGzlygVZ8JAR3IJ
	 lZfUlEn4jcVmsFDV1F+hqAQVIlmUXWN30hqZ4J7wA7HeO68LHXs8KyfzbU8Wa/DiD7zUM
	 tqyY4xAKjbxZR1PdcodjcUEzNIeOj67IP0mAKYt98lvpE6iraeN1YtChXPGM2IStfrS5/
	 zDcN7SvJaijSHW4vd/n+zN1G4TTP53m0JxVIZ23Lxt6fklh04ihGrExJ0M7HCOCVjpy7e
	 ihPlFHDNs3+SsirENTov281Zj2wEAtzuviM1rBPpGNluYqrXtrrUbIkU+NwJ3XY5yOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=wlJXvoqD;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED442606A321
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED442606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=wlJXvoqD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798160518;
	bh=buHw3isC+ihw3hH0WDFP3HMQuHX+9fq9VRnqI2QK+1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wlJXvoqD6i87jXTZxmOwbvpQdy5HegBujwhwXEqUs8NXtSj6mq29nJk8aKu1fLqjj
	 oUhUkyA0iKeM5ipSKG3FHraPndbb9guexK7IZvtE5JFKIOFQWJ+wdTOnlx4iYRlQ+C
	 DrdnSfuYXoNv5w4+IW31XqHd5oPaWDjpP/sKRRiF71jsCLlFU6IvLyxatqEub/k8FV
	 bdoHi5kX/jvjJWB4EgLlE1zWBJP3Ogh+BF5xNd3MEP9FbFope57lWvUPdGqm0apg6O
	 lbDSBbFy+KBbLS7Xy3hHuCKBIPmATDZ55hG2efrSFfSNB8StKPC5GtgLLBQPLzDHMG
	 J5kBA17QjNJKg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id F20C8310;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id B903CC0247A;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per path lookup
Date: Fri, 25 Dec 2026 10:01:57 +0900
Message-ID: <20261225010157.404767-4-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225010157.404767-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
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
Changes in v2:
- New patch to count symlinks across all path components.

 fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index e08c51a534d..345f442dec4 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -236,14 +236,9 @@ out:
 	return ret;
 }
 
-/*
- * Resolve a full path @filename. The start point is @ino of @root.
- *
- * The result will be filled into @root_ret, @ino_ret and @type_ret.
- */
-int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
-			struct btrfs_root **root_ret, u64 *ino_ret,
-			u8 *type_ret, int symlink_limit)
+static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
+			       const char *filename, struct btrfs_root **root_ret,
+			       u64 *ino_ret, u8 *type_ret, int *symlink_limit)
 {
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_root *next_root;
@@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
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
@@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			}
 			target[ret] = '\0';
 
-			ret = btrfs_lookup_path(root, ino, target, &next_root,
-						&next_ino, &next_type,
-						symlink_limit - 1);
+			(*symlink_limit)--;
+			ret = __btrfs_lookup_path(root, ino, target, &next_root,
+						  &next_ino, &next_type,
+						  symlink_limit);
 			free(target);
 			if (ret < 0)
 				return ret;
@@ -349,6 +345,19 @@ next:
 	return ret;
 }
 
+/*
+ * Resolve a full path @filename. The start point is @ino of @root.
+ *
+ * The result will be filled into @root_ret, @ino_ret and @type_ret.
+ */
+int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
+		      struct btrfs_root **root_ret, u64 *ino_ret,
+		      u8 *type_ret, int symlink_limit)
+{
+	return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret,
+				   type_ret, &symlink_limit);
+}
+
 /*
  * Read out inline extent.
  *
-- 
2.47.3

