Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866220;
	b=mJvEu6VXtSvAemKntgQ6sultVihIq4GX0/sKRnIJLGneZc+t40uA6LyEm1ePj03duQte
	 uYCeMDomoq+AE1vl8RHz92DDuLQS4LC6XydovwRrEHEG416+iUsg884FocIlmAZz+1z89
	 V+YU2CIFhapiuULZQ9+yBYM538g4vX6MrUYMxQd+IJJ2v0erSdTYekrhgMP4hCK8Ek8+m
	 fagxHfaXQNUUoOm21LIfherQmeTSqhiYy0Fu99M9rgFYCVhpBIhcqW3HtisCMgoZZDSuV
	 wRIH3m+MqoF+O2Psc2IEyJzWZ0Un2K4LpC4rz1kj0udgVL0OJpvQSv3mP+Uwh0sFqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866220;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rmcFRko6tzamUNGoJWxzkhisILM1rTdtXGJ0LvCClD8=;
	b=JC5lRrMIvxgPpBdr6xa0JQO1HVUkV6yXG7QpX6uBPBmE8YzJjNfZTSCJqfWcwheYw52m
	 O62rYNFuD15W5OENvJ/YiLo8ST/sA9T9Tsj9T1b4UJ944skYm1lHY/fKl/JF+LII6my5w
	 pHbxfbdsFTlSJpaA5oX+k06YpKhNOxDPjYyDq4Q8wLE9i2rFchdCTUVVONdGaPuS9UF+q
	 6bQGPRbRa6Ct1B4qnusc6FHCJkF2ulF9QxM2u7eyhNX+hzdBRlzPJCT/nnQRdIcb/AtCr
	 tP03dnak1gp32z09Z8qgI7F/a19O0auM1nQX6iWQRXH79ow/XRtxi1VMTTaVttEBHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b="W1/90KYv";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=33ZbEb3R;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59036606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 01:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59036606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=W1/90KYv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=33ZbEb3R
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id A2B631D001BA
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:30:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 20:30:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796866219; x=
	1796952619; bh=rmcFRko6tzamUNGoJWxzkhisILM1rTdtXGJ0LvCClD8=; b=W
	1/90KYvRtTKSjC3jmRPSn186ciEkerz1m2NYqxPbTCwt3AjMr0KjBIO7yDvHXCc/
	oAIgGcSVgERu2dQ+aASRuWYRcOfwuyQZspBqTbwutpJKzAoHHYV/hH2CCVDZuXXZ
	ypIzwtbygIZjC0fHhdZU2/YKRwrFEAAnHWlDxS8e721d78zeT4WlqItKeJunuTM3
	RNk2Ltkqd/+FxWjg26Fd5f+7k9C1Qco748gn9/hyD8xcz1BXZzh3dLvCW3BRfrSI
	gTc0UcqiSaCqOD4xdpB+QpLMWwWbFi8rUD+W7whfBTMfloqWCvRiUp5I8FMsR5CJ
	wZiRke6v4IyVw+Ii8mVdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796866219; x=1796952619; bh=rmcFRko6tzamUNGoJWxzkhisILM1
	rTdtXGJ0LvCClD8=; b=33ZbEb3RgogmRBKbu87UjHd6YzxytMZBEtSu1VfyRZni
	+B5CcePILUi3p97YOLhjfJOjUdZkPSd8WJyvG7/z9sI7l0FXhZ3Lh51mX3dowwwr
	a2VX1YichowEVoC3q1eozYg3gRUUyEO3DVXLbYJfgQ/fFjzOgoWb2fXSQCRq+HHb
	DUbcNsTewNKL9SGqzMTg2syDquEB5wwWby1bXkB0ZzM3nZlr4PGptoiyKssKGzRp
	oTnlJLvbO8cxKJL7ELBB8LxaXIN05OgMu/SiR9cM6aQl5csbgDUNIRj7UC3eJwmK
	rXrLqZt1UiGQaAa/5eD1KvNR4k+nH8mshUUcQpO+NA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796866219; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:oZfdreIpzBH5IDWs9SpzoLDCtBc3eiGWHAQyZ265z62z/rv
	ZjrZGS1n4WhV/0uvOkPhgfZ0XtKYlH48ZRzp1sydvmKXhJG8fnb5k/s1fEQbBbqo
	HoirvBbUBwsaHAAZwITzobopCGKHbD6oyZDPOmFJ8gtKZUdokjvfMZ8+v49zz0wD
	qYo9+D1Rs4IIkOgNuE0dJ//8ed+VMvjxgUIvyX+V8lNQJhiaZRRPK4bj0EfbkXk8
	cB0TIVmBYYKtHgf1mTpQJoDw6iywnDkz+o3N7WN0D9WIx/C0dABJP95e9ZYW0JKS
	CppGj2tEdW8Z9BfB5AbFzQLGoRkdF6wpdXYoqGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gCD59ohhqmM9H5BrGYIRspuEgs9ltxEo+tlT6X4i6ig=:9kX4oVYrveOHHBzI+1xk3xeESjL3I8q9LvugmhB173o=;
X-ME-Sender: <xms:qwAaazY7BBqIi6tjEq8S_Z1ojT_cM_hqxWDQwcGT21g0kL-CAJjBQg>
    <xme:qwAaa4ZZWyMSfi12tehdK9s2fDky3b6HEhrxYBC8lbsvwiwni8GR2tkHwd_Ib5OWX
    X41XS5SzrxsI-VoigFUnOEykgt2d2CaVzTs_IcHaI9Rc5XvEj3QQpKC>
X-ME-Received: <xmr:qwAaazl4JBD8z_e49lQqLDy0hRwrBfk14f8MEV059sbH8qWBYB2xVKXi>
X-ME-Proxy-Cause: dmFkZTFIHBzEHtWMrUMfO165otchacWlJZTdN0Dj7H1rfIqMzE7uV46mkrKiEbgLNGmK1o
    NOmLjvoE6Dux3DFxK7qr6CUJTpzZf9KQaQQ0L04vxx/2cv0e2irpmH6hxW8lUoZxSfSHhB
    Hp+FJ8Cog9m06NV+w7VjQ7zn7cThquIwyI1LCSKD/hDySp10lOPHteHRBUip1pMbqUvDmU
    lWZNF0NmN/gDWuPtlUbPtt3thQIcVLLwarE6EVJwlsNC7jMjgBjfLeX/jnS6ROTKlbkK0w
    ZfwoS8nu/vVFZZu0OIFHXh3y8QeK7z+3FpjUvvcWue1OkX00jkgh9ibU2hjW0BDrB2khTP
    W7abjzhq4zGdhOnMl5OYva6Ud/nDUfPY8EZbFLS3tpnrrenUCGZmv5ghxpArFrLf4A+eOM
    v0knq9Iu87fRwaS1yLw7p541GeVOhS5mwEDEMh8mKZ7BfpuZB9DVZG5qrmsiugjpiowO9L
    Ti6BO4dt4/r8+gZdXIiESbJFJHFt0y4q7tWx2ENKP2GFI9VRO/QcSTF/qBZoDsDjaFAGJ8
    hlbMLG6BK1WwJBC8Z3uHOJJUH5uMTfxk0vww03hn98zB4JNKxRpKd0YdzEQavtpplMnBpS
    cCnz3MBlF2IMhrRPt+pfNnAWkAY4Xb07z5JxMGYDKRLZat3Hcpc9AhYG5pew
X-ME-Proxy: <xmx:qwAaa0yv8A1hp3XxnDk_aEUB-SCPr-teyPWbV5KCGmtsvmDGDgvehQ>
    <xmx:qwAaaxNpz5jHkVksmSIylDJDBQjGvPxrdfiYoMIAQKU_ECs0bPBMcw>
    <xmx:qwAaa4S60l1eSmlw1D8ifwPVWVL0TLDIZOrE7D2NRKfGlKCAdzsxbw>
    <xmx:qwAaa_a0kIuLdeNeyTYuzukAFgEuw8C4sS2FDRl8jixSqtjnp-ApXw>
    <xmx:qwAaa9ZMeBxlocYywUtZRjCukUo1umxrQUuOS2mDOj6DA--xklb7rPNf>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:30:19 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v3 4/4] btrfs: scrub: throttle per stripe instead of per stripe group
Date: Wed,  9 Dec 2026 17:31:00 -0800
Message-ID: <63197758be97c50e1840e79408e867c088c13d3e.1796866116.git.boris@bur.io>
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

queue_scrub_stripe() charges a whole group of SCRUB_STRIPES_PER_GROUP
stripes to the bwlimit at once, after submitting all of them, so the
smallest unit of throttled read IO is 512KiB. With
a low limit that is a long burst followed by a long sleep: at 32KiB/s
it is 512KiB every 16 seconds. This is unnecessarily bursty even if we
do maintain the correct bandwidth on average.

Since the real unit of scrub IO is the stripe of 64k, throttle in
between stripes, rather than stripe groups. The block layer plug is
still in place for situations where the throttle does not kick in and we
don't sleep between stripes.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 09307817ac82..0809e523e059 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2086,13 +2086,12 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
 		const int first_slot = sctx->cur_stripe - SCRUB_STRIPES_PER_GROUP;
 
 		submit_initial_group_read(sctx, first_slot, SCRUB_STRIPES_PER_GROUP);
-		ret = scrub_throttle_dev_io(sctx, dev,
-				btrfs_stripe_nr_to_offset(SCRUB_STRIPES_PER_GROUP,
-							  stripe->stripe_len));
-		if (ret < 0)
-			return ret;
 	}
 
+	ret = scrub_throttle_dev_io(sctx, dev, stripe->stripe_len);
+	if (ret < 0)
+		return ret;
+
 	/* Last slot used, flush them all. */
 	if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
 		return flush_scrub_stripes(sctx);
-- 
2.56.0

