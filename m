Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586216;
	b=zqbAyzT6pnGtlw5ZhQQTvUKE+dEZR6SwZiwWKhGlg0YePBO6zCdQQth6XDMff+DDfGTH
	 UfEhEvm2ThRil235tHmt6Ya1KqMCTnW8X6Dn/4BRH15xAoV9VKvZoM0uurXaR+SCPANDN
	 lN2nJQMKAe2sgfLT1KX2egnxwaG6dN2/uELIEtbYD5EDLWh3s6jsHhn8cXTvAuMVCQB77
	 Y5BetZ551Iht1vSdIMXBDCcpJEjcJ5mHP3f6jPgNc1S0KSNmhC3xv5x2m9f7/AQGoWEYe
	 7wMNeeJ2EzaM/fGv/DBisBWkOXlvQCDyJwWlGZYeyNvAIYiirKnKDwohpNq5b+qRrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586216;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3yYqwYs8Jw7GgO9EwHgx4S5iXJyfNfVCEu4HRFIFO8o=;
	b=oxWyGk0/DRo9iXFQHviHIBtyRP+DPx6n/LlImViMkMGB1puVVlncv14vwACO4RsfufCT
	 9Nfbs+iq/RavSM8r7JHVRLqCtMejADZF9H6ghHO/0HkJ5B0akL+a3ganCcNKIhC/zeOR6
	 G/JLzbnwUKLa52HPpkeo6GZbIIodJgi+J4tt9dTXRJqbtYsjbuGy7sq8dMbp/ZDR32CqR
	 vDfuxYPumYdJQx53aI8VtFUMgCNdBIP+kpWC0x7fcb8W7tGqlEq+uR/H9rIpTIgGRZhkt
	 OspO9yH+SXcz2QL8hMjY3BHuBdIOJNavTtZKi/WtFX4uwDjE5oRlkyIf1fVvBOp/NfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAr+DUs0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33511606A330
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAr+DUs0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885EA1F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586216;
	bh=3yYqwYs8Jw7GgO9EwHgx4S5iXJyfNfVCEu4HRFIFO8o=;
	h=From:To:Subject:Date;
	b=fAr+DUs06X+W5FQBDtGDR1M1Jdr9wbiDFYdnVDeKpI4v2/QbeP6fLK/a9UB3HWJfr
	 +mEnYiFu8fw2WHc1PERn2mtLAAafSv2lE++8O7JBV/yWcf+5N2cFzB0aiYDvGKTjf1
	 OYwWpqrWma1G4OgVWKOQLjX+GL9XpjxHU19nuUMY/SRcFoLYVulv9awMz5E79mjvpl
	 nbBKBUbJKocjNTBCLNIr6OFkQ0H7Vj7NtR+2orcS6yilCrQieG4zvro1s04bJH/yH4
	 8NmBraENYILvBMSyAhTciLYgpDSv41Rt6r7+Bak7cy8K5P6xPvoaDOEJ3vml4raVc5
	 55r/SBsMA61yw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/8] btrfs: fix error paths when running delalloc
Date: Sun,  6 Dec 2026 19:43:23 +0000
Message-ID: <cover.1796517648.git.fdmanana@suse.com>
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

From: Filipe Manana <fdmanana@suse.com>

Fix some bugs in error paths when running delalloc plus a few optimizations.

Filipe Manana (8):
  btrfs: fix error path in nocow_one_range() that leads to inode block reserve leak
  btrfs: fix error path in cow_one_range() that leads to inode block reserve leak
  btrfs: fix error path in cow_file_range() that leads to inode block reserve leak
  btrfs: fix extent range cleanup on error in run_delalloc_nocow()
  btrfs: avoid iotree ops when not passing bits to extent_clear_unlock_delalloc()
  btrfs: avoid page cache walking with no page ops extent_clear_unlock_delalloc()
  btrfs: avoid page cache walking for single folio in extent_clear_unlock_delalloc()
  btrfs: free path earlier in run_delalloc_nocow()

 fs/btrfs/extent_io.c | 20 +++++++++++++---
 fs/btrfs/inode.c     | 55 +++++++++++++++++++++++++++++++++++++-------
 2 files changed, 64 insertions(+), 11 deletions(-)

-- 
2.53.0

