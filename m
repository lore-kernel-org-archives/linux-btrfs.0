Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087715;
	b=MS7Ln1imda38CM75207K03Vj1iR4yYe0Ia9i/kU6JelfqQGE8PBICO8gEHTpe+zfovLT
	 g99+Uc6Jz4BGvfYhZ5cjxtgFG3qOITVank+0Bi6SVMOUZDMqv9veGbskU+rj1h6upZRdI
	 VkqHAn9GUeKDn8Y6Y5vvhhgfDueUQeTc/b7RdraVWM1Oz6VF+G/BgfCZjjvfKKXbuXBv6
	 bBpw4v6Nk//VFcE+h2CWHs9BvbIohpVkvOWXmk8j2JPGc4cFkjJSOJeuGsLIn1GMZgbWm
	 08PH+WCna2QFl0amENcX8BFCM1/pImSkFYG7Cky4rgboSjNdfOtWU0JG7mykup97WCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087715;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=RwGotYi1B2mXmO4uavclGsWlSCCfXrs+nupGBh3ABw8=;
	b=mML8SwF2PcxfXmy/3dZeAjb7+S9aXwiyKpQvMyyRWC5T+CfG+WULWrFriiI2leEftdK7
	 jDRnuJwYkwivWGmD3bjxg+GiUPT5F1tFbHDsIDv8OePBGs/dwoV7nmvipQ/kdoxkiYhnW
	 mwOZ/L1Y7hqpaov3MolADFvxg32s5hXFjQCqsD1HdF4AcnXZRVM4MFCLtalRZzrK4hr/o
	 Fr3f4Sug2hIXKBRaob6spCVrBfBBcNGwJnzKlww1wyY8uoCOU+JiWRxErUlC8tIjB+wb/
	 8KATcvQCa1YPzqIUP/RlkmDdtOTOCPNESAUxQPEUCO1j9lg7IUrj92VQd8tYC15BFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=ciYnoFhS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=xVNyKRjE;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C903606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 01:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C903606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=ciYnoFhS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=xVNyKRjE
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id B8ACD1D003AA
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 20:15:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 20:15:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796087714; x=
	1796174114; bh=RwGotYi1B2mXmO4uavclGsWlSCCfXrs+nupGBh3ABw8=; b=c
	iYnoFhSmnd8sSY9KQ9dGdITNM2QfYubou7qe9kAGY7S0IvCp08Y2PWYK8nR38tWj
	o377zYepxLzqjJ4bkdNj8Y9ZeeS+xsRHgo4bSYpG4Wtk3Djqi085PFcb7lBaAyGP
	lUfS3yYvTa6AKMs9YMSdEQ7qre7uWEL3hp0hcKRPGkWpac5u+fDLLFmMoEH75Azj
	5+rribTUF8GgP8cihyaPPclbHwttjz1LNfm2qbm2xz9N8AEJkUO1mStPLe6n1OF1
	DLRdtZB+h7O0lcrnzAYRsr07VvrlViApuGMAWkqMEYaHr0bWKWGjfMc47AZtROLy
	i1V2ad31I95OtJhSYUBXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796087714; x=1796174114; bh=RwGotYi1B2mXmO4uavclGsWlSCCf
	Xrs+nupGBh3ABw8=; b=xVNyKRjE98jHnaUrZ6AwUGeEXCREfM6HZeNGz5H+QdIf
	AbA4VlotO/fhDTSaxFYHWWJsbq3+VX0/b2f/GbQ7YNRhDj6atFklMKK7R5a8lOy5
	/ylTcQ9KzPSYNIzXq//1hZ7iXyXzQn/HUbjoD3JCAT/+dbunHHagOJrVt5nkuyrh
	dB2+rI85hhLaa4lbsA4udkKiF/U3cYJiY91GjywSiRXSApifDVuf8LNMB62D2K6E
	5/Gr85iFOYu10w73uHU++RzndBCHMV9A/9TPLCuCMBzOvCqEK2VZcjai8VGdHBd3
	FZlWA8noWqpyTCyMM9qZ7/ZTmknZsRH+rKHgN1ocNg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796087714; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:hQQ+58Vl/YT5k/5W2CToLJtETcZEUPadhm6N7KBeEpwJP3a
	GTaOR2dyjbdM7AKqZyXJnystnXmyckFWv+mXpqSbOAGk/gfbbBlUAnZ4rYMCl8zT
	Mq35gvJqquXWJ/0V6REPD7zA0IK4dsdHhmj6xQccMTjIwO7+sBF7Chqevog5cMXC
	N7RMGsuiZsrDwPKPZS2cfde5jVU2/FX3ihzugIaiMLnd2VMMmNwYBtTafLtCbXMd
	abLnfZBf1GKMda2ZT3BR8QXQ7fH0hZx5TQSNGpPJpgpaq3vUDkW7EsvXjr3j05vf
	k6NAN8bPewKP/rtblV3sVP1TXaVsZor/NdduplA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:r5kMJ+w13ML9b24eIAI9BQt4pWjRN7pE4sWOOv/W1Pk=:Pm7IYNQ8N0Ezg61+2VGV1fLkBux/F9PMh/67xCoZuF0=;
X-ME-Sender: <xms:oh8OawpHJ8dQYObJPlnd_xGGfSRUcNKacjpClrQKmMTXd1adNvofrw>
    <xme:oh8Oa8raVxdR7MJSmNvx5gJfAq7H-Kz_sfqh3sci4836bPELuV1B8EMnVe3vxuAml
    utUhNI_I_U5e0q9b6EqvJ6P3_PnEwzs4Im29WxSHZV9rFoiJRykdU0V>
X-ME-Received: <xmr:oh8Oay2aevHEHAW9dSksxfKREX2G4JByRYQ1yjUfBRpT1t5CvwpFx61U>
X-ME-Proxy-Cause: dmFkZTEWuCikkAg9tXH0wlTnNhtMWECkoN8M7kauYwBPHpUigfdqxpCnw4qK8GD8L4K3zW
    kcgU7DmWLKMT23a7SE7OSPZbrAZBKoqy5rTcpM7QDU8HesPf9XM+5PUKapmLayUCLyhILd
    +MVKWQe5RAzb4wYZyEo+CPRB0hZwKEvqQb9prVe1FPRmC2i+iaI+QHvfh6PG88mTB1i6Sc
    mOmh1Ma0LPnja4hIobxvl1vCtW6LYce+JtyiF4lavb6Q04oYf17cKppEHGq99zjTRQlv6N
    aU/oRyOQkF3gucztMIp94tSki4zQ8XMuX4GVU1ezCLkLEj2cpcNpaI/0A5b0Bwvb/E//rw
    DY84BNGLzblF1jN6ibtGESbvi1FCVox6qhGYblpqKD/JUgKs+mt9c9yCJ2vQV3vdHyY2tx
    1m3f6BoctVziEsLnX85oo5seLfXWfOBkrFrq5iCZ3/AErdNvSjx7cqEqw5CuEVzfTqAs3Z
    q0st6iA7BJs8KDdOdKYe9xLSy29/q1O4AOlhSuk1eZ15OVFGQopdwoic+IHHKY5QPx3aQ0
    dcXFnRvBfC/MJH0CTX/1g9Yin0ElrJgYy4qiFIeznpxMPpsuWxaHAZt5bLWf3v3eBN2hwz
    bSoSApihY05TC8iM5kdDqgCyAOavbTxPIBl7hqR5kLYUQAGVOZYbalrui+1A
X-ME-Proxy: <xmx:oh8OazBcDkfrbY54d3QhiZm4_rqR0w-X2d1qfgF2fuotT0iQ7hUmbg>
    <xmx:oh8Oayfe9q1BjoG1hdOu_McQJfmuoIWLd6_GDDMGyNprRUr6GEKbeQ>
    <xmx:oh8OawiMPxkmEv0_FzB9J02IsQklgXW6XZSwpgKV9obYQecFgfkQUg>
    <xmx:oh8OayqC0roUtKacgA0bPCO48Cb2TjxkiGh_k0XcPvJ6QgfWYKevxg>
    <xmx:oh8Oa6rvzuB7qVXPjq93VE4ljntL5jNs5X9uxCmtAHFpu1dJ7Bjz309p>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 20:15:14 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v2 4/4] btrfs: scrub: throttle per stripe instead of per stripe group
Date: Mon, 30 Nov 2026 17:14:34 -0800
Message-ID: <057f215ed15fe92ce65939e08f4e9efa6225e2a4.1796087540.git.boris@bur.io>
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

submit_initial_group_read() charges a whole group of
SCRUB_STRIPES_PER_GROUP stripes to the bwlimit at once and then submits
all of them, so the smallest unit of throttled read IO is 512KiB. With
a low limit that is a long burst followed by a long sleep: at 32KiB/s
it is 512KiB every 16 seconds. This is unnecessarily bursty even if we
do maintain the correct bandwidth on average.

Since the real unit of scrub IO is the stripe of 64k, throttle in
between stripes, rather than stripe groups. The block layer plug is
still in place for situations where the throttle does not kick in and we
don't sleep between stripes.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index ab3a67149415..17e7dad4a624 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1962,15 +1962,13 @@ static void submit_initial_group_read(struct scrub_ctx *sctx,
 	ASSERT(first_slot < SCRUB_TOTAL_STRIPES);
 	ASSERT(first_slot + nr_stripes <= SCRUB_TOTAL_STRIPES);
 
-	scrub_throttle_dev_io(sctx, sctx->stripes[0].dev,
-			      btrfs_stripe_nr_to_offset(nr_stripes,
-						sctx->stripes[0].stripe_len));
 	blk_start_plug(&plug);
 	for (int i = 0; i < nr_stripes; i++) {
 		struct scrub_stripe *stripe = &sctx->stripes[first_slot + i];
 
 		/* Those stripes should be initialized. */
 		ASSERT(test_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state));
+		scrub_throttle_dev_io(sctx, stripe->dev, stripe->stripe_len);
 		scrub_submit_initial_read(sctx, stripe);
 	}
 	blk_finish_plug(&plug);
-- 
2.56.0

