Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866216;
	b=FX+5fvl0TV2lN+tuexWe1KRIZH+sEMRR7flsbdEdO0dxizeE0aoIl7cNYDPZ/gRfmLAI
	 j2MuHoPVZo/3WV2g8oNlwe4nZU04C6TAnMYbRsadyg5dh6ezUrNRZQce1gFmjAZYPHf5b
	 UB1Qr5i1tPZ6Zlwk3+xADrQnQDbPFaTVfIvRtglK2L0mMfPvbiKVKmbc0BeSRLpScMi2z
	 DOhOH7O5tLY2MpAAk4iP/l+PjU0qolBsN4PD7UbzdKwdknfd04Zlh2v4izBOHl1DWRcvj
	 x+W9OEkawFttvI97YJthroH//w7BNSw1hgLGfz1WGdymqDsLoO/I/BLOL4Gq3RSvKXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866216;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=cjC0Ger7WiRl4ZYjT1x+j0CGvqtQ+RDiY+7SinBVynY=;
	b=jdTFkbufPY39r9cVWdbMRaAVqmniUVRkwzlU130po41XGjJO3C2lQ81fVeXiQrl7jxfA
	 6rK4Dh5fEda/c1oXY7CFIxPkGmjlPA9EQ/mpgbHleoL+qqRITAbD5bO0ONsPofkJGuPYD
	 YRMUhEYdGJmwYEd6FkvevjUGIBjrQsx8yeVqALG76wRub3UDVdw0iwu22qplTrbYZcfBB
	 hMiMsQR7CxAsaXx07OviiDtMM1QG626UmKBccn1rYrx9yWtnckxYy79nvakIFtis54Tym
	 fkEnuggHKiR0Y/g7+VBPULg4rfd6ck35PvPyyRJwNsS9B9jrgjxJyHiBEraspRynCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=dczJcz8s;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ggJyZXUd;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B86606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 01:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=dczJcz8s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ggJyZXUd
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 796167A00B2
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:30:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 20:30:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796866215; x=
	1796952615; bh=cjC0Ger7WiRl4ZYjT1x+j0CGvqtQ+RDiY+7SinBVynY=; b=d
	czJcz8sPCBJJmTDZa8LQAZvZG0PhAP+hdqI/t5ysNSEylkbAb/FJS9TLxSlcgMsM
	nWaMuePp/hVBW/oNbiae9IHxTjq67W3vpsFeRkV6zoBubpPI5YuFrFzkm/0CkuV5
	y5CEdD5WBhb00X/lZSmPPyfWK2528fCTzINhzLKredTbI7WbiD4DiW/Oqnz4LTdO
	dHhyCkuiRVt6Jm6kpd8CseUwnMN3YIxd81Pb+fT7wVM4Iqq62XR8Q+DLLDT/l598
	SgZyRU5H79WBwao4jazuZlEpSyuedkjCuaFK+IVdZxUuDTCfPLsmRjfy04l26DJ6
	JnCLzydci3VWco6YnAFIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796866215; x=1796952615; bh=cjC0Ger7WiRl4ZYjT1x+j0CGvqtQ
	+RDiY+7SinBVynY=; b=ggJyZXUdD2IVDq7YW/XqE/pkIooSU+zdSPKKHE88para
	YeOmmupk8Q6oMhervsUk9GlkeQfxtIRcD8TGlisL4+XLz/U2eefS4KIKRfKIRrvd
	BuQarBKmzXzgEMZIeCwBDpCVEaMO91o17giSGvSYS2eeo1jW2KxS0JYVv7GpxozY
	hdsmbUPcoL86wQ59rhJf/niArib2OJpY4D/tKVjeWO3r7yAiv4oAqCpVFnTk2/+v
	TLc3SwhiKry3YBNoOkcjWxmsEBvBgzXCfbUJ6DvL7RjZuYSaZm2A4EZL7LhWF72I
	/L+oVHKINK4o/cOiYi2bMVdB1TCQXvLRTiJQHQiNKQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796866215; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:q7NN1RK3wEW8RwW0/Xq8pWbx8fi8my03JL2EnV7F0TpMxN9
	gXBlKmX1JIXvA7kYwLtP+KVnhdBcnrtfG1Z38ps5OWHyNM82warhPCmASs0ZwVk/
	eUO+pyYIa9LAdyO57HBq2pI5PW1EVS30fDFsIfF2wGsViPSrJY+mG2sm8HgHyYrz
	VsEzdgwiqTlk06GOHEmlkunGG+Ingten1JphvmEsKTlRoSfICiICU0WNKrB3AF+p
	tcAtrVpZ8B9fYDZoBlPpd+5pj4dmp/AYuO+1to3QSw2F2Q5sRGcdeDQSemPKMvKE
	JbKpflfz/YFruY2RWZQyt8ppP7wWS0Nn/72jRnA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uVRZVcaeFHzp9JHE2PCISR/yGJHHptZGg5mArSqSjaE=:mrj62HWFesNE1IBpilA/cDRNjRxeHLQX79eXAdWWlCQ=;
X-ME-Sender: <xms:pwAaa9rgRgIjw4to6G-KcmTx3JybiPWzAR7j8NPyiodev1YxZQ20Ow>
    <xme:pwAaa1o4vdPT0AYdZHSqt7Zvm06tNRyOT4YnzQddXqD_4gNdF0TtYzrlbNBm1eu5G
    SL4JM9D4PrBG4EQJ-2LVxvE7boSitq_bllaN9SvwHiKXKtNatDdVEI8>
X-ME-Received: <xmr:pwAaa33QclsilE-cdqv1hfiFLZsHUewcyP_M1MwpTV8_74xbt7ehr8L8>
X-ME-Proxy-Cause: dmFkZTFIHBzEHtWMrUMfO165otchacWlJZTdN0Dj7H1rfIqMzE7uV46mkrKiEbgLNGmK1o
    NOmLjvoE6Dux3DFxK7qr6CUJTpzZf9KQaQQ0L04vxx/2cv0e2irpmH6hxW8lUoZxSfSHhB
    Hp+FJ8Cog9m06NV+w7VjQ7zn7cThquIwyI1LCSKD/hDySp10lOPHteHRBUip1pMbqUvDmU
    lWZNF0NmN/gDWuPtlUbPtt3thQIcVLLwarE6EVJwlsNC7jMjgBjfLeX/jnS6ROTKlbkK0w
    ZfwoS8nu/vVFZZu0OIFHXh3y8QeK7z+3FpjUvvcWue1OkX00jkgh9ibU2hjW0BDrB2khkx
    NsNWj54Z6C2WViCDUQyeAXm2drSBlaXst0bdDFFH7sM7caI8FCR7Q2XZwCYlboUyDhaOqD
    Hqiw4vHKfsjZeCHyrU6gqlDhyWXxoLLrCfvxxk01XMHIqAhG4ndwRyX9/AVmHewex2kt29
    2I2bmA894AbNynUE4KG0S7sA4TXADAdH9nqz7mR0yW9hrhKbz8+qNGnfJNEytLwKRNRiYN
    E7B41xmcxODah1t6LuzD3p7O7MqjQQRPdSjpLLhA18WMeh83iZpge8XAk0aNYAJUVyFIpR
    moUi5gSXAryLW/4tjXSwNx85A5dIZTAHSmppTzymBxg6ArtkKZxWCUuOQkOw
X-ME-Proxy: <xmx:pwAaa0BcSdhUFBI4uNyLPfuUezFB3gh1YITyS2ZkhTxvTogxGypTYQ>
    <xmx:pwAaa_dE5HTUmu-opVjvvkPbfyCpFxKwBucsNy6bJ9UlF7zJcU96pg>
    <xmx:pwAaa5gycz6sICLUTaRLW7VtLUyWKTa-XwZAXtlhIuYA8bw-OGoGQg>
    <xmx:pwAaa3rNNWYqBKax05Lr8wYSV7c0s886NrBPc4b8IpUmZ-wpx3D_Dw>
    <xmx:pwAaa3rFQ50_-Fvegjxh04fiO3CGRZ_C5wmD0xgbOXXV7rEGWHLjBfmk>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:30:14 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v3 2/4] btrfs: scrub: cancellable pause during throttle sleep
Date: Wed,  9 Dec 2026 17:30:58 -0800
Message-ID: <8bb364f2caaea65f1882c180d5474bd9f47c030e.1796866116.git.boris@bur.io>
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

scrub_throttle_dev_io() sleeps with schedule_timeout_interruptible()
without pausing the scrub, while a transaction cannot enter a critical
section without pausing scrub. Thus, a transaction commit gets blocked
on a scrub throttle, which is counterproductive in principel and would
allow a long sleeping low bandwidth scrub to block the whole fs.

Furthermore, this sleep ignores attempts to cancel the scrub.

To avoid both of these problems that will be exacerbated by planned
longer sleeps, change the scrub throttle to a cancel aware sleep wrapped
in a pause. This is implemented as scrub_pause_sleep().

Because we cannot safely pause while scrub->stripes[] are active,
implementing throttling as a pause also requires flushing the stripes
before the pause. This means we cannot sleep *before* submitting a
stripe of IO. Thus, scrub_throttle_dev_io() is called from
queue_scrub_stripe() after the stripe group is submitted, and it calls
scrub_pause_sleep(), which flushes the prepared stripes that took us
over the bwlimit and then sleeps until the throttle time.

A partial stripe group is only submitted by flush_scrub_stripes(), which
cannot call the throttle (which flushes...), so it is no longer charged
to the bwlimit.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 59 ++++++++++++++++++++++++++++--------------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index c8a96fc3b4a3..e4fa4890df9b 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -447,15 +447,29 @@ static void scrub_pause_off(struct btrfs_fs_info *fs_info)
 	wake_up(&fs_info->scrub_pause_wait);
 }
 
-static int scrub_blocked_if_needed(struct scrub_ctx *sctx)
+/*
+ * Pause for as long as a commit wants the scrub paused, and at least until
+ * @deadline if it is not 0.  Scrub cancel interrupts the wait for @deadline.
+ */
+static int scrub_pause_sleep(struct scrub_ctx *sctx, ktime_t deadline)
 {
+	struct btrfs_fs_info *fs_info = sctx->fs_info;
 	int ret;
 
 	ret = flush_scrub_stripes(sctx);
 	if (ret < 0)
 		return ret;
 	scrub_pause_on(sctx);
-	scrub_pause_off(sctx->fs_info);
+	if (deadline) {
+		const ktime_t timeout = ktime_sub(deadline, ktime_get());
+
+		if (timeout > 0)
+			wait_event_interruptible_hrtimeout(fs_info->scrub_pause_wait,
+					atomic_read(&fs_info->scrub_cancel_req) ||
+					atomic_read(&sctx->cancel_req),
+					timeout);
+	}
+	scrub_pause_off(fs_info);
 	return 0;
 }
 
@@ -1406,18 +1420,18 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
  * Throttling of IO submission, bandwidth-limit based, the timeslice is 1
  * second.  Limit can be set via /sys/fs/UUID/devinfo/devid/scrub_speed_max.
  */
-static void scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_device *device,
-				  unsigned int bio_size)
+static int scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_device *device,
+				 unsigned int bio_size)
 {
 	const int time_slice = 1000;
-	s64 delta;
 	ktime_t now;
 	u32 div;
 	u64 bwlimit;
+	int ret;
 
 	bwlimit = READ_ONCE(device->scrub_speed_max);
 	if (bwlimit == 0)
-		return;
+		return 0;
 
 	/*
 	 * Slice is divided into intervals when the IO is submitted, adjust by
@@ -1437,24 +1451,17 @@ static void scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_device *d
 		/* If current bio is within the limit, send it */
 		sctx->throttle_sent += bio_size;
 		if (sctx->throttle_sent <= div_u64(bwlimit, div))
-			return;
+			return 0;
 
 		/* We're over the limit, sleep until the rest of the slice */
-		delta = ktime_ms_delta(sctx->throttle_deadline, now);
-	} else {
-		/* New request after deadline, start new epoch */
-		delta = 0;
-	}
-
-	if (delta) {
-		long timeout;
-
-		timeout = div_u64(delta * HZ, 1000);
-		schedule_timeout_interruptible(timeout);
+		ret = scrub_pause_sleep(sctx, sctx->throttle_deadline);
+		if (ret < 0)
+			return ret;
 	}
 
 	/* Next call will start the deadline period */
 	sctx->throttle_deadline = 0;
+	return 0;
 }
 
 /*
@@ -1983,9 +1990,6 @@ static void submit_initial_group_read(struct scrub_ctx *sctx,
 	ASSERT(first_slot < SCRUB_TOTAL_STRIPES);
 	ASSERT(first_slot + nr_stripes <= SCRUB_TOTAL_STRIPES);
 
-	scrub_throttle_dev_io(sctx, sctx->stripes[0].dev,
-			      btrfs_stripe_nr_to_offset(nr_stripes,
-						sctx->stripes[0].stripe_len));
 	blk_start_plug(&plug);
 	for (int i = 0; i < nr_stripes; i++) {
 		struct scrub_stripe *stripe = &sctx->stripes[first_slot + i];
@@ -2103,6 +2107,11 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
 		const int first_slot = sctx->cur_stripe - SCRUB_STRIPES_PER_GROUP;
 
 		submit_initial_group_read(sctx, first_slot, SCRUB_STRIPES_PER_GROUP);
+		ret = scrub_throttle_dev_io(sctx, dev,
+				btrfs_stripe_nr_to_offset(SCRUB_STRIPES_PER_GROUP,
+							  stripe->stripe_len));
+		if (ret < 0)
+			return ret;
 	}
 
 	/* Last slot used, flush them all. */
@@ -2223,7 +2232,7 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 		return ret;
 
 	if (atomic_read(&fs_info->scrub_pause_req)) {
-		ret = scrub_blocked_if_needed(sctx);
+		ret = scrub_pause_sleep(sctx, 0);
 		if (ret < 0)
 			return ret;
 	}
@@ -2372,7 +2381,7 @@ static int scrub_simple_mirror(struct scrub_ctx *sctx,
 			break;
 
 		if (atomic_read(&fs_info->scrub_pause_req)) {
-			ret = scrub_blocked_if_needed(sctx);
+			ret = scrub_pause_sleep(sctx, 0);
 			if (ret < 0)
 				break;
 		}
@@ -2517,7 +2526,7 @@ static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
 	/* Extent_path should be released by now. */
 	ASSERT(sctx->extent_path.nodes[0] == NULL);
 
-	ret = scrub_blocked_if_needed(sctx);
+	ret = scrub_pause_sleep(sctx, 0);
 	if (ret < 0)
 		return ret;
 
@@ -3353,6 +3362,7 @@ int btrfs_scrub_cancel(struct btrfs_fs_info *fs_info)
 	}
 
 	atomic_inc(&fs_info->scrub_cancel_req);
+	wake_up(&fs_info->scrub_pause_wait);
 	while (atomic_read(&fs_info->scrubs_running)) {
 		mutex_unlock(&fs_info->scrub_lock);
 		wait_event(fs_info->scrub_pause_wait,
@@ -3377,6 +3387,7 @@ int btrfs_scrub_cancel_dev(struct btrfs_device *dev)
 		return -ENOTCONN;
 	}
 	atomic_inc(&sctx->cancel_req);
+	wake_up(&fs_info->scrub_pause_wait);
 	while (dev->scrub_ctx) {
 		mutex_unlock(&fs_info->scrub_lock);
 		wait_event(fs_info->scrub_pause_wait,
-- 
2.56.0

