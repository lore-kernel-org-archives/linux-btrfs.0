Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087707;
	b=thHUU/RKeoZs5byFZ8g//6LomKFTImmIRPjONp/+AfqyVKLSJYOuGV75Qk3SXEVq5iXz
	 GVv+WVF4xc4G2K8a6pvJXGl5jNwTCrxR1H5C/V7aFgEd6OXn97ufihsHqYzuy8X59yMVx
	 Mr7Fn6fAJhiiHRHLd+TJm4MPWvTGMST1n/HMlQzJNfoX+lU2LGqqTUozHTSuPZk/quh8J
	 Y3YWkENiJe4qWWeRIHHC7tIJHyuRbm98hCu2EFjvNIto7ADZaRH99CmjUUdk/nac9ijPc
	 z7VAafjRgkuSfdDLdO/0F9c49Oi1CdHffi+3djY/CQhUvBSvuqu+JPbgjlvdkOYOgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087707;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WY4QX0IUy9Q5sSO3tj2tn23T2JXmTgkLe5PqU47+1JQ=;
	b=VET2weYelsT4RSmOw0N9Qkr0tQvbQmunpOLjyDMmk+Dy5l3cYjgiPdcsNjPyoKZeKsGR
	 FfaN2grmwD6M6vkg9L8Cq7lP+N+kakNQik2tpoRoy5otWvWuhcG4tUm0QCO2DQS/nIsRI
	 9KyuoQAij1qFrQEKICZ8PH/AqNKcl+ugFPTbzXKI7dwSqdhEUfur0HaaKMe50AHKiGFuQ
	 F71dDGWhCRL1XDL6A9yVtZfvJjqu1cePo5IjkHIKUpGhbhUYoPAWuzKf/Dcx5z7ZaMzL6
	 MMfkyQampsFnB0WU6rS/Xh59uq1c5xN0YaI9g7Oz5WkGG6sU8oJjO/w6hg0ll5s2oCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=HAb4qOd6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=uJAs3m4x;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D1B606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 01:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=HAb4qOd6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=uJAs3m4x
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 92F891D00586
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 20:15:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 30 Nov 2026 20:15:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796087705; x=1796174105; bh=WY4QX0IUy9Q5sSO3tj2tn
	23T2JXmTgkLe5PqU47+1JQ=; b=HAb4qOd6rZGqMmC3lphMUaA6YR2xqlKR0zlQ3
	UVjWESSSWH6z2dj2RqPoQYNzjsooIzsZqC+e2voDRasWi7PJOmsbnWqT8FJHuPKr
	nfPKDxXcZSqbnyrhmQA24Ld2ItwR2FYEVV7iboHO+Qj5vtTv4W9Mu4IS8qlKvcpQ
	/RdNe+2GiNvpQLtnc8Llhuwd+WkkNLSOPkJRmkoYPm3NLguieqXjiXc3MMCbQUfB
	qurywmKQfRELWxyCR++DRgOOKRV+hu0TaqSdnj2Puj70gbT7Q5veS/EVzaOHtrHG
	zZT/ZHn+8nn18QALMJCPS5svPAzbu1iFblyXeDXC6TZ2B9JVQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796087705; x=1796174105; bh=WY4QX0IUy9Q5sSO3tj2tn23T2JXmTgkLe5P
	qU47+1JQ=; b=uJAs3m4xQQdM0IgusFIEEAPMBEznK58W7MxCMTyyJKjcz4W0Vlb
	htOw3bmisPS/AJ3AuF8d+JVhXoVfvIk9V1B8/AJjOx6BIEjp+a/PcXMwYHYUC5pz
	PYyHiCinWvRsRJfXc29UCyMd7tRxGirjxgP7V4Ak/S/C/hurjl6ipjtmSykXo1t1
	29y05A1ThStArTo8zgC/zyOYWj7vmCEb9cmtZDmmFT5nD8McKzrAVD3IIwMWhRxs
	0Iefi1PMGcHAmRGCRMX1nruCSYea+taZBkYvcQAcwuMYMwHI+hfD0nOb0biaHw6q
	JI5KYznzCZxT/g7ZD16AJ8H4I/hpWjNSE7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796087705; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:jlNAcFO0M0XNXSEufImRz3jI8yxeJUzyF+L5XugaQ9/MvpB
	4vrOYvRrO+Kzv6hu5L+EMqQJ9c4b4791G3LksUAWrbUpcr9pXzhWtRfOrBghG0Y6
	F5nlXNcvKTFr0OQKl85kxMG8urGQfbn8R7cSUetAZpm8I21IADu/nS4M2yhrw9LU
	+6J6PPENkWeCfSiFBZ82phXODm0sCncBhBI8ayrpwsu5xflhF8qn3tezpINzpW3S
	qNN1ih8DNH1+3cgPL/rocEvE9wJIraAFrdzWzYsQ2mdn7HMpmGVGNh2PX5uGHfKt
	HzTKeWPpakB119zjFoiSRhgEzrrYcCb1WpNOcBg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,subject,to;
Message-Instance: m=1; h=sha256:AbXtGA+IqRtOyzoPEdINJfkRQV9C6NUx6T+HRWkDDZw=:vtwIIqM26s5TniZvTrajy3s2lZVOlQnsG/Bl3TD+esc=;
X-ME-Sender: <xms:mR8Oa9SN_-mQghT182yvdfMNVbvj1NW5mM6QMWNBUO5qy0XO5U8Jwg>
    <xme:mR8Oa8x6P6tWBgqzK-YMMqgFJ5jDXakmPKoJCqqJY92CQMvDT9_zjmKeS6P4ByR6q
    PdK4nuRe7KM8rT5qQMpF8Dvj2E7GgJKALlLRkr-wOhWcdI3L7VmzTM>
X-ME-Received: <xmr:mR8OaweHs0J0yzejcmsa55Bsz17l2Jxw_KyW_gsrB7SCBpR948AUpsJm>
X-ME-Proxy-Cause: dmFkZTGpPrf8QlxpxjD2Kd/spchTya6zBZD57KWesbRo8fsnFQfggtBe0s5Op4A4j5RBwg
    CcugaopKKVG7Bz6U61PemAENshYHlff5aVj2EGSF1qXCYgM/SL6YeWrfBWGRAgZHArNwUv
    yfvfh+bgub2ecA/2sI3EScIcc9/pV3d55h3hjQJCO/AGGXTnbYqH02LqcPT/knbEOTxHT5
    umgNqzsiLMFyGzsMPZQFE7JIz5At2TECErDOm+HmoUY5MasgiSr1LvA6IGXiMbTX0du9tS
    K7iAyr55/zmK7Ph3QN++tt3DDZF4RQXShSiNP/be29SHcsE9qAIFonFke0/MuvTAWlMya8
    +SqjWzN5g4C37MstETqK3UilEwyUa11cjZIKlXlwqYbrxUhedAu8OGNBtCwSM0eTNoRo/J
    v7M57FSLU5G6lG4jsPJyN2vSNglYgwnQCDfXmzp8oq9Ku463ys2Pv3Dp2/zPDSCd5eN2Ya
    cegHE3/7Z/DlyGwkfVLftNmt6FXl+mtXpQuVHmhJCj/EMvVggAQaJ7Nk2IfSAOkYVbJ4aO
    +JekbFozA21SiiEJXBeAxMXQtFobqyMwuJQeO3iWXsZLwBl1Ur7wVF0g4AlwXq2r/yVQtW
    feOX2hEgHMeX26csWuoSGpq8gL1XNWF5E1Yf+/PsdHebLafGPbe2TOUd/sCQ
X-ME-Proxy: <xmx:mR8OawIRD2YndNEbNlAeUtkb-pbeOcqRLkNdypctjPLZICUGF4aQKQ>
    <xmx:mR8Oa5GHUFHUkQlug7eGUGnfpgWKM5Y6O2zD6v_-H0uTpBRSCysR_g>
    <xmx:mR8OayrqWU7SaJZtf_j5F6nTIDfPwhXfNXbY4UWOpwUG7sppt7LfXw>
    <xmx:mR8Oa6Qi90on1BmDZzBFyvzzxsM-qLuz8Hbh_rIfpM8qLASpPbVOdg>
    <xmx:mR8Oa_TpIOZCxhXVk-vw1MdTVdSQqaR-KCJf3W5Gb8BRoGoi1Kx0yAGy>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 20:15:04 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v2 0/4]  btrfs: scrub: support low bwlimits
Date: Mon, 30 Nov 2026 17:14:30 -0800
Message-ID: <cover.1796087540.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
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

Scrub currently bottoms out at 512KiB/s bwlimit, and below that the logic
doesn't make much sense. But if we support it naively, we ruin high speed
scrubbing and add unacceptably long uninterruptible sleeps.

Therefore, to support arbitrarily slow scrubs, we must also spruce up some of
the sleeping / pausing / cancelling logic.

Changelog:
v2:
- simplify the last patch which was splitting bios below the
  scrub stripe level. Just throttle per 64k stripe and avoid issues with bitmap
  concurrency.
- remove the bwlimit changed via sysfs wakeup logic which was buggy
  and over-engineered.


Boris Burkov (4):
  btrfs: scrub: release the commit root paths before pausing
  btrfs: scrub: cancellable pause during throttle sleep
  btrfs: scrub: handle bwlimit below 512KiB
  btrfs: scrub: throttle per stripe instead of per stripe group

 fs/btrfs/scrub.c | 108 +++++++++++++++++++++++------------------------
 1 file changed, 53 insertions(+), 55 deletions(-)

-- 
2.56.0

