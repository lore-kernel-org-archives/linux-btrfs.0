Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797899150;
	b=f+CzNx3FTsdOU96ekoFWRD6HcFztTtI4RDNAK6uBLdi8ViB+Jp6bc7W1CidcNMHqByrJ
	 eOSvwX+VmBuFvqcE1wAOQyIBsfukBUYXrGwgU40gGS7TWOBAatSXN5iSPINehidJ7k2s3
	 fN7Sa+MwkLkSNl5Pn1aw4rshHzrj1+SAwJJ6sAiT4ZWj6fe33rIlYqXInA07HaVExdomK
	 UJr/+Z+b6SkFRAtgsCZAFZ+qqTLaLtXlMZbLESPOFU7LDCQtYyH4zz6wlJjXG20Pr+ngO
	 /snM/pAvGEAettwVBdPIy7Ody6Xtds0pNN6aGY8EeiI2iznoOZy3djW9Bi/OnWN9uDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GgRrnRGIs/94BG+9tw8tKH1Q5cZtBMXNYmkPHMa+eDg=;
	b=IjaPU5adHXZHMYOG7b5JU56yFwhrTqBY5xJtYWWV5S0pLVI7q1LnN6gIrExw4IAofSOG
	 0htWrTXOFKWM7pbXvQrPGEo5ZRrsxxkIkGtayZwPBc8ZF0g7DcsvUf+SMXzHp5VBHVzAr
	 aWYW9XhyC2aoCDloSgmIYZHLd5yHHKbUXUti4ldqZ6a3GvwkQyHSSYbVWYVnZrfzLB9en
	 CnKfyLr0Bl48VkceFufkPMaj3QMieyTGMaQaa1XQX4VwOs2MoQWkBGCkBVm+5VDukR/69
	 tPEQJhLL+ZpuwIwZlzlnKUGLi4TjiKhgLMD1Uj7NnzJWYaLzlOyOvjy1F++iRYF0DkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ayCGCvh/";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C66606A33F;
	Tue, 22 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayCGCvh/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899150;
	b=g+2QjfCSZUuN1uLVNFd6h3jlkBSwWcBHAmrSZYSQFERXyn7llnNhdp/3RGp6vw3Yr7Vh
	 gjzMv9aQ+MGQByV3/hq7W9WZ0wQFzV+fdlm+OCekTf0dD8WPFZBjfNw2IPH8S3qfb4+EC
	 i/Pw+U1UrZ7i5qmy91djrrb2DtLMfUQrrKf10yTZiWLdMZzsvN+ZsBgXxP/Yyv7xCBxt1
	 yGtc11nxO2DfaV5qbMTUDo5zq9VRG1SxnV52AMU0V6OJ05B4fUS7wUzUfPdXVAGneD8EG
	 oU8N8NWC43a60J1++o/SfqhrSIDAapZNP/rgWg05Wricg0WuZveZs/zGuLhAooRv+QA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GgRrnRGIs/94BG+9tw8tKH1Q5cZtBMXNYmkPHMa+eDg=;
	b=Dz7c+bylpOXRgHkTb+91QSk9ZNjKxQ7FTDIaQfYRkh74eRL2JJlP/fEEx0HNsz8jlJTs
	 cGANsK3HkdKE61SZFCaGRADLF+d/zer/FMOjKiNv3oMOiudpFbLFw3HaTUUGRovItQF5Y
	 W6Z8sw3vNrNKkb3T9wrvkRkzykCzfIxWr9vPU4B86IJPql45++VaHX2rs3TGS8vVO6bPH
	 HD1516ZgzU8hmNaSTozhGwX5HuC7H26tz6SDGI8iiHHYfFbUccJnIWriqtbJs/1/o5I5s
	 2YdD2qDc912C4fPKclcWWnzq8dCYMqJHrH7cGfNGiAdmqPEMS1+25yKdrwzWfX9lwfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 181DC1F000DC;
	Tue, 22 Dec 2026 00:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899150;
	bh=GgRrnRGIs/94BG+9tw8tKH1Q5cZtBMXNYmkPHMa+eDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ayCGCvh/ziEseztTT6gjrG2xtmhDhwlGGcx9DlOjJyo8hWD4dUFr3nuG398jqIQPH
	 24u9HQWAM1IIzJd/St5F7nTegEU0MNGWH1mq9sncwY3o1NksuMFg6Ji5PVGf1CiIJK
	 vmsBgtctLUIXv57M9If0J2NUGB9cIsjqZivKILPuEDERlGOoRes14s089Ujn3MTvGP
	 BxtNxqNgeJ1YRplp+elRDADvL1bVu2tszVDxcDX11AO8REcWc4izXVlP78jysnww9O
	 xYuvbpZyJa/VI7iUnnZOZmQZSLVmilTfJeDvzShLus4h5lEYPMx7Kg6GRrSaGb3vFp
	 JzMntDguCs+Gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9ABD556555;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:50 +0100
Subject: [PATCH v8 5/6] btrfs: remember when a failed truncate left extents
 past EOF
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
Message-Id: <20261222-btrfs-truncate-qgroup-v8-5-a7a07963701b@proton.me>
References: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
In-Reply-To: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6276;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=05f16pvEBB0KOYeYhL2EVslBojzDxqOkODnAq21i8Cs=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw10rNMPnJf3Ypv17tk+xZVTp/othM+2lpxnGfz35W
 +XDBP9jHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjIn2BGhq/xV47knFwdtXzK
 N+GPr34sV+eK9Q/Nlrxf423xZSWbiw/D/8w15r7cC2vT3j6enyLxIOaQy9qDAiqzAwrkuYSOFNR
 5sgEA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A shrinking truncate can fail after ordered extents already lowered
disk_i_size, for example when a later allocation in btrfs_truncate()
fails. The file then keeps the smaller size, with file extent items
still past it.

btrfs_set_extent_delalloc() assumes that an inode without
BTRFS_INODE_PREALLOC has no extents past EOF, and counts every block
appended to it as new. The extents that the append replaces are never
subtracted, so "btrfs check" reports "nbytes wrong". btrfs_log_holes()
and SEEK_HOLE rely on the flag too, to know that nbytes can include such
extents.

The flag itself does not fit here: it allows NOCOW writes, which a zoned
file system does not support, and it stays set for good. Add
BTRFS_INODE_EXTENTS_PAST_EOF to the runtime flags and check it in these
places too. Set it when a failed truncate made the file smaller, and when
an inode is read that has more bytes than fit below its size.

Found with fault injection. Truncating a 64 KiB file to 20000 bytes with
a failed allocation and appending to it gave the wrong nbytes.

Fixes: 2766ff61762c ("btrfs: update the number of bytes used by an inode atomically")
Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/btrfs_inode.h | 12 ++++++++++++
 fs/btrfs/file.c        |  2 +-
 fs/btrfs/inode.c       | 24 +++++++++++++++++++++---
 fs/btrfs/tree-log.c    |  2 +-
 4 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 289d29a2591..9809b5d4528 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -109,6 +109,11 @@ enum {
 	 * set after acquiring it must retry with the exclusive lock.
 	 */
 	BTRFS_INODE_REFLINK_SRC,
+	/*
+	 * A failed truncate may have left regular file extent items past EOF,
+	 * so BTRFS_INODE_PREALLOC being clear does not mean there are none.
+	 */
+	BTRFS_INODE_EXTENTS_PAST_EOF,
 	/*
 	 * Indicate this is a directory that points to a subvolume for which
 	 * there is no root reference item. That's a case like the following:
@@ -405,6 +410,13 @@ static inline bool btrfs_is_free_space_inode(const struct btrfs_inode *inode)
 	return test_bit(BTRFS_INODE_FREE_SPACE_INODE, &inode->runtime_flags);
 }
 
+/* Tell if there can be file extent items past EOF. */
+static inline bool btrfs_may_have_extents_past_eof(const struct btrfs_inode *inode)
+{
+	return (inode->flags & BTRFS_INODE_PREALLOC) ||
+	       test_bit(BTRFS_INODE_EXTENTS_PAST_EOF, &inode->runtime_flags);
+}
+
 static inline bool is_data_inode(const struct btrfs_inode *inode)
 {
 	return btrfs_ino(inode) != BTRFS_BTREE_INODE_OBJECTID;
diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index bb5351ac633..4f2dee74858 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -3621,7 +3621,7 @@ static loff_t find_desired_extent(struct file *file, loff_t offset, int whence)
 	 * bytes used matches its i_size, then it can not have holes.
 	 */
 	if (whence == SEEK_HOLE &&
-	    !(inode->flags & BTRFS_INODE_PREALLOC) &&
+	    !btrfs_may_have_extents_past_eof(inode) &&
 	    inode_get_bytes(&inode->vfs_inode) == i_size)
 		return i_size;
 
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 976a41b87b4..988e37bd327 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2849,7 +2849,7 @@ int btrfs_set_extent_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 	       end, blocksize);
 
 	if (start >= i_size_read(&inode->vfs_inode) &&
-	    !(inode->flags & BTRFS_INODE_PREALLOC)) {
+	    !btrfs_may_have_extents_past_eof(inode)) {
 		/*
 		 * There can't be any extents following eof in this case so just
 		 * set the delalloc new bit for the range directly.
@@ -3067,7 +3067,7 @@ int btrfs_reset_extent_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 	 * fail early.  Thus we want to do this before clearing EXTENT_DELALLOC.
 	 */
 	if (start >= i_size_read(&inode->vfs_inode) &&
-	    !(inode->flags & BTRFS_INODE_PREALLOC)) {
+	    !btrfs_may_have_extents_past_eof(inode)) {
 		/*
 		 * There can't be any extents following EOF in this case so just
 		 * set the delalloc new bit for the range directly.
@@ -4111,6 +4111,14 @@ static int btrfs_read_locked_inode(struct btrfs_inode *inode, struct btrfs_path
 				&inode->flags, &inode->ro_flags);
 
 cache_index:
+	/*
+	 * A truncate can have failed before the inode was evicted, or the file
+	 * system crashed. More bytes than fit below EOF are past it.
+	 */
+	if (S_ISREG(vfs_inode->i_mode) &&
+	    inode_get_bytes(vfs_inode) > ALIGN(inode->disk_i_size, fs_info->sectorsize))
+		set_bit(BTRFS_INODE_EXTENTS_PAST_EOF, &inode->runtime_flags);
+
 	btrfs_update_inode_mapping_flags(inode);
 	btrfs_set_inode_mapping_order(inode);
 
@@ -5502,8 +5510,10 @@ static int btrfs_setsize(struct inode *inode, struct iattr *attr)
 again:
 			ret2 = btrfs_wait_ordered_range(BTRFS_I(inode), 0, (u64)-1);
 			if (ret2) {
+				/* The size stays at newsize. */
 				up_write(&BTRFS_I(inode)->i_mmap_lock);
-				return ret2;
+				ret = ret2;
+				goto flag;
 			}
 			filemap_invalidate_lock(inode->i_mapping);
 			folio = ERR_PTR(-ENOENT);
@@ -5532,6 +5542,14 @@ static int btrfs_setsize(struct inode *inode, struct iattr *attr)
 			i_size_write(inode, BTRFS_I(inode)->disk_i_size);
 			filemap_invalidate_unlock(inode->i_mapping);
 			up_write(&BTRFS_I(inode)->i_mmap_lock);
+flag:
+			/*
+			 * If the size went down anyway, extents can be left past
+			 * it, and later writes and fsyncs have to look for them.
+			 */
+			if (i_size_read(inode) < oldsize)
+				set_bit(BTRFS_INODE_EXTENTS_PAST_EOF,
+					&BTRFS_I(inode)->runtime_flags);
 		}
 	}
 
diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 5841ed53802..535f64dc9d3 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5649,7 +5649,7 @@ static int btrfs_log_holes(struct btrfs_trans_handle *trans,
 	 * and disk space used is greater than or equals to i_size, then there
 	 * are no holes.
 	 */
-	if (!(inode->flags & BTRFS_INODE_PREALLOC) &&
+	if (!btrfs_may_have_extents_past_eof(inode) &&
 	    i_size <= inode_get_bytes(&inode->vfs_inode))
 		return 0;
 

-- 
2.56.1


