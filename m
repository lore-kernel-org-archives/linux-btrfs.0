Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866214;
	b=RY/d3maHR60jeGSflrKumNrWLkJl31vsV0+bJCcU+lJ3woUvysJKhox1h79QIM4M3IBk
	 t9t2GlWUGUTDAY3VQDqLTU1BSdKhonhdL+c/W0Te5mm1jmOFPD8cZKqtsO7tErQNi/C6c
	 MkdUAKa5B6JL0ebEr9vmxXPxo85gN9PKDapccQySoLSOQzABmIQO28tCGJNRd0y+iBh0G
	 hEfCO110hcyhhJVwUXfG0YMHctNQvLjWNa6LNsw/CozDxFoxlZhtBwrOD4msQ4Rw7KwBh
	 U0AQpnGCda1PzbNjg2B65XLUXu4+1WVEI1Twhpzz0n5+2wZ0CuRpKLeczS+kPe8JfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866214;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=drbRcMofEzKKqBNREt5OVB2Dvn0QksLe0Wg/pHXdSt0=;
	b=QGI718ObDEmEy09cHdkDbDw+pLvdAzPMDO0qkGPjoehBZ/OUrI/aBpvYmAOlbmBoF/to
	 ymvgnRA3g3Um9EFyosQ0MzlbQZbJvZaqBODeqG1rAPXUqP9qGNH1k0cCP36ZgAuiFhunu
	 alwr99HJbOE7skgb/aY4cl4X3zvndXnkgwhMUBjvefnxSTQkxRRfdqovL1/oAnI9FN6rm
	 l2gAY9LmOiBMMTm8zAujEqpGsyr8Di2ArgYzXnS+1r6c3n40qknygXwegwpY5Jj3cDTG0
	 OXaLGqiTljXlgYGipgeOEjlEeAHdCy3Zge8aiUwStsdDIJQUnpc5c/59rXn8LQaP/Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=PGkyLeXP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zFNbFUlk;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29C5606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 01:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=PGkyLeXP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zFNbFUlk
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 4D7C17A00B2
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:30:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 20:30:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796866213; x=
	1796952613; bh=drbRcMofEzKKqBNREt5OVB2Dvn0QksLe0Wg/pHXdSt0=; b=P
	GkyLeXP4cibONzbCnYbGrn9nrb+zLiBplc9ziRcdaHnFue4GXXSN5q2L2ozlGfpg
	6Yx39lddJ4B/ssybLZHZxbtim5FQOUscAntv1Nw1fa9CyJN2aGlzZE4MO6nT3Sw7
	kf39DtKEIWkx8SRsMBX/VfvqpY4iEbeU42CGMUS64p54rTgBZQwLydtJzpnquAFq
	1LVZ3+RrC1ifyeKDAeldsY83jqfQ6c30WIg/w4TCq9fo+nhmM6DYihX2Bl09PDWd
	HmPwwU/pOeHbfHmBODAZ1UMv3ICMfgm+0KQuowfQdMbMiwvzPSGqhpicd8E7Q35p
	Uy1vmoM/Mza3PgXpzEIxw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796866213; x=1796952613; bh=drbRcMofEzKKqBNREt5OVB2Dvn0Q
	ksLe0Wg/pHXdSt0=; b=zFNbFUlkTH23MH2FPRYnsIk0vLvvCPipco5n1/RVMHnV
	NlNgqxsOdHLtCY0YoZ0MFJrmR6dSlhrmZ2Qj0FrEsyVhK3uFrvHUH+NL4C80Hmed
	n0NtEj8qBo1lYAyFlmccGroNlWVWntz0n8jnLTkYyd0nS7H4+Z6UBN7OIjtwRYtC
	jFaZib8DASR73cYQWmfrCGKeGn1F7/y5OMZg/dIwe/GpJ4wsfGDrFjU7elsJIj+8
	rcjCy5r6ow1scPn87zzAOMc8sIn995J0pyghuRTKAKSAtc5qOobB0GIT4XYBcT7p
	6IuX4+R+alSabTq9O8e/B/I/aEuLp1Zt0U7JszgTnw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796866213; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:XDZoObsxjxfUmTT11qrzPNvhLHj4Is/zRrpsAEZmMC+IHZo
	fbZvTSuk1E8PB5gDlKmqLSV9hRvObhSd++LsS744lUUh9qzSBs/SWgqurlfzEb8k
	BuMZyTaLEcaCf6nOVWiBhnyovEBXlQx3gFWz7odvBTb+JObC4X8A3AXcme4HGREI
	PMD/9qOJOSgbSDOdvBjM7Ig11KtrSJr8adhS99nVx+pCb1Kc2sgmwFK6tT5eqy/f
	ZAM1qH66rE7bizKrZtJg8GIWLJtt7/3jOYHzGf7o1H34cVyUigJvpa+OspqgdvtB
	y7/qQx+Ab+L1O1tcizbJCCxMe+pLJDGUHFKL8SQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rX59673P93w73dE5C0/eBcEAz2hR9VF15iYIRM1jIg8=:2Il9Y626sQ2OtIGYbQtF74i052HZ7xZ+WTH+fI8xXQI=;
X-ME-Sender: <xms:pQAaawnISl1uVGbbZkR5lkcHp3am5QT3ZP9KKZrVdZTbb8QOZZ386A>
    <xme:pQAaa13hbvemp9X7iZE-22P-fftbUZZ3r3E2lcWRzXIuHiTTsW_C5cqp_tkju9H1E
    Q7R146ygPKqSM6W6Iw7G7eMOKgeyvA_oB3oEmAUOeIHiQIfyCone0Ie>
X-ME-Received: <xmr:pQAaa8R4tJRc-a2m2QTp3F0bKcfhHLYu4UHWMqqS1fHw0Nan5WENUjkd>
X-ME-Proxy-Cause: dmFkZTEOV/uMTpY16NSJQ9RcFPu48RQkEoOVBhGmriPqdzVfEi0ItZ2sbAsMooOTJzpHx4
    +QRWC0ucwIEvKZnGcy4yePwYJ+XXs0bT9xLh+2FMlN5zl2D5mQXFA0/BvL5tgnQmvldUkQ
    vw1dSaBLTIqZCBr4RWyUeZ0Q2dr/ckL+NjXX+UXMNUzOAq5SNVYFzuvcR1RX42JFcIudpL
    9laPh6dM73sVICPALRcWMpd+kT0Y72M7REAVNQXiGBnuJISGEvvg0MV8qqgfQIx8olH8HQ
    rlbOidkrWv+0IUCByqbTVZ8wS53MSodggVAdRpoEhUWAFkyRxX8PKEkKuzaA1L5r6SuBQQ
    R8KTzJfqPGTIeUak/YJTyMXcVdG0Z+5ajWnZmK4R0FQr/RDQjzAI7wi3/Ei5mQRvESIlDn
    ezIVL3XF6/gOn4diHyl7E47s92wJjc27guF9l/vjA3Yy2NSVHRAWx4RVvhGLIxBNamiDDE
    Fgt/OAH/kiAPbuA/thoVcTlLxtWw0KxMyF1y14wQ8e2e52CZPvPUJidUB8IuiRTGvGopfo
    Q2s+Sdd46d3nz8w1Y8rKgJX+Uw/CgJU7oourtTm/b+wPC1mayx2D8oOQuEcdG4R/7ypeOa
    ae22AFCoBRlLG1anMXGFS71bNwLimw2efpG/z5Z4DrVwqH+5xgTdAv/41g/g
X-ME-Proxy: <xmx:pQAaa3vM4emAo1oy6PqwJNE883vd_5kGc_-L5mTuVffmRSFrEQA4yg>
    <xmx:pQAaaxYQBYgrSEJKiJ0fUhDc3fGizyUb2BLh7ap-GTR5QNBvyEkg0w>
    <xmx:pQAaa8uIe_xC6t6y4dZLgnSQitvqDMR2iDWPxiML380fypwXQH0hsQ>
    <xmx:pQAaazFTOH7K4sZiiuuEaM5cUExxGhmslILntGHvF276qPnhtFkbBw>
    <xmx:pQAaa-n5-dJPVi35-OteFCKt1KA_IVQAhRlIaPSMGxdICmojyfEoq90M>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:30:12 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v3 1/4] btrfs: scrub: flush scrub stripes before pausing
Date: Wed,  9 Dec 2026 17:30:57 -0800
Message-ID: <2a4491b3f6906f32973c185eed20942c586ae403.1796866116.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796866116.git.boris@bur.io>
References: <cover.1796866116.git.boris@bur.io>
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

queue_scrub_stripe() fills a stripe from the commit root and leaves it
in sctx->stripes[] until flush_scrub_stripes() is called. Those stripes
might not have submitted bios yet, or the bios could be submitted but
still in flight. Either way, if we pause while stripes are in this
state, then the transaction commit can proceed past btrfs_scrub_pause()
into btrfs_finish_extent_commit(). If DISCARD_SYNC is enabled, that will
perform discard on the pinned extents, which might be in the scrub
stripe, which reads from the commit root. This results in the scrub IO
running on a discarded extent which results in spurious transient errors
for typical scrubs or an EIO for dev-replace scrubs.

Before the conversion to scrub_stripe, the pause in this loop submitted
the queued bios and waited for them.

Restore the invariant of "no active stripes for a paused scrub" by
flushing the queued stripes with flush_scrub_stripes() in
scrub_blocked_if_needed(). This also means propagating the possible
errors from flush_scrub_stripes() through scrub_blocked_if_needed().

The remaining direct user of scrub_pause_on(), in
scrub_enumerate_chunks(), runs between chunks with nothing queued, which
scrub_pause_on() now also asserts.

Reported-by: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Link: https://lore.kernel.org/linux-btrfs/axJdSAXfqATtejwq@hungrycats.org/
Fixes: e02ee89baa66 ("btrfs: scrub: switch scrub_simple_mirror() to scrub_stripe infrastructure")
Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 35 +++++++++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 1a721623813f..c8a96fc3b4a3 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -407,6 +407,7 @@ static void wait_scrub_stripe_io(struct scrub_stripe *stripe)
 }
 
 static void scrub_put_ctx(struct scrub_ctx *sctx);
+static int flush_scrub_stripes(struct scrub_ctx *sctx);
 
 static void __scrub_blocked_if_needed(struct btrfs_fs_info *fs_info)
 {
@@ -423,9 +424,13 @@ static void scrub_pause_on(struct scrub_ctx *sctx)
 	struct btrfs_fs_info *fs_info = sctx->fs_info;
 
 	/*
-	 * These paths are populated from the commit root without using
-	 * commit_root_sem so they are not valid across pauses.
+	 * Transaction commit initiates a pause before freeing the commit root
+	 * and triggering synchronous discard. Therefore, the scrub stripes are
+	 * not valid across pauses. This means two things: we must not have any
+	 * stripe IO in flight when pausing and we must drop any paths referring
+	 * to the commit root that is about to be dropped before pausing.
 	 */
+	ASSERT(sctx->cur_stripe == 0);
 	btrfs_release_path(&sctx->extent_path);
 	btrfs_release_path(&sctx->csum_path);
 	atomic_inc(&fs_info->scrubs_paused);
@@ -442,10 +447,16 @@ static void scrub_pause_off(struct btrfs_fs_info *fs_info)
 	wake_up(&fs_info->scrub_pause_wait);
 }
 
-static void scrub_blocked_if_needed(struct scrub_ctx *sctx)
+static int scrub_blocked_if_needed(struct scrub_ctx *sctx)
 {
+	int ret;
+
+	ret = flush_scrub_stripes(sctx);
+	if (ret < 0)
+		return ret;
 	scrub_pause_on(sctx);
 	scrub_pause_off(sctx->fs_info);
+	return 0;
 }
 
 static noinline_for_stack void scrub_free_ctx(struct scrub_ctx *sctx)
@@ -2211,8 +2222,11 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 	if (ret < 0)
 		return ret;
 
-	if (atomic_read(&fs_info->scrub_pause_req))
-		scrub_blocked_if_needed(sctx);
+	if (atomic_read(&fs_info->scrub_pause_req)) {
+		ret = scrub_blocked_if_needed(sctx);
+		if (ret < 0)
+			return ret;
+	}
 
 	spin_lock(&bg->lock);
 	if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
@@ -2357,8 +2371,11 @@ static int scrub_simple_mirror(struct scrub_ctx *sctx,
 		if (ret < 0)
 			break;
 
-		if (atomic_read(&fs_info->scrub_pause_req))
-			scrub_blocked_if_needed(sctx);
+		if (atomic_read(&fs_info->scrub_pause_req)) {
+			ret = scrub_blocked_if_needed(sctx);
+			if (ret < 0)
+				break;
+		}
 
 		spin_lock(&bg->lock);
 		if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
@@ -2500,7 +2517,9 @@ static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
 	/* Extent_path should be released by now. */
 	ASSERT(sctx->extent_path.nodes[0] == NULL);
 
-	scrub_blocked_if_needed(sctx);
+	ret = scrub_blocked_if_needed(sctx);
+	if (ret < 0)
+		return ret;
 
 	if (sctx->is_dev_replace &&
 	    btrfs_dev_is_sequential(sctx->wr_tgtdev, physical)) {
-- 
2.56.0

