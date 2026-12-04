Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360651;
	b=xb4ofCWbw80CKwYVB392OWburRrQ/JqhVvfeNHUj9t3U+FTSlHzhY1rJxjWbTQVR7rzX
	 Cnip34eb903hf4OOY8el1P3W+lZvy/7da/DgxJljyqOKyd077qCjEy5ar6K3WKZmz8B65
	 yvwdP8IuvJERRR+3+mKlxFpl0L8WDTfD1gN6XmjnZnRux0DEOGpJV80pMVCGC40kLinsj
	 zsJ/tJIJchNjnhAhIlrR7G0HQcbQzZoIdKCjdM1JZfr9BH08NjMmmebPwIhWqwF1k/oBd
	 S0K5yceSSAUt8qEqV2VCoZJKyeQefbJoSwxv9HLjBa0kIEgsPOPv9KpMdyWLepYKPsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360651;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9xXTZSlshqpleK9hkNK3H5Cth2p0mehABEHx9R2opVQ=;
	b=f9GLzp21rXwGuuXxScNPN+MEiZ5hYIOoFhfshitypl7Xf76rBaFlHTLYwJBT2M4OmnuL
	 Kc02RRoXuOdANp+N0QD7eku3t2rQBVJbnMS8trSOdWIS8krwWOOZb5S0AgLItzpH5QXj+
	 Y3iwlrtbUAa69kI+gO1AkbHhJmWW5Ro45WipXfLdBs7czFWN022fewtpqTdz6EhN3YbXC
	 wuQm9+sPNFwj+CgK4XXaA6qR7LV6pOA7CBdXRb7tZ8BYcCuEY1wx52qYWqdJIhXCuIiZj
	 U9F9VKeGN4RxEysuxecy1qaQXh6Kvyt/YkOyIAQ4xkId8oB9hyjoZlqqM18LE95zaMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yu3GT21u;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=PxBbkZ6P;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F02606A336
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 05:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F02606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yu3GT21u;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=PxBbkZ6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360648;
	bh=twtBXXWIJCZVSmAc8eSeU426pkR7omP9Pq92FmYJBI4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yu3GT21uXitt4QofrezHsRwBd0MhQirDFnMNugbhu4xcEBFzLk8TmwU+2dQ37cNQd
	 y+FBYQLx+9o+SGaJj1MHj/auCN6g/nFb78dFCtsvxQfe2tEKPl8vHLodjt6AaCCP7Q
	 RcQZCjr2JoBrGCaLzBjjkAnb0f5TdxyladdsDSXgVwdY2ZjqIbx8v0q+1qfOdQLLUs
	 e5iWuZgz1p8NBZMcQ/xe/Oc1L0DDqDr4gBb5pdD7vMSx5voCyQHp8rWxcc3Z+l5Id9
	 /ubJvNEBJ4T6ZbAw0phsZLBMdpGLDMWz3BWoqqnFvBbFHuqy0TbiyTESFSbL09XRoA
	 JXyxCk9aeOn8w==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id 1Nq9o9gLT1alWwf60dg3RA
  for <linux-btrfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:04:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360648; bh=twtBXXWIJCZVSmAc8eSeU426pkR7omP9Pq92FmYJBI4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PxBbkZ6PkeOr6jzSEsHOJsYty6eXBsoDBLaXXgOojLDz0pXwSXcSo7SKRH0EcsMXB
	 mU1Da4zLUZRdWbRIQRuDfeRIxLWHV2AM4Mif26z4G5a76lPMZ0zbp0H4jIS46+PcA0
	 Ffav/cLuhXtGcQSPayKBLz7iXV4uywXEKYz4TK15bdsi5qNpH9myODyWJmo3fejKH1
	 /nMKPyUHFtJLfs48Tb2vBwOoxwhKATluJrkH4utmmIbnudtNtGLVHyRN1eRXlGP2EV
	 X+dgFoF+87rZvvpKqLrJdIdm3fpbVMtfyDK7yFQI8lOaYKyCDC/ThC4LLl4ppCu8VG
	 I9CpZS1bgWlsQ==
X-Session-ID: 6SmoO0EVTou1oAzaVpLliw
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdnZKqMlFqJZ+Hm/FAU/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 6SmoO0EVTou1oAzaVpLliw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:04:08 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Jan Schmidt <list.btrfs@jan-o-sch.net>,
	Josef Bacik <jbacik@fusionio.com>,
	linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH v2] btrfs: use a wait queue for qgroup rescan completion
Date: Fri,  4 Dec 2026 14:04:07 +0900
Message-ID: <179633801253.494204.5366931698703268597@skku.edu>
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

qgroup_rescan_init() initializes the rescan completion for every scan.
Reinitializing the waitqueue head corrupts waiters that complete_all()
woke from the previous scan but that have not finished removing their
wait entries yet.

Changing that to reinit_completion() is not enough. It resets the done
count without the completion wait lock, so it can recapture a waiter into
the next scan or race with the waiter's done count update.

Replace the completion with a wait queue and a monotonically increasing
rescan generation. A waiter snapshots the generation of the running
rescan, and the worker increments it before waking all waiters. The
generation predicate handles a wakeup that happens before a caller starts
waiting and prevents a following rescan from recapturing old waiters.

Fixes: 57254b6ebce4 ("Btrfs: add ioctl to wait for qgroup rescan completion")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Address Qu Wenruo's Sashiko review by replacing the completion with a
  wait queue and a rescan generation. This avoids lockless completion
  reinitialization and keeps old waiters bound to the rescan they observed.
- Rebase onto the Btrfs for-next branch.

v1: https://lore.kernel.org/all/179611520877.292090.16698464078538256785@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/btrfs/disk-io.c |  2 ++
 fs/btrfs/fs.h      |  3 ++-
 fs/btrfs/qgroup.c  | 23 +++++++++++++----------
 3 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index fde9f4c4ea11..7da06c4f91e3 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -2042,9 +2042,11 @@ static void btrfs_init_qgroup(struct btrfs_fs_info *fs_info)
 	fs_info->qgroup_tree = RB_ROOT;
 	INIT_LIST_HEAD(&fs_info->dirty_qgroups);
 	fs_info->qgroup_seq = 1;
+	fs_info->qgroup_rescan_seq = 0;
 	fs_info->qgroup_rescan_running = false;
 	fs_info->qgroup_drop_subtree_thres = BTRFS_QGROUP_DROP_SUBTREE_THRES_DEFAULT;
 	mutex_init(&fs_info->qgroup_rescan_lock);
+	init_waitqueue_head(&fs_info->qgroup_rescan_wait);
 }
 
 static int btrfs_init_workqueues(struct btrfs_fs_info *fs_info)
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index cdb78c8e1b4b..b77ac43432d8 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -832,9 +832,10 @@ struct btrfs_fs_info {
 	struct mutex qgroup_rescan_lock;
 	struct btrfs_key qgroup_rescan_progress;
 	struct btrfs_workqueue *qgroup_rescan_workers;
-	struct completion qgroup_rescan_completion;
+	wait_queue_head_t qgroup_rescan_wait;
 	struct btrfs_work qgroup_rescan_work;
 	/* Protected by qgroup_rescan_lock */
+	unsigned int qgroup_rescan_seq;
 	bool qgroup_rescan_running;
 	u8 qgroup_drop_subtree_thres;
 	u64 qgroup_enable_gen;
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..c1325266161f 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -3984,8 +3984,10 @@ static void btrfs_qgroup_rescan_worker(struct btrfs_work *work)
 		}
 	}
 	fs_info->qgroup_rescan_running = false;
+	WRITE_ONCE(fs_info->qgroup_rescan_seq,
+		   fs_info->qgroup_rescan_seq + 1);
 	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_CANCEL_RESCAN, &fs_info->qgroup_flags);
-	complete_all(&fs_info->qgroup_rescan_completion);
+	wake_up_all(&fs_info->qgroup_rescan_wait);
 	mutex_unlock(&fs_info->qgroup_rescan_lock);
 
 	if (trans)
@@ -4068,7 +4070,6 @@ qgroup_rescan_init(struct btrfs_fs_info *fs_info, u64 progress_objectid,
 	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_CANCEL_RESCAN, &fs_info->qgroup_flags);
 	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_NO_ACCOUNTING, &fs_info->qgroup_flags);
 	fs_info->qgroup_rescan_progress.objectid = progress_objectid;
-	init_completion(&fs_info->qgroup_rescan_completion);
 	mutex_unlock(&fs_info->qgroup_rescan_lock);
 
 	btrfs_init_work(&fs_info->qgroup_rescan_work,
@@ -4144,21 +4145,23 @@ btrfs_qgroup_rescan(struct btrfs_fs_info *fs_info)
 int btrfs_qgroup_wait_for_completion(struct btrfs_fs_info *fs_info,
 				     bool interruptible)
 {
-	int running;
+	unsigned int generation;
 	int ret = 0;
 
 	mutex_lock(&fs_info->qgroup_rescan_lock);
-	running = fs_info->qgroup_rescan_running;
-	mutex_unlock(&fs_info->qgroup_rescan_lock);
-
-	if (!running)
+	if (!fs_info->qgroup_rescan_running) {
+		mutex_unlock(&fs_info->qgroup_rescan_lock);
 		return 0;
+	}
+	generation = fs_info->qgroup_rescan_seq;
+	mutex_unlock(&fs_info->qgroup_rescan_lock);
 
 	if (interruptible)
-		ret = wait_for_completion_interruptible(
-					&fs_info->qgroup_rescan_completion);
+		ret = wait_event_interruptible(fs_info->qgroup_rescan_wait,
+					       READ_ONCE(fs_info->qgroup_rescan_seq) != generation);
 	else
-		wait_for_completion(&fs_info->qgroup_rescan_completion);
+		wait_event(fs_info->qgroup_rescan_wait,
+			   READ_ONCE(fs_info->qgroup_rescan_seq) != generation);
 
 	return ret;
 }
-- 
2.43.0

