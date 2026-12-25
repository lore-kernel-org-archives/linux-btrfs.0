Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195177;
	b=nAaPsrKrJypMwymLncP67O2NFPBSL5IipkO+Su9f7CtDO/yxfY4+YIL2mZF9/nHEzk8r
	 trKsOxd1DaMZSwxqBMQE/QqyVV8FHVgaW/1Typ0isO7NtBFGVwH8+7LV1VdpNAduuJGCK
	 S6EofeJ5p/MfcgvmLZihfpqPaX6xvETl40gvJHTIi9ko4xMmw5FfjaIWxvaz+bqF7DzeQ
	 W2mftaCXMXf/VINiio9W07qr81RQfNw8pikqAEEXgzcSBVJNe3wCMFAIfkBxeKN4NO2xD
	 e5J8ph1sUcfnDqgQg8AVedUGl1/rm8fdllnhyQKq3zWonlZD9k/1YlTqp6yUnsAfPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HhRm/YCuEHwNr/PXw4wZmY3cHFsbrTUVMPA3+C6bLXA=;
	b=yTpNVmnBL5D9KGoAcMU+5dj5FYY/BXc1q/xz06plKWvPw+HQxNCw/Yup0hBILZY82qpb
	 NNxXeqnVtGiPh8gwCi3zqDXVlh9GjRZWJB6KdWtEsKELTJLPMovOatDlukarDBj6jHLod
	 hC8Y29mhChu4iEwqC9pD3vpW30TJVbVTJYxv/DdRSXYU09i7awf367cP69CQNMiG+3U+g
	 +jlto5qa8SnkLB0d/kWxBSOdDl0b5y7M8EMfV6+D1SOL/ikEzlPsJ3DsLm+OCG/ONyCSv
	 2/6Z5F5HkkDakS3io2eKlaRCt0vU3luN+5U6LnUje6z21S2I40BcAI8v53uGjebxEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvDyVz1s;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C8606A321
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 10:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvDyVz1s
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so440354a91.1
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 02:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195177; x=1798799977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HhRm/YCuEHwNr/PXw4wZmY3cHFsbrTUVMPA3+C6bLXA=;
        b=LvDyVz1s2DviPsprDG8UIgf9dDah9ijpX8rXuASbufUGCtqm+aS40cr6ZYhJczvYWD
         r+DYi1MauSyAsaq1JD/QZUldA7v688MrQcNC46woYVYfa6igjP1ZzHWmOFW6tsyvcRzc
         K1LoefF0SsaKNYaU6k18uuDRK3KRRuHXC3dHLJMpc343Xglh5p0nENp09Kb/Kt4ElOvr
         Ib30Fd8rGxu3zSvzvxnOIls5dxfF4cllrtaf4gwshsqvHEgNVba8Ncz2KizBNhIz4a9A
         qVG+9xnu68KrhIV2x8sJLyO6htMhFawvMwLctYFV3c4SMGSXgR7x9x2yu1lniDXXXiAX
         7+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195177; x=1798799977;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhRm/YCuEHwNr/PXw4wZmY3cHFsbrTUVMPA3+C6bLXA=;
        b=lbzw727A4uwSXCnfVMDzimltVS+JgUzGdmzY68m+dNv+oIH5kzZ4TitqAFqONaIPfF
         5BKi+q+CZ55X36+4dad/hQwQdyxMigWGK4+jdghQV02mh1M2ZhiuqftPfobTK40Hm6ke
         pMV1CGccEFd0icqs2q7HsU4BHc8hZjgQPqXqai6H0r2k0YCVBBfKbBfW5oa4AvK08FP2
         1ReeYN09GsdR3e3/BAUTqZfT8VpegAK6qWxFZUh1Jf6EDtDeyvT1cE6PODTqECZFY1F4
         WzpAIZ44RK7H0/AStAIfRd90xd8Mthq2pS8W1xj+1VUZqL1JxdrxeMlB0A28TiqKxrdK
         DMlw==
X-Gm-Message-State: AB4q+uHHVnSF79DzZtfFQ7r4qU8A0BhvZD+xGz7E0x7+dwedWuLeZDW9
	lx9/lqQR+xfMjiMt8CNzGgBN++Qqcpe+ZVZUJgZPF0tSbiEOkX3tCU91Kivl2JDK
X-Gm-Gg: AZFdTZeFhI5C9K/BB7m4nmTpJzkZDm0q0cnxqFPw1HMQOms9XhsGMH68jPwniT157iP
	c/OyMr0KVpN8UTYxUpMOi05rBiriA4VbL5FokDIsMPcIUSdJRSC5VQK7MDQ1aNGu8+8wOVD+FbF
	DsprxLDSI89Ww+BFFlG+R09eXAaQkPwTJ0ji/3iQpkyqujd5CxQPVZT6AYqjCaiO+9pI53PwnkB
	2ipAUQEpypqQV9K0aZMpdZ4IVrJRJ7CxJKpRU88f9LVmlGWy1dJ2ilfdMKf2YyTs0+T/g871h1D
	id7iu1nUddKxT9EK86SRxIBZZ41URA2WTDCMMTt+6SgGsYABAq06fXh3yAIs39DVZRRds9/6Qfn
	k8dzeLh4z/htxc+n04LOzQiJVNJTHk/JkmjNTzK7qtMFdSkL8tPZMFC3NzDBw+9LHjS1hd6mnfL
	oV3uE3x6F6aiXo3gitVogHBJpSECaOPfNgMBMFQgVBaG6e7wjQuON8T1AoJpSD6NdzavDBzMPay
	R1ju/XzfodKB5pGDMjkGcOAHAu+83ElW9aUZsbhFe8pAF+tgQRGC1mPshbQgQR2tY8C88mmIKyF
	yOIc9yc3J1nWlQ7m92Q/Y+dkJPDwkMqhpuXc2EeQ3ZTCpLYWC2VmJpySZOhzTpiOzceEhNO1K1i
	XOyA=
X-Received: by 2002:a17:90b:3d8f:b0:3bb:8f26:8890 with SMTP id 98e67ed59e1d1-3bbbaeb488dmr8477560a91.4.1798195176509;
        Fri, 25 Dec 2026 02:39:36 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9a6afb8aesm33240836a91.3.2026.12.25.02.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:39:36 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH] btrfs: fix qgroup reserved space underflow race
Date: Fri, 25 Dec 2026 15:39:29 +0500
Message-ID: <20261225103929.364881-1-umer.saleem.lke@gmail.com>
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

Use a per-inode mutex, qgroup_rsv_lock, around the bit update and the
reserved counter update in qgroup_reserve_data(),
qgroup_free_reserved_data() and __btrfs_qgroup_release_data().
try_flush_qgroup() is still called without the lock.

The unlocked window in copy_one_range() between reserving space and
dirtying the folio is a separate issue, left for a follow-up.

Fixes: 524725537023 ("btrfs: qgroup: Introduce btrfs_qgroup_reserve_data function")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261223171714.1737730-1-cucdylandeng@gmail.com/
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/btrfs_inode.h |  3 +++
 fs/btrfs/inode.c       |  1 +
 fs/btrfs/qgroup.c      | 19 ++++++++++++++-----
 3 files changed, 18 insertions(+), 5 deletions(-)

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
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..fd08437e4340 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -8122,6 +8122,7 @@ struct inode *btrfs_alloc_inode(struct super_block *sb)
 	ei->file_extent_tree = NULL;
 
 	mutex_init(&ei->log_mutex);
+	mutex_init(&ei->qgroup_rsv_lock);
 	spin_lock_init(&ei->ordered_tree_lock);
 	ei->ordered_tree = RB_ROOT;
 	ei->ordered_tree_last = NULL;
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..bf143008dfc8 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -4182,6 +4182,7 @@ btrfs_qgroup_rescan_resume(struct btrfs_fs_info *fs_info)
 #define rbtree_iterate_from_safe(node, next, start)				\
        for (node = start; node && ({ next = rb_next(node); 1;}); node = next)
 
+/* Caller must hold @inode->qgroup_rsv_lock. */
 static int qgroup_unreserve_range(struct btrfs_inode *inode,
 				  struct extent_changeset *reserved, u64 start,
 				  u64 len)
@@ -4326,6 +4327,7 @@ static int qgroup_reserve_data(struct btrfs_inode *inode,
 			return -ENOMEM;
 	}
 	reserved = *reserved_ret;
+	mutex_lock(&inode->qgroup_rsv_lock);
 	/* Record already reserved space */
 	orig_reserved = reserved->bytes_changed;
 	ret = btrfs_set_record_extent_bits(&inode->io_tree, start,
@@ -4336,16 +4338,19 @@ static int qgroup_reserve_data(struct btrfs_inode *inode,
 	to_reserve = reserved->bytes_changed - orig_reserved;
 	trace_btrfs_qgroup_reserve_data(&inode->vfs_inode, start, len,
 					to_reserve, QGROUP_RESERVE);
-	if (ret < 0)
+	if (ret < 0) {
+		mutex_unlock(&inode->qgroup_rsv_lock);
 		goto out;
+	}
 	ret = qgroup_reserve(root, to_reserve, true, BTRFS_QGROUP_RSV_DATA);
 	if (ret < 0)
-		goto cleanup;
+		qgroup_unreserve_range(inode, reserved, start, len);
+	mutex_unlock(&inode->qgroup_rsv_lock);
+	if (ret < 0)
+		goto out;
 
-	return ret;
+	return 0;
 
-cleanup:
-	qgroup_unreserve_range(inode, reserved, start, len);
 out:
 	if (new_reserved) {
 		extent_changeset_free(reserved);
@@ -4398,6 +4403,7 @@ static int qgroup_free_reserved_data(struct btrfs_inode *inode,
 	int ret;
 
 	extent_changeset_init_bytes_only(&changeset);
+	mutex_lock(&inode->qgroup_rsv_lock);
 
 	ULIST_ITER_INIT(&uiter);
 	while ((unode = ulist_next(&reserved->range_changed, &uiter))) {
@@ -4441,6 +4447,7 @@ static int qgroup_free_reserved_data(struct btrfs_inode *inode,
 		*freed_ret = freed;
 	ret = 0;
 out:
+	mutex_unlock(&inode->qgroup_rsv_lock);
 	extent_changeset_release(&changeset);
 	return ret;
 }
@@ -4464,6 +4471,7 @@ static int __btrfs_qgroup_release_data(struct btrfs_inode *inode,
 	if (free && reserved)
 		return qgroup_free_reserved_data(inode, reserved, start, len, released);
 	extent_changeset_init_bytes_only(&changeset);
+	mutex_lock(&inode->qgroup_rsv_lock);
 	ret = btrfs_clear_record_extent_bits(&inode->io_tree, start, start + len - 1,
 					     EXTENT_QGROUP_RESERVED, &changeset);
 	if (ret < 0)
@@ -4480,6 +4488,7 @@ static int __btrfs_qgroup_release_data(struct btrfs_inode *inode,
 	if (released)
 		*released = changeset.bytes_changed;
 out:
+	mutex_unlock(&inode->qgroup_rsv_lock);
 	extent_changeset_release(&changeset);
 	return ret;
 }
-- 
2.47.3

