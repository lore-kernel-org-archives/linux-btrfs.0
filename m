Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865460;
	b=urULJeXNeV1/mP9jtYCUkPEAFmKtTgRE3lZZjBOUrMyOzLNRJpzdCAsY6Bax2lDpIkV0
	 pH8MAgbdj8sFP9zgoHU95lH8o+VmuRrTRw+daodyk88bnyCOWIkx4PEY9pyLdnlTjrZ86
	 V7GYiYGLIJRNC8WJvnud2FPo8+ElOIZuBekP/qHNqievlqKrX5YZQXGS0ZG7AAH8tghcD
	 yEcJS/KU0gsmMBooXwnefrXbfX5G/7iwcp5asHxWpfbYG66ShlEl+DdkamMDwzjgBNqxr
	 PRD4QDx3UBA0YCTaVzfGuYJ6BUxcvqbtNfvKbBXZAUpNYf4EOI4crlb25HnNOiBoWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865460;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BIUDK6AxFZX0J1crVxuoNWymnxCpC0dcCQNpHH/S1DA=;
	b=VU18ENv7e8QS9/CFWC9K9a9hoRnRhaKvz/+6xJboWOtv5EID5BU43V81Vv57UrklGhiW
	 grPTkqNISr58uPU826WzAi1k9+2qwtcb6Vb0JPq6/BKFJL/gD7pAAKvbUlt0iClRdq+uK
	 lYX10qg2sLwYYtCNeX+WREfMyCc3Ry+bZ2RQvE/oGbl8MpylfsLI/o0XkNPRTDVZ3V4Fa
	 7PJrsb7uxtkbJcNESK7UiAg1EGL8v0Hv+XMdtGIJXj/0SngpZqyGA2shXTyFENvMzKnWO
	 anv+1Ab34V8QPrqexLY6osPiuexC9i+syXSNwu0unQBMjLA0/lOuO3Gx4Mro2YlZV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=BWhrjbsn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X2s4iqem;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B183606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 01:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B183606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=BWhrjbsn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X2s4iqem
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id EF2991D000EA
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:17:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 20:17:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796865457; x=1796951857; bh=BIUDK6AxFZX0J1crVxuoN
	WymnxCpC0dcCQNpHH/S1DA=; b=BWhrjbsn73wSGLWKWw/RXrRwFuulC9tHRm61f
	6/5Lfj72Qwvv8/IIgfV9oQ1fwywWuxGU3k8MFTnwAxg9XSJaThC+yAhdFHET9NPm
	OMwiworXV9cqx7xvw8KUkA+H2duje2rmLHIKYhK4xfJ4vktHZnrtZzGqb0LDk6Fr
	ed/8uSu/+gfVaXLAJxKiWFRfKKBMc+hpVbn8zU3kcrEUsj0EYuA31LW5FgHyGG5J
	t1fS/Ala3qRtB6oqK6UStbYo6/goBfwETgmVLBDJH2nlgsO7sjSF+sFMd5UWI5wb
	hum+DMkkHA3hm74h6t7MtO9//FWWD7oHDYnvnS5WGCspxuUug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796865457; x=1796951857; bh=BIUDK6AxFZX0J1crVxuoNWymnxCpC0dcCQN
	pHH/S1DA=; b=X2s4iqem2/SQzfrdHIwDa9jL6MyA1ROXfFcJgWTOA6rDoN5RIOC
	TH6sYEpd5qtUHK2DZzC/LxXiWaoA09o2wjBp0erPlBNIYLs7hPyrTbJJ26jvWQeu
	on1ArtA/L66Ju2DxemKCcSux6qh3thwdLfQ3ljKXk+Rav2g/xgg0fnAuIJpsjnH9
	gIQnxJpoWeGCR3FDTovlpqF2Qis7jt0G0WFvbWGRKbmW/7x0kJ6zhIIO6g38N+JA
	V2seGsq043aI2GbHm8GVpROP+fipBGmitNci7wuae4+0/M+evgiTRBqqzdzgChme
	7ucdlrsVLoor1gSxes8RoOM9DFsJQqtHRzg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796865457; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:EELYTF5k4TCMuGrhFZHV0162lkc/WP/1iJ8jLAbhVWFA6AZ
	4iRjlN8RUZECUiMIo4uhISucnA107Ig30dym6f/TRqOIDQLzRYgVXS3eGDsmR/IZ
	fzQsi3s780GvxBy4wQj+hECdl29BfmSwgK438sKCqNoNGGwwl1G558VKZ0EriCQv
	zWMXhyRLvVv4OFmtFTePkpP3aI4w5DQnb8Yiu4ku3+q+MOC3JhTklnzJrYx76nCY
	/epom6+7DzfOJ6fBqGyLotbcfGgQUsQGgBlrTyCZRT1ulZBaSNNoa+hhKGHDpDIg
	/MKGrP68Y5KBMHzO/roJz3Rvlz6BPFYf1DwxkJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,subject,to;
Message-Instance: m=1; h=sha256:f6nytthT7U8iswIe3tzanMPZa+TFmcKYjKXiWtLrFU8=:Jx3zVDVGZBe4IB+odM60Jjac5N7kAQ+ws3Tll6H5HH0=;
X-ME-Sender: <xms:sf0Za3Rezt-yc8rYp5_DRUiDjUTn0rRYGNrr4U7JfNRHca0_uaucfA>
    <xme:sf0Za-wOPjf4j6gThEzPtzrjVIZ4I-oj_vXtOLoOuZ2irBVPO8vXmCN85tjLkxtiA
    h72Fv9hY4oYh6JPcQG-qO1tMhivRM6PYj3IJsxKODknepboDaI0OVzj>
X-ME-Received: <xmr:sf0Za6dYreSnMY-tla0HPjJKJopihW7tKIBgXXHfZH-clD0b3Nx7qhOk>
X-ME-Proxy-Cause: dmFkZTFZSY1X9+iBKbRu4NVYJ6nbJKD+xkm8SWd6HRbE8X2C5ZkV8iFEdYCxk6kfWJQXxD
    SM7/bwW/ltLSiSgJ1Y6cg8KXJruHcFWoK2Klj1wZihvIPCqvtZLwCjVuZUCqMiXJdVxEHh
    r4X4fcVfwzOp7wOrL6clupykm5rC7Ly1Gkd+wLNnZh7UW8mOuZ1TwrxURXMiZ6mztzI3Rk
    /5Nugc3eyBkPxiyZqWZy/8ovB2fAyb73Pj2ZyLhYQqwfEdT1x8EHRIEfcYuqUVFGVE6lxi
    hsvSKW/FO/EbphC0kcIZdvGO87TZEe64AKxlWTMA5vI6HlB9H0XdV21QnWo3wNCoC3LaJ5
    k14AQDi/fpIFCz4/fA0NTItyTIi+u57UVVHLtAyeez1f4jV4BavN/+kV7dU7tF+dBQdJM0
    xAogKLwQ2C3VCnNiutIPEBzHaMYCcOnEbohSNniq4Wn2hF49YCN8OBwQOJKWk/hShuPL6M
    j8bXPZDcAr2t3eOkGKBj0WzXVq2zNsKpXCq11BAQQqclkV8dDtxuPXcsZkHoPlmisPthUT
    M6LHnILosMHgbBr6ELGTZqUppu8xHnKez3Dc8U9nr8tJPVTw33hrGInbyU25hbWn1kUqP/
    D0pPhKrU+WBeCVAoa/dRFN9tyRo5IrUvKbNatgw8FphWEk5Cx4LOQoohi6kQ
X-ME-Proxy: <xmx:sf0ZayISQ8_KhxlMTpNproiBW3Auyj43VZlDy1EpkHLR6Mm2Bt-UCA>
    <xmx:sf0ZazHC956nXxYhAFna54KUGj9sqemVWTgYl0_vaFLPA_wpjS3O9w>
    <xmx:sf0Za0qguWh2SGzNRcyJfJz1rmABW53dVCUmtcyjNZYAVIQfT2nmbg>
    <xmx:sf0Za0Ru2CgXPq328i7dNUfckOk71ODDYW_LfeAXa0ZRBRp8t-PZwg>
    <xmx:sf0Za5Tybcj25MFHMn5mnXnOCOpwrWnNSgIutV9YiPIjDqYDbPwrvNeR>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:17:37 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH] btrfs: don't reuse dir indexes that are still in the commit root
Date: Wed,  9 Dec 2026 17:18:14 -0800
Message-ID: <9f7b10155fd7b7a41b7ebbf75a60dbca3a62f39e.1796864173.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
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

After a directory inode is loaded, index_cnt is computed on the first
new entry, opendir or llseek, as the highest dir index item in the
subvolume tree plus one. If the highest entries were deleted in the
current transaction and the deletions were already flushed from the
delayed items to the subvolume tree, their indexes are handed out again
while they are still in the commit root.

If the new entry's inode is then fsynced, the log has an inode ref with
an index that the last committed tree uses for a different name. If the
filesystem then goes down due to a power failure or abort, then on the
next mount we will be applying the log to the previous commit root and
will hit an error from the duplicate dir index:

  BTRFS: error (device dm-0 state A) in __btrfs_run_delayed_items:1161: errno=-17 Object already exists
  BTRFS error (device dm-0 state EA): failed to recover log trees with error: -EEXIST
  BTRFS error (device dm-0 state EA): open_ctree failed: -EEXIST

This can be reproduced with:

  mkdir /mnt/dir /mnt/other
  touch /mnt/dir/foo
  umount /mnt
  mount /mnt
  rm /mnt/dir/foo
  # create 3000 files in /mnt/other to flush delayed items without a commit
  touch /mnt/dir/bar
  xfs_io -c fsync /mnt/dir/bar
  <power failure or abort>
  mount -> -EEXIST

Fix this by also searching the commit root when the directory was
changed in the current transaction, and using the highest index we find,
as that is the highest possible index reachable in this dir before the
transaction commits.

A test case for fstests will follow soon.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/inode.c | 60 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..fdc899494470 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6156,11 +6156,8 @@ static struct dentry *btrfs_lookup(struct inode *dir, struct dentry *dentry,
 	return d_splice_alias(inode, dentry);
 }
 
-/*
- * Find the highest existing sequence number in a directory and then set the
- * in-memory index_cnt variable to the first free sequence number.
- */
-static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
+static int find_next_dir_index(struct btrfs_inode *inode, bool commit_root,
+			       u64 *next)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_key key, found_key;
@@ -6168,6 +6165,9 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 	struct extent_buffer *leaf;
 	int ret;
 
+	if (commit_root)
+		lockdep_assert_held_read(&root->fs_info->commit_root_sem);
+
 	key.objectid = btrfs_ino(inode);
 	key.type = BTRFS_DIR_INDEX_KEY;
 	key.offset = (u64)-1;
@@ -6175,6 +6175,8 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 	path = btrfs_alloc_path();
 	if (!path)
 		return -ENOMEM;
+	path->search_commit_root = commit_root;
+	path->skip_locking = commit_root;
 
 	ret = btrfs_search_slot(NULL, root, &key, path, 0, 0);
 	if (ret < 0)
@@ -6193,7 +6195,7 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 	}
 
 	if (path->slots[0] == 0) {
-		inode->index_cnt = BTRFS_DIR_START_INDEX;
+		*next = BTRFS_DIR_START_INDEX;
 		return 0;
 	}
 
@@ -6204,11 +6206,53 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 
 	if (found_key.objectid != btrfs_ino(inode) ||
 	    found_key.type != BTRFS_DIR_INDEX_KEY) {
-		inode->index_cnt = BTRFS_DIR_START_INDEX;
+		*next = BTRFS_DIR_START_INDEX;
 		return 0;
 	}
 
-	inode->index_cnt = found_key.offset + 1;
+	*next = found_key.offset + 1;
+
+	return 0;
+}
+
+/*
+ * Find the highest existing sequence number in a directory and then set the
+ * in-memory index_cnt variable to the first free sequence number.
+ */
+static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
+{
+	struct btrfs_fs_info *fs_info = inode->root->fs_info;
+	u64 next;
+	int ret;
+
+	ret = find_next_dir_index(inode, false, &next);
+	if (ret)
+		return ret;
+
+	/*
+	 * If the directory was changed in the current transaction, it is
+	 * possible that change was the deletion of an entry whose index was
+	 * the maximum index for the directory and that entry would then still
+	 * be in the commit root. If we re-use the index and log it with fsync,
+	 * then crash and mount the commit root, the log would have a duplicate
+	 * index.
+	 *
+	 * So to be safe, if the directory has changed, we have to check the
+	 * commit root for a higher index than what we found in the current
+	 * transaction root.
+	 */
+	if (inode->last_trans == btrfs_get_fs_generation(fs_info)) {
+		u64 commit_next;
+
+		down_read(&fs_info->commit_root_sem);
+		ret = find_next_dir_index(inode, true, &commit_next);
+		up_read(&fs_info->commit_root_sem);
+		if (ret)
+			return ret;
+		next = max(next, commit_next);
+	}
+
+	inode->index_cnt = next;
 
 	return 0;
 }
-- 
2.56.0

