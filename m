Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185357;
	b=L3ds9HwZ90K72LcJzoHKis3D2zG68cEtE/UBu3hH7XZk514RvhxAXGZG9eQHsgr6UCVE
	 ew2wuJpQlwldrwqaFnB5c1KStvyK7eGVIIWeGptMRdL+CB9wdo2rtuivheY+fzw8EW6TY
	 YnLdKct9ULpYlsTnUohtyi4C/1U7x5s+p0gZsmgR5EUxcI8YexOYxHKCWIDD/itAMkWCD
	 UMM5bQOM2WK2ytZZFKJnlJf5Zxy4etMl0QTm/ddNCm8jvVs1Hx8TxEy5yqnvOru1tyKcm
	 DOUfzUQGgNYx+ZbrVH+y4ZG8kC7F73cp6wz5UEdtOXX/u9FS1dpXuDHLi2Yu7BCsX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z9brW/m2IkmMQUeWmsQiaYSGgsdLhFhriP9fj2y1j+M=;
	b=y20FrWtkKXtMLFmSNSevGT/phEYY+uLFmj35NknLWCQkg1KtAR/1h9n+hsiA3ZzCb3sZ
	 10El5zB8CsYzKx76k19ttGSfLn/xktCEwT+UVf/J+xpIQSNJS7CX6asrnOdQO7rcvluBa
	 JgzFzFjo/As/U6MvyUnfkfcf5E8QcfF1b96zFJvKjYJcCQ3PGhDRjOKcOpPSJoY2bPEuG
	 dOrpMarye6AeOkTgacNLZRj9kfb+AubQ6RxhjFbKRXilm6j+WvC58bpwtFGLXvecul8vJ
	 TDNdxKC+ZLANX7NCXtqoUvOg/gE0Nm/tiCAFqlNxHrs94L+btppjxWtmlq1dMsSzF+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpGCDiFH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55965606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 07:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55965606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpGCDiFH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso488884eec.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185356; x=1798790156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9brW/m2IkmMQUeWmsQiaYSGgsdLhFhriP9fj2y1j+M=;
        b=BpGCDiFHFwddCaxZIzXe3HUgI3HHUP5ssXcCgmWmfFoiOsZgsJTt2Pm9uDyHkyqL9W
         KR7vHm1z9RXwo2dx0eL4vNyIWMYztzIajMzzVNrJh4GM2IHjiLbFCdbJ+VDxwFSr7f+Q
         Nx7DhJtpTg1QVJM7BjVuziRDfw4R2LU1aQiG32gqaTiQd7UmOa3Lf9s2Bfz/DRGTbzzv
         53LnC4jy+ilnWQppRySNkdDtkZcagZMyrC4iFAq9CXL+vjJLn/qgr5vsq2wEfuJKeZum
         4P9GbIF+CE69JcEX15AF2rSwNxp8DmBbvbnMhoGAhZsy2e9pswoEIfIhcqKEwdyu7Q5Y
         f8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185356; x=1798790156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9brW/m2IkmMQUeWmsQiaYSGgsdLhFhriP9fj2y1j+M=;
        b=0gEbZJ8cjgQ/DiZvxLnKXGFwBkiD3hKukXfsSbdKniaK9eqc4HHd95LgYiVKb3NjAc
         Lb087IvQKYICzwOg5qAqmNiKoCBXxGNEePF10yH6Vs3uObSCiark8FAHb2cF0u6IK3bG
         vnzVnN0tl/VO/yU4PW9+xy4JJvpmBYsJX0Ob49VDkUNmfvxc4zRfNHmLWcTDTa1BDLPJ
         +Fsb0D2N3NueiosDiKEOMzV339NJB6fA55caLCaOBOmrl2C7i4yn6FSjUyhw7+f0o55k
         LfNrTwGHi6Grf8rUeiPgmgKqtgLSZCVUCPvvuaKuhSQ9qboBn66M9xyy/Qrv1b5StZ/+
         WIIw==
X-Forwarded-Encrypted: i=1; AL+hErFaYU801eK2FZRxwV/06Nkf3GOMlqeANM/f6Nyh2//Al4ojWmJH72wauw4oFHyZfE/p2C5WLauM1/6AZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Xa2kX1GKVkvOpjVx1oHrJxaXkE+N+2ikpbW8NF6gpbY19I7L
	hN8CoigVgLbnOs44+GlIOcfkcL9lR+3z2qlXAGE+pDwsMzbSVapVClq4
X-Gm-Gg: AZFdTZdWTpDqdtqSvw4rpOuFXGZlz7lAdhXx69bfYu4gZcecv/FJYDtApJnm+KHiCc3
	tFK4/X2BDsMp+PlpzjZTsu1KC+8ZQIBgyj0iHNPzcVBtedP6AfF6vB/zNJVpkSX6s+OBWKirwOe
	QNxxg08UUW/4gyLoXCnkNAMY0jvNnuANgGBXHEn7vlk5TPLKmfDcv6IYTeY0vWDBvh1c0SaE8/f
	NYVTMMS9y5nFjk1pIFWMq3M/Qp5fcK0DMStwRSrDySzZmxp6OQWeMymy04BJwKKAWBqW3TYi5MY
	/agv5fz4+BUig6QDMFdiYf43e2oflknPHy4AvGJ7alT2BhCACRIvcZVZY/Hnb/PrX7DC5P92waA
	Ejb0hk9U82rFtUziJaQLkzHX3jpWhRqzy6K6pKxghz74dah4Q7R71ffCJIjMMKJOdGy37hxdWRp
	JSSoskmiUfAo5ezd+yGjITc+pb/BPgHqjNlo8gECra16FEfIl90BVkr9t1fKGIvEvDskZSAJ/PO
	4pok2wzb5Il7BG50gDfUJ9ixQnRxfrq2+uBWf1p+KsO/vuKAg4IdSJBwa6C0TCD1J+pNAalEMVi
	pQNYenUk+ghKETR0HFu9Aip0PApFRIBvPWcEeCaL/s/1JimPT7WU0jJ77i8Q/zE0bJYLhZycyR3
	FJuOFKKmvCpf3lSYgo7ukEf159h8l2wULRsLdB9iB
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr16940772eec.9.1798185356382;
        Thu, 24 Dec 2026 23:55:56 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm34129641eec.3.2026.12.24.23.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:56 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: dsterba@suse.com,
	mason@kernel.org
Cc: fdmanana@suse.com,
	boris@bur.io,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 2/2] btrfs: serialize the writepage fixup worker with reflinks
Date: Fri, 25 Dec 2026 16:55:49 +0900
Message-ID: <20261225075549.2029691-2-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225075549.2029691-1-holyting07@gmail.com>
References: <20261225075549.2029691-1-holyting07@gmail.com>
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

btrfs_clone() copies a file extent item of the source inode into a buffer,
releases the path, and adds a reference to the extent only after it has
started a transaction.  The file extent items in the source range must not
change in between.  To ensure that, the caller keeps writers out with the
VFS lock and the i_mmap_lock, and it has flushed delalloc and waited for
the ordered extents in the source range.

The writepage fixup worker can still change them.  It takes neither of the
two locks, so if a folio got dirty without a space reservation, the worker
may set delalloc in the source range while btrfs_clone() is running.  When
the folio is then written, the old extent is dropped.  If the delayed ref
for this has been run before btrfs_clone() gets its transaction handle,
btrfs_clone() adds a reference to an extent that doesn't exist anymore:

  BTRFS error (device vdc): extent item not found for insert, bytenr 18350080 num_bytes 524288 parent 0 root_objectid 5 owner 3262 offset 0
  BTRFS error (device vdc): failed to run delayed ref for logical 18350080 num_bytes 524288 type 178 action 1 ref_mod 1: -117
  BTRFS error (device vdc state A): Transaction 9 aborted (-EUCLEAN)

Commit d8b552424210 ("Btrfs: fix race between reflink/dedupe and
relocation") fixed the same race with replace_file_extents() by locking the
source range.  This lock also kept the worker out.  Commit 5d6f0e9890ed
("btrfs: stop locking the source extent range during reflink") removed it,
and made replace_file_extents() take the i_mmap_lock instead, but not the
worker.

Take the i_mmap_lock in shared mode in the worker, too, but don't wait for
it.  The workqueue is ordered, so one waiting work would block the fixups
of all other files.  The folio keeps its fixup state, and the next
writeback queues it again.

Such folios of the locked files now can't be written until the lock is
released.  So a task that holds it must not wait until there are fewer
dirty pages.  Only start writeback in btrfs_replace_file_extents() and
btrfs_punch_hole(), and throttle reflink and dedupe after the locks have
been released.

An AI assistant was used to find the bug and to write the fix.

Fixes: 5d6f0e9890ed ("btrfs: stop locking the source extent range during reflink")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested on mainline in VMs with a reproducer that I'll send to the
maintainers privately.  Without the patches, it hits the race after a few
attempts.  With them, 200 attempts don't hit it, also with lockdep.

This doesn't fix the same race with the merge of reloc trees, which Zygo
Blaxell described in [1].  replace_path() doesn't take the i_mmap_lock.

Patch 1/6 of "btrfs: fix truncates that fail at the qgroup limit" [2] waits
for the fixup worker with the i_mmap_lock held, until the folio isn't dirty
anymore.  With this patch, the worker does nothing then, and the loop there
doesn't end.  It could use btrfs_fixup_range() from patch 1 instead.

reflink.c needs a small change for 7.4.y.  6.18.y needs different patches,
the worker looks different there.

[1] https://lore.kernel.org/linux-btrfs/aw0dHePYufjzt2-_@hungrycats.org/
[2] https://lore.kernel.org/linux-btrfs/20261222-btrfs-truncate-qgroup-v8-1-a7a07963701b@proton.me/

 fs/btrfs/disk-io.c | 19 +++++++++++++++++++
 fs/btrfs/disk-io.h |  1 +
 fs/btrfs/file.c    |  4 ++--
 fs/btrfs/inode.c   | 14 +++++++++++++-
 fs/btrfs/reflink.c |  6 ++----
 5 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 1940789b38..caf3871e57 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4709,6 +4709,25 @@ void btrfs_btree_balance_dirty(struct btrfs_fs_info *fs_info)
 	__btrfs_btree_balance_dirty(fs_info, 1);
 }
 
+/*
+ * For callers that hold an i_mmap_lock. Folios that were dirtied without a space
+ * reservation can't be written while it's held, so don't wait here until there
+ * are fewer dirty pages.
+ */
+void btrfs_btree_balance_dirty_async(struct btrfs_fs_info *fs_info)
+{
+	if (current->flags & PF_MEMALLOC)
+		return;
+
+	btrfs_balance_delayed_items(fs_info);
+
+	if (__percpu_counter_compare(&fs_info->dirty_metadata_bytes,
+				     BTRFS_DIRTY_METADATA_THRESH,
+				     fs_info->dirty_metadata_batch) > 0)
+		balance_dirty_pages_ratelimited_flags(fs_info->btree_inode->i_mapping,
+						      BDP_ASYNC);
+}
+
 void btrfs_btree_balance_dirty_nodelay(struct btrfs_fs_info *fs_info)
 {
 	__btrfs_btree_balance_dirty(fs_info, 0);
diff --git a/fs/btrfs/disk-io.h b/fs/btrfs/disk-io.h
index f17abaf5d1..201801ac56 100644
--- a/fs/btrfs/disk-io.h
+++ b/fs/btrfs/disk-io.h
@@ -83,6 +83,7 @@ struct btrfs_root *btrfs_extent_root(struct btrfs_fs_info *fs_info, u64 bytenr);
 
 void btrfs_free_fs_info(struct btrfs_fs_info *fs_info);
 void btrfs_btree_balance_dirty(struct btrfs_fs_info *fs_info);
+void btrfs_btree_balance_dirty_async(struct btrfs_fs_info *fs_info);
 void btrfs_btree_balance_dirty_nodelay(struct btrfs_fs_info *fs_info);
 void btrfs_drop_and_free_fs_root(struct btrfs_fs_info *fs_info,
 				 struct btrfs_root *root);
diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index c9f8a942f1..1c94fe00c9 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2582,7 +2582,7 @@ int btrfs_replace_file_extents(struct btrfs_inode *inode,
 		}
 
 		btrfs_end_transaction(trans);
-		btrfs_btree_balance_dirty(fs_info);
+		btrfs_btree_balance_dirty_async(fs_info);
 
 		trans = btrfs_start_transaction(root, rsv_count);
 		if (IS_ERR(trans)) {
@@ -2821,7 +2821,7 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 	else
 		updated_inode = true;
 	btrfs_end_transaction(trans);
-	btrfs_btree_balance_dirty(fs_info);
+	btrfs_btree_balance_dirty_async(fs_info);
 out:
 	btrfs_unlock_extent(&BTRFS_I(inode)->io_tree, lockstart, lockend,
 			    &cached_state);
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index b5abc13b61..db84feddcf 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2989,7 +2989,19 @@ static void btrfs_writepage_fixup_worker(struct work_struct *work)
 		container_of(work, struct btrfs_writepage_fixup, work);
 	struct btrfs_inode *inode = fixup->inode;
 
-	btrfs_fixup_folio(inode, fixup->folio);
+	/*
+	 * Take mmap lock to serialize with reflinks. After waiting for the
+	 * ordered extents in the source range, they rely on the file extent
+	 * items there not to change until they added a reference to the extents.
+	 *
+	 * Don't wait for it. The queue is ordered, and other tasks can depend on
+	 * the work behind this one. The folio keeps its fixup state, so the next
+	 * writeback queues it again.
+	 */
+	if (down_read_trylock(&inode->i_mmap_lock)) {
+		btrfs_fixup_folio(inode, fixup->folio);
+		up_read(&inode->i_mmap_lock);
+	}
 	folio_put(fixup->folio);
 	kfree(fixup);
 	btrfs_add_delayed_iput(inode);
diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 62f0f10192..aedfe4cc43 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -738,8 +738,6 @@ static int btrfs_extent_same_range(struct btrfs_inode *src, u64 loff, u64 len,
 
 	ret = btrfs_clone_range(src, dst, loff, len, ALIGN(len, bs), dst_loff, true);
 
-	btrfs_btree_balance_dirty(fs_info);
-
 	return ret;
 }
 
@@ -855,8 +853,6 @@ static noinline int btrfs_clone_files(struct file *file, struct file *file_src,
 	if (ret < 0)
 		return ret;
 
-	btrfs_btree_balance_dirty(fs_info);
-
 	return 0;
 }
 
@@ -1044,6 +1040,8 @@ loff_t btrfs_remap_file_range(struct file *src_file, loff_t off,
 		}
 	}
 
+	btrfs_btree_balance_dirty(src_inode->root->fs_info);
+
 	/*
 	 * If either the source or the destination file was opened with O_SYNC,
 	 * O_DSYNC or has the S_SYNC attribute, fsync both the destination and
-- 
2.43.0

