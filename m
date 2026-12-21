Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842826;
	b=O9g6AKSP53uWwEPCS1QnsWjXVOByc1H8CwoHeiRnEf+mAOkltcM1sSxBUHe6Xg+OuA19
	 4f3Rjc4LG7RIeDbzDye/aQzCIywNoX87xrtBwtmgNpzfGanropgTDXoNa6W7UaJZ4cX65
	 TF393+iVo39CBLHWHDcP5FhPYwMVGvGx+IFYMEv4UhlsgMgEmjjnqSE+8UVC3TITmuFih
	 Rp7TE/9BPBfnj+m0fSryfUIQn2yZO2srH4ysto7l30KXxMrH7UfkmxIO8oOy44+vhqrSj
	 8USCnTkQa64NK+gR+JDL5IwYSQgKOWMcvJBXKVfX3Oduj3X05/ZvbpE7NPEmDITeSoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ujejaZVlpNppeKwqMbQVitiNJ08ktxlYjeFcZdFhCvA=;
	b=siD8cWzDgKLmBJTMVpGeo9kiPaBz7MkTMPk0Z1PCsfq+7FZZLYayFjPLNXoegvo3zB5N
	 T9L6lYqH86X8zhCjqGD2risP8+t+TyXKPKkJIW9E/4pjMTbPxeg9Eb1ENNkxXar23vxYt
	 /3JdHuV6+vhqQWCgVBhUK/19y7fDfJNATrCPvy5rSC3HggF0D4ZT9dpfYoMxS8t1cZq94
	 2j/SuyIjUkc1FquiUlQxixG1NNGBKwbxqw9o8ysjoEzfUOkSfrhpp+mk7WXGQ6nEWTDnv
	 1w9fFg/uxX+wyAN8e7i5770gYEEQi/z937DmUqB9jPu4tEP32TX/GQ6EA0YHSoyTyJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTxgmr2k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64423606A684;
	Mon, 21 Dec 2026 08:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTxgmr2k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842826;
	b=cy75DdULct12ZEt/iI/gVLRPJs8cuzl5nH50u6s/93LXhIfTRI7SKuH8G87zjrtu+/pR
	 lbkQ3H+BdX/8kRZfbIfvsRcM1UXrLcPtFNfkxfO0G8hw2zLcJVMGWBIpp06VUtNdirlnV
	 Qhu8aSF8LnbUamGRVTVOxjLkl67KTiQQmLDZrKNt4YtVUrsLA1VxVHyxj0/Ia63VoOjwl
	 d7mvRoJVkoolRTN60RVlvBv9h+QIBTcUY6CgxI0HIOSB4Bmwd0nd+66gEQzm7lurXT6oT
	 XQrjxKNvPnt5/azP+hUec+c7wEBJ7yCVd73lfpoCfmMqK7Uuw68afAmYvr2928fBopg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ujejaZVlpNppeKwqMbQVitiNJ08ktxlYjeFcZdFhCvA=;
	b=fLVt/aV6pKQgZOLFTs4aKkAqKBQ9/x0ipHrk+ebPaMtN24CBLxl4NrOrHWVHDiaXAgTi
	 gs7S/HdN0+SSXzJPuVGUKQrcScVwYRjS1ihzUd7eFisEnVa4QKsVeD/doT0qziRHRsbEY
	 D0b03SCfZmyea5LZD5OeB3c0Tc9nNdQ39vvtItHSB7LBaX4y2YrIZ9rJ1llzLXT5zDD/Q
	 LEYhpKNQbPwJ4HB9TRWDMBtPjXdmQTNbZPJlGvpNunLBfMDhq/TeW0m2do9tcB8MPs8P2
	 SguToeTv94wphalCtwQyiOTvOu/xIUWbsKnqnMDY/DyNFEweVgS1hTzg27wv8/nXIOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6517B1F000E7;
	Mon, 21 Dec 2026 08:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842826;
	bh=ujejaZVlpNppeKwqMbQVitiNJ08ktxlYjeFcZdFhCvA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LTxgmr2kQr34NCScli0dv4PLKKJu+JqC7r++VNdmlOGau9DoV3F+QCA9PnvqH3c9a
	 OLgImcywEkKdLg2+CxqwayKjigq7dRfgByINmhHsn9LJj0KnNRwv0QfWjC1PCpfQxX
	 xd9hXmGjdEy2kcGD8prWcZo1C0plzLurEC1riOe8LHkAXnfdPbCBQKiunsIXzNhHBk
	 GgutABmFv5cL15r3icCdiyQhj0dNkfve9i9UFMLAMANu2RmzF/MB8t+FYzTB3Iyhl3
	 OfnyTDE0KQRgFauamebOvxDHncYOoX2z3zJBCrI1I0fwYcDU+NdJrFVGvCf+4ASZPt
	 lbuBmBjg5wnNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E547256119;
	Mon, 21 Dec 2026 08:47:04 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:47:06 +0100
Subject: [PATCH v7 4/4] btrfs: drop extents left past EOF when a NO_HOLES
 file grows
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
Message-Id: <20261221-btrfs-truncate-qgroup-v7-4-5e1459bbf026@proton.me>
References: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
In-Reply-To: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3120;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+MJSju/HKZ08dnLS4DfQJJHj02gCgXs1AU9p6C+UlpM=;
 b=kA0DAAoWcwdpo3piFP8ByyZiAGso54eixKpAPYYAoGK0AOKCD+CnV4gxGaELBIAY4RZLw+NxO
 Ih1BAAWCgAdFiEEiP/YVExU9vKmXiqOcwdpo3piFP8FAmso54cACgkQcwdpo3piFP8LxQD/adOh
 uA0KSYmyVrsOVZ/Q1+/d/qaZQuNoE4w+FNlODycA/31LKYBYaAV8BgGrgCWdnppKQd/d8UW5Q8c
 imTCyIAQF
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When a shrinking truncate fails, ordered extents that completed
in the meantime can already have set disk_i_size to the new size.
The file then keeps the new size, with file extent items still past it.

When the file grows again, maybe_insert_hole() drops these extents and
inserts a hole, but with NO_HOLES, the default, it returns early. Once
the inode is evicted, the old data shows up in a range that must read
as zeroes. After a write to that range, "btrfs check" reports "nbytes
wrong".

Drop the extents with NO_HOLES too, and only skip the insertion
of the hole. With NO_HOLES, still return early when there is no extent
to drop.

Found with fault injection. A 64 KiB file, truncated to 20000 bytes with
a failed allocation and extended to 64 KiB, showed old data after
a remount.

Fixes: 16e7549f045d ("Btrfs: incompatible format change to remove hole extents")
CC: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 799b8fe876e..f5058198e5a 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -5244,12 +5244,14 @@ int btrfs_truncate_block(struct btrfs_inode *inode, u64 offset, u64 start, u64 e
 	return ret;
 }
 
-static int maybe_insert_hole(struct btrfs_inode *inode, u64 offset, u64 len)
+static int maybe_insert_hole(struct btrfs_inode *inode,
+			     const struct extent_map *em, u64 offset, u64 len)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_trans_handle *trans;
 	struct btrfs_drop_extents_args drop_args = { 0 };
+	const bool no_holes = btrfs_fs_incompat(fs_info, NO_HOLES);
 	int ret;
 
 	/*
@@ -5257,8 +5259,11 @@ static int maybe_insert_hole(struct btrfs_inode *inode, u64 offset, u64 len)
 	 * Later, up in the call chain, either btrfs_set_inode_last_sub_trans()
 	 * or btrfs_update_inode() will be called, which guarantee that the next
 	 * fsync will know this inode was changed and needs to be logged.
+	 *
+	 * But if a truncate failed and left an extent past i_size, drop it, or
+	 * its data shows up again.
 	 */
-	if (btrfs_fs_incompat(fs_info, NO_HOLES))
+	if (no_holes && em->disk_bytenr == EXTENT_MAP_HOLE)
 		return 0;
 
 	/*
@@ -5281,7 +5286,9 @@ static int maybe_insert_hole(struct btrfs_inode *inode, u64 offset, u64 len)
 		return ret;
 	}
 
-	ret = btrfs_insert_hole_extent(trans, root, btrfs_ino(inode), offset, len);
+	if (!no_holes)
+		ret = btrfs_insert_hole_extent(trans, root, btrfs_ino(inode),
+					       offset, len);
 	if (unlikely(ret)) {
 		btrfs_abort_transaction(trans, ret);
 	} else {
@@ -5341,7 +5348,7 @@ int btrfs_cont_expand(struct btrfs_inode *inode, loff_t oldsize, loff_t size)
 		if (!(em->flags & EXTENT_FLAG_PREALLOC)) {
 			struct extent_map *hole_em;
 
-			ret = maybe_insert_hole(inode, cur_offset, hole_size);
+			ret = maybe_insert_hole(inode, em, cur_offset, hole_size);
 			if (ret)
 				break;
 

-- 
2.56.1


