Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094538;
	b=xOFYSFegBylKGc2neUo9mwpdRXpEWJXhCo8wp47wGg4xeCKJGiQlvkXshHva3iI61pqA
	 aN51hECYR+nRii8Dadvnc4wA3obI3S2Py1mI0rKCcrOKNeUycE7kH+c2NpTyst9plFz4Q
	 kic304fM3CLTfNwQMG3YZVn2GLkXHOoEcUcJhfy8ZvM6TGsOu325dBLbwASQc/L8PFKr/
	 XMYku6SPuxV+eEztSNNwmNKUU2V6PA/ptT8ekSb/TNvR6w/WBDeqGygLlRIA+VAhQ+ZnX
	 pongX85ubKlDv85ToK/VkoaJEFdr4Sk8pwpFfb+z36PL5xicJkME95vNQS2XKKhHZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094538;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w0RErsjBtaWVClr/c6zuxSepN84pslTBT0bkvP2JVSU=;
	b=rGq7AFojazzq36IVlQvyJjbLCGi06g6emHsHWJdUM0zcl+z5xsbLb2xT/Ag23PHC78B2
	 1vBAsoJ72R/rEzvb8OSgR8ijlibk1qzI+r13g9Xn+STE9lqzktTAsIl02+9Qh8kis9B5k
	 4fZLs2PiVOQTPWKuxtBfH2x0PzVIRVnkyutPrpvKlOYAWziVVzOnjKR514YJ5dwkXy0LI
	 ClxeaRWBEqdtJgnFGsi/4lZd8ok5hF+0Vl7hneWknTjHS0TtpEKhc5q/GE+tPS43rhp8a
	 n6gQt+jVQA30NIUpi0iNK3ZcowTPpV+CsXMqRgkkGbu6dIvcWoEFAruBlpbIy9KXrNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=gTl3QG83;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414E4606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 06:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=gTl3QG83
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798094530;
	bh=PMdx1/V25teaya1+c5hzAZctJ0r9j/zoYLRinyRC7Sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gTl3QG83x1l2bEMh2N/yqeKnSiqWs+Y9UbcTtKrAlmUk949jOK3lu6O64Xdphk1Jx
	 EuqApt+sIMUPpKAdpYAdnQNIQf2uwNlIxvqCDtxGg6QdI31qryazmAOSwyjj188Y93
	 HqeFNOi3zix45hz55Z4gNvvLyxSwqYVg/Uf15PYYeOce1y8Qcax+rbA0p4Y1PI7xrk
	 aMd93boewxpH21uHG4/h7n/uttNggfRk55a6SiFuCc50L9detf/r9aHy2CQyxqbhU6
	 1iK01oFd1LH2VESEqI2CDhlERvGgIoytKQcynwse4OkflSmmRnFvrAyEtoN9JiwpfT
	 3SgU3N8Iy5GYg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id E7CE232F;
	Thu, 24 Dec 2026 15:42:09 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id AE267C02330;
	Thu, 24 Dec 2026 15:42:09 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] fs: btrfs: fix memory leak in btrfs_lookup_path()
Date: Thu, 24 Dec 2026 15:42:08 +0900
Message-ID: <20261224064209.321099-2-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224064209.321099-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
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

Repeatedly loading a file through a symlink can exhaust the heap and
cause subsequent reads to fail. btrfs_lookup_path() allocates a sector
for the symlink target but only frees it if btrfs_readlink() fails.

Free the target buffer as soon as the recursive lookup returns, whether
it succeeds or fails.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
 fs/btrfs/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 53f1059e1ef..ff766e5c9a5 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -322,6 +322,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
 						symlink_limit);
+			free(target);
 			if (ret < 0)
 				return ret;
 			root = next_root;
-- 
2.47.3

