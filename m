Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447772;
	b=WHEakAPWz1PwQj3S4yUgeSSrrT/WcD23s8PMbftkXGUvIt9HpNyQGyTU+VV9wOuF+A/U
	 lQXYVvXRTVJUbPPkGQ5a+7fR9VQDQkW5qG1e74yuaN/fwQW2wNS7PZX0O2LH1QL2Jsupw
	 QE4Nd1jFIAYfSbLC4aKfgpm4BQ29FQG9L+wylKCIrYRtRb7GOqLtkjNWkrGGAS6iQQ0Sl
	 zoAcIgGBMorrtDB4AgUeKdZA/DBRCU9DLXm9FuMe7VjYWPfVC4m5sUZh3PwRLasOEmz70
	 tHNLC7Pgb9nZAnypH7j0InThLUcY/fCkx/sMnguNxBtg3x0rzgmj6WpI8q6Mh8zvsyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447772;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eR7hnKH28j3072axChzIIXtSYfOotnfkhYG8q9hmeeU=;
	b=yParxcrollGVTQ4RoCDcwkzcJ8aQcI/m/F6uVhl85xe8vtsoutX/XAH6W75osriXxneq
	 XokFzjkLekSBIBdxed4Vnr5ZvS3Soq0RpdJY0qPh8Os+e2Xlw+L4OsThQT7Z56nCoXPNi
	 AGoKaRybB0PLgVp0lcoSSiOBA8EdYXcqapgV3VbxZjyK5tE54nXksr5ABgvRw/G/AyaNB
	 9mJQIDxVoePWj+gOYpMeu6znnC9K+NlrGNu7pfgr5UOVEEHk1aipTASLfOeh5WcPpeaMW
	 TBVO5zYLXyxebI4grzE/uNH4w2EVq0212T6X63ZRYYF52zyk1lQYUoIJTt4yp/lorwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnQ6x8cP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A835B606A31D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 19:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnQ6x8cP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17E91F00936
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 19:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447772;
	bh=eR7hnKH28j3072axChzIIXtSYfOotnfkhYG8q9hmeeU=;
	h=From:To:Subject:Date;
	b=ZnQ6x8cP9z1GszfCMROYVWFVsU12VXpgUEq1P1CH9GpVK6P9hgLjj/1IDNuI1zots
	 O5AKXLc+//3oDxkdMj92uJIc7jt0RLKbf1850ayv6FMj/dCiCjF27JVMIVnN0+cqhC
	 MDysnoLwft7cx0vT2Gx1JuEQg9Yqx4TapLLqHJaEFaofmk70USxfbBvhCzUMRuc7oN
	 aCYXSZo+WR71f3ma6jhd3ge/ofQcnwHZ2i7dYRv7CapdvbXPcReoVVRWd/0fCdl/EG
	 I7q57YMmvQUymgrehdu9VZG0+VUtvpC3CF/X/q+9K8p0UqyPtBhKZd4ZtMolg69vw4
	 xinPpbXWnHu+w==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix PM suspend with fs freezing when qgroup rescan worker is running
Date: Wed, 16 Dec 2026 19:02:47 +0000
Message-ID: <2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

From: Filipe Manana <fdmanana@suse.com>

btrfs_qgroup_rescan_worker() runs on a WQ_FREEZABLE workqueue
(fs_info->qgroup_rescan_workers) and loops over the extent tree calling
btrfs_start_transaction() for each leaf.

When the filesystem is frozen prior to workqueue freezing (for example
during PM suspend with filesystem freezing enabled, or userspace FIFREEZE
followed by suspend), the rescan worker can block indefinitely in
sb_start_intwrite() inside start_transaction() or when it waits for ENOSPC
flushing while reserving metadata space in start_transaction() - as the
ENOSPC flushing workers do call btrfs_join_transaction() (in
space-info.c:flush_space()), which results in calling sb_start_intwrite()
in start_transaction(), blocking due to the freezing.

That causes freeze_workqueues_busy() to stall until the freezer times out,
which logs the following in dmesg/syslog:

  [86027.036465] Freezing remaining freezable tasks
  [86047.040288] Freezing remaining freezable tasks failed after 20.004 seconds (0 tasks refusing to freeze, wq_busy=1):
  [86047.040304] Showing freezable workqueues that are still busy:
  [86047.040318] workqueue btrfs-qgroup-rescan: flags=0x2000e
  [86047.040322]   pwq 48: cpus=0-11 flags=0x4 nice=0 active=1 refcnt=14
  [86047.040338]     in-flight: 100850:btrfs_work_helper [btrfs] for 20s

Fix this by pausing qgroup rescan cleanly when the filesystem freezes
and resuming it after thaw:

1) In btrfs_qgroup_rescan_worker(), acquire SB_FREEZE_WRITE via
   sb_start_write_trylock() before starting each leaf's transaction and
   before the final qgroup status item update transaction, releasing it
   with sb_end_write() once the transaction ends. Holding SB_FREEZE_WRITE
   prevents freeze_super() from advancing to SB_FREEZE_FS while a leaf
   transaction (including any nested ENOSPC flushing) is active. And if
   sb_start_write_trylock() returns false, the worker pauses immediately
   without blocking on sb_start_intwrite() inside start_transaction(),
   keeping BTRFS_QGROUP_STATUS_BIT_RESCAN set.

2) In btrfs_freeze(), call btrfs_qgroup_wait_for_completion() before
   btrfs_commit_current_transaction() so the worker finishes pausing
   (and its progress/flags are persisted) before freeze completes.
   Because the VFS has already locked and drained SB_FREEZE_WRITE before
   invoking ->freeze_fs(), the worker cannot enter a new transaction.

3) In btrfs_qgroup_rescan_resume(), guard against double queueing under
   fs_info->qgroup_rescan_lock and call reinit_completion() before
   re-queueing, since a paused worker previously called complete_all().

4) Implement btrfs_thaw_super() to call thaw_super() and, once the
   filesystem is fully thawed (BTRFS_FS_FROZEN cleared and writable),
   call btrfs_qgroup_rescan_resume(). Doing this after thaw_super()
   ensures SB_FREEZE_WRITE is already unlocked before the worker runs.

A test case for fstests will follow soon.

Link: https://sashiko.dev/#/bug/linux-4d44a511-02f2-4b2c-b856-b2097e40033b
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/qgroup.c | 62 +++++++++++++++++++++++++++++++++++------------
 fs/btrfs/super.c  | 25 +++++++++++++++++++
 2 files changed, 71 insertions(+), 16 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index a3bdd7c9749f..18a17126f546 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -3911,6 +3911,8 @@ static void btrfs_qgroup_rescan_worker(struct btrfs_work *work)
 	int ret = 0;
 	bool cancelled = false;
 	bool stopped = false;
+	bool frozen = false;
+	bool sb_write_locked = false;
 	bool did_leaf_rescans = false;
 
 	if (btrfs_qgroup_mode(fs_info) == BTRFS_QGROUP_MODE_SIMPLE)
@@ -3929,8 +3931,24 @@ static void btrfs_qgroup_rescan_worker(struct btrfs_work *work)
 	path->skip_locking = true;
 
 	while (!ret && !(stopped = rescan_should_stop(fs_info))) {
+		/*
+		 * Acquire SB_FREEZE_WRITE in a non-blocking way before starting
+		 * a transaction (and any ENOSPC space flushing inside it).
+		 * If the filesystem is freezing or frozen, pause the rescan
+		 * instead of blocking in sb_start_intwrite() (done by
+		 * btrfs_start/join_transaction()) on a WQ_FREEZABLE workqueue.
+		 * Holding SB_FREEZE_WRITE prevents freeze_super() from
+		 * advancing to SB_FREEZE_FS for the duration of this leaf.
+		 */
+		if (!sb_start_write_trylock(fs_info->sb)) {
+			stopped = true;
+			frozen = true;
+			break;
+		}
+
 		trans = btrfs_start_transaction(fs_info->fs_root, 0);
 		if (IS_ERR(trans)) {
+			sb_end_write(fs_info->sb);
 			ret = PTR_ERR(trans);
 			break;
 		}
@@ -3947,6 +3965,7 @@ static void btrfs_qgroup_rescan_worker(struct btrfs_work *work)
 		} else {
 			btrfs_end_transaction(trans);
 		}
+		sb_end_write(fs_info->sb);
 	}
 
 out:
@@ -3965,15 +3984,26 @@ static void btrfs_qgroup_rescan_worker(struct btrfs_work *work)
 	 * race with a concurrent quota disable, which has already set
 	 * fs_info->quota_root to NULL and cleared BTRFS_FS_QUOTA_ENABLED at
 	 * btrfs_quota_disable().
+	 *
+	 * If the filesystem is freezing or frozen, skip starting a new
+	 * transaction and leave BTRFS_QGROUP_STATUS_BIT_RESCAN set so the
+	 * rescan resumes (and persists its final status) after thaw.
 	 */
-	if (did_leaf_rescans) {
-		trans = btrfs_start_transaction(fs_info->quota_root, 1);
-		if (IS_ERR(trans)) {
-			ret = PTR_ERR(trans);
+	if (did_leaf_rescans && !frozen) {
+		if (sb_start_write_trylock(fs_info->sb)) {
+			sb_write_locked = true;
+			trans = btrfs_start_transaction(fs_info->quota_root, 1);
+			if (IS_ERR(trans)) {
+				ret = PTR_ERR(trans);
+				trans = NULL;
+				btrfs_err(fs_info,
+			  "failed to start transaction for status update: %pe",
+					  ERR_PTR(ret));
+			}
+		} else {
+			stopped = true;
+			frozen = true;
 			trans = NULL;
-			btrfs_err(fs_info,
-				  "fail to start transaction for status update: %pe",
-				  ERR_PTR(ret));
 		}
 	} else {
 		trans = NULL;
@@ -3999,6 +4029,8 @@ static void btrfs_qgroup_rescan_worker(struct btrfs_work *work)
 
 	if (trans)
 		btrfs_end_transaction(trans);
+	if (sb_write_locked)
+		sb_end_write(fs_info->sb);
 
 	if (ret < 0) {
 		btrfs_err(fs_info, "qgroup scan failed with %pe", ERR_PTR(ret));
@@ -4172,20 +4204,18 @@ int btrfs_qgroup_wait_for_completion(struct btrfs_fs_info *fs_info,
 	return ret;
 }
 
-/*
- * this is only called from open_ctree where we're still single threaded, thus
- * locking is omitted here.
- */
-void
-btrfs_qgroup_rescan_resume(struct btrfs_fs_info *fs_info)
+void btrfs_qgroup_rescan_resume(struct btrfs_fs_info *fs_info)
 {
-	if (test_bit(BTRFS_QGROUP_STATUS_BIT_RESCAN, &fs_info->qgroup_flags)) {
-		mutex_lock(&fs_info->qgroup_rescan_lock);
+	mutex_lock(&fs_info->qgroup_rescan_lock);
+	if (btrfs_qgroup_full_accounting(fs_info) &&
+	    test_bit(BTRFS_QGROUP_STATUS_BIT_RESCAN, &fs_info->qgroup_flags) &&
+	    !fs_info->qgroup_rescan_running) {
+		reinit_completion(&fs_info->qgroup_rescan_completion);
 		fs_info->qgroup_rescan_running = true;
 		btrfs_queue_work(fs_info->qgroup_rescan_workers,
 				 &fs_info->qgroup_rescan_work);
-		mutex_unlock(&fs_info->qgroup_rescan_lock);
 	}
+	mutex_unlock(&fs_info->qgroup_rescan_lock);
 }
 
 #define rbtree_iterate_from_safe(node, next, start)				\
diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index 691b5d36e618..4acc4f6ec296 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -2322,6 +2322,12 @@ static int btrfs_freeze(struct super_block *sb)
 	struct btrfs_fs_info *fs_info = btrfs_sb(sb);
 
 	set_bit(BTRFS_FS_FROZEN, &fs_info->flags);
+	/*
+	 * Wait for any running qgroup rescan worker to pause. Since VFS has
+	 * already locked and drained SB_FREEZE_WRITE, the worker cannot start
+	 * another leaf scan or transaction and will exit.
+	 */
+	btrfs_qgroup_wait_for_completion(fs_info, false);
 	/*
 	 * We don't need a barrier here, we'll wait for any transaction that
 	 * could be in progress on other threads (and do delayed iputs that
@@ -2416,6 +2422,24 @@ static int btrfs_unfreeze(struct super_block *sb)
 	return 0;
 }
 
+static int btrfs_thaw_super(struct super_block *sb, enum freeze_holder who,
+			    const void *owner)
+{
+	struct btrfs_fs_info *fs_info = btrfs_sb(sb);
+	int ret;
+
+	/*
+	 * thaw_super() calls btrfs_unfreeze(), which clears BTRFS_FS_FROZEN,
+	 * and unlocks freeze levels from SB_FREEZE_FS down to SB_FREEZE_WRITE.
+	 */
+	ret = thaw_super(sb, who, owner);
+	if (!ret && !test_bit(BTRFS_FS_FROZEN, &fs_info->flags) &&
+	    !sb_rdonly(sb) && !BTRFS_FS_ERROR(fs_info))
+		btrfs_qgroup_rescan_resume(fs_info);
+
+	return ret;
+}
+
 static int btrfs_show_devname(struct seq_file *m, struct dentry *root)
 {
 	struct btrfs_fs_info *fs_info = btrfs_sb(root->d_sb);
@@ -2544,6 +2568,7 @@ static const struct super_operations btrfs_super_ops = {
 	.free_inode	= btrfs_free_inode,
 	.statfs		= btrfs_statfs,
 	.freeze_fs	= btrfs_freeze,
+	.thaw_super	= btrfs_thaw_super,
 	.unfreeze_fs	= btrfs_unfreeze,
 	.nr_cached_objects = btrfs_nr_cached_objects,
 	.free_cached_objects = btrfs_free_cached_objects,
-- 
2.53.0

