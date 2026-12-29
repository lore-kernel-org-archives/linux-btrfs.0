Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548935;
	b=K2A2ML7Ckk1ePC9ASRGgGFuOyVJ40fMR+jFcaSXll5vjBrUZ66pB8rg1azBUxr+9knIr
	 0cnG3AYh/qHWwHY5Y+Sjn3tQglmJKmEciaG+pmoIRI0YjGwXj1rxeysWU8OAh/e2FyzIh
	 16veW2C8W4GblU3WNlt9L44S8os2/gO71vqtAwlDfswOZZldGnEWfDJRD0iMF7TtMPj12
	 cs7fN9YkEkoYhulmlHd0DgUHlik+RpZ0bc2FABMeNHTYHtp/e8tlpwMo97BJv/jiVBERj
	 5lSqDIQK9UQVpNvoRVo/mkyT5jR6H+05u8X69SS2wGCN1FpDDS6zqCrJUq0OVfSft4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548935;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YVJA3MmM2XgTKApYsCO3ZP7qRr7dETpAN2raEcWaex8=;
	b=Mks2VV1ZPj3qX+8hx1BaAnO+qlU0Z4Zw8BJmlNPRV9zkHyoyyo1m/y38KSXYW8veh9Ud
	 +scxXIC/Ar3OzpFAjhV4CiuTjIbvfL9/p7VXq5m8811c2TJpfFRN5ZyHucc0ZPVHOXjA2
	 zom6Zz4i0MPEKX1wlxsXfBhoYW15lcwwBmoRyVHp25hs0UNoFKsXXsovqkCLT5+r1GryQ
	 USyaxUji669tUBoz88xsAG1moeLw8Dqz1hunrmS8imtGYntg33eijZBxOhA0VvsWkHsKC
	 xPYtamrEbHQgJjTFb3d4bav0GoZIu9euJHiTmUYZS8ZJXh1yOwu/FuBqpQll3J+Jgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=fOvsdKeQ;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2C2606A682
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 12:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2C2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=fOvsdKeQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798548931; x=1798808131;
	bh=YVJA3MmM2XgTKApYsCO3ZP7qRr7dETpAN2raEcWaex8=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fOvsdKeQzj/dDXx0LvToiMk5eghCrsay9f1qJAQx+IIDNIG4iVVH7QgcrTffgXF/V
	 ZMf9nhTxBgbhCd1OSj5AeNdRwfffj424rJkLHMc82/QLcFRWJ4PL6t1r5q7nfJZdzJ
	 jrZx2NRiiexBmieM3QZ7cryBLhL3DA24mhk3NbPXoYZd2pu8HscsUZIAwUl65bVYpn
	 TzBtBoL+7XRdXQEOsyHvst5ybxlsZ1x4z93odGwMZTgyuKCdPztXFI3VOp+3IkVq54
	 hROW4IrlXoswa0UQeEMOvJuinJl0VILBc5Jo1pYNF1qhWbPc8SVBSKzQFZgVEw3m87
	 G5Aqrmg4VS4mA==
X-Pm-Submission-Id: 4jzCqP4L7qz2Scd2
From: Miroslav Cimerman <mc@raidlab.org>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	Christoph Berliner <caberliner@gmail.com>,
	Finn-Rasmus Lempert <lempert.fismus@web.de>,
	Ciro Iriarte <ciro.iriarte+software@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Date: Tue, 29 Dec 2026 12:55:15 +0000
Message-ID: <20261229125517.90320-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

An fsync updates the superblocks, but their generation stays the same.
If one device misses the update, its old superblock looks as new as the
others. The next mount after a power failure can use it, and the fsynced
data is lost.

Patch 1 fixes this for a failed superblock write.
Patch 2 fixes this for a missing device. Sashiko found this case in v1.

Christoph Berliner and Finn-Rasmus Lempert tested v1. The failed writes
were fixed, and both could reproduce the case of patch 2.

Both reproducers print "old" without the series and "new" with it. The
log group of xfstests has no new failures. This was tested in VMs.

Changes since v1:
- Patch 1: no change in the code. The reproducer now uses dd.
- Patch 2: new.

v1: https://lore.kernel.org/linux-btrfs/20261227024106.2931963-1-mc@raidlab.org/

I used an LLM for help with this series.

Miroslav Cimerman (2):
  btrfs: fix lost fsync data after a failed superblock write
  btrfs: commit the transaction on fsync after a device went missing

 fs/btrfs/disk-io.c  | 12 ++++++++++++
 fs/btrfs/fs.h       |  3 +++
 fs/btrfs/super.c    |  1 +
 fs/btrfs/tree-log.c |  3 ++-
 4 files changed, 18 insertions(+), 1 deletion(-)


base-commit: 754436863abe146dd852b2fa22f12df71b07a09a
-- 
2.53.0

