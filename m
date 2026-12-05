Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455103;
	b=mHIpNM6Zp6CIn8wwXE5sdq5++FPHAJLLyVGfNDZDZbliIdk+D7vvMUsdEHNTpLmhgQyg
	 i+KCPpmKik9rkuV7wWIzgSgUMVnoPRUBrIOJKEF3KsoJrANj+CVq16vdGMwFjQRdGj6Pn
	 hD1bhZ302HsNNBQaJIAocoXVvM3IPWmpETUCFBiawoEhmybSWHTwxXBWHFbEU/jhc4lpy
	 04bDCWaJvDYMNj+sH1MX45B82JPjoALOFssIf7lNqEayIhP7lLj2oVOh8plp6eHzDAfQd
	 beUoY+EFME/2Hs1HNGLEY+msRpXpisvINtH2YyYGad12L3KtIdg5+WDBRansj+/G42w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455103;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Yl1uDhNoiYYesh3FNcEKGohzqKJwp3z4EenYvjTfhX4=;
	b=ITm6pQxHfP8y/1vimUe5Wjg9wyKOpqJ0zmgEiCN2QmHKOI+0VdUe2sKZ8ZZJ5btUP8WN
	 w+PIuvximT0DeLPuQAB3xHrArNkAQ8FZLuhur5AJMolRmZfJQOSCd9POeZHSugUihRxSA
	 FVR6Fp1vr1Au1JClm2VfcvPKK8MNZ23ene+LYw97RRT5/GT5tXBkpJBb9N/nYraLXXCTn
	 gyTOP7RMoBKmrj4Mc/lPhzzz0adz7XL34LcrM6/HTjQrwc7aPNVsHeVAAxKL2ESV+kJJq
	 pY4FRCK/Uae5am5ZQ48GflkURZNG2uVBQLjrn8ejX5bk0tNxtCyWYplmlIqrN/jyeUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S1Zt7Ojt;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C1C606A322;
	Sat,  5 Dec 2026 07:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C1C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S1Zt7Ojt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Yl
	1uDhNoiYYesh3FNcEKGohzqKJwp3z4EenYvjTfhX4=; b=S1Zt7Ojttl4zs1wq3R
	sf7EguF2N9U9hsTG3D0wsgVdk4wAhECtGN1KuNYmWD3CdBqH3c0oRgYgFz3iLRJq
	qteL7Dwi8Pz3aH2565d+xFgnC2nfAb5rVoMIcFqNVl6dmkHgSppzOAz+6+UOz122
	ikjYDlKHN3TVE9bgkgL7oamac=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnL4CiuhNrAmjbMg--.46486S2;
	Sat, 05 Dec 2026 15:17:55 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Christoph Hellwig <hch@lst.de>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] btrfs: clear BTRFS_ORDERED_TRUNCATED on non-truncated split head
Date: Sat,  5 Dec 2026 15:17:29 +0800
Message-ID: <20261205071730.77541-2-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205071730.77541-1-zihengw03@163.com>
References: <e7b96c5c-aeef-4168-9dfa-a912326706cf@wdc.com>
 <20261205071730.77541-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnL4CiuhNrAmjbMg--.46486S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFW7JrWkZrW7CF1UJrWfGrg_yoW8CF1DpF
	WY9rWfKrn5Xw1kJrWUua4rtw4fWFn7GF4xAFn8trnxua93Xr17Ar92yr1F93y2qrW8uFWj
	gr1qqrZFqF1kAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j9Ma8UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QN2xmsTuqPiowAA3+

btrfs_split_ordered_extent() passes ordered->flags to
alloc_ordered_extent(), so the split-off head ordered extent inherits
BTRFS_ORDERED_TRUNCATED with new->truncated_len initialized to (u64)-1.

When ordered->truncated_len > len, the split-off head [file_offset,
file_offset + len) is completely before the truncation offset, yet
BTRFS_ORDERED_TRUNCATED was left set on new with new->truncated_len
still equal to (u64)-1.

When ordered->truncated_len == len, the else branch set
new->truncated_len = len while keeping BTRFS_ORDERED_TRUNCATED set.
btrfs_finish_one_ordered(new) then computed unwritten_start =
start + len = end + 1 > end and hit WARN_ON(end < start) in
btrfs_drop_extent_map_range().

Clear BTRFS_ORDERED_TRUNCATED on new and subtract len from
ordered->truncated_len whenever ordered->truncated_len >= len, so only
a genuinely truncated split head keeps BTRFS_ORDERED_TRUNCATED set.

Found while testing a zoned partial-truncation reproducer in QEMU+KASAN.

Fixes: 52b1fdca23ac ("btrfs: handle completed ordered extents in btrfs_split_ordered_extent")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/btrfs/ordered-data.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/ordered-data.c b/fs/btrfs/ordered-data.c
index df74c75d6..1df12fee7 100644
--- a/fs/btrfs/ordered-data.c
+++ b/fs/btrfs/ordered-data.c
@@ -1309,7 +1309,8 @@ struct btrfs_ordered_extent *btrfs_split_ordered_extent(
 	}
 
 	if (test_bit(BTRFS_ORDERED_TRUNCATED, &ordered->flags)) {
-		if (ordered->truncated_len > len) {
+		if (ordered->truncated_len >= len) {
+			clear_bit(BTRFS_ORDERED_TRUNCATED, &new->flags);
 			ordered->truncated_len -= len;
 		} else {
 			new->truncated_len = ordered->truncated_len;
-- 
2.43.0

