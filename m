Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873286;
	b=zlWEMvGVzRtoaH+F+NZJfcz3GTC+J29KPPLl8l/DNEtXsPhN/OBu1ErK/D1VwFuim2V0
	 i7mWbgFj4v/zbimnICjGPoDQPEIiD0Ab3fANYyNTRhqsuO1FTOPPfy619hYWS4oYptf4O
	 5CAOyaOMCKNt0W3xCKCuoyFoJF05rw7DMdQsF6tpXuABnKrcJrELJvWUaT28jKeQgyxnh
	 SdHZ5Dp2Zwvu0P0gYQGYBvK2J+KE0dRoni1MSfXYz6JekfeuH/qEP13JyN09H+oD2RRvl
	 UoK7VNh2BTzVJEFnQR3rafogMTWvq5YdFvOWAAxfwEic6UHAhLIi4vFEg9Zy4m5mAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jml17ZbIuXQ1pSidVFzaRVlAcvJXXZrUhfndOrhks88=;
	b=Ll2V/28EKhcZtZHrr9cEe8dInDeCcLBVQRNKiMJkuCyox+xSnm2S1CXFo7FMEFZ/DQ+x
	 jzavdmTGj6yX0CUli/v7hBhaNE09Xgy7TjQLrpeq6ZBB2lakfRZYZ1+csBpmx5582AnJr
	 W7HSJ+DGKSzystH5I2TIeiW3UjaYoA1cNXzFJvnjFrlOCcloW5a5jMdaKAoJeuFAuZImN
	 9tzIYLTaZfMnoCSRKAyXcucp9Jp4NLwCP6+1bAf1XdjJeBRK5io8P908AI9+8DZDgzaa+
	 t536DZiVtU94+OvijnuXLQwt1L5phQDCu2frHivm9PxjPETaWvxb7YrO5SpFXn4E8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=hnWuj4g1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZLHkMLkJ;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0822606F65D
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 17:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0822606F65D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=hnWuj4g1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZLHkMLkJ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 174BFEC047A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 12:14:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 12:14:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1797873285; x=1797959685; bh=Jml17ZbIuXQ1pSidVFzaR
	VlAcvJXXZrUhfndOrhks88=; b=hnWuj4g12VCUHY9hggW1a0apAdCQUZAsNScPX
	3P8f1qbqQO6ww8XOABH+4aEIAY+PyDvx8Smv8roD0JBk8rgSwRlDXPYG2l+hNcYC
	a3saFJMC2qN18JsdodC7v29iLCxCWEcd/ZpUAovvTGmeDJ3zVZejBWF40GCZvEzP
	deROuVnrawCGNI/HfS7+VW65b6lsaDV20OKJR/gEx+G2WjxAbPiSXU1Q2DbaTCVs
	BadxiG6jp8FjyqAp31ZoPYpj4Hhl/kxcnjyxudUn02N5ZJsCOSkKVMLqZrPfFF8y
	riL3g/dMxqDMFa51XzJyY6sSS0cWxdzUOAHPgPlD/gf/So9iw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797873285; x=1797959685; bh=Jml17ZbIuXQ1pSidVFzaRVlAcvJXXZrUhfn
	dOrhks88=; b=ZLHkMLkJ4jZmDRTY7ET/8TdNkV1Q+r3WhYp0PgBcBEORR51Spqy
	I7FQfztflI+esNm1gnm9oFlamiszueekrGBDCLkuxtfNOOS20pEPxADe7RW0V5IK
	/EP78zIsSUSB2rJspBmwV7mbGa+K1WZXSOO/rKoxIRdmQmuJ/SPHwK8bfYPL5FDX
	/nFzhEE9fC9DgRwBUZALsdkeg1YjTIksQraTL1rICDA+em4P5a6oUexUsCeDfoFD
	IJqjpAfkNIOb2ciSfYwq9aXqnQimVk9d02idPkvqtxkAcskpacck8QAMdcd/8xWT
	x+yCv+wX/h/5RkWnDISp+YnXk0eUTr53zjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797873285; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:sJVcKW2OCsMZi2ngRdidiMBTZYwjU1NYWwZVmL89Xvw9zun
	m4m1MG+5z+txdL6F3mO2jjTiJHAl8L7JOdAo5mLujhWuAMFMB08RQjJp9yIaQIvs
	ixfi9A3oTnCSQs0zf9qBc6ZgvmG0drJFNOolmigLyIBGjDM37JZBASOc+vVjO0PK
	kp/48WgQWVxdoxRk1mx7kOA2rWzmveYo6eOG1MJGkz0GNwa6IU4YyxyLdKmqvvMD
	VH6NJak1/BZ9yHqmjkrd9pbuav5c3DHy9aAvRSQy3pDdT9OtrBgWJfsRwj6JogR0
	mANCyWfuJKAK4nEolyJRuQYuZaccjEASX2b+ZVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,subject,to;
Message-Instance: m=1; h=sha256:vBE7kdcyN1hXAxLgH+2EfA7kABybQ1+is9e6nyyWttc=:yjrwfyzYJasHtuX1EkpMcPmoajY7NJtx16eOTQzxNlE=;
X-ME-Sender: <xms:hF4pa_HYHkme536V5WUE4waApADfCTMzYszq9vsjwVNhUB3iC6Z9mw>
    <xme:hF4payWEyq1o49G9tVmSLM_4Brv3vZpLpvSneGpzoZN4VDndOfGx_mFkNIZf9AO_c
    gxCfKGUSnF9g-89G1KZ4lxAD2Xk1LPo8_5jLxTXnFQUnveZcV0-QCue>
X-ME-Received: <xmr:hF4pa-x3WA4jQzOP9TQRQdMLqnjR7Wjr8Hb4e0FPE6YGlXhKW8ZyCedg>
X-ME-Proxy-Cause: dmFkZTEef63I7kre/FpKi/A3kRN2XiaWO9uCMFuAAFnOFZyPXgGey3tVsYGQTtlO07mtG6
    J59TcNQuLQiWR4yR6grrrMvo9vds3MEwPCyxTzu/U8RJ8Ul+p+pm9uVl5KBGqEo1Rr9kb6
    sZ3PX0mPU/MUTVqV13Lg4FZPdozqA8vnxsRYqWQxpln5XhcNCoQRU70tyYGgkt2sfD0aUX
    OeXyctqLEi590b+dPLV3V44crvU+WRwhEpkClFhNVaZFPqQkd3Yp9H0xNgLZUCJZMLTX/w
    mOz0VakDKA/Y3y+F83OlxSHVPlHV4VToIYzRlBB32Kd5Gc/9JFQePW93LHbSn0UNA5q3dS
    9l08hekmkAYDBmNeUhBLRlFjuCJ2roSmFCdjjOpMCRAGm5gsLZQRIQhXXToEt83fBRJvbX
    /5sHh61aaKrFD8dJaPeDCwNFj7IbrlloN1Gu/FTS2R7W5WkJVq0WPauWddUjTQtMOTWx5B
    VyH8pACActvgWoVjRGS7hvaol6grc4kA7eTKdgg3RZyHg/vG2GNCwHoR9f7XAtMrhcFTgn
    VsooawCU3ABVjHJRazFyvT1SJDWafjeTFtTJzrF/WjxEDBXb/07gH6XQjgPMqbLK9LYOZC
    inrYpQQaC36JrrpHiQeCW96XVaYh3F4Sd+BS/IkZWsextYTDvnDFgEYdg1NQ
X-ME-Proxy: <xmx:hF4pa4Ng0_S5RBuGRLaZ8m7zuY0_aoS7YmWmJIywzhZaf1eqD433Gw>
    <xmx:hF4pa35HQKO6d9Zr0gtYAIQlt5QfYevU-ZP_oGxcnVliOSzyTbZ-MQ>
    <xmx:hF4paxOQWQxCIHN-6Xr8fT5syGlztQA7uQEjdyA4tmCkiaviuu3mNQ>
    <xmx:hF4pa9kcrOAGIpkmi6GC199asqkFMqakdkrYtRYOg6DZDPJUrKrM-Q>
    <xmx:hV4pa9GoAxUArbNH4t4WTRxi5OB382kr7Vbi0B7HVJ4H5UoBrI4OEQGF>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:14:44 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v2] btrfs: don't reuse dir indexes that are still in the commit root
Date: Mon, 21 Dec 2026 09:15:09 -0800
Message-ID: <10a7cc1ecba034768cd65235042512784bf5d6e5.1797873132.git.boris@bur.io>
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
Changelog:
v2:
- handle dir generation == cur generation to fix an illegal unlocked search
  for a freshly created subvolume where the commit root is the current live
  root.
- Mark inode->last_trans access with data_race()

 fs/btrfs/inode.c | 66 ++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 58 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index b7bfe02b48ed..e52326405569 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6164,11 +6164,8 @@ static struct dentry *btrfs_lookup(struct inode *dir, struct dentry *dentry,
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
@@ -6176,6 +6173,9 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 	struct extent_buffer *leaf;
 	int ret;
 
+	if (commit_root)
+		lockdep_assert_held_read(&root->fs_info->commit_root_sem);
+
 	key.objectid = btrfs_ino(inode);
 	key.type = BTRFS_DIR_INDEX_KEY;
 	key.offset = (u64)-1;
@@ -6183,6 +6183,8 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 	path = btrfs_alloc_path();
 	if (!path)
 		return -ENOMEM;
+	path->search_commit_root = commit_root;
+	path->skip_locking = commit_root;
 
 	ret = btrfs_search_slot(NULL, root, &key, path, 0, 0);
 	if (ret < 0)
@@ -6201,7 +6203,7 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 	}
 
 	if (path->slots[0] == 0) {
-		inode->index_cnt = BTRFS_DIR_START_INDEX;
+		*next = BTRFS_DIR_START_INDEX;
 		return 0;
 	}
 
@@ -6212,11 +6214,59 @@ static int btrfs_set_inode_index_count(struct btrfs_inode *inode)
 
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
+	const u64 cur_gen = btrfs_get_fs_generation(fs_info);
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
+	 *
+	 * A directory created in the current transaction has no items in the
+	 * commit root, and if its subvolume was created in it too, the commit
+	 * root is the root node itself, which can't be searched unlocked.
+	 */
+	if (inode->generation < cur_gen &&
+	    data_race(inode->last_trans) == cur_gen) {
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

