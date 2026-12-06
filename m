Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588945;
	b=0XMaFBkAKLxuoocdxnwrCIbUNRcvMe8yF8ONvFSXjt+R1wam2T+72s2eRHqMfASQfVPf
	 +cTJKq/dI2DRih5Hn7k4yoB5dU3dNsuD5TNhV+u58NYaYjLUX7ZiTJA8sBDiFEixS+ZQo
	 fzGid/9xodm+kqpsHEM1sQj66ZEs2L7EabMMkIwHPSBDje4pv8O/uih8kaGBFaBs+xXGd
	 gH2Wdw2uYIzrLDmZ2GYcPnm3vf5WzHfbprHXIBdkKLG16uu2Lmc6RfG7omSCg4ONoIiz+
	 Lj3twETHML4aXBMnI1dT6kkuFyUllGPjLKl1bVgc4vqVM5syRAE4B5mZQFQYEnFp2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588945;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i1SEv1veZWV95Ifsa5HluYIEpCOytO3bAEmcoiTjFAY=;
	b=zceGdeZoLPkMi71By2BTnXCncW/yXNTTsu4Xz5ar3XKEDdhYNT1ALdrvVAS6zC33pdcz
	 PWHTwvQaT9lRw/KviJG6N/3mmBVEIksHvfxKu/dvBfAOJi5BIRWhN96RFV7zlR0BOpVD0
	 rsb4fMzpa1kRXcUErvMRnWrqyqsgnYliDFQDF5QejDpK9nfgzFlug03w+xIJvP9WZ5PNj
	 h0zuhUx7jYZrZi+pU2kX4izxLeVJzfbKEtuc719gSetyvz70ujInA3qKaGjqLf5cCt3CN
	 J9RkgJw2milBU9z4WcKkF+IHKB0DrzINsnM7vOSVIP13IQJA4iQifE3LYQTPC72CHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhrM1128;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19A7606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhrM1128
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91B71F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588945;
	bh=i1SEv1veZWV95Ifsa5HluYIEpCOytO3bAEmcoiTjFAY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=JhrM1128I5vyfD5UzUM+EcaUvJX5PtULj56PTsYDLwmBU5wB9+zCt9Veudj/Yir4c
	 OTEV8tP//lBmUeGITjQI7Mb+vcdIsamwEPKy/p80ilv52N70RIY/uZvRRau03zX8zf
	 s5lP7iiX48ds22j4UBNsj6l16wIY/8UttC/eV1pKaPsbk+j1YJsW7UIIWrp2RY38Hz
	 DVIdiwNenyjU5xpizJ35hJboMxJHRILtXK+A5ZXJIRuihhCeVIA3WrQfGPBpeMA53G
	 I8rUglGt/bjLTO53CNX9OJBntzlo1ZN0Q/1+6Kn0DR+M89Z/eYQ10IZPUmJPqbl0lb
	 A4mNb6GeS16Lw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/7] btrfs: fix error paths when running delalloc
Date: Sun,  6 Dec 2026 20:28:55 +0000
Message-ID: <cover.1796588594.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796517648.git.fdmanana@suse.com>
References: <cover.1796517648.git.fdmanana@suse.com>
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

V2: Address Sashiko review points, remove one of the patches, as it's made
    obsolete by one of the previous.

Filipe Manana (7):
  btrfs: fix error path in nocow_one_range() that leads to inode block reserve leak
  btrfs: fix error path in cow_one_range() that leads to inode block reserve leak
  btrfs: fix extent range cleanup on error in run_delalloc_nocow()
  btrfs: avoid iotree ops when not passing bits to extent_clear_unlock_delalloc()
  btrfs: avoid page cache walking with no page ops extent_clear_unlock_delalloc()
  btrfs: avoid page cache walking for single folio in extent_clear_unlock_delalloc()
  btrfs: free path earlier in run_delalloc_nocow()

 fs/btrfs/extent_io.c | 20 ++++++++++++++---
 fs/btrfs/inode.c     | 53 +++++++++++++++++++++++++++++++++++---------
 2 files changed, 60 insertions(+), 13 deletions(-)

-- 
2.53.0

