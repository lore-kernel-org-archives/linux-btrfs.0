Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087711;
	b=xALAgbqFSLMh0i45zu7d1axeLn90B1/n1sgTJz6E7VoQMiL02ravrj0gapewUBbDnaxY
	 zgP+1M3zW3rSBV86w0bVcJU2J3QF+LaAw9WZzTjnGS9R+hcZwdkvBzTzeIfLSja1VTJ8n
	 5VzACbwtxYcRhiPQ2VhONVDjQC4cKaW1yrLXbziZScvmz/VUvyyIN8nrLBP9pacqGtf4H
	 FxEkx+4usgda+nOuX/rix8u5BAZQm9AJfQxHDTJjEak61eL4pKLGCfbyYF5cSJ1FP8nvj
	 z/ebyRlI7f3A22LCSEwQ504tElBDJXNeQ75CPAV0RypGitbfxBTRt0K+5M7EajUsceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087711;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=QIUXSs8Q5/eHLKjB2S5spm864seF18VuxzQWdNlBxlw=;
	b=2xDq1S5XN76yUr6TSRlMlv+kW/i2aQmx1ALFcQan/6AvuzmLoDL0zHqtX3z8YgZqSz7T
	 d8v65DNs3QpLNxllUJvfk3IJ4bRV0LiH8WsumQE0ROMJlidr6FsxAfSIX0EcmdeIG7tYY
	 em8TVcgzLogZC4WKe2QDfsfKkPI30YIKhDZ2W1g4apaqggl92mTkCngYpNASQaOGhUU16
	 GKX+w4X+mUV5E6rfUFQMh8jjbHeop1fSTRyLkTv1M17dPYUR9zF7CPDjSY4cglHQPM5FD
	 Ge220oDJgetwAH8ExRDzkPrukja0ZZ87eaONqqk+p0G6fp6nHL7c7He9lurXDBby4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Z7ImaG3D;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HZEpatkF;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45D7606A320
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 01:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Z7ImaG3D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HZEpatkF
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 58C611D0026F
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 20:15:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 20:15:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796087710; x=
	1796174110; bh=QIUXSs8Q5/eHLKjB2S5spm864seF18VuxzQWdNlBxlw=; b=Z
	7ImaG3DUq+jkBMCfgHxqiQ3yM5FYMgl9DblEr9c5UpIiSDRd0NEbtyBMOT12lGuZ
	fPOlxGVon31J+vwCCuUes9Vw6+5WOJrM02vD8B1n/4Mb/CQw++udCzT9HKqLm4va
	Fjltnd2zOx5iZSI8FFEGxROhl/J3gewO3Zd+Kf1+wLwi1F/+fNlTeCaclMVTONbo
	fa3FDdOGXL+aHyp8syYfiB2bxkogGKAaRSl5WCvhQWNb7Auc+6ODeItUs7mmmSgu
	QgKdJXB+KwKxQBfjSyxfjbauES9b+mYdxx14uAQUUDbK3dxdf84ekWsuDlrQ0Ai6
	F/JoCdiW/tv18NwD0UzWA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796087710; x=1796174110; bh=QIUXSs8Q5/eHLKjB2S5spm864seF
	18VuxzQWdNlBxlw=; b=HZEpatkFGSB/reGzWIb7p1UpE1ePlJ/EtMhAFoYGUumf
	CYxXqn88EK/mZ8Pd13YXUV3iHVQ07MYMhmHGzNQft5o3mIcDBBE2ewD4PAswR1CE
	V5KdTeP80LMgawJk4aGm07VCYgOihjohcD5cbNCCh7932YJVyoXVAMBbE69Xe3Jt
	OrePd3WK3Z8ENdliFzJyfF0j6jxeLGkWFX1TjzaOa7567syCYSMW9RSuRu2K06Q5
	WvPfkBIaCJfDySu4c2IQMbMXAEmtZXh0GJhQ+yw8/Mbq2MmJNhXF0EqMbjl/EtOm
	ZMcbmw+dSuBTJ7Hd76A41PDRsXxC6yC4LIArjxe2fA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796087710; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:T8u66kldiy6YXob0YP05HeDxfjx3+bCJ2/uDLMkY0ATDWm2
	8fwECPJR3mR66z5SV30kUXAqGhx94P2mWb0GwydXHv5WEnAsogEJynYW44MDFZOo
	ccjL5Uz7wRhI4oqsuHiIgm2Navl4b68UJQu4fj9WQl5u4ZfFJ1+i5YnYE0ErDR18
	e6dssu/Ehi+7+1agPWYfXsqHY/LeYg24AL80KnyOrRbHYNwWb9/i1Y1XtD7BwS/5
	MF+r17PA+GlqDwRXl7Cq/nSb+n3ldd/k8fP+ZXOXeCRfclu6xoC8+Lb4oVrtVXFp
	x320nkq7CRodeajoDVBTOryTSyXzY5TpanCILDw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Q4gnAP2KxVsliPOyqYOjnQYAfUow8+v/byAfO3Smdjs=:VFWFGj/ZswJBMcFtk49u0BE6QHDk8nrcTAL133A0dlw=;
X-ME-Sender: <xms:nR8Oa6QYYOxQSHHBuuUwp22Un-HneTeIbzMrlkbRmbDz6wTRB4RXRg>
    <xme:nR8Oa1x10cLc_rrMOz0vHfU73YtP-zfIVMKexa_bCeT0uTvJMNEXDz_QMRGIrydmM
    2tT8DwkF1bisIzANHQW4gubfvMh_0KJg66Rgo_6NoZxl3Qp_ihOeubP>
X-ME-Received: <xmr:nR8Oa1eWuE_d9S6Dw4Rd1OQP9b2_r6nRyaXdQW4WMPCn3plYFAbn65yE>
X-ME-Proxy-Cause: dmFkZTEgaewYkn6i6Y6Hm6OVcdTwUW711ebeX22eMe5YBruI90xi6hLnXqV4Y+23jTpQee
    jFbz7+ggChsMTxkZsT4e0R+qXPKD2ZZvKO39JWr4/Lsrv2Spbty6Hi4yhojPA4uTdGw9gc
    SZL8DI+vje4u6e31lf/cKLc2hN11GD9LjlYGb0p5nkhG8DMv/W+UhrDOaSQ5mBrQsAAEoJ
    ZrJlmRKPVDtutwncGrAJJuSEZc1irasSIxWUxi4w7ZtpIKqxxbHWSJl9cnJ3lRLmpq6yrT
    6AzIJ7acS712KBiuuQMIVUYCANTDsv6xLfTmdE8N8ZzwVrdO0MXEBiWrNrPkfQYj14tCS5
    3SEtynO08QkFUqe5vdg1FCMTfUqS7wx2nq/oYLUfTDnmu1DeZ+Gj2gidZ/bSspOTcvH+EY
    D6Yd3hR9oZbUR9OaAFCJIg3cW7UOOMiamzN/KhVbr6uuYuEgimQpI9QvAgVpToFEDCquGq
    oSj+5GkCprHr8heOoqJEOKvbHIM9iR/z0EiqFAOSMDw3MPlsyBAvKwRT99m/mOx48Pp9S8
    xujMLn7Pg2yn5BYxCmbvN9XEdu1JK41SK9xQFh9lcS7vOSdeg6JKYwjF9skr4uCav3ewF1
    SVWWd3IIhwKkQy6LId1S5VRx1sGMGjUk67HN71U8M18dY5TcYg9ff6hDtONQ
X-ME-Proxy: <xmx:nR8OaxJ2uPqyEjhxzhPdmhB1uS89cFfCXIhtcQG9EG22S4LZKE587Q>
    <xmx:nh8Oa2Hv_NhG3pDDuw5HEWp0sIvQ06tLy69d99H4iw6MHnzgQ4iZmw>
    <xmx:nh8Oa7r9xgvJ6XvQtxMxDqoFrwmASm5gs6MuNKfuYJsqYMXQRIDdEg>
    <xmx:nh8Oa_TWu9rlZE7ppwDCE3zvHA7g9SNEvJk5gt2Ugeji-ubAxIVOhQ>
    <xmx:nh8Oa8RwYWwN225cM6kcjbsdRoH06qVWXcm0LOro1gXDslNsa5xeCzWA>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 20:15:09 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v2 2/4] btrfs: scrub: cancellable pause during throttle sleep
Date: Mon, 30 Nov 2026 17:14:32 -0800
Message-ID: <e1054d9ed9329c82ddf8466ad29af01e95c146dc.1796087540.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796087540.git.boris@bur.io>
References: <cover.1796087540.git.boris@bur.io>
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

scrub_throttle_dev_io() sleeps with schedule_timeout_interruptible()
without pausing the scrub, while a transaction cannot enter a critical
section without pausing scrub. Thus, a transaction commit gets blocked
on a scrub throttle, which is completely backwards.

Furthermore, this sleep ignores attempts to cancel the scrub.

Improve the scrub throttling semantics by implementing it as a cancel
aware sleep wrapped in a pause.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 1a721623813f..a976897cea8d 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -448,6 +448,23 @@ static void scrub_blocked_if_needed(struct scrub_ctx *sctx)
 	scrub_pause_off(sctx->fs_info);
 }
 
+/*
+ * Pause the scrub, and sleep for the throttle duration. Pausing allows the
+ * commit to proceed unblocked.
+ * Scrub cancel interrupts the sleep.
+ */
+static void scrub_throttle_sleep(struct scrub_ctx *sctx, ktime_t timeout)
+{
+	struct btrfs_fs_info *fs_info = sctx->fs_info;
+
+	scrub_pause_on(sctx);
+	wait_event_interruptible_hrtimeout(fs_info->scrub_pause_wait,
+					   atomic_read(&fs_info->scrub_cancel_req) ||
+					   atomic_read(&sctx->cancel_req),
+					   timeout);
+	scrub_pause_off(fs_info);
+}
+
 static noinline_for_stack void scrub_free_ctx(struct scrub_ctx *sctx)
 {
 	int i;
@@ -1435,12 +1452,8 @@ static void scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_device *d
 		delta = 0;
 	}
 
-	if (delta) {
-		long timeout;
-
-		timeout = div_u64(delta * HZ, 1000);
-		schedule_timeout_interruptible(timeout);
-	}
+	if (delta)
+		scrub_throttle_sleep(sctx, ms_to_ktime(delta));
 
 	/* Next call will start the deadline period */
 	sctx->throttle_deadline = 0;
@@ -3334,6 +3347,7 @@ int btrfs_scrub_cancel(struct btrfs_fs_info *fs_info)
 	}
 
 	atomic_inc(&fs_info->scrub_cancel_req);
+	wake_up(&fs_info->scrub_pause_wait);
 	while (atomic_read(&fs_info->scrubs_running)) {
 		mutex_unlock(&fs_info->scrub_lock);
 		wait_event(fs_info->scrub_pause_wait,
@@ -3358,6 +3372,7 @@ int btrfs_scrub_cancel_dev(struct btrfs_device *dev)
 		return -ENOTCONN;
 	}
 	atomic_inc(&sctx->cancel_req);
+	wake_up(&fs_info->scrub_pause_wait);
 	while (dev->scrub_ctx) {
 		mutex_unlock(&fs_info->scrub_lock);
 		wait_event(fs_info->scrub_pause_wait,
-- 
2.56.0

