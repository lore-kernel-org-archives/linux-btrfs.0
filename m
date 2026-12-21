Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823479;
	b=bVy46DXj6ZXD6Zr6EyfgVHV56nvCczAySjKEHwV9XF52z2+QNi9lsPoVQEZlI0w+1g6e
	 JyrAmoPaL9VZsN3ofIAcNFtzDWi8nXD32RPayiUrIUV9jdEohH02S/hMt+aGnmOybBDiG
	 0BI2hFTizJHKALBufalCZiTFyk3ZJ/dNv0QBPpQXTmQJDAM/83qoaczjYOq+GZD2MyaE3
	 Upmo98HUPidJnso9ZWUO82em5TjjNOv2YEjno03eba+2N/Jl9UerzqcI0d4NrLVH4HqvQ
	 foOjZgm/bwvEdWOIWsJ9QSZsajBgYOEyHZcmW73Qu7DLIT0d6+XxILyultdPUoJHWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823479;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+nnzeLdcj1zmMmB3t6uKokJAOZJow0npJ6eROEZtp+I=;
	b=WQKXSFRk+iiy8JAKXqVGyFEfw93F5793fCiAs8yyvBsuU5ubquxP/BRPPZFweja0UH20
	 VSBWbiZFnY4DrYkd06FtiYYmA2RxThgTYVJTc1eGWVkGv7nmkcxFWnyIqjEsv8aIN15oi
	 Vt6mAUn+kB8fYt/O7oHVjwf524z4iJkhAk8Wozp7LkZTWQcaETKmx97tGCWXtCvZYFWWL
	 KuHhGa384Ch24d/OAbujRbVKsYyGY/+IVWqnNzSpt9Y57FhuT7uvC6UkB6gWXKzq+YePR
	 uitCIw9e7klVIlD3Y7yc2s/DhiV+5m6D0iOnUbuLBNixY3KixNJ9xqCDgTL8g5jf6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="sYOc/icp";
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5763F606A332
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 03:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5763F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=sYOc/icp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797823475; x=1798082675;
	bh=+nnzeLdcj1zmMmB3t6uKokJAOZJow0npJ6eROEZtp+I=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=sYOc/icpayQSPuJs/v54xJX8gut9Iz9o7hCQ/mBmPjrNJ1/dgTlo02AIQuATv+Fp8
	 /BiImnZ0L2HjkyMDXct1cbxppgqVhZmRarmpCjrVoXJuDAK/GXYF0P79jVvqw91Cg1
	 auVW8pPPtNLQnOqr5nwB9HaFLljuzy9KuvZPK6ecW8EQRwSFonp16Sg1y0wpadcLJx
	 mXdXtBoZZnNLveIkDqiFTfmDBkH0eLXFqt28sgo6HNu5tOj0VGFgh0DQT1MPvdJLjf
	 QjodErIXwZos0AL8YV27iyfHLzUCpyqk9n1iccfGrtt5vRz7E9o0GCYY5doh8npJZm
	 SeZ/roi/c5bcg==
X-Pm-Submission-Id: 4jt3XJ3hQrz2ScQJ
From: Miroslav Cimerman <mc@raidlab.org>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v4 0/3] btrfs: zoned: unwritten copies of mirrored data writes
Date: Mon, 21 Dec 2026 03:24:21 +0000
Message-ID: <20261221032424.399036-1-mc@raidlab.org>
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

On a zoned filesystem, a mirrored data write can lose a copy, or fail,
without any problem on the devices. The bugs fixed by 1/3 and 3/3 need
writes to one zone to arrive out of allocation order, which parallel
writers do.

1/3: since 7.0, every copy but the last is a regular write. A regular
write that arrives before an earlier one fails.

2/3: since 5.19, unmount does not wait for the work that finishes the
zones of a full metadata block group. 3/3 uses that work for data too.

3/3: since 6.7, with the raid stripe tree, the zones of a block group
are finished when the extent at its end completes. Zone append writes of
other extents that are still queued then fail.

Changes in v4:
- 1/3: unchanged. Rebased over "btrfs: keep the blkcg association of
  mirrored write clones" in for-next.
- 2/3: wait for the work of a block group before the block group is
  removed, in btrfs_zone_finish_relocated() and
  btrfs_delete_unused_bgs(), instead of in btrfs_remove_block_group().
  The wait no longer holds a transaction handle (Sashiko on v3 [1]). The
  check in btrfs_reset_unused_block_groups() moved here from 3/3,
  because the metadata work needs it too. Dropped the Reviewed-by from
  Johannes.
- 3/3: read ro and alloc_offset under the lock in the assertion
  (Sashiko on v3 [1]). Kept the Reviewed-by from Johannes.
- Rebased on for-next. It has the alloc_offset fix that 3/3 relies on
  [2]. It also has 75f0c405a462 ("btrfs: zoned: serialize zone
  finishing per block group"), which closes the relocation race that
  Sashiko found in v3 2/3. The wait in 2/3 closes it too on trees
  without that commit.

Changes in v3:
- 1/3: unchanged.
- 2/3: also wait in btrfs_remove_block_group(). A block group removed
  before unmount is no longer in the tree that unmount walks (Sashiko
  on v2 [3]). Reviewed-by from Johannes.
- 3/3: split the assertion into ASSERT()s with messages, and assert that
  delalloc_bytes does not underflow (Johannes). The data relocation
  block group on RAID0/RAID10 has an older problem of its own
  (Sashiko). I will send a fix.
- Rebased on for-next.

Changes in v2:
- 1/3: Reviewed-by from Johannes. Stable tag 6.18+: the fixed commit
  is in 6.18.y too. Rebased on for-next.
- 2/3: new.
- 3/3: no new field in btrfs_block_group (Johannes). zone_finish_work
  finishes the zones once every extent that zone append writes to the
  block group is written or freed. Rebased on for-next.

Tested on for-next 25ded2c60db9 with btrfs-progs 7.3, on RAID1 with the
raid stripe tree and 8 active zones per device. Without the series, 8
direct writers hit zone append errors in 3 of 3 runs, and 16 buffered
writers hit write errors in 2 of 2 runs. With the series, 25 runs of
direct, buffered and compressed writers showed no failed write and no
assertion. The compressed runs read every file back intact.

With a test-only delay in the work, unmount waited for every work in 6
of 6 runs. An unmount right after a balance of the block group hit a
use-after-free in 3 of 3 metadata runs without the series, and in none
of 6 runs with it. Lockdep reported nothing in 12 runs.

Found by an LLM while testing a fix on zoned RAID1. The analysis, the
fixes and the tests were done with the help of an LLM. I reviewed
everything.

[1] v3: https://lore.kernel.org/linux-btrfs/20261204185957.313982-1-mc@raidlab.org/
[2] https://lore.kernel.org/linux-btrfs/20261130163800.175298-1-mc@raidlab.org/
[3] v2: https://lore.kernel.org/linux-btrfs/20261129235226.459661-1-mc@raidlab.org/

Miroslav Cimerman (3):
  btrfs: zoned: use zone append for every copy of a mirrored write
  btrfs: zoned: wait for zone finish works at removal and unmount
  btrfs: zoned: finish raid stripe tree zones once all data is written

 fs/btrfs/bio.c         |  1 +
 fs/btrfs/block-group.c | 32 ++++++++++++--
 fs/btrfs/disk-io.c     |  7 +++
 fs/btrfs/inode.c       |  6 +++
 fs/btrfs/zoned.c       | 97 +++++++++++++++++++++++++++++++++++++++---
 fs/btrfs/zoned.h       |  6 +++
 6 files changed, 140 insertions(+), 9 deletions(-)


base-commit: 25ded2c60db9cd2ec50c505c0d6700b51deb2690
-- 
2.53.0

