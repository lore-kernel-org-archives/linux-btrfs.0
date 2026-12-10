Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866212;
	b=ASevqKAKi8vsu/sU3d44Wv0Opm8Fzm78BolHm4TP5PteI1RApyASj/VINHWNEklCWX6B
	 DIe9lEt8XPagGMd7/85nSDUg1EvBkHBy4vKeatyoJBwBU90FXYQPWeIg0/3A6KG+dnPvo
	 yuydCM/42iktPAnTH+TBfGEbpxDt/jR+lj02128t39Ldw7mympwhCCBuUsk2gL+JRRSLp
	 evCdZJm1QXMh1HroaKxR+hoYMyFIjz9LJyNA5ReUHbsGtPC7PsgFNJtyPxX/NczHEmW1k
	 jtCbkQ5qd4eH/6Jb/XPmdKrz2zMpjdOBB4Vxhul/Gs0Jrd5O4Ug1lYZIfgB3ftm/x2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866212;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MAeieXrrSJIXGARUF28aQ124Ja59IXrt63JeT0oB0og=;
	b=0PfbZ+kKQgCl6qCXlPng+k8b3PFrjArb7avGL4pt2seNtbHC+FP4v5J44zmD5qaTwnC6
	 ysUKbQlgMsz9rbBN9qzVWCl06B75OEbU/Tz/LFn9cq0yEApYlzHUTja44tWg2HLNDJMGA
	 xnmCF3f+Idvs04E+wiCCXmXv6IZfsHSQ+PzR6a7vqs40i/5VARrTRgP2aAyRwDJ3IeUPm
	 71+H0DxsiUquE/x3Xe+z/uOkiSSMXODV32aMpGeUCYPGBgLBUTVdf8Fausrrl759BLhYk
	 6SsodJu5NZ50gHhOi/EfEIpTGV5KWnVGF1to+bMlui2TzPX2FM0IhLXSKhhneLKrhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b="U/plD6Jk";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vWWcar55;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA1F606A327
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 01:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=U/plD6Jk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vWWcar55
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 367FB7A00EB
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:30:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 20:30:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796866211; x=1796952611; bh=MAeieXrrSJIXGARUF28aQ
	124Ja59IXrt63JeT0oB0og=; b=U/plD6JkcYu1w5MJAAUxwPnMhNq0muobzNXjT
	Et7QoDhUfamaLUPY6nl2CWCeRiL4Iw5zuKHgjQD7MqibLHKeQYoYUekpCqFySVWw
	rJYWv3gVf0c3AWjYEJG2YE/tf96G/UXnERbj0S3484CE/UyQ+pw9qCtycHlGERwF
	JTaDB41MMIouD5n51NO/mu5M2qftj2YeaNthfUDzHyNa+MinPFnlwIbFSnUgFgeP
	RKXgBSKUpNQq8FKqeJBEB0Ak5DmE5YBdkHRcEwSGN/bVHp7zuhHhMt7zOpU+0US0
	HdZKK6Jr7wpv8x1hZPV6fR8p0cY46QAG0Y9bRNdtJU+0gLbPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796866211; x=1796952611; bh=MAeieXrrSJIXGARUF28aQ124Ja59IXrt63J
	eT0oB0og=; b=vWWcar55OqP2boP6GvzAV+Rx72nAHzm9TMUtsY5PEG1IT68CvXM
	VrCJCqMmIzt5f5x+61qDoMCjlAMnp0s49WPxH2fhCjbmOQIp1aedcRodqjsqQdLK
	Hf8v6fiXhha38wjEwnyku6Y29EmD4ihBrQNetmB7FRuBh48dald2Bfa+biKH3wKF
	MTxE+uWWEsq/ab93U/sb8vyoRoXV4dNI+cWgOfyAPxCdM9uWdjoTVAoYAnAbZOpX
	OR3nIEbicIArr4JdqTbofDTjWVgABrEL348lPYaodHK8OTO8paUEahtk4t1e6BrR
	+GUJjaQQd0ulGIJxUAMPWmDBQBXvjZEPmeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796866211; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:isbFgn8Mp5kc0bx1G26MNbvvICF+lW4PPHre1TPYs/Qc8xL
	818GB8cdGagxHRKEUUSEXltOSF/mcj39bE7yNGAfCvoW7fScoTjfaEBzlSB2ATnz
	uyxlssUwR9FHra1YH3pV6X4bmGAcvh2kxy0ju4Ki3mVAXu2dYIERRKQzakEvn6iY
	o7G5bmQTmlGtNzZZA4xwUlf86gF72u2npB+8FxNdOgOh55qYEiib9b8tRWUcfzqu
	MBb8Ddtd9+wcAFyrnePZ0BW4NtPJb3CKPZXpXndtfRLcJXt1sMX/ETIDk4RK6aBW
	Gvf/9owPCDJHCQnSvxYdN3S4QcDmApo1XXJ1+iA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,subject,to;
Message-Instance: m=1; h=sha256:FxLvoWt5Yes3fp4Cy9g3WdPjydzT/k3xapUWhy3dyCY=:4upwn4Bz/WS1mxSTa8kG6gDkKBnDEpcunnRd4y9F0yo=;
X-ME-Sender: <xms:ogAaa6ajtlcwr0olM9bRl4gRxHJzk42b1arakhmf8iKYLFHKsKRCyg>
    <xme:ogAaazZxZhkUugKMeStLHGiwfeW3HRNdol9d-WmKuj4fipVXAZq6EbdHEahcuIdyS
    KQHZHNdVqde7oTjTbSVO6SNYKXvwRt6p3nM3KEjjBIG9ytK-fOR01KE>
X-ME-Received: <xmr:ogAaaymuZUAGlxrsQYmDaqATtKu_0_jQ7sPrIaZJiPojRMV035RQLOeW>
X-ME-Proxy-Cause: dmFkZTF2d/R5IRxJJRRC3ARu/xiUbeL9xXp1li6riU9R9i1+KzvyefTKfBclYwBEiSbnm1
    7BQYQXUq+TkmxtZn4e5mt0/hMVnUzXIT5vlSq6KqnEUzQ4a3+iosfn0WWrb5I5rMPnkVb6
    WyLCpTxc7k6xfLyHIlsA79Buc8fifMAyVgtPFF8ABUaCtmUKw0IVwuPezckh8FBnRcvhzj
    A3xVUQtkD4rb3NLtRuEEQu8mEj/+P/yXRHzg39Dy3VdPZrzV4hsztgOZPGDInjw+gsvsnE
    FlS0XJOKlszzLUMk/ga+LXhL2wHY9rPR0t5d59gWc/o0hSdIYXIZcSWm2kA/LRQFs3deQH
    hyQapnf5QyFzJJbJ60UG+k31sVm53mniuQ6/nqVDAxHYCiikHtrPZY6Fput9nqCOaP23bl
    tmEWd9JU4lwXXbiT7dlNkGP/rcvqFy6XZY1LE3lDTFgSMj+m+MjHg7mOaHiPuexH675Gpt
    D/f0HA7r9m7eJ9D/NuskyFHH2R9mFmcOexw5N2LPtfAuXhpdxRh6OSjUuWTdWpQi3OIy8O
    qkrxNRL2EkPvXhDP9E0nIQcYsiT7E714B1Hfmmf2S+qFOeH0QCJi9BmFP9MWYcxF99UwR4
    93iHMPvW8lCik6f+HtP794zhXVF5ZGtitS5NSQviwi4LYu0DPlFO0oF1DXtw
X-ME-Proxy: <xmx:ogAaa3xGaglDS8nn-P8-g-xLPKHfhvUjPvYWZZW9cStYaxie6YWH8w>
    <xmx:ogAaa4Poqenb02RYogYNOHrLX9uFgQFq9Te12Wr5Llw7YMT-Ze5eww>
    <xmx:ogAaazSdmbTdlMXKtPlEJslEkYh-V6Kfv9CA7ObmdLfbMXS4pAD1yA>
    <xmx:ogAaa-ZZKchC-rRc8JSSAy5kzu6n93EFbo9iepfaTNE4daoAgXtk8Q>
    <xmx:owAaa0apkBRoby9Tug75o8AkDSyCv-kBA0PgiagiCPdoCpZJzY4JzW18>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:30:10 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v3 0/4]  btrfs: scrub: support low bwlimits
Date: Wed,  9 Dec 2026 17:30:56 -0800
Message-ID: <cover.1796866116.git.boris@bur.io>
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
v3:
- fix issue found by Zygo in https://lore.kernel.org/linux-btrfs/axJdSAXfqATtejwq@hungrycats.org/
  specifically by adding an invariant that we must flush all stripes before
  pausing scrub to prevent a commit root change with outstanding stripe bios.
  First patch sets that up, remaining 3 are very similar to original change but
  slightly different to keep the new invariant.
v2:
- simplify the last patch which was splitting bios below the
  scrub stripe level. Just throttle per 64k stripe and avoid issues with bitmap
  concurrency.
- remove the bwlimit changed via sysfs wakeup logic which was buggy
  and over-engineered.


Boris Burkov (4):
  btrfs: scrub: flush scrub stripes before pausing
  btrfs: scrub: cancellable pause during throttle sleep
  btrfs: scrub: handle bwlimit below 512KiB
  btrfs: scrub: throttle per stripe instead of per stripe group

 fs/btrfs/scrub.c | 124 +++++++++++++++++++++++++----------------------
 1 file changed, 66 insertions(+), 58 deletions(-)

-- 
2.56.0

