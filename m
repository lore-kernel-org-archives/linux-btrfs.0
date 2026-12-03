Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316710;
	b=SNRdVeo1iRQWbeWR9+fozfqI7nPgvX4FCgfye8dg0XRLcH7fTLlAirOJBGeAKPW81c66
	 WTZuEZHqG2KvqnlUneTNiFiBHLBprUZAyqlPsw6mpllTFwSrPj3GT23tUQKOYCx+CnnjK
	 bWpGCG5FMFfzvh93W9LwuyPzb2AtKYqKN+dvnCf1K8Q2Mb2miWOAz/RDTdd80nj9cfcQ6
	 k3M6aaRF9GF3iYNOOttioVrxVKowifuqbFw3tyX841O3WMgI/hF6rgcYFhipz7BQFDlsR
	 uzWyAce+hXyi2UWo9leHybtEgUS/Svy+xPSu8stvjngzKu59EoxPUOL55INMez8F4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316710;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XJJK+gcvxLdnbQyQJUOyz1OXHRv+jQq9ITxfs1DuEh0=;
	b=h52uI111ZPb3XMQYd4zUsuQV+72DPmD1HTkPlhGNQV3tat1AOxVssmZu3MXcRg1wB64J
	 A3kqbiC/OApoex8olWjheLbOnQYPfqCtNFD5ufp/xZUMoGEFMsAZm9xd40AneNTxBxKyR
	 BSMItDMOtaol6gq1w0JcAxJj3OvbrrJV1NCKrbMSiFJ5xJQxLIry3jrwfi5SUngLxlbY1
	 akHaog2WXAiX9vgWRK4El79O+atTsawx3AewhD3XpDhFM9nvjzQPHwrc1X+Kf7W3fmxsn
	 GQYN4FmJaAS0A3gGluhjf884sKPKSCrtR0sE3/1d7hqt/eYxICzsby0wgm/59SExUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tGNhxsZ7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=w+pjNrke;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6040F606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 16:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6040F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tGNhxsZ7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=w+pjNrke
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316707;
	bh=tq/fSLGCmAdmQABnTp7b5w82pv4t768wP5y9lyEvkxE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tGNhxsZ707PCVfHeHHwu7mv84nLgjK3T2kdxlR8xs1R+HNCtdsJ5CKMCSioB3TSve
	 Z7cpI4ylBebmpo9niMTj4oDzsXBsIcN/VMgN5sHmsPS81Hf8quvN0dJB3i0jJO8/DW
	 hnrGK9B6LaStxd0gzR6NEXo+RPXQ3Qe6GCH0Gjt0uB+GWaZtY9BsKAQ4SM9sYuWckp
	 62p5Sh/5/qBxbNPsVXXUyLXOYbRfvNi6s/zKn89cvLgUW4TJBMj+XVqgfhIRnM6Hqj
	 56fBAXqKHJGE+BYVTo4inuAGZImFQC45XGpOGBF392MQmoLUX+r+VWHBtKh3Dw3zCF
	 piCFXw55BBN+g==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id MwsdQMnSRXKhkcsGekksbQ
  for <linux-btrfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:51:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316707; bh=tq/fSLGCmAdmQABnTp7b5w82pv4t768wP5y9lyEvkxE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=w+pjNrkeQBzzZqmsNIDq3B/+T/UlAVbzfZDO2BuPCTNeTcCNXgDZYodjhkIGke93U
	 MsmUKmtDDkDxZTGQqFRtZhpH6I+Oli9Fd/aoP7Kr1sTssJETdLLdbp7dXyZ+pXf6RH
	 rqFtaB7mcemGSWCvghWcCGhPnGabRdUDZtnSE+lCteH5UItiShH+g3qDa0XyX1RiO5
	 BCRtmKUin8nm1RyhZe+wCA23EwVngBw7aegZENzw+yMrN0Bz/dc7FYwM3ouuFZvgMc
	 MPreF6QvwkTLK39nr3wx9EvvVQcGcOhe7vcz56DKnE/C+obFMLrl/L1sXEbvuefYGi
	 dyFQstqP0OFXw==
X-Session-ID: 4vICsEDDS+W5XUCrXxadTw
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZn/KoMlFqJZ+HmXKAKd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 4vICsEDDS+W5XUCrXxadTw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:51:47 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Jan Schmidt <list.btrfs@jan-o-sch.net>,
	Josef Bacik <jbacik@fusionio.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: initialize qgroup rescan completion once
Date: Fri,  4 Dec 2026 01:51:46 +0900
Message-ID: <179611520877.292090.16698464078538256785@skku.edu>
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

qgroup_rescan_init() calls init_completion() every time a new rescan is
started.  complete_all() can have woken rescan waiters from the previous
scan without all of them having removed their waitqueue entries yet.
Starting another rescan in that window reinitializes the waitqueue head
under those entries.  The waiters then unlink through a detached list and
corrupt the completion waitqueue:

  BUG: spinlock already unlocked on CPU#1, test/220
  Call Trace:
   _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
   __wait_for_common (kernel/sched/completion.c:121)
   wait_for_completion_interruptible (kernel/sched/completion.c:221)
   btrfs_ioctl (fs/btrfs/ioctl.c:3924)

Initialize the completion with the other qgroup state when fs_info is
set up.  Use reinit_completion() for subsequent rescans so that only the
done count is reset and the waitqueue head remains intact.

Fixes: 57254b6ebce4 ("Btrfs: add ioctl to wait for qgroup rescan completion")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer enables qgroups on
a fresh Btrfs image, starts many QGROUP_RESCAN_WAIT callers, and starts
new rescans as old waiters return.  Reinitializing the completion
detaches live waitqueue entries, producing list corruption and a
spinlock failure.  With the patch repeated rescans and waits complete
without a kernel report.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with lockdep);
the patch is against the Btrfs for-next tree at 418f7723b545.

 fs/btrfs/disk-io.c | 1 +
 fs/btrfs/qgroup.c  | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index fde9f4c4ea11..b02d29d6bfdb 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -2045,6 +2045,7 @@ static void btrfs_init_qgroup(struct btrfs_fs_info *fs_info)
 	fs_info->qgroup_rescan_running = false;
 	fs_info->qgroup_drop_subtree_thres = BTRFS_QGROUP_DROP_SUBTREE_THRES_DEFAULT;
 	mutex_init(&fs_info->qgroup_rescan_lock);
+	init_completion(&fs_info->qgroup_rescan_completion);
 }
 
 static int btrfs_init_workqueues(struct btrfs_fs_info *fs_info)
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..18e07b46e165 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -4068,7 +4068,7 @@ qgroup_rescan_init(struct btrfs_fs_info *fs_info, u64 progress_objectid,
 	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_CANCEL_RESCAN, &fs_info->qgroup_flags);
 	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_NO_ACCOUNTING, &fs_info->qgroup_flags);
 	fs_info->qgroup_rescan_progress.objectid = progress_objectid;
-	init_completion(&fs_info->qgroup_rescan_completion);
+	reinit_completion(&fs_info->qgroup_rescan_completion);
 	mutex_unlock(&fs_info->qgroup_rescan_lock);
 
 	btrfs_init_work(&fs_info->qgroup_rescan_work,
-- 
2.43.0

