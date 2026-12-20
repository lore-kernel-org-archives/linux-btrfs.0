Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755331;
	b=x7Am0qsT7GeDL27q0oFSDV2PRFOEjYk1m16xNi1w0JQjYnw9dNHWEQ+l5M3/dfwR3b2a
	 Xq6dnaVb32IJnH8WloliLyt2EzWLT1rBmUsjEWgPuCi4GYBm9LLxhQV8r7ALTUayUcT0y
	 Is5MllGeQ0GESoLTczkFa676rwzE648GVVyr3kgWGzCU8u2tGkxYNRo2sDeOilkNr+k8R
	 eDLdSrWDfF4yTVJvu2eBUQlIYxemH36YeDvnMC4ivm2ap0kNlXYOxpCkwRSgGvOuw7x5N
	 RsW91iS8zXjj07S3mqj8IAH71e/cbtS2BzFOIaJqhXGuoOxjxM5E3wed//Lv3BlC3pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OfESV03eF70TeDqVLWvcqwYBKjJXGbb759iaiL3RLes=;
	b=Esd1kOmkzlWeMgtB4KUgDSJe6ftvo4HOMUIVMafSjTU+20WcOWQDH4Je6qiJe8d4a/Yn
	 kzfFdxx58zgqufFSceC7lvE5DYmAad0pa81Dl+8otOQUYrqPz8Wppk0dznfxBY7MM2BkT
	 cBEMbpVijvwKtgwRwoxNDy1Zq+eSUPdfDinfk5JMFChxr8AlEhow4BIfB9zDOgO6zSiwN
	 zIO1MYNI2Aii7WFdOSVQRng+yKQXDDnhgGKz/6yiw19m47tRm6VyEOiAfjkvr0nyMVVqI
	 KffLCq/sX+J72P8GaTLF2w9s9xAu6BUhBwul7IDnshDRHgWX83d0BxgO0wK9yAl9siQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1rh0xpC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573D0606A685
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 08:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1rh0xpC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755331;
	b=yK4H1G/hkY+PJNpvt9bclb1ObJ2/Qq4mSJCgohx7ivIlbx9r9wO9iodWQ24szDF5FayI
	 ++Ebfo9PYc10TKpglDPKZNjndfnY2H/uMlHaSUyCXk6P4M0nZ3HDDxgeR7nA/l78iLbCX
	 P9U4UufrnHb9FiP4LAkglcYI8BTf1/QP8xlzYRbAxtqVBhuXai0De3mZ1FYzc10HgjZhb
	 lpNWZzdsBLODUW8kr2lh13MdlX5Q0yfAFYieUIAE4V+XRTq37f41+Rpbg+dOlF2i0e4rY
	 P7W2V0uAX1Tmmv5hC9y4JT+aK+3ALsS6sU0i/p0R7+ZVBCWYcWzKc8IMKiMCq4alHmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755331;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OfESV03eF70TeDqVLWvcqwYBKjJXGbb759iaiL3RLes=;
	b=gKGElK0Zgfs1FiGete3iSsPQujj5qTAkgRTsHrujywRKNmW2R34DsUhTOBuCgU0kQHef
	 D8SX+a/6o3Z65dVfWGEMPa6S31hbKV1begz6Czm89c4d2SYD0TlLJP2T82kC698FXw+cN
	 rowNpjyukOIyebT7of/9jcSeajx4g6dwneqwAZkJQ4VvMoL3qA1Q/t/tto1ddx9Jul1sj
	 b5Q+ioIF9TvRGtHV25duZXF6UfUJV3KsQLrEUUl7bcPRFG1Et9CBo8jtFj6oGhxiJ/fer
	 DZk82pYS3LOwS99I0+WdSDh1s4hcdXVouORWBNwASaUTlUuxkWju+7LMenC5e9QUXeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D49E1F000DD;
	Sun, 20 Dec 2026 08:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755330;
	bh=OfESV03eF70TeDqVLWvcqwYBKjJXGbb759iaiL3RLes=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n1rh0xpCcIxAGr4xeRdGLA879R5xqqmAn/zg/br7t3j0TppbbNZf13PMNCUcbD5uN
	 5GXZU9N/Holoe1HkwIX4a6AsJR8zHRPLnpikIMWUWQ7LXfqaykQfn1xd35rUlY7Scs
	 BwHzodntdv5qM5iddVyZgNIrEiBX5TjgPdtJevP88WvrLbiziFa4ftEBM5ADJogC2S
	 wLresyZEq/ELCfF6pL2yMzWr0fJNDAfxT7jGfqTXuTJ5FjMdcu0xyIiVSw88Qi4+hz
	 fSL0LCSZPjslJwnaDuJ77ykeVRkmdMtskmRNivOtykm8W95m9wBnbqhB1hibYkl3RS
	 HtZ5abdteIHVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC84155BB0;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:25:52 +0100
Subject: [PATCH 4/4] btrfs: defrag: check ordered extents once for ready
 folios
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
Message-Id: <20261220-perf-btrfs-defrag-series-v1-4-bfb7b5e7c95e@gmail.com>
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755328; l=4956;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=AtFuiBciboL7YkU/M8Jq3wB+G/r+21aRyt41D7W4P0Y=;
 b=74TWj41molqaQoGZ0+TN13NfwdX+bjrp7Uk2El7a/hpgFnsVBnod7NyTmSPL8umRWb8haTX12
 NT3ZdI00rKcBKDcl3SVy25mfRwYn5C0XIcTs5i59a4oo5aqLpIITsaV
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

When preparing a range for defrag, we lock and unlock the extent
for each folio to check for ordered extents. We then take the
extent lock again for the entire range to recheck the targets.

Try to lock the existing folios without waiting. If they are all
mapped, uptodate and not under writeback, use the range lock for
both the ordered extent check and target revalidation. Cover the
full span of the folios even for a partial target.

If any folio is missing or busy, or the ordered range cannot be
locked, drop all folio locks and references before trying the
original path. Waiting for an ordered extent may require writeback
of those folios. Mark folios accessed only after the batch succeeds.

On a cached 4 MiB file with 4 KiB folios, this reduces calls to
btrfs_lookup_ordered_range() from 1024 to 16 during defrag.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 68 +++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 61 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index cf59dd23344b33..15c95efca7df46 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/sched.h>
+#include <linux/swap.h>
 #include "ctree.h"
 #include "disk-io.h"
 #include "transaction.h"
@@ -1130,6 +1131,58 @@ static void defrag_one_locked_target(struct btrfs_inode *inode,
 	}
 }
 
+static void defrag_release_folios(struct folio **folios, unsigned int nr)
+{
+	for (unsigned int i = 0; i < nr && folios[i]; i++) {
+		folio_unlock(folios[i]);
+		folio_put(folios[i]);
+		folios[i] = NULL;
+	}
+}
+
+/*
+ * If all folios are ready, check for ordered extents once under the
+ * range lock that we need for the final target scan anyway. Return the
+ * exclusive end of the locked folios, or zero to retry one folio at a time.
+ */
+static u64 defrag_try_lock_folios(struct btrfs_inode *inode, u64 start, u32 len,
+				  struct folio **folios, unsigned int nr_pages,
+				  struct extent_state **cached_state)
+{
+	struct address_space *mapping = inode->vfs_inode.i_mapping;
+	unsigned int nr = 0;
+	u64 cur = start;
+
+	while (cur < start + len) {
+		struct folio *folio;
+
+		if (nr == nr_pages)
+			goto fallback;
+		folio = __filemap_get_folio(mapping, cur >> PAGE_SHIFT,
+					    FGP_LOCK | FGP_NOWAIT, 0);
+		if (IS_ERR(folio))
+			goto fallback;
+		folios[nr++] = folio;
+		if (!folio_test_private(folio) || !folio_test_uptodate(folio) ||
+		    folio_test_writeback(folio))
+			goto fallback;
+		cur = folio_next_pos(folio);
+	}
+
+	if (!btrfs_try_lock_ordered_range(inode, folio_pos(folios[0]), cur - 1,
+					  cached_state))
+		goto fallback;
+
+	for (unsigned int i = 0; i < nr; i++)
+		folio_mark_accessed(folios[i]);
+	return cur;
+
+fallback:
+	/* Waiting for an ordered extent may require writeback of these folios. */
+	defrag_release_folios(folios, nr);
+	return 0;
+}
+
 static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 			    u32 extent_thresh, u64 newer_than, bool do_compress,
 			    u64 *last_scanned_ret)
@@ -1140,7 +1193,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	LIST_HEAD(target_list);
 	struct folio AUTO_KFREE(*folios);
 	const u32 sectorsize = inode->root->fs_info->sectorsize;
-	u64 cur = start;
+	u64 cur;
 	const unsigned int nr_pages = ((start + len - 1) >> PAGE_SHIFT) -
 				      (start >> PAGE_SHIFT) + 1;
 	struct extent_changeset *data_reserved = NULL;
@@ -1168,7 +1221,12 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	if (ret < 0)
 		return ret;
 
+	cur = defrag_try_lock_folios(inode, start, len, folios, nr_pages, &cached_state);
+	if (cur)
+		goto locked;
+
 	/* Prepare all pages */
+	cur = start;
 	for (int i = 0; cur < start + len && i < nr_pages; i++) {
 		folios[i] = defrag_prepare_one_folio(inode, cur >> PAGE_SHIFT);
 		if (IS_ERR(folios[i])) {
@@ -1188,6 +1246,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	ASSERT(folios[0]);
 	/* Lock the pages range */
 	btrfs_lock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
+locked:
 	/*
 	 * Now we have a consistent view about the extent map, re-check
 	 * which range really needs to be defragged.
@@ -1212,12 +1271,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 unlock_extent:
 	btrfs_unlock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
 free_folios:
-	for (int i = 0; i < nr_pages; i++) {
-		if (!folios[i])
-			break;
-		folio_unlock(folios[i]);
-		folio_put(folios[i]);
-	}
+	defrag_release_folios(folios, nr_pages);
 	btrfs_delalloc_release_extents(inode, len);
 	if (last_defrag_end < start + len)
 		btrfs_delalloc_release_space(inode, data_reserved, last_defrag_end,

-- 
2.56.1


