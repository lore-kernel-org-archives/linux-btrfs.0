Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654309;
	b=HhAzjlvsG8D781R+pyFbZq9x8o9Sw29qBd9kw4c2ZvHVwHrOeI7tULrJqaBD+L9LTnrK
	 HTmRs/w+DcGKUh3YVKR/PkhKId2+IdhnXNUhtKmFaqp2Puan4WVEwwy9ANCi6+XQYd0aM
	 377Wn5MWpXVnlFxoKk4O9ngMK7hJi0Tdcx/Be4rf8yian0txTVpIP62Rt7vnd73DALUE9
	 hkgB6Au2TGY6IQ4dbyaKg7jDY3gUtFeK9cdWoR09A2OllUzaxJYCs97I8WHHJs4YYk/x1
	 4gHp+NVUfn80MK5wtVpcQ4kVrliLVM/V44uQcRskxAraC67qNaRVJ3CCUYHsp0ZTPeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654309;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=N25CZd0rfMODJRuGpOmJ7H9TqcXBkjoZjrNIh0FXCKk=;
	b=AyZpQ5ZZ+sTvLkgHaHYsQqWIvfx0EJ0xG/ZPn6/t67dVjXbTPjaP5VN0H/LWooVKtpZx
	 3sYMaa+QfetOEO+oA0d4dYl/9MuRDWJ7gLU/5aduMrnrQGug0kMMnJ6xzC8k3MIW+Q4Oi
	 m3mtvdKkK1uFV6S6MbJdrRCOuLlLsMuMoibypVxRxojs1d/xb3L2yz07lZrzZzxmSFu+f
	 Ob7eao3sCEZB/ldPFOazl1l5nOEEldoSJk/0lneC6PGty3MlpYrZpaGOa9V31OOScu35f
	 fXhzgnuu3ypcUxAGcjFdHgH0EZpX1/mIgmTbHM1+MsLi9tGTWCRZNJjouZHa0DhLr4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=aocTxeXZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C40606A321
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C40606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=aocTxeXZ
ARC-Seal: i=1; a=rsa-sha256; t=1796654298; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TBGbzCM//AXLRCzbZgTnCaswYkstq0spQqMJYvCBJbLrASqJ5IIWMZTdO2dENrhQDd3pUGJ6wGVCYvPtfNELuUmT8FYhJid4Y+f4qsk8xe6yo7ptZZottI1S+DHeDevaXLyIveAHOg9xn8Y6TpN3I7pSTJjceMPRcZm6K4J+Vtw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654298; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=N25CZd0rfMODJRuGpOmJ7H9TqcXBkjoZjrNIh0FXCKk=; 
	b=H4+JcTjODMPJ37fhHV6/0990UW+sFeqC0jjKnErtgwJtzmZyjNhIQlB2IXPLeJzPNA4x5FcU3v4J2U74tpiXEfHStkf3Ew69xwZ1cOHw6mM/wLoLdW1nUPa2yI3zqy8Lh0b7Zr3cMmdFCYdyzHxZBI7NBkHX9u/GIWH3Z65h8Io=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=aocTxeXZCDoBpyHsyOG8+sUnECJcdpGn3tUO5Zii5I6RQ9RvcW8/yYu0U9E2r7dCJqDCCpp0BZBDpjmvf0Fn6hNK5WV8Nr0dI5VNwx3+mB/lM3oEl2iv/aCeDKzOBSqxEt4qy8KwzOGPsOi6nsXMcSKKRbX8Lml+DQz7l82SKwA=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=N25CZd0rfMODJRuGpOmJ7H9TqcXBkjoZjrNIh0FXCKk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654295190492.75587024924334;
	Mon, 7 Dec 2026 06:38:15 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [RFC PATCH 3/6] btrfs: allow three-copy DUP stripes to occupy separate free ranges
Date: Mon,  7 Dec 2026 22:38:00 +0800
Message-ID: <93440100d6c4ee3597d50e3a84b543846b7ebbd2.1796633338.git.me@linux.beauty>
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

A file extent being relocated must fit in one logical chunk. When a
single free range is too short for all three copies, look for three
full-length ranges on one device. Collect the three addresses under
the chunk mutex before adding the map. Retain the contiguous fast path
and the smaller-chunk fallback for splittable allocations.

Signed-off-by: Li Chen <me@linux.beauty>
---
 fs/btrfs/volumes.c | 108 ++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 97 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index ce4052e64d402..22c3f1280c4c7 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -1847,14 +1847,13 @@ static bool dev_extent_hole_check(struct btrfs_device *device, u64 *hole_start,
  * is not reported as available.
  */
 static int find_free_dev_extent(struct btrfs_device *device, u64 num_bytes,
-				u64 *start, u64 *len)
+				u64 search_start, u64 *start, u64 *len)
 {
 	struct btrfs_fs_info *fs_info = device->fs_info;
 	struct btrfs_root *root = fs_info->dev_root;
 	struct btrfs_key key;
 	struct btrfs_dev_extent *dev_extent;
 	BTRFS_PATH_AUTO_FREE(path);
-	u64 search_start;
 	u64 hole_size;
 	u64 max_hole_start;
 	u64 max_hole_size = 0;
@@ -1864,7 +1863,7 @@ static int find_free_dev_extent(struct btrfs_device *device, u64 num_bytes,
 	int slot;
 	struct extent_buffer *l;
 
-	search_start = dev_extent_search_start(device);
+	search_start = max(search_start, dev_extent_search_start(device));
 	max_hole_start = search_start;
 
 	WARN_ON(device->zone_info &&
@@ -6017,11 +6016,16 @@ static int gather_device_info(struct btrfs_fs_devices *fs_devices,
 	struct btrfs_device *device;
 	u64 total_avail;
 	u64 dev_extent_want = ctl->dev_extent_max * ctl->dev_stripes;
+	u64 min_hole = ctl->dev_extent_min;
 	int ret;
 	int ndevs = 0;
 	u64 max_avail;
 	u64 dev_offset;
 
+	/* Three-copy DUP can use several holes on the same device. */
+	if (ctl->type & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+		min_hole = BTRFS_STRIPE_LEN;
+
 	/*
 	 * in the first pass through the devices list, we gather information
 	 * about the available holes on each device.
@@ -6047,7 +6051,7 @@ static int gather_device_info(struct btrfs_fs_devices *fs_devices,
 		if (total_avail < ctl->dev_extent_min)
 			continue;
 
-		ret = find_free_dev_extent(device, dev_extent_want, &dev_offset,
+		ret = find_free_dev_extent(device, dev_extent_want, 0, &dev_offset,
 					   &max_avail);
 		if (ret && ret != -ENOSPC)
 			return ret;
@@ -6055,12 +6059,12 @@ static int gather_device_info(struct btrfs_fs_devices *fs_devices,
 		if (ret == 0)
 			max_avail = dev_extent_want;
 
-		if (max_avail < ctl->dev_extent_min) {
+		if (max_avail < min_hole) {
 			if (btrfs_test_opt(info, ENOSPC_DEBUG))
 				btrfs_debug(info,
 			"%s: devid %llu has no free space, have=%llu want=%llu",
 					    __func__, device->devid, max_avail,
-					    ctl->dev_extent_min);
+					    min_hole);
 			continue;
 		}
 
@@ -6296,6 +6300,77 @@ struct btrfs_chunk_map *btrfs_alloc_chunk_map(int num_stripes, gfp_t gfp)
 	return map;
 }
 
+/* Find all copies before publishing any part of the chunk map. */
+static int find_dup_stripes(struct btrfs_device *device, u64 stripe_size, u64 *offsets)
+{
+	u64 pos = 0;
+	int nr = 0;
+
+	while (nr < BTRFS_DUP3_STRIPES) {
+		u64 len;
+		int ret;
+
+		ret = find_free_dev_extent(device, stripe_size, pos, &pos, &len);
+		if (ret)
+			return ret;
+		while (len >= stripe_size && nr < BTRFS_DUP3_STRIPES) {
+			offsets[nr++] = pos;
+			pos += stripe_size;
+			len -= stripe_size;
+		}
+		/* The remaining tail cannot hold another stripe. */
+		pos += len;
+	}
+	return 0;
+}
+
+/*
+ * Prefer the usual contiguous layout. If it cannot hold the requested
+ * extent, try to place its full-length mirrors separately on one device.
+ * Return 1 with three offsets for a fragmented allocation, 0 to use the
+ * contiguous allocator, or a negative error. The caller holds chunk_mutex.
+ */
+static int find_fragmented_dup_space(struct alloc_chunk_ctl *ctl,
+				     struct btrfs_device_info *devices_info,
+				     u64 extent_size, u64 *offsets)
+{
+	u64 size = max_t(u64, BTRFS_STRIPE_LEN, round_up(extent_size, BTRFS_STRIPE_LEN));
+
+	size = min(size, round_down(ctl->dev_extent_max, BTRFS_STRIPE_LEN));
+	if (!ctl->ndevs || devices_info[0].max_avail >= size * ctl->dev_stripes)
+		return 0;
+retry:
+	for (int i = 0; i < ctl->ndevs; i++) {
+		struct btrfs_device_info *di = &devices_info[i];
+		int ret;
+
+		if (di->max_avail < size)
+			break;
+		if (di->total_avail < size * ctl->dev_stripes)
+			continue;
+		ret = find_dup_stripes(di->dev, size, offsets);
+		if (ret == -ENOSPC)
+			continue;
+		if (ret)
+			return ret;
+
+		devices_info[0] = *di;
+		ctl->ndevs = 1;
+		ctl->num_stripes = ctl->dev_stripes;
+		ctl->dev_extent_size = size;
+		ctl->chunk_size = size;
+		return 1;
+	}
+	/* A splittable request may still make progress with a smaller chunk. */
+	if (devices_info[0].max_avail >= ctl->dev_extent_min)
+		return 0;
+	if (size > BTRFS_STRIPE_LEN) {
+		size = BTRFS_STRIPE_LEN;
+		goto retry;
+	}
+	return -ENOSPC;
+}
+
 static void set_real_chunk_type(struct btrfs_chunk_map *map)
 {
 	map->type = map->on_disk_type;
@@ -6311,7 +6386,7 @@ static void set_real_chunk_type(struct btrfs_chunk_map *map)
 
 static struct btrfs_block_group *create_chunk(struct btrfs_trans_handle *trans,
 			struct alloc_chunk_ctl *ctl,
-			struct btrfs_device_info *devices_info)
+			struct btrfs_device_info *devices_info, const u64 *dup_offsets)
 {
 	struct btrfs_fs_info *info = trans->fs_info;
 	struct btrfs_chunk_map *map;
@@ -6336,8 +6411,11 @@ static struct btrfs_block_group *create_chunk(struct btrfs_trans_handle *trans,
 		for (int j = 0; j < ctl->dev_stripes; j++) {
 			int s = i * ctl->dev_stripes + j;
 			map->stripes[s].dev = devices_info[i].dev;
-			map->stripes[s].physical = devices_info[i].dev_offset +
-						   j * ctl->dev_extent_size;
+			if (dup_offsets)
+				map->stripes[s].physical = dup_offsets[j];
+			else
+				map->stripes[s].physical = devices_info[i].dev_offset +
+							   j * ctl->dev_extent_size;
 		}
 	}
 
@@ -6421,11 +6499,19 @@ struct btrfs_block_group *btrfs_create_chunk(struct btrfs_trans_handle *trans,
 	if (ret < 0)
 		return ERR_PTR(ret);
 
+	if (type & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) {
+		u64 offsets[BTRFS_DUP3_STRIPES];
+
+		ret = find_fragmented_dup_space(&ctl, devices_info, extent_size, offsets);
+		if (ret < 0)
+			return ERR_PTR(ret);
+		if (ret > 0)
+			return create_chunk(trans, &ctl, devices_info, offsets);
+	}
 	ret = decide_dev_extent_size(fs_devices, &ctl, devices_info);
 	if (ret < 0)
 		return ERR_PTR(ret);
-
-	return create_chunk(trans, &ctl, devices_info);
+	return create_chunk(trans, &ctl, devices_info, NULL);
 }
 
 /*
