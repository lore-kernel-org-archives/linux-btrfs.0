Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450242;
	b=V3nKxkEyLHAnfso6eHNUE5MwuylAfUSnkwAtrXUfwZdKt3hj1j1VaO1p9Mds8hLr3wDY
	 d8A1Re7UHPZt97TP2py1qajQRaZmPTSrMhHX4CUNA7rL2knZ7DzJmC7Npx1DlHmREWCl0
	 EI7kGFi1fPsTHliD3kjcwWpOaDBgYdQR7lyJOw1gdB8Bod9sgQ/ARMMoFOINgMTRxF8ZM
	 hpV6juIsSUtTWP7am/j4IUbbYTvAdfKot9eo4tvsMELAWnNIZCMlN9lQhK/xP3vsnW4py
	 JCxMsDxSb9rO6JvtLERt2+rWlfbF+UbkdlDzW/a21egkD6/iME6Tr5E1W5JdMCeadXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450242;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AgQ/w1NMkkOA93V6HJVwpToMNox7DzHP/XvhgS0JXuY=;
	b=l2/sTJ27JBRvbDQpg3Rl2RLkcGVGwiS9sEABHLwlz/M1Gn7B4bj8/FO0blPv9qzjU1YX
	 qTHiA0LeGqb47QKFxQ6IiCLAMqMP74mVR1M98A1oCc5hGTAPTzQcyzwx/6SRQYz2M1ol9
	 wMbvR40MYi25QouVOuO3I1XX3RZtOtJ0CFCTsOwGriU51BmWRddV1TUVuUZQF9eCOshNN
	 AoAylA7EvKMEiL9c3Nt3SOB0ATDwgQpwuwP4DDtARRs0gEvIGvzczuT4uATSK79tAR/cX
	 FemKPfzmjhce7nFTxBhZ5J+mGCN6koIcdgFii6fWDVcMlCZiMHubgaOW0hEf1IdIk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9CXPe3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C9F606A31D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 19:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9CXPe3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180F71F00936
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 19:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450241;
	bh=AgQ/w1NMkkOA93V6HJVwpToMNox7DzHP/XvhgS0JXuY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=l9CXPe3XWp/Stl7F8Rz70CtmGVNPuNpunw0hePQAiiWjOz/g6bxYDAE/4QSA565dX
	 +OWRTEWKsgitRxaxvZZtsNLQPWjzmujcvespiiVA1m5V5sEy0IklFkeMzwFAtn5phE
	 zoY5zWgwjiV6aXae0AH++4xKGuRRiIJoyo40RCa0t1O8pvFj06pTSIpb6pOK4WYFyR
	 ZEc5GY/QSyPy+pJlt1y1E3Knlx4d8k30HI8ZZoYA1/YOSbgdH+9jkmjwPB02HcGR5t
	 vXA47xVVBKc/Q9bCy++jN7Pb2MPxOGmi81VDj6dO/yC4tbG2PIZAU+CV9Cvk0sxnzh
	 sNn8NRIPNv8rw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: do not make qgroup_rescan_workers freezable
Date: Wed, 16 Dec 2026 19:43:56 +0000
Message-ID: <b92b824bbabc7bf187a4f0bd52e1dbd55b67f9fc.1797450110.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com>
References: <2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com>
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

btrfs_qgroup_rescan_worker() runs on fs_info->qgroup_rescan_workers,
which is currently allocated with WQ_FREEZABLE. However, the worker runs
a single long-lived loop over the entire extent tree, calling
btrfs_start_transaction() for each leaf and reading metadata blocks from
disk.

When the filesystem is frozen prior to workqueue freezing (for example
during PM suspend with filesystem freezing enabled, or userspace FIFREEZE
followed by suspend), the rescan worker blocks in sb_start_intwrite()
inside start_transaction() (or inside ENOSPC flushing via
btrfs_join_transaction()). Because qgroup_rescan_workers is marked
WQ_FREEZABLE, freeze_workqueues_busy() then stalls waiting for the
in-flight work item to finish until the PM freezer times out:

  Freezing remaining freezable tasks
  Freezing remaining freezable tasks failed after 20.004 seconds (0 tasks refusing to freeze, wq_busy=1):
  Showing freezable workqueues that are still busy:
  workqueue btrfs-qgroup-rescan: flags=0x2000e
    pwq 48: cpus=0-11 flags=0x4 nice=0 active=1 refcnt=14
      in-flight: 100850:btrfs_work_helper [btrfs] for 20s

Even without filesystem freezing, a long-running rescan cannot yield
between leaves to a freezable workqueue, and its metadata reads depend
on endio_meta_workers (which is itself WQ_FREEZABLE), so freezing
workqueues can deadlock any in-flight rescan.

Remove WQ_FREEZABLE from fs_info->qgroup_rescan_workers, matching other
long-lived background btrfs threads (cleaner, transaction, and uuid
rescan kthreads). When the filesystem is frozen, the worker remains
safely blocked in sb_start_intwrite() without modifying the filesystem
or stalling PM workqueue freezing, and resumes transparently on thaw
(including SysRq-j emergency thaw and freeze_super() rollback) without
disturbing BTRFS_IOC_QUOTA_RESCAN_WAIT semantics.

Link: https://sashiko.dev/#/bug/linux-4d44a511-02f2-4b2c-b856-b2097e40033b
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Change the approach, simply remove WQ_FREEZABLE from the flags passed
    to allocate the qgroup-rescan workqueue.

    V1 had the subject:
       "btrfs: fix PM suspend with fs freezing when qgroup rescan worker is running"

        (https://lore.kernel.org/linux-btrfs/2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com/)

 fs/btrfs/disk-io.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..7bf16c85cb8a 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -2085,9 +2085,18 @@ static int btrfs_init_workqueues(struct btrfs_fs_info *fs_info)
 	fs_info->delayed_workers =
 		btrfs_alloc_workqueue(fs_info, "delayed-meta", flags,
 				      max_active, 0);
+	/*
+	 * Do not mark qgroup_rescan_workers as WQ_FREEZABLE: the rescan worker
+	 * runs a single long-lived loop over the extent tree calling
+	 * btrfs_start_transaction() per leaf (which blocks in
+	 * sb_start_intwrite() when the fs is frozen before workqueue freezing)
+	 * and reading metadata blocks (which depend on the freezable
+	 * endio_meta_workers workqueue). Making it freezable causes
+	 * freeze_workqueues_busy() to stall until the PM freezer times out.
+	 */
 	fs_info->qgroup_rescan_workers =
 		btrfs_alloc_ordered_workqueue(fs_info, "qgroup-rescan",
-					      ordered_flags);
+					      ordered_flags & ~WQ_FREEZABLE);
 	fs_info->discard_ctl.discard_workers =
 		alloc_ordered_workqueue("btrfs-discard", WQ_FREEZABLE);
 
-- 
2.53.0

