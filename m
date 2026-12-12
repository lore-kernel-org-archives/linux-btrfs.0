Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065311;
	b=d6XlBGbzn4joEa+DFwvpmhP0lfCdOOXhh0kQHXnJANiqfBOnNwwAYLXmv5KiSa05JOxV
	 x6pPK3phG1YN+dOBNEunbWkfABkJNWhHcjtt8O/GRQloEVpnGnzNqHsupPY7quPDj9O2v
	 HXoBNiGwTi3AistKErCXZP6etCueBlYibi5OphvetfNDBwfMgowYmX5RLWL60sSwJOdbE
	 iPWsNnGd9Mok3SRKgCZQuUpqVYYu1hToZjCcrfzXb7kBM550lxj1UXFpAKd4Arrquo66w
	 K7XIVdh9lAfLrZzgzW7rCjujzHmLayao/ypUI564oabqx/iDgVlIaSQ6bEjzJ2Vizkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065311;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pvQW3WpgRcS0Miqi8EqCDvJrGeJ1KCu5ciUVW/al8HM=;
	b=a6qewgfNWxnuN58sJgV6j64eJP7IxrXFB7NsTIVUQoyvBCKEOCR9mhtM5yaenb965I6i
	 MZOTkt9Djx7LHmOtoZ+ZUcAsuUsu8Lfr2s/zvLsqLe2cBh9/dk0mtRYL9jcy25U3OjM+G
	 7anYfJXtLCQ1Uy1yZMc4C+FzgfaHsyUs6oSOHN6zyFsUyVMj4TNIi9ET4E18PIwbYuR83
	 YxBU2mRpGi4UkWXhTfQGsaopuyvq/btadD64Hr+Vdkim17/Yo4pvrvXynhEaAvkeEzV90
	 LtTMzXYU8WexJIknX7abQX2fZv1fyD9v2z93QggHWA4t7M7Fvf2sGDSC1fPqoRFt5Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fNUyNZDk;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC2D606A698;
	Sat, 12 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC2D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fNUyNZDk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pv
	QW3WpgRcS0Miqi8EqCDvJrGeJ1KCu5ciUVW/al8HM=; b=fNUyNZDkJIR+snOSbE
	lTpAPL++M0wD+UNspQoroqoY3IKdDE7pbZXRViMhiQ/Xv6wUY8O0YpmJcTgoEmRt
	Hal5K/5P+4ZAuy0fDar5ECkiRf8lmkTFMIIxT6P8dq1fLQcY6tp7VyrraH3FZlJK
	DpWiXnPUg+wz2tnzisIxALCOc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F_xGCh1rgA9NNQ--.24548S3;
	Sat, 12 Dec 2026 16:48:07 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] btrfs: clear BTRFS_ORDERED_TRUNCATED on non-truncated split head
Date: Sat, 12 Dec 2026 16:48:05 +0800
Message-ID: <20261212084806.58876-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212084806.58876-1-zihengw03@163.com>
References: <20261212084806.58876-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3F_xGCh1rgA9NNQ--.24548S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar18Gr13KFW3KFW7Jr1xuFg_yoW8ZF1rpF
	WY9rWfKrn5Jwn7JrWUua4rtw4fWF1kCF4xCFn8trnxua95Xr17AryIyryFkay2grWxuFWj
	gr1DtFZFqF1kAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jHMKtUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7ge1BmsdCkdP-AAA3S

btrfs_split_ordered_extent() passes ordered->flags to
alloc_ordered_extent(), so the split-off head ordered extent inherits
BTRFS_ORDERED_TRUNCATED with new->truncated_len initialized to (u64)-1.

When ordered->truncated_len > len, the split-off head [file_offset,
file_offset + len) lies entirely before the truncation offset and is
not truncated, yet BTRFS_ORDERED_TRUNCATED was left set on new with
new->truncated_len still equal to (u64)-1.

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
Changes in v3:
- Clarify the commit message wording per Johannes Thumshirn. No code
  changes.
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

