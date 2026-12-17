Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527336;
	b=GcwZTQRqyfCjVsGxhHZCTXCmZ4gMqtWl4sfKQ4TqlCXMBpeWWR901awULLzl0skaIrYF
	 LRRk4YFYJyef2wKDJWM3dPqvYECUs5MZtDViLeeUt/4rHx97R2E6XW1bUge+l2tvZB7Lm
	 DC4wb2d6n8NXKGbibX3OypltJ3DN+lQu8FgcqlwM4dD6gL7bFX1QmdixvI5cY/pF3CFSd
	 YojuJNMT6wApCYzQdF7mfJM+kkOuihblX3b6FTjVhCKtDn4G7Ge0Kvy9boF9/8ixisJKZ
	 2rJCh5ZPQLJ2s2H7K1DUBGhvo5CstuE4E75CrprkUhBkG0OJTvEAkPtlw8JJE8jS5EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
	b=mEjjdasJ8E+FwIb0rJPMjQeA2GfbOiTQVOm2bY51QpYNQo5CmKYntvy3qw9oQnBOCKps
	 rzLv1S5sANVAiWxVzlF9L9sCUN8VymKygfDYJvpeXgfGCpMqbkqV6LJM8Fudut0vImABC
	 e43GKDJLp6QakHXA9UsdH1FtU5b36omWxzB3Nx4SoV2j0HfMtDRA4WTrvOmLYHBJRzHlS
	 r9X1koqNa7RuDxEBs6M0/C6QUsgLlBwWQvMgZWcMwKDb6GsSv3ZHgTqVPbvvXQgIcnCWc
	 P7mOuTECrDnA1D++uk6IW1l85WrVPuvcsuNVjYEEnmo08hvBGT1kTxN2CfLIWKqpIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jWKYOPGb;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46BD606A698
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 17:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46BD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jWKYOPGb
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46dade0d7cdso856169fac.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 09:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527335; x=1798132135; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
        b=jWKYOPGbHJp4yxwOtgLCvqhrx+xrsnXJkZ1QK4enZzFLM5mY6swTf9a3wkLggXjFL/
         Hm+o8UbnvmcEFZgluO2xom3w6UjLdT7l6Xnaf6hDfl11qcMmQul//aUGQJ6W8NL5xuDx
         RLj0D2O2e1WwfzyaxxxFohvtOrvfi9xgKfzg4DIklceaKekd+Gqmdmmj950gQ6Lih/kY
         EOA94sdHn4WN06Ae2sdFjGJ5Q/cAChgyFVon/b+N0okIhfmn8XTEF4kXcQ7YE+VvSeLM
         m2Z2L5cnCHhBoiZpr0TYAA9e5vXVd+iDBSELDvz+LIXppeF27c5Ph+NpKVoKPRyvAn5Q
         FMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527335; x=1798132135;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
        b=Mgi4b2xv00wyYItYTDA5w4c31RF8YNJyShwUVT+zwIuQUqhugeEb5W6kqP38uJPp4z
         T/M8DHw/N9PRNtruvg774pY4L5LiaUqwL5aPqHqU2o7iaHZI6TVYkLSiyI6EeqIKwQgC
         6tutmaxGp4vq7BO10w9zFhxZ8JYv19rQBuuRHexTuSgEYW/N+9DlIuhWY99wDfkq0AMF
         uwb38wwKbBtfM8XBmB/9Ou3WPKvzbuEqnRq1rkih0TvCv8lBoq0PYXZC74UZTus12unW
         DkumWzAMem9QVGVqVYrENN5ri74EsX1CRkk6unPkIadzBnOeqkoKRaPBdH5CHMk8zxsM
         eYKA==
X-Forwarded-Encrypted: i=1; AL+hErFUHCLLiWWf9zY0a3jEWig/QxCF4BW48Sd8ukaeFTagK6Opxm963vAMV3Cs1MBjrbZdwiDgDECQlUDJ3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxOeuKB5V69F6JRBYiFtwsDiPYbEpxBdI4hANrCEHuRJL2J9QU
	Q+CiovRfBWEda14X5uvi5WzROTubUcD6DYHXcyEpt8BIUrn+nD/9Sk5RKwFfstVidMe7P3DM/20
	KrQLeqfw1JZxPacBehw==
X-Received: from oabze15.prod.google.com ([2002:a05:6871:6a0f:b0:50b:9dbd:9b0a])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:9d8d:b0:507:3119:12f with SMTP id 586e51a60fabf-50c8de32f42mr1838222fac.13.1797527334622;
 Thu, 17 Dec 2026 09:08:54 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:41 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-3-penghuang@google.com>
Subject: [RFC PATCH v3 2/6] btrfs: Use rwsem_disown_read()/rwsem_own_read()
 for io_uring reads
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_encoded_read() acquires inode->vfs_inode.i_rwsem for read,
submits the encoded read BIOs in btrfs_uring_read_extent(), and hands
off the unlock to btrfs_uring_read_finished() which may run in another
task.

Replace the btrfs-local btrfs_lockdep_inode_{release,acquire}() macros
with the generic rwsem_disown_read() / rwsem_own_read() helpers.  Call
rwsem_disown_read() before submitting the BIO (reclaiming ownership
with rwsem_own_read() on synchronous failure) so neither lockdep nor
per-task rwsem boost tracking races with completion or holds a stale
reference after the lock is released by another task.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Peng Huang <penghuang@google.com>
---
 fs/btrfs/ioctl.c   | 21 +++++++++++----------
 fs/btrfs/locking.h | 10 ----------
 2 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ba883db107b..742923771f6a 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4626,7 +4626,7 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 	ssize_t ret;
 
 	/* The inode lock has already been acquired in btrfs_encoded_read(). */
-	btrfs_lockdep_inode_acquire(inode, i_rwsem);
+	rwsem_own_read(&inode->vfs_inode.i_rwsem);
 
 	if (priv->err) {
 		ret = priv->err;
@@ -4725,24 +4725,25 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
 	priv->lockend = lockend;
 	priv->err = 0;
 
+	/*
+	 * Hand off i_rwsem read ownership before submitting the BIO: once
+	 * queued, btrfs_uring_read_finished() may run in another task and
+	 * release the inode lock, and we return to userspace with it held.
+	 */
+	rwsem_disown_read(&inode->vfs_inode.i_rwsem);
+
 	ret = btrfs_encoded_read_regular_fill_pages(inode, disk_bytenr,
 						    disk_io_size, pages, priv);
-	if (ret && ret != -EIOCBQUEUED)
+	if (ret && ret != -EIOCBQUEUED) {
+		rwsem_own_read(&inode->vfs_inode.i_rwsem);
 		goto out_fail;
+	}
 
 	/*
 	 * If we return -EIOCBQUEUED, we're deferring the cleanup to
 	 * btrfs_uring_read_finished(), which will handle unlocking the extent
 	 * and inode and freeing the allocations.
 	 */
-
-	/*
-	 * We're returning to userspace with the inode lock held, and that's
-	 * okay - it'll get unlocked in a worker thread.  Call
-	 * btrfs_lockdep_inode_release() to avoid confusing lockdep.
-	 */
-	btrfs_lockdep_inode_release(inode, i_rwsem);
-
 	return -EIOCBQUEUED;
 
 out_fail:
diff --git a/fs/btrfs/locking.h b/fs/btrfs/locking.h
index a4673e7d95d7..5d9f5ed39c2b 100644
--- a/fs/btrfs/locking.h
+++ b/fs/btrfs/locking.h
@@ -128,16 +128,6 @@ enum btrfs_lockdep_trans_states {
 #define btrfs_lockdep_release(owner, lock)					\
 	rwsem_release(&owner->lock##_map, _THIS_IP_)
 
-/*
- * Used to account for the fact that when doing io_uring encoded I/O, we can
- * return to userspace with the inode lock still held.
- */
-#define btrfs_lockdep_inode_acquire(owner, lock)				\
-	rwsem_acquire_read(&owner->vfs_inode.lock.dep_map, 0, 0, _THIS_IP_)
-
-#define btrfs_lockdep_inode_release(owner, lock)				\
-	rwsem_release(&owner->vfs_inode.lock.dep_map, _THIS_IP_)
-
 /*
  * Macros for the transaction states wait events, similar to the generic wait
  * event macros.
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

