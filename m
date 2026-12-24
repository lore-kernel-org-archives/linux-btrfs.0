Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094537;
	b=Vpm9+fUZGnKm3LINJopLhOq/5J6FhhNrc4JxHHM7Tp4A3GH1Q/jaSDnzud08POzTEsOX
	 pWnXOpdkoYa2ISgY+f9zDHrc+lP5FQ2WFqfsX+VUN+uozxYtv7HTaBxkvwHYEuDZSNa2E
	 bhL+PoUBslCkel202IVly8UP/Gc6gnmafebSNMFVwKoft4jEd62tRW/DkQbKY52oftNUw
	 U4ELEIZ/E0G9t7XjaYrusenLkR4vTf7/oTn6TQxc2F0lkZGMmkIE5Tle6pEYd0LLOGSCh
	 KSxA+XPpa+qLBdEMTO0igPueKHGKmGqB1+R293HvgQA+ZY0kFqr3mpI70v0hVglrzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094537;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VOsmWMa88By/7fx7B2sLyk3eyPUo5NZ812FQy4bAWlk=;
	b=EZrktiGEYw7D4dvs+pUS5aXlG8oNvQHOdJNlMmwUGcMFsVodP4E53j6FZReAD1m0SQ5f
	 IRaTnNyCAMSVjM6MDTuqLj8dgnmZS32CXEfQcSq1ospojLPFEMOMTROzHO7+piuCx8jpc
	 +GTY+zu2FWuWoSirdu5xOIsnRjW0t3EfTPPxHu8o4ZYxycEe9iuvP0IZBZ8K5hXF77uBf
	 TuUOQh3tg3I7s9NMK+KhEe4b+zJuPlmsMqbAb8+pNzD9sTyUPZx38t+9YzDlMCIKG97BQ
	 muebqoNjONPOg5mTfM5/9/2MSkiYXWhWZHpCLlaCLY2WTwLgr05ap/0yG4gy8T8jCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=JiqVi55I;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41504606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 06:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41504606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=JiqVi55I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798094529;
	bh=xFIzdonIJD67YpqW/eseQAd7sR0gTJx1+Vc9BpChb64=;
	h=From:To:Cc:Subject:Date:From;
	b=JiqVi55IcOIXzgKzOQqgVp2IjoTRHqiWk02T8IVZTD/Dod0DqUqtsz8ll3LwvwNDs
	 iDPCx6jmVzAQeIFTTBLM31vF3kbg7KiEtWUadKQVkHowsSe+zaWKQM3PS4PjsRBa+O
	 o6wqCBJTsAoO/QGJkEjizDRRWjHqCSciycbRMz30O1OQ7z//ocquXuBb9WCxnqpb7r
	 81CdanFve4x4itrAbfw4RpJKS5OeVNN2bYN3F1XIGXUEO6UDQXdJkklLSChAeSWPOk
	 26BUNCaoAnRAOwu3ZQokt3OmgW0PPGk9eDkCLWZ/BW3c8MCuTAOobucC0eg0+htVyw
	 LqT4qPQedjLKg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id DEC80177;
	Thu, 24 Dec 2026 15:42:09 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id 76E61C0232B;
	Thu, 24 Dec 2026 15:42:09 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] fs: btrfs: fix symlink target leak and recursion limit
Date: Thu, 24 Dec 2026 15:42:07 +0900
Message-ID: <20261224064209.321099-1-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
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

This series fixes two issues in btrfs_lookup_path(). It frees the
symlink target buffer after each recursive lookup and enforces the
recursion limit set by the caller.

Daisuke Mizobuchi (2):
  fs: btrfs: fix memory leak in btrfs_lookup_path()
  fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()

 fs/btrfs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

-- 
2.47.3

