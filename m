Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162900;
	b=nXZJfX/JjL5E/p+Uh3L1HZYbQjw/zxFG7yDsPegVAjN5QSmkXXryL5CdOrZ1SXqZ3aNm
	 6yMLGKd/FKLyIwi2GAie5sRQ4VoM+U2kUoldQSn9HLBEJUoeTgl6yCLntsDkcfMhfORVg
	 VeCO2rIn2qmN6uOQlJGuhJzuw+iSd9PdMUF1VGx0/1g+p+oaPLKHRNDs8vPSuObnyAbQ1
	 bOEKUjY5gIBUgGabZ7AZcZ7Vl3AOkeZqAww4XZdWZa2J6PHDQqoj3Yf6xvLVYdagKV06X
	 r4NK+MZj8GvqgeeGzTXlsbj6ir/MPfhPadw4jo6rRFTh78Y78I+zhMm9v3AuCFFKdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162900;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nBxRooO3x3upaFzIlNqEz6PVBJAugWfuQdEcSFvlH/4=;
	b=gkUopkcti90vHjx5U40l76nDyNLEO0BYZ8IRL5EBKNuZpW1V+qXaWT1+jmxAql43+Btk
	 w4vWJt/UYtROGCH0duvn5z8hAkeCSjj3penBeMfetF8GZmddquCBPn6o2oEHd6ebKEprD
	 glavAcNeIFTJYr6UdxYvwLJUli6Ew33CDWeu0LqQmJWWi2ROL/O1mRP1Z4gvNguE0C9tx
	 PECaGs+4cgQaEcYMLy7c4SeB61QT2e1asP7JntrSZompkB87UUKyS9fnZkyOT9Wo7A7DZ
	 jyJP1zI8c6ruLnAtMs8pH2FmbsKLVEutMwlDEz1eeXGY5AbNpDTEJWPuk3429hWGPgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=uw682prL;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5552606A31F
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5552606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=uw682prL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798162898;
	bh=bwx8iVersjtMXc43JVpnr87Bl9pXQNuYrs9Z1gWcVbk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uw682prLvtsuj51h9w+msDy0K0MEIRpKk6cWf7jXY8FjZen3peWvS+qeiA+ZX0jrd
	 s0qKGrtvwmeUuZ9/QTDYnQdkxd7C9akiFfJ+mzohD0+rRzOIMhybF8KaOuQZr624D1
	 Zur7GwU6x3E48Cu74c65KvvKfQxCz0oGoUqv1FOZhu6SR2qveaVKw4DlOjFpkSiyIn
	 /csZVbPdpn5/GWiDyEz9EL8pmGaj96Mv2hp1d9MyTL4eVvpsFwSKP1CY3OY6o7cA7k
	 JOhk3lQWItYk+jqeXsebE7V0fF5CQozavqXyeNgnD0Q+Qb2ETmJXXV/BUi+FrINe38
	 fWzPRKBPcp8hA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id 723441F1;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id F144CC0232B;
	Fri, 25 Dec 2026 10:41:37 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/3] fs: btrfs: fix symlink target leak and limit symlink traversal
Date: Fri, 25 Dec 2026 10:41:34 +0900
Message-ID: <20261225014137.437401-1-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225010157.404767-1-mizo@atmark-techno.com>
References: <20261225010157.404767-1-mizo@atmark-techno.com>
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

This series fixes a memory leak in btrfs_lookup_path() and limits the
total number of symlinks followed during a single path lookup, matching
Linux.

Changes in v3:
- Patches 1 and 2 are unchanged.
- Patch 3 removes the wrapper. As Qu suggested, the four callers now
  pass a local counter by reference to btrfs_lookup_path().
- Use BTRFS_MAX_SYMLINKS for the common limit of 40.

Changes in v2:
- Add Reviewed-by tags from Qu Wenruo to patches 1 and 2. No code changes.
- Add patch 3 to count symlinks across all path components.

Daisuke Mizobuchi (3):
  fs: btrfs: fix memory leak in btrfs_lookup_path()
  fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
  fs: btrfs: limit the total number of symlinks per path lookup

 fs/btrfs/btrfs.c | 14 ++++++++++----
 fs/btrfs/ctree.h |  2 +-
 fs/btrfs/inode.c |  8 +++++---
 3 files changed, 16 insertions(+), 8 deletions(-)

-- 
2.47.3

