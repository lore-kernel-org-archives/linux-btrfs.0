Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171693;
	b=wlCGZh4OWozbjN3wPSVfHQMj7zTkAYSuFmgyEMfR6uUw67LSkucOF/j+krdFlgj/bKyY
	 VGuZCD3fZ4IwRsxzSRcLZwLIxR7tzxeqfbenXCk2bs4CKi5Bb0r4IfnxzX/4YSWClm19z
	 8SvIqDExFT4KiUAAZbAZNdQlU0sgUVzuM1/TGc0Kp3HxMk88LTYLreFc304+0QZw+OcvI
	 QHV1eX/I+mBmaMpiK49Rz/4cj7dFLeyP7Bkco5/wFFBNy0I1IeIA8k3DoVDLpPIfEYLeZ
	 F5rkNBrZbQDyzZLld2kshXYcOHfNjcecVmLIbjz9gq+Eqh36qAjPNl+d7eZQWZdC2xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171693;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g+fOGCEhMqkybOsz+kKyyucWl0wUkgJx+HPi4J7gD5Q=;
	b=VF81lnAMUOLab/lEMNQr+qoVqZN8VbW5pL43Oqw1TJqz0fGFHW2G44A0wuwc8FIqBx6y
	 XPuFOZu08cqzRS1WGM5vGZiOk5Vu68lronlQIc7dMuzpfY4rIUu8/ExuNb6r0ES7qNBeR
	 shfOsurG85psAmQnT6s2B5D65WA4VC4MIrtLQqGXvhSikaLElF2dRA9FC9UW4Rm19DiBB
	 ZR8vOdB9aS6FGOucr9zSkvOXAgHsC6pQ0+Qz/3gnq5edEMtIELkioRgWZHA5i31oxsfdV
	 hqWHDvwhJjjmE9bi220RaBr+TgnEqvwwpzeHLQI74q5s9dIM7V6d2pCbUsXJKavlM8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJWNkqvB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F7C606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJWNkqvB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796171693;
	b=FZzZUHzDkGLhcOBn7isyAXBph0U5Qb2Q+3FCL0j6ID3Ld7nOAlP2fWogobN6LT9G0TSm
	 9xN1JpxjQHC4avAhgZYcst9KCCFEqZksF2x1oUqAXOrvgmPH67Vxv0uii4El0zUMmZc3b
	 bVBQ0TK79TJMEmOX563J7NhTj5RdPFnJt4JXXDv2ZCAhAy2sYuYAOXTj4RGcyyTobx7c4
	 I1U2ysYENykw1XSWZyMs48GoPrg8WePFgTlIUZJNefxJlCfZIuQ8vJN9JQfJi6Tc/zaX9
	 AA8DrHaaAHz1XVbU93huVv1jKe425rFdglZluvP8/nm/MZhjRw2ciy/uJgdbaBOzxyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171693;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g+fOGCEhMqkybOsz+kKyyucWl0wUkgJx+HPi4J7gD5Q=;
	b=lq+anS8oN82QcfSTjAjcNWysQVekOeI+W3t172N5xq/yK3mferUezCwq1ns89CoHbcAq
	 DiuiScmOHmh0nMHAN5US+YOBG9pFGbQHBtU5GlMiTB+ZnFF6BzPBzwxD0QWPTj2a3mhZ7
	 y04iPGhu3fIFaXiKnAZMPYvwW/ok4LpkfEH80BCM/Xu4qp3Z1x8fw2Y5/ku8+RETLf+tb
	 Ym2v7pltAoWscLLO2KTc2CTK7JVrtGfrAJT3Xeljt0AMg2iNv2ZmbTC7ehhJUDIjgrCml
	 DHB1gjI5exTvQRCn3SyUlYAC+zhuxr0gft1PYDv1fdNTXal0+jFEQlSbdIEhfdDU4fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FA7A1F00893;
	Wed,  2 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796171693;
	bh=g+fOGCEhMqkybOsz+kKyyucWl0wUkgJx+HPi4J7gD5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JJWNkqvBMx0uBEpJGNV/opWj8SQMb21Yez8FZiw8SB4GNoHUEp8dM1SOmAIBa4yRz
	 PxBa96O1uSLuzKKHi/rD0VZ1vAZUARtHM3vm1XB5PyC0koCII4lKlF4OOILpXHu7I7
	 4R15qjPytWqCxfvK6YGaezl5lAGQ30N/zmS8VNp5ZvyrrDs/Wdx0X8TtGo1Ur+pgLM
	 2pa6o+AoTmZD4TtnkOnd2c83iSX6NH65ZSEzXLyiSoqlFS++5H6MuXFAA4Kum2j/k6
	 wMwVSf3IWC70dp38rbN3ZKfRYst1hACWUwBzRcbIcb9piXNOkfEb40ngB1Ohw31B5i
	 b1cbAkFXxaJ4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3FB74F175;
	Wed,  2 Dec 2026 00:34:51 +0000 (UTC)
From: Karthick Kumaran via B4 Relay <devnull+karthickkumaran.asv.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 16:34:43 -0800
Subject: [PATCH 1/2] btrfs: fix lost inode flag updates between writeback
 and fileattr_set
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
Message-Id: <20261201-btrfs-inode-flags-race-v1-1-94aebc02daa1@gmail.com>
References: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com>
In-Reply-To: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, Anand Jain <anand.jain@oracle.com>, 
 Boris Burkov <boris@bur.io>, Leo Martins <loemra.dev@gmail.com>
Cc: linux-btrfs@vger.kernel.org, 
 Karthick Kumaran <karthickkumaran.asv@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796171691; l=5946;
 i=karthickkumaran.asv@gmail.com; s=20261201; h=from:subject:message-id;
 bh=scq267m9KuzQsHenvmiAVuUME+wAjyL/InbLXjBvGug=;
 b=MDxX14uAKn+7zigxdSt9AjRLXekYEzjbRRAnNjmcghVuWFpTsHXf30LvA7Y5BEHA9Ong1U50J
 eoC9FtX55z9Aq1Z2bRGgeM7Y9Esat5HFY2uExQIqhRwWYaowIXosvcW
X-Developer-Key: i=karthickkumaran.asv@gmail.com; a=ed25519;
 pk=HwK16Nrj8POCgNqn86RsHS7oXoo+y5CTJNTtHf95UBQ=
X-Endpoint-Received: by B4 Relay for karthickkumaran.asv@gmail.com/20261201
 with auth_id=1715
X-Original-From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
Reply-To: karthickkumaran.asv@gmail.com
Content-Transfer-Encoding: 7bit

From: Karthick Kumaran <karthickkumaran.asv@gmail.com>

compress_file_range() sets BTRFS_INODE_NOCOMPRESS on inode->flags with a
plain read-modify-write when it finds data incompressible.  It runs from
a writeback worker and does not hold the VFS inode lock.

btrfs_fileattr_set() (FS_IOC_SETFLAGS / FS_IOC_FSSETXATTR) holds the
inode lock, but it samples inode->flags into a local copy, starts a
transaction and possibly updates the compression property, and then
writes the whole local copy back:

  CPU 0 (ioctl)                  CPU 1 (writeback worker)
  btrfs_fileattr_set()
    flags = inode->flags;
    btrfs_start_transaction()
                                 compress_file_range()
                                   inode->flags |= NOCOMPRESS;
    inode->flags = flags;        <- NOCOMPRESS is lost

If the ioctl stores last, the NOCOMPRESS hint is lost and every later
writeback wastes CPU recompressing data we already know is
incompressible.  If the worker's store lands last, it can write back a
stale value and silently undo the user's chattr change.

Fix this by doing all runtime read-modify-write updates of inode->flags
under inode->lock via a new helper, btrfs_inode_change_flags(), and by
making btrfs_fileattr_set() apply only the bits it actually changed
relative to the value it sampled, rather than overwriting the whole
word. The store is done with WRITE_ONCE() since bit tests of
inode->flags remain lockless. inode->lock is a spinlock that the
writeback worker can safely take; taking the VFS inode lock there would
deadlock against callers that wait for writeback while holding it (e.g.
fsync).

The race can be reproduced by toggling an unrelated attribute with
FS_IOC_FSSETXATTR while writing back incompressible data on a
compress=zstd mount: the file ends up without NOCOMPRESS (no 'm' in
lsattr). KCSAN also reports it as a data race between
compress_file_range() and btrfs_fileattr_set().

Fixes: d2b8fcfe4315 ("btrfs: modify local copy of btrfs_inode flags")
Link: https://sashiko.dev/#/bug/linux-249f973b-6e85-4fe0-80d5-5b42e7be3e22
Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
---
 fs/btrfs/btrfs_inode.h | 27 ++++++++++++++++++++++++++-
 fs/btrfs/inode.c       |  2 +-
 fs/btrfs/ioctl.c       | 15 +++++++++++++--
 3 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index c9893a1e433b..7696ff41f915 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -323,7 +323,12 @@ struct btrfs_inode {
 		u64 ref_root_id;
 	};
 
-	/* Backwards incompatible flags, lower half of inode_item::flags  */
+	/*
+	 * Backwards incompatible flags, lower half of inode_item::flags.
+	 *
+	 * Once the inode is visible, read-modify-write updates must go through
+	 * btrfs_inode_change_flags()
+	 */
 	u32 flags;
 	/* Read-only compatibility flags, upper half of inode_item::flags */
 	u32 ro_flags;
@@ -389,6 +394,26 @@ static inline void btrfs_get_inode_key(const struct btrfs_inode *inode,
 	key->offset = 0;
 }
 
+/*
+ * Set and clear bits in inode->flags as one atomic update.
+ *
+ * inode->flags is modified at runtime from contexts that do not share a common
+ * lock: ioctls and property handlers run with the VFS inode lock held, while
+ * compress_file_range() sets BTRFS_INODE_NOCOMPRESS from a writeback worker
+ * that cannot take it.  Doing the read-modify-write under inode->lock makes
+ * sure that an update from one context never overwrites a concurrent update
+ * from another.  Readers that only test a bit may keep reading inode->flags
+ * locklessly.
+ */
+static inline void btrfs_inode_change_flags(struct btrfs_inode *inode,
+					    u32 set, u32 clear)
+{
+	spin_lock(&inode->lock);
+	/* Pairs with lockless readers of inode->flags. */
+	WRITE_ONCE(inode->flags, (inode->flags & ~clear) | set);
+	spin_unlock(&inode->lock);
+}
+
 static inline void btrfs_set_inode_number(struct btrfs_inode *inode, u64 ino)
 {
 	inode->vfs_inode.i_ino = ino;
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 402bbba0b11a..7ea5e4063cb7 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -977,7 +977,7 @@ static void compress_file_range(struct btrfs_work *work)
 
 mark_incompressible:
 	if (!btrfs_test_opt(fs_info, FORCE_COMPRESS) && !inode->prop_compress)
-		inode->flags |= BTRFS_INODE_NOCOMPRESS;
+		btrfs_inode_change_flags(inode, BTRFS_INODE_NOCOMPRESS, 0);
 cleanup_and_bail_uncompressed:
 	ret = add_async_extent(async_chunk, start, end - start + 1, NULL);
 	BUG_ON(ret);
diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ebb59d06b0c..5dd981e5dd1b 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -288,7 +288,9 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap,
 	unsigned int fsflags, old_fsflags;
 	int ret;
 	const char *comp = NULL;
+	u32 old_flags;
 	u32 inode_flags;
+	u32 changed;
 	bool prop_set = false;
 
 	if (btrfs_root_readonly(root))
@@ -322,7 +324,8 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap,
 	if (ret)
 		goto out;
 
-	inode_flags = inode->flags;
+	old_flags = READ_ONCE(inode->flags);
+	inode_flags = old_flags;
 	if (fsflags & FS_SYNC_FL)
 		inode_flags |= BTRFS_INODE_SYNC;
 	else
@@ -472,7 +475,15 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap,
 	}
 
 update_flags:
-	inode->flags = inode_flags;
+	/*
+	 * Only apply the bits we changed relative to old_flags.  inode->flags
+	 * may have been modified since we sampled it, e.g. by
+	 * compress_file_range() setting BTRFS_INODE_NOCOMPRESS from writeback,
+	 * and writing back our whole local copy would silently undo that.
+	 */
+	changed = inode_flags ^ old_flags;
+	btrfs_inode_change_flags(inode, inode_flags & changed,
+				 ~inode_flags & changed);
 	btrfs_update_inode_mapping_flags(inode);
 	btrfs_sync_inode_flags_to_i_flags(inode);
 	inode_inc_iversion(&inode->vfs_inode);

-- 
2.53.0


