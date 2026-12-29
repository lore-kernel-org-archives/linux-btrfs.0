Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533512;
	b=4VD6hzftzxiuYuplzCSLiWjPJUn5lut2iAszJDHNK1WpBERaesq2N4Gw3u5omDO9Wdab
	 5Pn3HEIjmRC2iXeg1cPbCXXcd/VQHLFoCzuAgD2nSt24N4DNHoojh6GUJLCIGIcIVb5Jm
	 ZgloOWFwl6AsY6kInCIFWpeAux+LWc3PfM+4at9pEpKTfQJSpsJBxdkn7/L47SFecVcMa
	 dmEDDUKhjrkGLcNK33rE4FlfoNRxo7V/j9mWlLuLMSHQ4GzVQoPhvU0msLehjjoj6/ovC
	 KwSCtMdK5TDlhz9d0GTRyF13/U0VN5malHriWEiKQmSwj5whCN8OTr18dOXxo1uc45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v52DALIpfuekf6Uwl0xKw6pnV3XyZKmY8j7pzSRjHHo=;
	b=X10GwROHEJNDlrIxCiYhucU5HgHRj7yyNHIdH1CTSmU7HNJHqN5MzLqA4RDi4GG3p1yY
	 g41CajiHUnRNJM8+B/29b/OHf5r7Gx3h8KywHizz2fCU7NFegPCsxvQ5Ek60waB66+cF0
	 AYKvk121UFuxQUWlA75PmiiWRs6MvdVwlc5k5fH81knwaYSfLjtdknLj8RbFHV8nFm+5i
	 02XCrdYBwcRp/Cj7cExWXeAynGd7s4Ym7jma3lOkxdzrS2IAAkPJl1o5jN5TR1Ypi2ZoK
	 IXMhBulRPeZ3lj+wTxdSXnI7gRX9xBaLzvAsjfJ4UKxDye9P0phlYuFyT/K52WGURdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XA1KRUgp;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4C2606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 08:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XA1KRUgp
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5825011c88.1
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 00:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533512; x=1799138312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v52DALIpfuekf6Uwl0xKw6pnV3XyZKmY8j7pzSRjHHo=;
        b=XA1KRUgpd1DgxtOq5Uqxl8FMS++ho/tacBLZDLK8KlIlAXKuVncPi8tBamXZFPtV5Z
         c0aaY+jesRVczlXwsjR5MhHSkOdAA9fgo1mvdMkjLg87VAxquBkpRQaUN3qqxPk9gFpk
         Jzt/o8jQGM5WHxnHH+6nO8OwI0NhFoAqx9ShR2BRgDn92XIB3pvajpf137mzYj0kAPqa
         LpYk+3ydwEbKFbypN5Jqwg4G3XrBz8bgw5PG4TqfIvtWaJkwrHl3UI/42TPOS+SePCI7
         bR0mdSCW1SRiVh7mr3qNfGm9GTOBeMkvqi+UIucULPXa7j0XcTqi223P1EPlcVq0czdL
         dIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533512; x=1799138312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v52DALIpfuekf6Uwl0xKw6pnV3XyZKmY8j7pzSRjHHo=;
        b=OhE61ftT3gIyOqVKRJpMKSHJjGtSW5t+ELElOszV7Ra2heOJUCBVH/6b4Y782Uv0rW
         Ns3eCmaGW9ZKv5RN4sTUXxCola7UcoHvCtuXMAUXlFcpJtpASV5DvIJUhotyARwvhQcB
         r/Y7CdME4LkKWbef0k6jt9WaCgtK+WxQonqoq4egKZDWIoopI5uK6qk+bL1sW4TDi1ul
         vBm0kKYmTcZkAOeWDAa3xS6g3Mk+sSAYdH4f1i5kJ7wedqg+ZMbtHeBYM6uUeuLt6yNa
         4v1bsQDyH6rp6Xw/1ooPHfoetboymVJnkjn/0+Fey0mMpiYzC6ZeZYHbaiHKKTCarf3m
         EX4Q==
X-Gm-Message-State: AB4q+uHw0lhno6pUkPeFc3qq92rLl/iI8dKp7DnEhhC+w3HRFarZkpYP
	1cBEGAgdPmZz07jhDVnwdAqyOECU8WVC+BW1CCiz+7ZIgFMdE/SuropFIbp61VxV
X-Gm-Gg: AZFdTZdZkm7YVsdZ1GzH7NGq98d2TDDdU1pH5MZixDhQFQ8uqvSrdiKudBNbXgKISyH
	rsnKbgIDGxywxXkt/prkis/fopJ88LAoHCsPpaSmxzbZ9mzTqsS8WGp8wqpD2caUkkSZQQbJGQ6
	lr8q2/2d8dE/1oUHE6Ye+dGPOrg0luxg6i+Tq7Mpd8ow4XmSPGPcpotKBiRdgryzsVmftTTGDPP
	Hi2KK9A6cPRB+y3+T61csIklnyeu9cSXEAaiBNU3NOfE8qtOCN3ztUiyisVCquVxqG/dztkVsxo
	HR47Od70Y+oRNMjBtkHI3J5fcxLenQdear+Y4XO2wMtd9Ahm+wqBy62tcA9cHvxgMtOTITuqgCO
	Pw339eIzGcs6AZQC0cBflBOQxZPBDZ2UxDZuT0ai4Mof9bahFUJ0dRB5UwlB2xNzG/l3Ezdm7dR
	ixwcWkcQyY4ouUbe2Kgn9REN24gYYNsYHjiUfVUf8wMJncLrbM9XhOEnA89DGomnaVbX8KKgqhT
	zbT0RxANCrvxGEkm8WXI1P3CH2+XhZjj6nHsz1x5hNUNCeXqRNjFagBogmtI/za3gpZDYKMLt5+
	j2NznZsE1nMaWNdvd0XqfvHDtXboZY8257i62Prt/+coUWyOdXwQ7XKgMQ==
X-Received: by 2002:a05:701a:cc19:10b0:1c5:d0d1:4e0b with SMTP id a92af1059eb24-1c9bbc5ba08mr22211733c88.14.1798533511276;
        Tue, 29 Dec 2026 00:38:31 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15f8c8a84sm101963371c88.11.2026.12.29.00.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:38:30 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH] btrfs: serialize trimming reservations with relocation
Date: Tue, 29 Dec 2026 13:38:24 +0500
Message-ID: <20261229083824.1093254-1-umer.saleem.lke@gmail.com>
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

do_trimming() reserves the trimmed range in block_group->reserved and
space_info->bytes_reserved when the block group is not read-only, then
drops all locks and calls btrfs_discard_extent() while that reservation
is still held. Unlike extent allocations, it does not hold
space_info->groups_sem for the read-only check and does not count the
reservation in block_group->reservations.

btrfs_relocate_block_group() sets the block group read-only and waits
with btrfs_wait_block_group_reservations(), which only waits for
allocations that went through the groups_sem protocol, and skips
non-data block groups entirely. A trim that reserved just before the
block group went read-only is therefore not waited for, and
do_nonremap_reloc() can reach WARN_ON(rc->block_group->reserved > 0).
The same gap exists in btrfs_delete_unused_bgs() and
btrfs_reclaim_block_group(), where trim can reserve after their used
check but before inc_block_group_ro().

Take the reservation under the groups_sem read lock and count it in
block_group->reservations, as extent allocations do. Release groups_sem
right after reserving, and drop the block group reservation only once
the trimmed range is added back and the reserved/read-only accounting is
updated. Wait for block group reservations on metadata block groups as
well, since trimming can hold one there too. To keep the metadata
reservation counter accurate, only drop the reservation explicitly in
move_existing_remap() and do_remap_reloc_trans() when allocating for
data block groups, as btrfs_reserve_extent() already drops it for
metadata.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261227130142.1151202-1-cucdylandeng@gmail.com/
Fixes: 7fe1e6415026 ("Btrfs: rewrite btrfs_trim_block_group()")
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/block-group.c      | 50 ++++++++++++++++++++++++++-----------
 fs/btrfs/block-group.h      |  7 ++++++
 fs/btrfs/extent-tree.c      |  6 -----
 fs/btrfs/free-space-cache.c | 10 ++++++++
 fs/btrfs/relocation.c       |  7 ++++--
 5 files changed, 57 insertions(+), 23 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f0..c5eb5b03c8fb 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -403,6 +403,17 @@ void btrfs_wait_nocow_writers(struct btrfs_block_group *bg)
 	wait_var_event(&bg->nocow_writers, !atomic_read(&bg->nocow_writers));
 }
 
+void btrfs_inc_block_group_reservations(struct btrfs_block_group *bg)
+{
+	atomic_inc(&bg->reservations);
+}
+
+void btrfs_dec_block_group_reservations_bg(struct btrfs_block_group *bg)
+{
+	if (atomic_dec_and_test(&bg->reservations))
+		wake_up_var(&bg->reservations);
+}
+
 void btrfs_dec_block_group_reservations(struct btrfs_fs_info *fs_info,
 					const u64 start)
 {
@@ -410,8 +421,7 @@ void btrfs_dec_block_group_reservations(struct btrfs_fs_info *fs_info,
 
 	bg = btrfs_lookup_block_group(fs_info, start);
 	ASSERT(bg);
-	if (atomic_dec_and_test(&bg->reservations))
-		wake_up_var(&bg->reservations);
+	btrfs_dec_block_group_reservations_bg(bg);
 	btrfs_put_block_group(bg);
 }
 
@@ -421,22 +431,32 @@ void btrfs_wait_block_group_reservations(struct btrfs_block_group *bg)
 
 	ASSERT(bg->ro);
 
-	if (!(bg->flags & BTRFS_BLOCK_GROUP_DATA))
-		return;
+	if (bg->flags & BTRFS_BLOCK_GROUP_DATA) {
+		/*
+		 * Our block group is read only but before we set it to read only,
+		 * some task might have had allocated an extent from it already, but it
+		 * has not yet created a respective ordered extent (and added it to a
+		 * root's list of ordered extents).
+		 * Therefore wait for any task currently allocating extents, since the
+		 * block group's reservations counter is incremented while a read lock
+		 * on the groups' semaphore is held and decremented after releasing
+		 * the read access on that semaphore and creating the ordered extent.
+		 *
+		 * The barrier is only needed for data block groups: data
+		 * reservations are held past the groups_sem read lock until the
+		 * ordered extent is created. Metadata allocations drop their
+		 * reservation immediately, while trimming increments it under the
+		 * block group lock together with the read-only check.
+		 */
+		down_write(&space_info->groups_sem);
+		up_write(&space_info->groups_sem);
+	}
 
 	/*
-	 * Our block group is read only but before we set it to read only,
-	 * some task might have had allocated an extent from it already, but it
-	 * has not yet created a respective ordered extent (and added it to a
-	 * root's list of ordered extents).
-	 * Therefore wait for any task currently allocating extents, since the
-	 * block group's reservations counter is incremented while a read lock
-	 * on the groups' semaphore is held and decremented after releasing
-	 * the read access on that semaphore and creating the ordered extent.
+	 * Also wait for trimming reservations, which are held across the discard
+	 * and the free space accounting for all block group types, see
+	 * do_trimming().
 	 */
-	down_write(&space_info->groups_sem);
-	up_write(&space_info->groups_sem);
-
 	wait_var_event(&bg->reservations, !atomic_read(&bg->reservations));
 }
 
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index c3c67b609b69..3854973d0949 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -230,6 +230,11 @@ struct btrfs_block_group {
 	 * root's list of ordered extents) or immediately after the allocation
 	 * if it's a metadata extent or fallocate extent (for these cases we
 	 * don't create ordered extents).
+	 *
+	 * Also incremented by do_trimming() while holding a read lock on the
+	 * space_info's groups_sem semaphore, and decremented after the trimmed
+	 * range is added back to the free space cache and the reservation is
+	 * released, for both data and metadata block groups.
 	 */
 	atomic_t reservations;
 
@@ -322,6 +327,8 @@ struct btrfs_block_group *btrfs_next_block_group(
 		struct btrfs_block_group *cache);
 void btrfs_get_block_group(struct btrfs_block_group *cache);
 void btrfs_put_block_group(struct btrfs_block_group *cache);
+void btrfs_inc_block_group_reservations(struct btrfs_block_group *bg);
+void btrfs_dec_block_group_reservations_bg(struct btrfs_block_group *bg);
 void btrfs_dec_block_group_reservations(struct btrfs_fs_info *fs_info,
 					const u64 start);
 void btrfs_wait_block_group_reservations(struct btrfs_block_group *bg);
diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89a29..fdce3f53baf7 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -2797,12 +2797,6 @@ int btrfs_exclude_logged_extents(struct extent_buffer *eb)
 	return ret;
 }
 
-static void
-btrfs_inc_block_group_reservations(struct btrfs_block_group *bg)
-{
-	atomic_inc(&bg->reservations);
-}
-
 /*
  * Returns the free cluster for the given space info and sets empty_cluster to
  * what it should be based on the mount options.
diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
index d6bdc421f578..2cb0d9270b53 100644
--- a/fs/btrfs/free-space-cache.c
+++ b/fs/btrfs/free-space-cache.c
@@ -2416,17 +2416,26 @@ static int do_trimming(struct btrfs_block_group *block_group,
 	enum btrfs_trim_state trim_state = BTRFS_TRIM_STATE_UNTRIMMED;
 	u64 trimmed = 0;
 
+	/*
+	 * Take the reservation under the groups_sem read lock and keep it
+	 * counted until the trimmed range is added back and the accounting
+	 * is undone, so relocation and unused block group removal wait for
+	 * the in-flight trim.
+	 */
+	down_read(&space_info->groups_sem);
 	spin_lock(&space_info->lock);
 	spin_lock(&block_group->lock);
 	bg_ro = block_group->ro;
 	if (!bg_ro) {
 		block_group->reserved += reserved_bytes;
+		btrfs_inc_block_group_reservations(block_group);
 		spin_unlock(&block_group->lock);
 		space_info->bytes_reserved += reserved_bytes;
 	} else {
 		spin_unlock(&block_group->lock);
 	}
 	spin_unlock(&space_info->lock);
+	up_read(&space_info->groups_sem);
 
 	ret = btrfs_discard_extent(fs_info, start, bytes, &trimmed, false);
 	if (!ret) {
@@ -2454,6 +2463,7 @@ static int do_trimming(struct btrfs_block_group *block_group,
 		if (bg_ro)
 			space_info->bytes_readonly += reserved_bytes;
 		spin_unlock(&space_info->lock);
+		btrfs_dec_block_group_reservations_bg(block_group);
 	}
 
 	return ret;
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab321..c1acbc6c7622 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -4454,7 +4454,9 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 	if (mutex_taken)
 		mutex_unlock(&fs_info->remap_mutex);
 
-	btrfs_dec_block_group_reservations(fs_info, dest_addr);
+	/* Metadata reservations are dropped by btrfs_reserve_extent(). */
+	if (is_data)
+		btrfs_dec_block_group_reservations(fs_info, dest_addr);
 
 	if (unlikely(ret)) {
 		btrfs_free_reserved_extent(fs_info, dest_addr, dest_length, 0);
@@ -5206,7 +5208,8 @@ static int do_remap_reloc_trans(struct btrfs_fs_info *fs_info,
 	if (dest_bg)
 		btrfs_put_block_group(dest_bg);
 
-	if (made_reservation)
+	/* Metadata reservations are dropped by btrfs_reserve_extent(). */
+	if (made_reservation && is_data)
 		btrfs_dec_block_group_reservations(fs_info, new_addr);
 
 	mutex_unlock(&fs_info->remap_mutex);
-- 
2.47.3

