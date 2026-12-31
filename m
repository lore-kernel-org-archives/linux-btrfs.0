Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712059;
	b=1nWW62qYxWndHRRokIiczCojGo3oDczVd4VjwQCQwNQRcISd30YKjqoXw4ztbAtpEk8m
	 JTzPhyPIjwBVDomCQHS+OR6m1ncTbe9kiXDIZ+B2vmrdBdbzq5cQWNq1+Jo90jljSMZmc
	 JEDNwU1aJmapDRqLHKdxnZyIZo8of2vpMD5jrYqqUybnLIC84diwCrFZaaiopUMfwAsci
	 nEV2f8E2l/6aKS3m52qe0FyTGpkT4Pcqa8u/2b8BxB6tbLEKxRIIaDOS9z7Ff705lPNaJ
	 KqdZg0t33LgmwH6ZBWnQSZfpLgf82xve0nWYBB6Gzryn1OQLnQpXZ0nLytflQUMEWKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+wn4krdcPWJcLHoVhmvnXoGT3eTVhaWEY4w+0FZ1bhw=;
	b=mRFuOlNVdvGeYIFpi6m1q66rOja2fyV9EnA5nvPm83wsXYQnU+oJCPzr2wOorhNMrG1U
	 j6QCXlfBBxTgcffmIzcwO1lx1WSXQnHT4hZThPv4nODYjiqbZvpESRjZZSg4LxLF3p+Sn
	 MJ4TRmqsMbqKCpBI5jKwiN2BMHyREYBu27V+d3oPzHqqpikyNIx7IPwvwDy79fXvviEh2
	 T9dju0TnHGODBRjefU1AYqX5Mn5D/64ELeSgOb0dOGcSn7BbNzhH47H1lMI1nlrFwrVhc
	 x5x0VDWfzrgXFDN+M3Tqi4nyUyqTampV3D8Qbs5TBpv38xRG9wo/0kvJ0FLaKNL3g7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BSxmTp/q";
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC184606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC184606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSxmTp/q
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-7576cea030fso1698825eaf.1
        for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 02:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712058; x=1799316858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wn4krdcPWJcLHoVhmvnXoGT3eTVhaWEY4w+0FZ1bhw=;
        b=BSxmTp/qwiWgeLUzq3RdeyDwpc5f7zBesEAwJffiHWYhnFWulGmMkwp0I4vR5OsWGY
         aW2waHn4IfaQHQOHj9ePRG1TxD/Trm6cSDYNV2e9DzTaN05LDOUc6oF8jmwIOX750/yX
         e4RDGMQ6Pv6cV4MtEVJKMmL93tMucA8ds+RbC/21kG1yV3T/6OT3F9dB8VbomWnx+jgI
         muPbmHYzJkMAUOVDHHiLV4MGkqWei7Gtdn9KdhKtkzHBPg9wPz0eFI8Qxa4m2Wpghc/Y
         Vgd9yxV5El4k5Lz3RwkDLf1yCBw42gPyr+ddxq5OIaM8NsuXjMTTENt1dxADyg5Ilo8a
         Q56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712058; x=1799316858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wn4krdcPWJcLHoVhmvnXoGT3eTVhaWEY4w+0FZ1bhw=;
        b=lpvkZFJ5Phj8BMZjS57KcqmtogUfzY4nClqAk1+j1nVewrB5mI6aMkr03y33iAf/F6
         2Xg3tvfsxnkEzaQ7kkwj0pucCo3LG8WUX6ljFlKlox3nMq0xBoWWeu/BoQ6IALkfDftP
         jhUL/HuzBr/cC0pJEYWgcz1TkbvcUZ9/o6NQr5o8BZLmnlIQL8RggmXpThk1Y1mYLmw2
         dVMBUf/EH96KXiYLLN9Dsx/ofQQt0wrfomFhIiEBufP/Lb50u4H63cwIrQpjuD86mYbd
         qzAq8Lu8a4MZb+OP4NO7wpu7cdkjcheLmY0acaiSYkNz5Xz39UldRaPmKuFyi0ctpu8U
         h0qQ==
X-Gm-Message-State: AB4q+uHZ2xu5o9X/V50IknHHcF3hIDBS2yAY/Ey0pJ5UbPJSmxfXmBPx
	GJ6w/NpYapdZgQMiPrXIeufn8z8iZWn2V4IzplK5YhLNFUWuff2jNaYaNWkvgmeGMSOgIg==
X-Gm-Gg: AZFdTZeq5NCBkVLH1yysHfY2m2iQK3UJw2uuFIFESfLjgQ5ELEU2rmYqw+qKsWd/h24
	hEJcFB5IAzEXzx3VXfVYvnQ6sB0uHdl/lhlTECAKAT0oFz1rtiyWA/cF9KZArZebU1WYDrPkYny
	LI+NJmQaWojpfVV+pPkXX5WcAtVQCcHMqM/csGKA8/sG/Og6nbaJw5ZjF31a08GQq4RyEkkL08J
	nPzNJzY10Y5AzZwVvg07yu0x04uadgAifX+PiOIxMzpMpfjgdLbSaPalpYpq2+eFz0EAu/kDMYP
	czldxEIFDQENYy9/qbyjF1mx9o3jScEUKffOpa6kmcSvyXewTYeb0h6ya/iBIAVO/uIFXDiSVKO
	CncB45b/eynF89xsUSlzclXR3oazYsfiKl43zplCtGnZI4Qtn1/bCVzF5vGQ7iznjRjRgL7OYhV
	9YDaWKP/B2mFtToqPTdDkHnGRdKlqtiLf2s0d9Ayu9surZ1oqWXOM+9PmMa9dxgLwASGkWJZw5M
	6FEUTfMaMIWG+O1V6YijTQ40YhlAt4hQ9beA2+ddfuMFRWsb77WxTePeyVg3xkmOHt4BfiCe3Ly
	7KbB3dIvEEKg5hTYK8se/NAru07ZatEl3R1XiON7JBMU25ALfkBF6+pVarX8mzdz7rafC6Ee4if
	UCjJzWAEE01Rb3IgNYIH24wDK6+htCQ4a2KQ=
X-Received: by 2002:a05:6820:4cc5:b0:702:dd8d:316e with SMTP id 006d021491bc7-73ac3e11fcbmr23617508eaf.25.1798712057794;
        Thu, 31 Dec 2026 02:14:17 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm27603264eaf.6.2026.12.31.02.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:17 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	boris@bur.io,
	hch@lst.de,
	josef@toxicpanda.com,
	illofspeed@gmail.com,
	mc@raidlab.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] btrfs: zoned: do not reset a block group with unwritten tree blocks
Date: Thu, 31 Dec 2026 10:13:30 +0000
Message-ID: <20261231101330.3556192-4-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
References: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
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

On a zoned filesystem that is nearly full, files can be lost although their
fsync succeeded. After a power cut the mount fails:

  bad tree block start, mirror 1 want 645955584 have 0
  failed to read log tree with error: -EIO
  open_ctree failed: -EIO

btrfs_reset_unused_block_groups() resets the zones of an unused metadata
block group and allocates from its beginning again. Freed blocks of a log
tree can still be dirty and not written at that point. When they are written
later, they move the write pointer past the allocated space. The next blocks
of the log are then behind it and are skipped, but the super block points to
them.

Drop the freed blocks before the reset, like for a relocated block group. Hold
fs_info->zoned_meta_io_lock from the choice of the block group to the end of
the reset, so that nobody starts to write one of its blocks and no relocation
removes it meanwhile. Dropping them also waits for the writes that are still
in flight, which must not reach the zones after the reset.

Skipping the block group instead, like btrfs_delete_unused_bgs() does since
commit 306180142046 ("btrfs: zoned: do not remove unwritten non-data block
group"), is not enough here. Nothing writes the freed blocks when the space is
needed, so the block group could not be used again and the filesystem would be
full earlier.

Fsyncs of small files are enough to reset such a block group. To lose the
log, the writer of the old blocks also has to stop in the middle of them. A
test change made it pause there, then a power cut was simulated. The log was
lost in 5 of 16 runs, and in 0 of 16 with this series. With only the two
previous patches the fsync commits the transaction instead: the same state was
reached in 2 of 16 runs, and no log was lost. Unpatched 7.3.9, 7.2.15 and
6.18.71 lost it in 6 of 8, 7 of 20 and 15 of 24 runs.

The disk is not full earlier than before. Small files with an fsync each,
until the first error, 768M disk with 4M zones, 20 runs each: median 5392
files before and 5308 after.

Fixes: 453a73c3069a ("btrfs: zoned: reclaim unused zone by zone resetting")
CC: stable@vger.kernel.org # 6.14+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2: Drop the freed blocks instead of skipping the block group (Sashiko). With
v1 the disk was full after a median of 2931 files, without the series after 5274
(other runs than in the message).

"[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and
unmount" from Miroslav Cimerman changes the condition that chooses the block
group. Both are needed, git am -3 merges them.
https://lore.kernel.org/linux-btrfs/20261221032424.399036-3-mc@raidlab.org/

 fs/btrfs/zoned.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index ac2ddf3d1673c..a0a063fa95dce 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3301,12 +3301,21 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 {
 	struct btrfs_fs_info *fs_info = space_info->fs_info;
 	const sector_t zone_size_sectors = fs_info->zone_size >> SECTOR_SHIFT;
+	const bool is_data = (space_info->flags & BTRFS_BLOCK_GROUP_DATA);
 	LIST_HEAD(retry_list);
 	int ret = 0;
 
 	if (!btrfs_is_zoned(fs_info))
 		return 0;
 
+	/*
+	 * Keep writers of tree blocks away until the zones are reset. Take the
+	 * lock before a block group is chosen: a relocation could remove it while
+	 * we wait.
+	 */
+	if (!is_data)
+		btrfs_zoned_meta_io_lock(fs_info);
+
 	while (num_bytes > 0) {
 		struct btrfs_chunk_map *map;
 		struct btrfs_block_group *bg = NULL;
@@ -3356,6 +3365,14 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 		 * this block group read-only.
 		 */
 
+		/*
+		 * Freed blocks of a log tree may not be written yet. They must not
+		 * end up in the zones after the reset.
+		 */
+		ret = btrfs_zoned_drop_freed_metadata(bg);
+		if (unlikely(ret))
+			goto requeue;
+
 		down_read(&fs_info->dev_replace.rwsem);
 		map = bg->physical_map;
 		for (int i = 0; i < map->num_stripes; i++) {
@@ -3430,6 +3447,8 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 		list_splice_tail(&retry_list, &fs_info->unused_bgs);
 		spin_unlock(&fs_info->unused_bgs_lock);
 	}
+	if (!is_data)
+		btrfs_zoned_meta_io_unlock(fs_info);
 
 	return ret;
 }
-- 
2.56.1

