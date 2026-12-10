Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866218;
	b=0+worfDUQAeEHskFbUxhSrLJwBzLrH/LCs9HJMY+vmDUsCZD61JhopgibB10ZafnRyy5
	 gFVw5g/cuG80OeQdWsrWGhWobJycEcKMzEGQE2foKjnzn2NhS2v7h9qmxPr3SkeDjCujZ
	 9YslYxvWA2Js6hx3OihoEnNFOFeltr/pBGSoanL5PQdfY3nyJNiWPsSmnX+sT1J0SieCr
	 Kmeuukuwt8+NKbZ5zIDbJtoCk637a84+xzk2463wZjdEnGUOZApy/4Mm2ZcikFvENVEMa
	 mYnxNv6gbe1yWiIohtLJ7CU12edz9uqMMgc8rPLTt6Ov/Tv0pGhZVBGTFSmXogB+iGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866218;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/Z7Iwwf2dKaRLdIsxesMiGECOGCo7qzI8MMVZ/H24qI=;
	b=q6vAQY+9Uo6FdzqFAFcyB59otHmss55fZ6OY29wkOn27GH9b6NYUeJqVvhztPUZJeGHQ
	 ecJd7kq1OyiWgAU2zUD0eMFx+qbIoBxISucGXxzqVLuwkQhFZRlsLx5Bl/imYGQUchSmY
	 Xa9wcv75t7Vw6gdm3C52vJRscllWCg36Y8kF1TuymPMVfJIwbDZfRU3zn/zJzPeaqUzeF
	 I65qI+zBD7cp9B5W2mC+qrHzlteVLYG7CiOXDRtgccsAz+1AD2q9hZZU6kxbpPm8V85nB
	 hUvZLKm3r6CsG7RxEHm1Kbh1cEhIFSo8VMDPG3rK+aR60y/ib8lJYcuS0RZZuhKd6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=UYHtLshJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SVcOQrWr;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B24606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 01:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=UYHtLshJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SVcOQrWr
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8DD057A00B2
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:30:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 20:30:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796866217; x=
	1796952617; bh=/Z7Iwwf2dKaRLdIsxesMiGECOGCo7qzI8MMVZ/H24qI=; b=U
	YHtLshJxsrZkEAfobyI+zBVHgS1e1yANUYrhh5B1MuBveCYxh3k9fIPhZMfV5snQ
	/V9v58DazusIzLfVBE3M37CejH3SkU3Jaz22tCRUH09UPrfZDYpH3zRcQzdsMIMz
	dIpBu35oPJJZgnShpQ5E9RAdlKjnrasS3UA2p+Yx0ro5eJ7gjz5mwdz85jBe1TOY
	lvn2L28JjZ2PJNSXz8WZcnws1HV32AybBa6M2kINHrW4SpkZQ+SMHCS7+s2Ki+4N
	VFQHpzVhhw4ou5QgU7jZIPimIBRKGMzuEgkLVzU6JhT0joXfD4Kr5o7e9ONVyupT
	7rafzzB0WLM1Fpx5Hx9aQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796866217; x=1796952617; bh=/Z7Iwwf2dKaRLdIsxesMiGECOGCo
	7qzI8MMVZ/H24qI=; b=SVcOQrWrYISdx3clFL1q8iuRNRKE3bgfiKYsiS7m8Evn
	hVPj33Zx0QkOfrHeZedxDTptS8RxnsuKJL+/KagkSuqAedrM4y7ZjVAoO5gg2inJ
	Iop40qb4nZAXm+NshTq/+/hObWZWW7JzMIPjqyE4raEvJ4AthhQ9zavPCLpxZDy1
	G8GfQUuqxr327jyLMVpmmDL/JM8Q4JlSZL846miZkKQH4y2toIQ6GMu9jBDsDKzj
	iPC0vXtBty3AfX5ATlYEKLTKobNHgYa2gwbk0JPfVDY51T1aSnQupvsBYTbI0fXo
	dQpMhSNCJurEZ+5ISlB0dS9l4SLPQF5vRGF91Ng6eQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796866217; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:pPHJbZgrW0SZF0TrtyV+rH1U2ovJgdf9IfVZuUVLweyzQpP
	twiIYOD8a+237hxmtr4Sh3dxgPAl+SGbm137tAkI0mwQ+r0XV8p9x3eqw2r7zGz1
	eo0mNn1r7FZbsk9iJT7R1gfxb3q2uVsJcAsHQcBQ3DpR0EtANwXf25Xw8y0HYhm8
	4tJNfpTBPNJ8lKwelftzQiCEdof4h5pk0GW6cVQzpjMFsFYh4iKfoyxW/KMXbWcE
	LWwJe8N/bpzzyEOtxtZSNdevazgqQSJIDar1DXQquvBXEimG/gCqkmxlgg4mRMC6
	2fF5AihrRj8JDfmPXGuhdZwir7w6cn9wF4TvXQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:T6PqQbdvwiBQMbMt1tnJetAmDq+ErS1v9f5JxeYCXC0=:/8vuijik36wqNid2jUt9esmdvAb+uqsZemq2QskkZ2A=;
X-ME-Sender: <xms:qQAaa0l1JkVDmdQQEboGugpsZpbl3RBYnLLwJzlCCsFuynBniEhuqw>
    <xme:qQAaa50ln0QyhRB1VXVpQA9pwCg6SiJBdyerg-Imy_p26jRVQ6hNXOWUi_WHoM3Mi
    kDaj_OwANuJaSsGaYOyt559C83McchTOVMk7p15adbeK0brvzQzWKs>
X-ME-Received: <xmr:qQAaawQIkzrXkRbU-4lbkyxDQXNdLxjIolLl0acKo8hBSGxEc56_z4sI>
X-ME-Proxy-Cause: dmFkZTEyVICI6VzM1K/FCIQBuW+MaUcjfBSzRQgrPQbqDo9PzBmIxUqEY4bihRH2Q+Kc1A
    9ez6QjmdFcH+LVzU9MJHDSvL+yPa7T0wkf/oK8UcxoycW3KOXH191GKkoqZOtauMhCAI9E
    S+6fbGtwFna2v8Fkhn3AUckMYJdW4DHj35cpZOyJiLMlLSDiApgz5X2mfN1G65sz4od2zy
    lmM0ok4Ll9fFgRP4tUZcdRXOLdqAVRhT67ShD/7f/7vJoZh2VgUv1mgv+5aYcG/rkJNnOO
    PYPS5p3swjafNCsJmgtqh33fu/IKDRjl5DsDHhiogGXicTuUJocmUAfkD81IE+XR4Jp1Yw
    1HzTqEGG5pDP5y/TMT1zHQTDgEltCr63u97WUMNvViStTpEvEfVoIlEmjii/xk3JOOcycT
    8+CgBONfoPkI0BWsmKdKxl/tKwjZLfNOK2aIy48xoVleC+RoGySoBbmH3egfoN7SyHuZqC
    siBTu9mLKoaMvWp5sV6LN0hjXYK5LgATW7l98nvPCPNxRJEeHt0HV358KNkbxt0KLWyr03
    ngt3yJVi+LBytStAgpHnJvzYLFUwZp53TlyqQ9iW07ioqle3hESzzDh00AzIOd/nGSx767
    DjrUGOFjE/oMYvAa0WLoty6ZxxdBH6fymhyKQdElu+b3iU0kf3Vrdr0WBpfw
X-ME-Proxy: <xmx:qQAaa7tKWA0klNNI2y7UVJPah-zl9yuRh2rkWubeRnugM7QaPMRS9A>
    <xmx:qQAaa1ZR5vmdS6qzYWFsrSek4MPHh81Cs2dRUZUDPklzW4oxp0tPRw>
    <xmx:qQAaawvRA4H0qchqo7Fdop-RaL2PYwmGoN5M3cLvU2f3kimzj4EFdg>
    <xmx:qQAaa3GWKHhVGAZt1ewEiso-IkHsSXG07Nxjd5pdXQuSOwvL_2v8aA>
    <xmx:qQAaaykX44zPhrhdYycdzMmg8bvkZbbz8_voJWBLv5sLTcnlmuorM_6l>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:30:16 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v3 3/4] btrfs: scrub: handle bwlimit below 512KiB
Date: Wed,  9 Dec 2026 17:30:59 -0800
Message-ID: <9c63179d9b143b62990e5afdda266cbaae2c1a1a.1796866116.git.boris@bur.io>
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

scrub_throttle_dev_io() divides a time slice into up to 64 intervals
with the computation
  div = clamp(bwlimit / (16 * 1024 * 1024), 1, 64);
So at bwlimit below 16MiB/s, the time slice is unitary and above 1GiB/s
the slice is split into 64 intervals.

Each interval represents an opportunity to schedule IO and we set a
throttle deadline to now + time_slice / div. time_slice is 1000ms or 1s.

At each interval we count bio_size against bwlimit / div, or the portion
of the per second bwlimit for that interval. If it is under, we continue
to send more stripes with no throttling. Otherwise, we throttle till the
end of the interval then proceed to the next stripe group.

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
 fs/btrfs/scrub.c | 51 ++++++++++++++----------------------------------
 1 file changed, 15 insertions(+), 36 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index e4fa4890df9b..09307817ac82 100644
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
+	/* Earliest time the next read may be submitted under scrub_speed_max. */
 	ktime_t			throttle_deadline;
-	u64			throttle_sent;
 
 	bool			is_dev_replace;
 	u64			write_pointer;
@@ -1417,51 +1419,28 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
 }
 
 /*
- * Throttling of IO submission, bandwidth-limit based, the timeslice is 1
- * second.  Limit can be set via /sys/fs/UUID/devinfo/devid/scrub_speed_max.
+ * Throttling of IO submission, bandwidth-limit based. Limit can be set via
+ * /sys/fs/UUID/devinfo/devid/scrub_speed_max.
  */
 static int scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_device *device,
 				 unsigned int bio_size)
 {
-	const int time_slice = 1000;
+	const u64 bwlimit = READ_ONCE(device->scrub_speed_max);
 	ktime_t now;
-	u32 div;
-	u64 bwlimit;
-	int ret;
 
-	bwlimit = READ_ONCE(device->scrub_speed_max);
 	if (bwlimit == 0)
 		return 0;
 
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
-			return 0;
-
-		/* We're over the limit, sleep until the rest of the slice */
-		ret = scrub_pause_sleep(sctx, sctx->throttle_deadline);
-		if (ret < 0)
-			return ret;
-	}
+	if (ktime_before(sctx->throttle_deadline, now))
+		sctx->throttle_deadline = now;
+	/* (bytes * (nsec / sec)) / (bytes / sec) ==> nsec */
+	sctx->throttle_deadline = ktime_add_ns(sctx->throttle_deadline,
+				div64_u64((u64)bio_size * NSEC_PER_SEC, bwlimit));
+	if (ktime_sub(sctx->throttle_deadline, now) <= SCRUB_THROTTLE_BURST_MS * NSEC_PER_MSEC)
+		return 0;
 
-	/* Next call will start the deadline period */
-	sctx->throttle_deadline = 0;
-	return 0;
+	return scrub_pause_sleep(sctx, sctx->throttle_deadline);
 }
 
 /*
-- 
2.56.0

