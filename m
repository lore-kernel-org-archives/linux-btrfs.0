Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106463;
	b=tkOgrHx2V1ByAo/FNwnGP9YIe9O5NphAcn2e3N9cbdsstxSyf1lhJk//Nz/ayWup7oOo
	 cXTxxCFm/Sh5//9v+hMmOCuQ5PjdJffRWTYnhY5jACxQ7ifDyy2Q3YGfQFglDi+oEewJy
	 /qsEMSLEZk7NDCdzn0Ey0dxzmdx0VNdqGAKu9WEkCEwVRPsk8T4XvYz7R8ZG1vJv8o0T0
	 nQmvM2jBk1koAHbi5lAWHdRYruxpTPlSUThXpHejVhMCB/IMyIfBG7n60LE4QAf9VTfOv
	 1Q6M9CM1dK9puQErnaFHpOiYL6cZJYxqb0MzoI39jXqo8aGrDYDJSnwukA1Own6dFzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
	b=5oa1kjlgnOyZRaqnbloNTFwsgHujVksBGITPG9dNEG8gXgrcyRBIJK88PChqwWMOiDFI
	 Cte2MJxMRpxrPZqCo/08CsGlyEGdfpHrbDWtspCLFnf/YCzUMC/1aDzFjMwwLZv8DBcWU
	 GcI7Q1XR0nitl1uaOQ/YIqYVaP47B4roT2O5nN93ojjQGIjX95NogQRoeKfgqJV0T5oCA
	 p7foKpzFcVg3ZrAWP+q6EUXDCAdQYSvVvZTtGg3mWi4qVxuKGbpV+kTsbquZn5Yhy3EWH
	 GPGI1e/RQmM8gK5GOP4WunoVsaNoi6zeEWikUco2VBCu1cYFstP5u85XXVrTsUo49Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gt3gx+jl;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119BB606A681
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 06:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119BB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gt3gx+jl
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so6143784eec.1
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 22:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106462; x=1796711262; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
        b=Gt3gx+jl5MR0UMHIw7nTjDjluPiCr0vx/D9LaTwHCBMzWvgtEDkd+yVrbISQQ49rzo
         IlnulxY0kXR+6nJjLDsQyZZL7c+z2oWD8gebFKm1WbeuNwpLNd5NAZQPr7EQuaG6W8+q
         9vzkfbamke0JgV2QPJIxQ6XilHJ+OrKhgRqAs8UMGekRD2STodhSxfh7MwGMD9qfBYil
         QsGH5gvRXSEVNERMjXPK6Zw8WgO7DEz8PVotaQrHkkHGm+Ktk38dwREVNfuK4PYidmVM
         FSUb1ujr+prs1iUMHQsKQ3KZkEvY4qq8/4P4GlJ+3RvnANjF89XNk4c2LkEGmDxUR8t/
         tvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106462; x=1796711262;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
        b=zICseVr2318NhxYezs+B9OV04KKV+4xxYwTpml6whlc9yE1/6ik36XneE40tAVj/Io
         uLJOg/j0ii2vvJBur5Izonv9w2uDPwvv4+Secqzoiv/XbsSSI0UMLZ2qB2zxG3Pu9Q0f
         LqjIgxHeYF6TvhWTxYZI2QxzJiTldOGFH4nfpMusQLllUnRgJaLVtISMRp32QiN1B32X
         P5Eel08Fna1llHxbiheyTOdAHu0j6Cj18Hf/Af3wkrFkMXTr9jFa5PRcuhUo/dU2nR62
         74jN786AP8xFDYLek++S2OcRqDykEO4rRol7CHCG1X7HZbBWDwshY4ImPzMcRDpI77KI
         Mlsg==
X-Forwarded-Encrypted: i=1; AL+hErEj8aiMV4571w/0Av7K37bARtFAeg+SDeYikJOHxfwx7Pq6Dw0UQ2ue8x5ciZ5ElTHgWL7YVe64hngq3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xrkisdr9aJwXntJQq19yvspAlX42YKmTgE6dCdWPERNsEyQbT
	+NSLfTNlK3mL7DeyxrJSyI04VPoOwRO5yCGI3XyEKwuIGevzGPP273XeLzlETtAVVTeQK0LxY54
	7XTRyTju7EA9yuXrByQ==
X-Received: from dya19.prod.google.com ([2002:a05:693c:6213:b0:381:1c8c:a899])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr12296952eec.32.1796106461910;
 Mon, 30 Nov 2026 22:27:41 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:29 -0800
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-3-penghuang@google.com>
Subject: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring encoded
 read completion
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_encoded_read() takes the inode lock shared through
btrfs_encoded_read() in the submitting task, but
btrfs_uring_read_finished() may release it from another task once the
reads complete.  With CONFIG_RWSEM_SCHED_BOOST the submitter's
held-lock slot would then outlive the lock.

Call rwsem_boost_untrack() in btrfs_uring_read_extent() before
submitting the reads.  If submission fails, the caller's own unlock
simply finds no slot.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 fs/btrfs/ioctl.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ba883db107b..073450a6df95 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4725,6 +4725,13 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
 	priv->lockend = lockend;
 	priv->err = 0;
 
+	/*
+	 * Once the reads are queued, btrfs_uring_read_finished() may
+	 * unlock i_rwsem from another task, so stop tracking it as held
+	 * by this one.  On error the caller's unlock finds no record.
+	 */
+	rwsem_boost_untrack(&inode->vfs_inode.i_rwsem);
+
 	ret = btrfs_encoded_read_regular_fill_pages(inode, disk_bytenr,
 						    disk_io_size, pages, priv);
 	if (ret && ret != -EIOCBQUEUED)
-- 
2.56.1.839.g22a8290db9-goog

