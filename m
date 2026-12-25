Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160519;
	b=OwY68Jvgz/o164FgiwfEOxS6ZYLsO0i6s0jfMAfBSLFx8y8Q7OnAFdz6nGUJrfdBGKkh
	 fnEtOZCOAXqc9Bq0kurRKftPejzDFlD+ZXxWVA8hKOYs/4KwvqCz5TINxY/PmHazEgnRV
	 +dNwUHe7JVDF8i5cE6r+z514wDoyAaGSoWpO60tGl/cosXy45PJxJ7Ng04hHYsenLlJtL
	 RAycAxApEe/mLBV8qErmqMEGkp7fNkaCi5bIw/LqwcZDN+WTAXEQBb/r5nfj5E2BGbBeY
	 GWt1BSu5tQyHD7jzgFOUy1L4bcPeb9PYaMHBt9+j+S0vW4eONLgBdmPT2vt/eDQy+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160519;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yD5+zMlS9c4d7u2oxY5t0Wc8Yv9qsWQ6hLTPNEcgHmQ=;
	b=lYDX9MUnwJf3dqvGX0cRUDXdROs9MontDqO9K+0/KdQGX0cWEf92Ivy6XUkKfnngoukw
	 oYQDzF+Gr1VQMuBfeAD2AEveQx8/0B/DfwDPAvfKcaCrp55qL2jVLA3OMPSXCsrFhitqn
	 6hbD3dSkjYiX8SeSbkBBhhf7QpxuAiAbeIInosPM2B6cHOqkcfOxxggPvfiG7nDMokdYO
	 pUotgvsq16PSrsx/olDloAvjq4E0TQHazDq9b5EKE7WDcA1cjEUo2B9iTEMATHjkhRMLh
	 ibnhW6w44LkH8FFR2k3fbbpf/wKxqvNBoJmcJKS4kxmJ1AORKXJE925j1t5Iq2e4+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=CfncTOKK;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED40D606A320
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED40D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=CfncTOKK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798160517;
	bh=mrQCuXpsp7aQgNEZt104IZmQG9Tn8JdXv0Y9J2M6CBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CfncTOKK+NBOM86iw/ARkLveaKrvMyUtSJhJY2G8IBB9VhqjLtUzfdt53+UFwFpmR
	 vLQbh4sn5XZNMFNnRqvFFdfagPzRSse3478Ux533CSU//e20HiNtY8VZdRnk/B02oc
	 rHnUurG6Xo/c7pATrtvkaTgVnK+4I5+nS2IuqbIYvtwTQXd7ccu1ScsMtiZMaQcoMo
	 bqFMHxDO+gWkGQHdVGSaMy5kQsMEMmAyW1NiJbuRz+Wq+YSuBY3UdYLsP45bIST1/L
	 vYEkcy/yrj7xUP8SEofWvZfYLVDAft/+vtu2HQf20lY5jf0jj/H4TmRvq0653iTen9
	 6ch2hScaynJYQ==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id D2F8A1F1;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id 6823CC0232E;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/3] fs: btrfs: fix symlink target leak and limit symlink traversal
Date: Fri, 25 Dec 2026 10:01:54 +0900
Message-ID: <20261225010157.404767-1-mizo@atmark-techno.com>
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

This series fixes a memory leak in btrfs_lookup_path() and limits the
total number of symlinks followed during a single path lookup, matching
Linux.

Changes in v2:
- Add Reviewed-by tags from Qu Wenruo to patches 1 and 2. No code changes.
- Add patch 3 to count symlinks across all path components.

Daisuke Mizobuchi (3):
  fs: btrfs: fix memory leak in btrfs_lookup_path()
  fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
  fs: btrfs: limit the total number of symlinks per path lookup

 fs/btrfs/inode.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

-- 
2.47.3

