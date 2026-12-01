Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159075;
	b=vqyTPe/xxhDeDGGF6FlWk0kAg0s4ticC/SRLmyGgM/peU80Bh7h/ylZfdrrFoToAbxQI
	 NQ/tw9TuZRsrgXec066vbkIvyJ33/rCj/DRfpZxxKXjMcTdvQgds4pan3klVCbQdiP2mW
	 8/w05neB/kjgk+5CTdMNHRg8cqLcgHhrPLLlixV/FpYsMA57Cyi4ZWI3dMzZ1VAJu81jv
	 L+uNwiniFIILTJaoNFTW8hc5+t9foS5vaAC8PuwHxtIgCDnqrTx4lkrqK5GPh3YWaClkB
	 ufpvLm3oxagg6MVBIakia/VU99bGpKpdLtOIPfTcbNHt/MkaePYZJ7ZZKbz/MhNMUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159075;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zDQaQ1syJe7zU/E5Ok2tFUhw+KA4JAzljlmaGpJBD74=;
	b=4Kz8Iy/7R/ZB6K8w3+gtDWmf97NWEK26dhtPYJo5la59c4z8aPoDL1PMkSF38GnfOSxl
	 SeAyvVdkukHi72/EpBWRV6D2Op5Yb2d9i9zxQ79rO8P6NP+SQYC1BxrwSjgyyNB9u7GJv
	 uDK9Q7kCbGrQmXuL7SZdMuPBwWWhvf4rWXHeJMd/Q+R+7eocwNlKkA7q4FJs+cbYEHeEf
	 6QtI9VVluS+ppCo5Ik2orcJrwYqwwomuhycmn65mNIRZlWvrC4gz/lGGO2tR79rAU+hUy
	 VrMOBtqf/S/t072pB6o38Mu5Tq4CUymQwMGLFt8/KXC2rL/CEurM+wIIQZn39GODnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Bt4Y5HXd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4ldkesYD;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8103A606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 21:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8103A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Bt4Y5HXd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4ldkesYD
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CBF587A035D
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 16:04:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 16:04:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796159073; x=1796245473; bh=zDQaQ1syJe7zU/E5Ok2tF
	Uhw+KA4JAzljlmaGpJBD74=; b=Bt4Y5HXdIO3I8K37Ag666TKuSDhHVzFQYLni3
	YRA6WyGNbDxXycHcEEHllZE1vEMLVtwj9mo+ZTkHpNs21Anlx06wt1ThAQC/ZtbP
	7v3+BSo99Asp7B7kdm7hg//iOvNAtLuYhf0aHcq30yT8k4s1rsSjDd0EWzN59ZrD
	X7RNLukwrI+zEejPw0sB6DgeAJq7iab362EI4aHREFdnod0ORp8Iepyy/l22tGi2
	q76cheXUjkke7t6lPyNUFaW6WK8ULKRyt/tTOWqyl1SUQmvw23cZU+yRH6/U8b4m
	6tzaQh/EXMJAXmks57ZhH0fxidPBdBMT33KRx+p6rZw5N+4dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796159073; x=1796245473; bh=zDQaQ1syJe7zU/E5Ok2tFUhw+KA4JAzljlm
	aGpJBD74=; b=4ldkesYDKkqspGphnEJ13VKHEyYJ+k+lLqVxQoS3fR77xLpdXsO
	T9CYturjMt+SwKegcDRjnAKyW9t4D1r4NW+ZXVF2o3aLzFdykvKOBZa2kT+m6kxe
	0jdCtlsczwJslyR2Fwm/AWjz5V9m72XeCNk0QYditi1gwbazAbtWYIZ26dQywFbM
	BTH+U0S2ulSMJtj6gsQc0ZSmH7K2GPTDwV+WPnVp9PVHpVirSTUdMfeWnoVW3/Wf
	mBSECVwJhUZoI8b7aGBtjnwpIn6vghvkZpYEQDp9E9FuAgDGrhQYdBEaY4Iwyfmn
	tBS/jcxBEcLJJl0/aGrTzZpaN2UQ8RWTBcg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796159073; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:VnHKwaEUEneueT6S6GAoE0+4t+4Dp80jEQHfl0PZhjLEj6w
	PvYa5vcgu4JhQ6LJPWPWbH0p1QVS5f0w2SQxEQgob33oMIFNOGKwi3PJ4/1FcbnO
	erRFWevnf0B43qInrVoAuESeYJHmuXxAhzjJm8jyuW2Y4tV6EP3Deq05zxtzicmN
	T0aypRXdzf8XlY+WkE4PEFocpo/nmGc8i35PCY8H9RgFuXLCFgCLRWqbHtXietMx
	Bax5Iucd8arYkDvrnV4EM6EYGTuzlwgExy0zyXCSX8ZSY+8L2ZQrGhpECaDIvrbW
	zi/OGX/m7G4RY4w0i9ZGUg13n7LhoW/tuvccOCQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,subject,to;
Message-Instance: m=1; h=sha256:H5FyeuFVQnKJRzu9SSoAbtnfJRAxkTpjVGBdlbvcZeA=:X72o5spd5WnrISJ5szGRA+hmFuLvaaAZfpeJeHiMlIw=;
X-ME-Sender: <xms:YTYPayM1JZcTNb1aZkwgai4DMuTjzr4LkCcGwV4wRS68J7A49jvdgw>
    <xme:YTYPa2-xbPcu1MZSQxEuC4fqhuD6vc0IEHUCSWty0Fge4QXGVj4TfX5GmjoilUqgG
    7-fkrF7HzSF2P34NDMrzo7cvstc3PE3LJQ6_KCn091xR23uTm2e7fk>
X-ME-Received: <xmr:YTYPa248TgkD1UstxO44bSFB7jf7NAW7CkZByboQKryUmiF-c-Ez_pnn>
X-ME-Proxy-Cause: dmFkZTEOHZLD+J7zv3mIgSqCtPvBqaclIVGFkizRE9kipA9JwK9YFLV4VuMHam7p8COqH5
    JaIWGU9ZPVpujwcIDt57Q2mIyuAZm1eCBWkA4d9s4RBb630hHZcVwGv2FJSb8CTBTFKrpN
    p2JBgxB2Aw97SxFzKYu3/zsCNbdLC+86V99zwxubN+u9Qzly+NmdXc+EIycRSb5AEa3QpA
    oCEoahQYBUD81LmB1XfSKFnpm274elhBUPG/VOpjq3UDUc8IBkRN4tOsmFO5F7JQ7pLl+s
    Pk7GPAmsKPx8JPqBW2ZPwwIZ+YSO+VDF79EuRoN+QnX5cEQvb1I7f4Sx4xMRoaZL8jG4M1
    60xhQi1HeVtoLUv8tMRxITVtmnkb1a0lW9AM0vTP98yGh0J2JUQKnEnL/lhiYaQ01OgrH8
    e9R1cJU0A6W3ORFVWf01inKxiF4dZlCvtLNNk9wepIezouB1dLmaYatqkYdPUv9/SZQ4UW
    dCjWPBYAfaLo18Mk357liklFYkXSb81tFZ462vWJWv6KjItavxcXf8I5NHJvGKPXjU4BEa
    vvmMISZqLTg1mlZCLLvinGSHl6KTWFVypL0mdTo4MvreDTziXMs5/RZo2Buxn0zJjrmZFp
    TNV4w/fk9Ehj6kvqZcIBLTA8wl3WhNU0nUYbb8RSN2DS0Vi8Vd0B40zvKBzw
X-ME-Proxy: <xmx:YTYPa93X3IFajiDafW52BocDh0LG8g0d8BO8DAe579c6LixKhCORYg>
    <xmx:YTYPa9D0ekQZ2KLAoURBiItSd-klbadboL-ktWtCjxpqslz8f5y4Cw>
    <xmx:YTYPa_0HpU11YlL1bJZ5Ajqeuu_3371luZjuiSIdJsCs7JO8rRuFKQ>
    <xmx:YTYPa3tnQvPYNSh3--ZJZ_GA1OPcTihysEwKykJ626wBtbfmpH6xVA>
    <xmx:YTYPa4O2r7-H4uURq79KnWzSzkd0lxP-oNB7RPFkq5bVURMep9pl7teq>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 16:04:32 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH 0/2] Minor fixes to periodic reclaim arming
Date: Tue,  1 Dec 2026 13:03:57 -0800
Message-ID: <cover.1796158939.git.boris@bur.io>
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

Periodic reclaiming arming has slightly bitrotted due to being originally
committed with a fatal bug. Re-visit it and make the condition possible while
still preventing reclaim loops on full inactive filesystems.

Boris Burkov (2):
  btrfs: arm periodic reclaim on bytes freed, not net bytes freed
  btrfs: arm periodic reclaim when it is enabled

 fs/btrfs/block-group.c | 8 +++-----
 fs/btrfs/block-group.h | 2 ++
 fs/btrfs/relocation.c  | 3 +++
 fs/btrfs/space-info.c  | 5 ++---
 fs/btrfs/space-info.h  | 8 +++++---
 fs/btrfs/sysfs.c       | 3 +++
 6 files changed, 18 insertions(+), 11 deletions(-)

-- 
2.56.0

