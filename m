Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087713;
	b=1J3/kfKKGPay4K6GlPYZ8IioQz6/faoBIMtRcjM++MYkuhAEzOUD9+CQjNcwBiuZXDCn
	 WFLEzt5glG43WEWcGy6+fbwkkMiy8sGs06asVHbs5UUOv26Qug5QWMnRsX70w1ieXU6uh
	 L+4l9SyNwQwy4ooiFXiQgrbIsk2x93fStiPIvp0m7BIYh0I/BZ2cJJw76g9SEX/BBkVZD
	 o2yWCbqMj7C7aGLcrvGL/JALOqqS9p7hNuQLU6hHY6hp6fwDaCR8JG/20ke9YacOjwTGG
	 9F1wgBRvMCeWxHhjeA8d3ntSHmvyYTSdcE3wEqA6uCntFt4LiWW3ZG5ZVaM3Wz+vRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087713;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=8pQbCNZvXe+vOE+7+fU/npWIn0FIG8elw0qMAHMIigs=;
	b=fFJdz9leJhnx1DrwLC0Dz4g/z1jHjKIFQWLHgPu+BSLqhUZd5TQJ+eTBGxLDI6iI6WEf
	 cwN+++YqkVwkSb3u9z/H18WUJ+05Y/CwIZN5sMTG43HHD6qr6Yk/HP2rKiBOYyWQo0RXx
	 GYgaLqhX3QIe20h+piYJC0CQx/xIzGVSfaQILrz//wh8rpYue/IwL83hq2s+6UtRToA8h
	 Y0bmlmakun2YxNQUrcdCX/SH1q29naGMleoRa4PAI8X7yvK10FSqdfYC4vQNFxBEZb3bj
	 kEz8JXjyzWcJ6mpoNAwbPMVkL7KHERMF+z2Zab/eFylmengitQC5P3Ayh4Xiys66RiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=HiPDZm4H;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="euwbTOJ/";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A936606A330
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 01:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A936606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=HiPDZm4H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=euwbTOJ/
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 980BD7A0500
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 20:15:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 30 Nov 2026 20:15:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796087712; x=
	1796174112; bh=8pQbCNZvXe+vOE+7+fU/npWIn0FIG8elw0qMAHMIigs=; b=H
	iPDZm4Hl8RDPEByKNuo//gj7i65AwbucOt08zkD/YBPtuYaQkDaH0zBtPHoqfq2l
	UKRQK75gEygKDku0uZVfznVyNrgFsoQOiaYKj7cN0ZHt9TB89HRF8viC98NPVVJD
	3Hlf2Daf3G/9F2Y7zNSLs00AxQOlBFCJ8/2EkD0D5bnYtn6j//G5zLI3MpPuWzNk
	jdAhhoc7SNre0reuWPBlSVXkBn+kCr0g767FehDGDpgBf+VZEs7whABaXotN9VwH
	dfZ0Lu7WkrJmDJgkj26+a8X78pYkS/ldJEF5ebsTjN2RdROtuWcfmSIXsLLye9Ri
	rMIDUAQEm0J57zXHtR1Ng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796087712; x=1796174112; bh=8pQbCNZvXe+vOE+7+fU/npWIn0FI
	G8elw0qMAHMIigs=; b=euwbTOJ/9tLeGiFVfzhNB1wTpYdDtmqOb4Ml5Xc2XtsS
	gXuTwGH8nElDewcO28KfSYSFAyfMpM2gcdgJ4M0p2i6jHczKsYPY1CPKDdfuIMiv
	7Z07KJuW5SgT+zUWDrpmGYOvpaqWXkb+Xj7TQ/+wTjNsGXPk5PPEJQWvU5mOYCQS
	OpLwqkicsI9zWYHnkz3GNBgSLjLQgyrIMl3POP89n+F4rSk2iXz+GRhM/ECpzs4H
	2Q6cz+/sAlfAB3F9Rjj84PRfXEEaAg3NVdi0RSKCCmzAq/8c3iT7+9FW0VG6lG0v
	Wsa9zTStjlCpjtxUorjlcVorhN3nbnaBXv1wneOytA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796087712; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:JwlbXsURXF03n5PvLjZijbds97JWMH1JgGyvpL75Y/ADUjO
	Gh4mFm8obLS2yv1oRXHoNf0it60ZflZRJL/Qo+uxSJCgLjeEB07KV1m54vph1u/f
	IPdPkAt9N3/GZ433OzWhRuxFpkXArfoJxBE40r3G74gMWhE/szkFWgymIG9KY4Vv
	ETELwuCrFBxYpOi67N+ksWY9ORBh3iAbAw+D+gcrEENZz5L80oYsh1LQNfBCrMBO
	0NFm+7YzgYC9xq6P/AgTTZM5op39Pw1OigHf4ECExaLeR0thUgmNnJ5Fr+cXyG3b
	n/wi4rWR3RqAVSZnaK05900iK34xt0RQwT1VJ3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xck8eMHNk0cwjUCzfIfFtBeh36NwPqJOLXEy0pP+6ro=:34PNCX86LVQMhJF6k3fvFjgJeJDHcnLV74Ira8iQFb0=;
X-ME-Sender: <xms:oB8Oa_yZvvh6neAbnoTDfm4C-koNiGRfURviBDv9IBF-Kov19EmLUQ>
    <xme:oB8Oa9SXY3yNbuXJq4ELjbJ_rf-M-gtYSxtmfcBx56tnFzMyadlWVGDY0KG7E7ANj
    nlHAcjAAXrkHEx2KvAInq84WtOIrSaEhtjOc66AQn7iDZKi1--kQe5d>
X-ME-Received: <xmr:oB8Oa28TiXSoh0-qbhEAPPlewEZqr_Iy2hf10nONPRV8VfD7xDcCP_H5>
X-ME-Proxy-Cause: dmFkZTGoEix3kTTSsHciwExtiVYFOnyU/DH7F9D3SEQ8q8C08I04TyTpHBvPLYKyXS/kKk
    TqWRQTiMJ5+iD4ZhV4Q4LV5UWB/RCJbprs4Y9a9MqCrgjI74jl0Hz1VLTKjr090g85L5pF
    6iS1gQ8p5n/I/YuBKtPnhZkPPBQ03yw8JLmjXDBfTRQiFhJDzXiVRk8ZXrUicC/DQlMsqc
    51Ztc1OPU0+6XDRkVoU4drosofZ3Rmw5CX/sAUFjnCmuBVVPhs6MN69sLRTbwlANWXY7XE
    cwabh22u1chlOvT7B047gUvEPnzAaEWkwv/kvpycOnnCTQl3dl3Izee49LthsEuXBZ6tgx
    8Veixe6otFGJpKlz4nd22gKNjTEEBu2RHzl80Jm+gh2046faP6SZvTHbrhkVyb3CmhitnQ
    iScM5pm4D4w3OqB8qAT4XKn3S7OJjvhcvguPZH3P5JCM+S8aUmivZE7kqKDuA3N2kTPjpx
    n+zQ1NTj5ZeO+AuZxCs+CmGdv3mG5CFQ1aRsonEdOPL1+pNgzT0aLX4drMPHDWWOSFFpx8
    pnTTUvGo79B5lTeqiGV9ySw0zoovHAaMQ8BSlQXYALburpPh9e7imaKhWQO+893HVnXko/
    yM8eOJQug47AUikAAbYV6Tqec31ZX/tQnUdI4viAZ/1lfD8T+tb+69sGQfLg
X-ME-Proxy: <xmx:oB8Oa0pJARpB-CdnJnqYdzSWI6E3k5WwUfHrgAGWzc528qKhvAmPVg>
    <xmx:oB8OazkuY-BfVORwi6YpIL7Gp3LTEX5ViM9J3NaCrlKHbajl-dCLag>
    <xmx:oB8Oa7LP5U2Bm4WIwKx9HrzwcItQkdCmeeOAOwaI9wz7Hom8DcJKhg>
    <xmx:oB8Oa4wNIFPhtKBZr0PXemUw7uE_7b2H2mO7e2gxrklLwm_YFQ7K2Q>
    <xmx:oB8OaxyEEbXxwZZt3r0U3g4vOQg7N2cNic7jPi3UdXq4mW53HKgzDO4q>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 20:15:11 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v2 3/4] btrfs: scrub: handle bwlimit below 512KiB
Date: Mon, 30 Nov 2026 17:14:33 -0800
Message-ID: <ed1f822447068a1ab607ead694786186b64b00c4.1796087540.git.boris@bur.io>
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

scrub_throttle_dev_io() divides a time slice into up to 64 intervals
with the computation
  div = clamp(bwlimit / (16 * 1024 * 1024), 1, 64);
So at bwlimit below 16MiB/s, the time slice is unitary and above 1GiB/s
the slice is split into 64 intervals.

Each interval represents an opportunity to schedule IO and we set a
throttle deadline to now + time_slice / div. time_slice is 1000ms or 1s.

At each interval we count bio_size against bwlimit / div, or the portion
of the per second bwlimit for that interval. If it is under, we send the
bio with no throttling. Otherwise, we throttle till the end of the
interval then send the bio.

This ensures that we have a hard cap of 64 sleeps in a second which
ensures good throughput for typical unbounded or high limit scrubs.

But because bio_size is always 512KiB and we send at each interval, the
practical minimum limit is 512KiB/s, as we will send at least 512KiB
every second (the longest possible interval when div = 1).

To support lower limits without ruining throughput at higher limits,
change to a model which can sleep for an arbitrary duration to properly
amortize the data sent and acheive an average IO demand below bwlimit
for bwlimit < 512KiB/s.

However, at higher limits, because the unit of sending is still 512KiB,
sleeping between every IO for a naively calculated limit would be far
too many sleeps and adds unacceptable sleeping overhead, ruining our
ability to even submit at those limits. Therefore, we need to allow a
"burst duration" as a floor for the sleeping duration. 10ms is a
reasonable value: it is a similar number of sleeps at high limits (100
vs 64 per second) and is a responsive duration relatively commensurate
in scale with disk latencies and intuitively seems like it would not
be "too bursty" at any speed.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 61 +++++++++++++++---------------------------------
 1 file changed, 19 insertions(+), 42 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index a976897cea8d..ab3a67149415 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -57,6 +57,9 @@ struct scrub_ctx;
 
 #define SCRUB_TOTAL_STRIPES		(SCRUB_GROUPS_PER_SCTX * SCRUB_STRIPES_PER_GROUP)
 
+/* Length of a burst of throttled scrub IO, see scrub_throttle_dev_io(). */
+#define SCRUB_THROTTLE_BURST_MS		10
+
 /* Represent one sector and its needed info to verify the content. */
 struct scrub_sector_verification {
 	union {
@@ -195,9 +198,8 @@ struct scrub_ctx {
 	atomic_t		cancel_req;
 	int			readonly;
 
-	/* State of IO submission throttling affecting the associated device */
-	ktime_t			throttle_deadline;
-	u64			throttle_sent;
+	/* Earliest time the next read may be submitted under scrub_speed_max. */
+	ktime_t			throttle_next;
 
 	bool			is_dev_replace;
 	u64			write_pointer;
@@ -514,7 +516,7 @@ static noinline_for_stack struct scrub_ctx *scrub_setup_ctx(
 	atomic_set(&sctx->cancel_req, 0);
 
 	spin_lock_init(&sctx->stat_lock);
-	sctx->throttle_deadline = 0;
+	sctx->throttle_next = 0;
 
 	mutex_init(&sctx->wr_lock);
 	if (is_dev_replace) {
@@ -1409,54 +1411,29 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
 }
 
 /*
- * Throttling of IO submission, bandwidth-limit based, the timeslice is 1
- * second.  Limit can be set via /sys/fs/UUID/devinfo/devid/scrub_speed_max.
+ * Throttling of IO submission, bandwidth-limit based. Limit can be set via
+ * /sys/fs/UUID/devinfo/devid/scrub_speed_max.
  */
 static void scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_device *device,
 				  unsigned int bio_size)
 {
-	const int time_slice = 1000;
-	s64 delta;
+	const u64 bwlimit = READ_ONCE(device->scrub_speed_max);
 	ktime_t now;
-	u32 div;
-	u64 bwlimit;
+	ktime_t ahead;
 
-	bwlimit = READ_ONCE(device->scrub_speed_max);
 	if (bwlimit == 0)
 		return;
 
-	/*
-	 * Slice is divided into intervals when the IO is submitted, adjust by
-	 * bwlimit and maximum of 64 intervals.
-	 */
-	div = clamp(bwlimit / (16 * 1024 * 1024), 1, 64);
-
-	/* Start new epoch, set deadline */
 	now = ktime_get();
-	if (sctx->throttle_deadline == 0) {
-		sctx->throttle_deadline = ktime_add_ms(now, time_slice / div);
-		sctx->throttle_sent = 0;
-	}
-
-	/* Still in the time to send? */
-	if (ktime_before(now, sctx->throttle_deadline)) {
-		/* If current bio is within the limit, send it */
-		sctx->throttle_sent += bio_size;
-		if (sctx->throttle_sent <= div_u64(bwlimit, div))
-			return;
-
-		/* We're over the limit, sleep until the rest of the slice */
-		delta = ktime_ms_delta(sctx->throttle_deadline, now);
-	} else {
-		/* New request after deadline, start new epoch */
-		delta = 0;
-	}
-
-	if (delta)
-		scrub_throttle_sleep(sctx, ms_to_ktime(delta));
-
-	/* Next call will start the deadline period */
-	sctx->throttle_deadline = 0;
+	ahead = ktime_sub(sctx->throttle_next, now);
+	if (ahead < 0) {
+		sctx->throttle_next = now;
+	} else if (ahead > SCRUB_THROTTLE_BURST_MS * NSEC_PER_MSEC) {
+		scrub_throttle_sleep(sctx, ahead);
+	}
+	/* (bytes * (nsec / sec)) / (bytes / sec) ==> nsec */
+	sctx->throttle_next = ktime_add_ns(sctx->throttle_next,
+				div64_u64((u64)bio_size * NSEC_PER_SEC, bwlimit));
 }
 
 /*
-- 
2.56.0

