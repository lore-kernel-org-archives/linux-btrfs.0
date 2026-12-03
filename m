Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340955;
	b=z7B6S1bdWKX6e6AL6eDlBxHA9iQXcpTmJkENpoD9axFt6sX/KjwN7+i/TeFKJ6C+BNeO
	 GJ438efII953pJ2C+Y686W9ergvz8VduMbC+4QXW4s3xvMSG4Dems4WYpVCGSCSrXmx1F
	 ofxCCz55h4vEJb7s8HlHX0NcsFqgkqvN1af7gdpYqeKtUqdw7cpOBGLFO+tcRQO27bRoM
	 fAISJgLbopqqoFkAcRiZmC+Q/Jq7ruhLs/IPbgHKtYGjgFPiHM2sd5HYA44UbiLn/sPp1
	 qV/IvYixO3j/HMbjIfaMNmrhTcPFIti5zHlTcWNhGIbx81XOqL2A6xvvLXEOwf9IExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340955;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXDT21Hx3A8yAkph3PM7tMsbNPcBf1rUn8v1ehcqxpc=;
	b=eUqngJCgjJ/04BwslYS7zDmRY8tNGpZUQ3zOiCtVTK/yv4KQ59mO+2DKeGMmAXpD/w+2
	 p9bIsYvjTJAGWnp6/4PSWLHXnW+FViCcKf9788qiwWPjCNoaqwHrSs3BJxC0sA58wDCVe
	 3JBzsZTSTO4Iybwf0biRNdMgW355I8dxg3aPAIC/vdzhwLWWt1/wC6NALSkBEULbG+eF6
	 CTBU1o7xAm1NFvbOoKtl82BhwTCKZ9GeZrRlHSES4UhsSqkieqgi8PpOAs/bqo+U8VuSe
	 nxFVMYcUIod+Pl9I48krIflYAkrrEi4EtzD6slIU1g5dXQFban7D371bvfAPUEEbLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=hjyCuFXB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=OzpVXZ2B;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535BB606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 23:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=hjyCuFXB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=OzpVXZ2B
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7E4287A00C9
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 18:35:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 18:35:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796340953; x=1796427353; bh=lXDT21Hx3A8yAkph3PM7t
	MsbNPcBf1rUn8v1ehcqxpc=; b=hjyCuFXB4z1oyNvm/tv5nxdmYoIvBlJbTJDVu
	iUlDS2hkJaqtS2NGOpvQh5ZDpvPnhcS/ijXlS9xCwQc2HJyMdTDTj5DjmCFhfijE
	GZJYG9K6chH/yXrdADS3sgu9nEbLWKY8d/pc/NZY42wEZPYA3jZLizIYdyYJuxMn
	qW0fAy08VReZ6XeUFAHoaCKIkGCfsMNKmDmKOfOL1MFfsG8vXKFomqPJofSpTBuI
	6hiRRoA4WQ3IOQDQTS2v+RNQwvpcDxTU+khOGrldtu13kMrYQgsK3n8dhfOV1YV2
	Fp1QhogQB03+nH7O3SPMWz1YA2C9zQupMVAbaYveCWILFS5KQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796340953; x=1796427353; bh=lXDT21Hx3A8yAkph3PM7tMsbNPcBf1rUn8v
	1ehcqxpc=; b=OzpVXZ2BmAc5S/jToqiTU07dhAmoIweXs8sVJ7Q3Pm+mkpfo/yE
	YkGVufha1uGRiaDEhInlzii9WfP/k5AcgMZ2L9qMe/jFR8sk4caSsx+NhLLdb9y0
	SRjvPUcy6kUa4QORETxbYKww5YrMIYkKIG1tqDkavm0TG/jYpH/YxBC2RrlOFZ1p
	jzGNRA4cwUzciToWtMFQLtfdKTd6Yp/NyjEo7G8/keicz6wP70V1DU67K+zezDYd
	ozpx+tRWhNtZLwNFHOwATU0mOtipKkBMGM91H0BQLb/G5AV5XMfQ5Db6btDDoH5V
	mAIeaxX2f0xLCNM6obJxl/1YvUE/Ts9cbLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796340953; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:HyVcbDFq2Zv6m7eaLpujVF8XmFVgOxERYV5pW2hScLEY/BM
	f0EZ470TZzFPBdOVzyBna3W8ZqgDATE+iGFxmXo5hWwWjmgs+GTt5zRh/uhMDsnN
	cYMJAnbliKDt52nOAMiOdiBEdgeXyK4oM/XaJ39hwZhtgdHbb9mEKAT3TaLVpoXd
	AOqTtbpaFIFHegsS9z68t7fA4m/2paa2ORhRBDeh5KazA9qxQ32n4ayL3rr+nuiV
	60W9+n+TgQFsOn92wZ+XlunIMguYNvleb3a9JB1VokTFFNyN8k2fjC5TZzGX1e3B
	FBKF2swJtYFwwTaznkVsr7HCFl2lojf7heHekXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:kXJoZL7S6er5BvPD9iRp5LQSkig0exTAPp8jZpcrwms=:dplDP28W4hOBZrMHzOthNXatesftxDqT3AMDzusoqS8=;
X-ME-Sender: <xms:2PwRa3-V3ci1tpigtp1e_POTQfjIjllv2sS99Y_-MhfPtECyrJHR_g>
    <xme:2PwRa6mn6ajnZAG_UdA0rTC-T2uQq0X1kE2rIeD4OIV2YZ5jf130BWmJgvfN3t5uv
    -z1I4ytLzg2A2J7HOu9t9V8lQDNW7eTClpQiohYtOXD18gs8PoWKI6t>
X-ME-Received: <xmr:2PwRa9XL_JhWbtmGfytdTwxjNXXOKcE2TE9pOHn9Vs4YMk1LPaNIgOPG>
X-ME-Proxy-Cause: dmFkZTEBrzdZrPZPRsUWp5FTF0j127AXlhDg7ryGJBsNAGsaK/fDWKpMOy5ELcgolKUghf
    JUo7d+mQe4a1jBRRG4wTi8DA6P7tE5wK3OfnGImISdqLHclx148qbQAPepx+4lyxyT1gem
    MMTZ4/3xUHtqZl3A14BWMfIDzkqoD8iAC4+LZBN2zMR/UIrr9sGvgDM6GvLNKJeCYD83u4
    m6Tyxn4wuN/7Kz8p8sy62e6dUH72wlxw2dYpVuYRIY7W3qOIeSimFgjjWb4lwFzTc1M9HG
    1o0OWkVojsoC7wjRfF6pNM5Ar3tn9J52vbGjWsyYshi41lQPyxDIkBuOiKr8upguKp4wl8
    eCmHQtO+LikvDMQMrpRsMzjosoEeMF2IQDUjHUGm66jnKvyth3uNzUa/ngJJ2ZjppxN/iF
    Q7jzHQq20L6iDN7X4QaRvn17256YlEF/A+Xc0gONA+fAjDgcDk/QDdjeXS3c6pNUiw/DtP
    7Zx0OQmJA4lnGbcDHLO/a+GwxzPwxaxZdOpZwX6f5T3OaWYziDJur4ybMFVieIxsnku1rl
    2w5/USd9dHv4XWkI+DNPYlg5sb0FFzOA2QFlXCMskoLcyZJGI71z0CTv2QvbkflEymp1CC
    Glvhf2Y0xW/C8tyEZgcPs//l+RseX01AvyHbHLbJICKQGoJ7Ys4jI/xFZV4A
X-ME-Proxy: <xmx:2fwRa_FRwWbE3JCwx9fzxQTgofgMwBbE-X-qbFnw5DwNpxXJA9H8Rw>
    <xmx:2fwRa5cmMC2EWVH1fzMA62Fi_4msU9SGbqMMkzPDUGTCYQC7ru5gng>
    <xmx:2fwRawJyXAkL4XnwMTExyDwlJKGf6Dc4SNUqCgcd92gibXi8XOWCsg>
    <xmx:2fwRa-Ge2zYZTI7BbLvSBmxCHJSsBeGAecisN3MrZgmZUeFA0LIXKg>
    <xmx:2fwRa4KyDSbFk9GinJUCIkrqzFUNpks7pPKATz8SvVBcrl7maEqCjttz>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 18:35:52 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Harry Yoo <harry@kernel.org>
Subject: [PATCH] btrfs: add __GFP_NOFAIL to the kvmalloc in split_item
Date: Thu,  3 Dec 2026 15:36:53 -0800
Message-ID: <d70e510bb641c14e48c55a48cf4df518818bd03a.1796340717.git.boris@bur.io>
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

The recent patch
b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")

improved the behavior of the split_item() allocation for allocations of
order >= 4. However, we have observed that it seems to regress the
allocations of order 2 that are more typical for btrfs with 4k page
size, 16k nodesize and crc32c checksums (split_item gets called from
btrfs_del_csums only currently)

I believe that this is caused by kvmalloc having a path for failing
allocations (regardless of order) when fatal_signal_pending() is true on
the task as checked by vm_area_alloc_pages():

if (!(gfp & __GFP_NOFAIL) && fatal_signal_pending(current))
        break;

reached by the following callchain:
kvmalloc(item_size, GFP_NOFS)
  __kvmalloc_node_noprof()
    __do_kmalloc_node()
    __vmalloc_node_range_noprof()
      __vmalloc_area_node()
        vm_area_alloc_pages()

This results in the same signature of an ENOMEM abort observed in the
original patch:

BTRFS: error (device dm-3 state A) in btrfs_del_csums:1053: errno=-12 Out of memory
Link: https://lore.kernel.org/linux-btrfs/2ab022c5c7e07345a9fc91915836cbd4ab2d25ef.1788819456.git.wqu@suse.com/

I believe we could attempt to also fix this by having a mempool for this
csum deletion temporary item buffer, but save that for a follow-up since
this is a narrow fix for an immediate problem.

Fixes: b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/ctree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
index a70860bfd109..b05fc297ebea 100644
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -3943,7 +3943,7 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 	orig_offset = btrfs_item_offset(leaf, path->slots[0]);
 	item_size = btrfs_item_size(leaf, path->slots[0]);
 
-	buf = kvmalloc(item_size, GFP_NOFS);
+	buf = kvmalloc(item_size, GFP_NOFS | __GFP_NOFAIL);
 	if (!buf)
 		return -ENOMEM;
 
-- 
2.56.0

