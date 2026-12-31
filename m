Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697533;
	b=jYRmOnbw+Rz2VgRQ+i2NgKlnRe5oADAN4TtPUkSAurSsg31ap365IzAeY7lEiGaVqoHM
	 dKVBYybkJsS8n0u2PsUpZ1QAmGw6/e87lO4trWmV2r//MMujMeGbio2sZGPv4B9T0e8Ta
	 ax3WruKZsP3bwBqrlI5ffmYr95AxjPzIkYgh1knlVxfH/9oBmADU2j/amxRbujoOGuA21
	 2+Maj3ZtctQIAqAlepzrHZPKfQU4E3G+5fMqMPqoGPTiE1JjB7Qx7oayALq34XAfGksu7
	 uBNjPVY8Q0ONmZvcWkXNl5rY21Hk0//OPHUgns45LoUucpArgv1OYvRU7ECZb1jM0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SeNJu+i1yn8dkVUxMkcgo1Fjz2u80IFL/rbA+sAAWRo=;
	b=TFUU5VnUYYUh5YGAOcYHEbKVYSxw9dGGCT5XCHnZ8JWlEUiZ6+khlzyoKfz/A3ePCCDD
	 pe9Jed7uN3r3MnDtGyvx4Q1WlAaSOGFpjsaHqGR/oGFqMGcvPwEwzJAutfvZ+EYWA5wXP
	 K6asioeQl4dGdu32LFsLY3B8UnY0JNNzQFRD9mGFJQCu670bbboaOZkByXr+wV0FQl9fq
	 66QcEP+bIVVpNPztLc0TvdCvk4SRxQkKkhkMSTmZpayEsk/2R1y3Pm7mDDCAqJlBLXMqc
	 ne4IzJIvsI5HohKIQ/3tqOQh91/fuWDMj0k3KxBQt5qr/Wbz3cm7jk6GMjev+688F7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IELDjx5f;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E32606A683
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E32606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IELDjx5f
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so10394584eec.1
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697533; x=1799302333; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SeNJu+i1yn8dkVUxMkcgo1Fjz2u80IFL/rbA+sAAWRo=;
        b=IELDjx5fu3XAjQjuy11m2zLk3POvwlJJDCjPkL0iBE9P73yhJXRCnygc7XTB1aL8DV
         t/a/a/bFOy/1XIitXFffaJlcRESAEVpEySig9zm43M37RgNsRCB04Du1s9DHpe6rgCiY
         fOIEYZGcIFVGMKqllL3FQ6Nnhbq71p44s8zSjs5vORVLs02fVXxJ+nd9jbJTe9DAonm7
         I795VDnfWPjSKuRI7M2YDC4xgPtfFKQfDsGsXHcnWpX4Iy0sPNfu/m6b8yKtDNhHENit
         vWhoWw2CuMmkqkXPUPT2rQBZHRnU20Kkk1/JkFbZ2x0Go+QKnWw7SrCSBtu14uUle1V6
         RrrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697533; x=1799302333;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeNJu+i1yn8dkVUxMkcgo1Fjz2u80IFL/rbA+sAAWRo=;
        b=bjCJFO6ZYjyB3hlTDtDe6Cxd/Pd8oD2IjkJXCwK8IDEPLzihRBBrtIeblTKo1XPQ9z
         oKh413GlTizGpBy1khi3JZ6XjU78A8yBMI0ShZeEW25fUHTx89H+QZHaiMdELfFqtU3j
         DqEU2+c3B4Y3YU0yUX6bDYgUZVkl06cPZA2dTL48EPsVrM1D3NGjw2dT7TXEbMIjx9De
         wE0d7wT1BZkdMw7YqZuh0yOR1tVb4Po8wfjI7SHjCVNsNopS+n87zcXUO90GFNcDczmr
         Dsm9aAH+8WEPBp2k5SztpjWzkkYtQxrFIKwt8QUny5HaKwsmzzj9/znTu0c/c3kK7sAe
         gJIA==
X-Gm-Message-State: AB4q+uH6sl/QdDtl8LbJno6HQgwdSWzttu1P3x4gI9reTbWgJ4AXGGff
	bERQEpC1P+VbeF4m8IoxllgpP46gfD6G6uFORd8K3D5P+292Mh8BMwukEyb4IyBxk5U=
X-Gm-Gg: AZFdTZe2hHu3yuYUDd4RM8WXbyj5EEUx4zC7wo5nYvbiCBxbg6AHpQcfUX2WoWDYFDi
	NltMkQRAWS+JxDTB0HKEpgE0bzJYfHovCbjR5O5ojvh6pQd/RC9yDvfA01UFYSb+R0SKgePpAuN
	8KJ4Sw0Sfbc9m7wtDupynBLLhgjsAirdbheWQO/szGu6FwzV+wezmd/MlDae8hzqEX5EuzLBVLQ
	rYlElBbUHa20ArniDNeFPnPiUGWcXQEns6NQ0HTYXeKBp0Pxrxe+M2Ewxfwd6RAZRclcRT+r2I5
	A9dmuTUB/vPzsR/+ARal0Qvn+6ED/2zbpliZjU/DY3uTRou0dsYkaNiQvj9qYUrrfMDtp+tFwUa
	Swazug9zCq6zNtTC3VnACpTRPYDegWJyL+hHKagzMTp189PbCM+4UorIiiXMKZikP5sboiPzBy9
	FQpgCEb0P37iEQ7x+Kitoe01g+o+PhD5vQev3xhDraopqPdb1P3TxY6KoNjX4gXcuptbH4Ms+DH
	aGUj1VysBg+Y6I+cvmTOG/YG/0PlyuouI0thGykOdOwcoW7AzQnc6nb7Yjags1EVyMu1ub8SUDe
	v+ZTU58m7ka4TpbYW3QVuE1RnPQOYnhI0XEwSuQnFaHpLD7NzicV+Y0JFcvJjSVSMiP73YTgn18
	Q+nJAfzVMQ8GekhgA4w==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr40789383eec.32.1798697532457;
        Wed, 30 Dec 2026 22:12:12 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm62049347eec.14.2026.12.30.22.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:12 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 1/8] btrfs: don't offer the free space of partially remapped block groups
Date: Thu, 31 Dec 2026 03:12:01 -0300
Message-ID: <20261231031202.1-ciro.iriarte+software@gmail.com>
In-Reply-To: <20261231031202.0-ciro.iriarte+software@gmail.com>
References: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When a balance with the remap tree fails half way, for example with
ENOSPC, the block group it was working on stays flagged as remapped. The
allocator skips it, but its free space becomes available again as the
relocation drops its read-only reference. So we accept writes which we
have no space for. They fail with ENOSPC in writeback, and unless there
is an fsync the application does not see an error.

On a 1G filesystem with 28M free, after such a balance write() succeeded
for 27 files of 4M each and none of them were stored.

The same happens after mounting a filesystem with such a block group.
There bytes_readonly is also too small by the size of the extents that
have already been moved, so it underflows when the balance is resumed and
the block group gets removed from the space info.

Keep the block group read-only by taking another reference when it gets
remapped. At mount time make partially remapped block groups read-only,
and add the size of the moved extents to bytes_readonly, as relocation
does.

As these block groups are read-only now, automatic reclaim does not pick
them up, only a balance does. Also NOCOW writes to extents in them fall
back to COW and swap files in them are rejected, like for any read-only
block group. During the balance that is already the case.

Block groups that have been moved completely are not part of the total
after mounting. But if their stripes have not been removed before the
unmount, that is done later and subtracts them from the total, which then
is too small. And when the last of their extents is deleted, making them
read-only adds their length to bytes_readonly, and nothing subtracts it
again. Give them the same space accounting as before the unmount.

As long as these block groups have stripes, they are in the total, and
statfs has to subtract their whole length instead of the unused part, as
their extents take up space in other block groups. For a read-only block
group that extents were moved to, statfs has to count them as used, or it
subtracts them twice and the result can underflow.

With discard=async, the cleaner does not remove stripes that are left over
at mount time. That is not changed here.

Also take block groups off the list of read-only block groups when they
are removed from the space info. Otherwise statfs goes on subtracting their
space as long as they have extents that were moved, and the result can
underflow.

statfs still reports too much free space for a partially remapped block
group, by the size of the extents that were moved, as it does not look at
bytes_readonly. If the destination of moved extents is itself made
read-only at mount, for example a SINGLE block group next to RAID1 ones,
these extents are counted twice, so bytes_readonly is too large until it
is relocated. And after a conversion to a profile with another number of
copies, statfs still counts moved extents with the old one.

Fixes: fd6594b1446c ("btrfs: replace identity remaps with actual remaps when doing relocations")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/block-group.c | 92 ++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/relocation.c  | 10 +++++
 fs/btrfs/space-info.c  | 12 +++++-
 3 files changed, 112 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e..05ce774 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1111,6 +1111,8 @@ void btrfs_remove_bg_from_sinfo(struct btrfs_block_group *bg)
 	bg->space_info->bytes_readonly -= (bg->length - bg->zone_unusable);
 	btrfs_space_info_update_bytes_zone_unusable(bg->space_info, -bg->zone_unusable);
 	bg->space_info->disk_total -= bg->length * factor;
+	/* Or statfs would subtract its free space from what is left. */
+	list_del_init(&bg->ro_list);
 	spin_unlock(&bg->space_info->lock);
 }
 
@@ -2666,6 +2668,93 @@ static int fill_dummy_bgs(struct btrfs_fs_info *fs_info)
 	return ret;
 }
 
+/*
+ * All blocks of @bg have been moved, so it is not in the total of the space_info
+ * yet. If its stripes have not been removed, btrfs_remove_bg_from_sinfo() is
+ * going to subtract it, so add it like before the unmount, with the whole length
+ * as read-only space. In both cases it has to be read-only, or deleting it would
+ * count its length as read-only space.
+ */
+static void account_fully_remapped_bg(struct btrfs_block_group *bg)
+{
+	struct btrfs_space_info *space_info = bg->space_info;
+	const int factor = btrfs_bg_type_to_factor(bg->flags);
+	struct btrfs_chunk_map *map;
+	bool has_stripes = false;
+
+	map = btrfs_find_chunk_map(bg->fs_info, bg->start, bg->length);
+	if (map) {
+		has_stripes = (map->num_stripes != 0);
+		btrfs_free_chunk_map(map);
+	}
+
+	if (!has_stripes) {
+		spin_lock(&bg->lock);
+		bg->ro++;
+		spin_unlock(&bg->lock);
+		return;
+	}
+
+	spin_lock(&space_info->lock);
+	space_info->total_bytes += bg->length;
+	space_info->disk_total += bg->length * factor;
+	space_info->bytes_readonly += bg->used;
+	spin_unlock(&space_info->lock);
+
+	/* This adds the rest, unless a device is read-only and it already has. */
+	inc_block_group_ro(bg, true);
+}
+
+/*
+ * Take the unusable space of partially remapped block groups out of the free
+ * space, as relocation does at run time.
+ *
+ * Nothing can be allocated from these block groups, so make them read-only.
+ * This covers the space that was free when the remapping started.
+ *
+ * Extents that have been moved still count as used in the block group they came
+ * from, but the space they really use is in another one, where it is only
+ * counted in remap_bytes. For fully remapped block groups this evens out, as
+ * they are not part of total_bytes. The rest are the moved extents of partially
+ * remapped block groups. Their old location is unusable, too.
+ */
+static void account_partially_remapped_bgs(struct btrfs_space_info *space_info)
+{
+	struct btrfs_block_group *bg;
+	bool partial = false;
+	s64 moved = 0;
+
+	for (int i = 0; i < BTRFS_NR_RAID_TYPES; i++) {
+		list_for_each_entry(bg, &space_info->block_groups[i], list) {
+			moved += bg->remap_bytes;
+
+			if (!(bg->flags & BTRFS_BLOCK_GROUP_REMAPPED))
+				continue;
+
+			if (bg->identity_remap_count == 0) {
+				moved -= bg->used;
+				account_fully_remapped_bg(bg);
+			} else {
+				inc_block_group_ro(bg, true);
+				partial = true;
+			}
+		}
+	}
+
+	if (!partial || moved == 0)
+		return;
+
+	if (unlikely(moved < 0)) {
+		btrfs_warn(space_info->fs_info,
+			   "remapped bytes and used bytes of block groups do not match");
+		return;
+	}
+
+	spin_lock(&space_info->lock);
+	space_info->bytes_readonly += moved;
+	spin_unlock(&space_info->lock);
+}
+
 int btrfs_read_block_groups(struct btrfs_fs_info *info)
 {
 	struct btrfs_root *root = btrfs_block_group_root(info);
@@ -2733,6 +2822,9 @@ int btrfs_read_block_groups(struct btrfs_fs_info *info)
 	list_for_each_entry(space_info, &info->space_info, list) {
 		int i;
 
+		if (btrfs_fs_incompat(info, REMAP_TREE))
+			account_partially_remapped_bgs(space_info);
+
 		for (i = 0; i < BTRFS_NR_RAID_TYPES; i++) {
 			if (list_empty(&space_info->block_groups[i]))
 				continue;
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4664028..719d590 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -5364,9 +5364,19 @@ static int start_block_group_remapping(struct btrfs_fs_info *fs_info,
 		goto end;
 	}
 
+	/*
+	 * Nothing can be allocated from this block group any more. Take another
+	 * read-only reference, so that its free space does not become available
+	 * again if we fail before everything has been moved. It is not dropped,
+	 * as the block group stays remapped until it is removed.
+	 */
+	spin_lock(&bg->space_info->lock);
 	spin_lock(&bg->lock);
+	ASSERT(bg->ro);
+	bg->ro++;
 	bg->flags |= BTRFS_BLOCK_GROUP_REMAPPED;
 	spin_unlock(&bg->lock);
+	spin_unlock(&bg->space_info->lock);
 
 	spin_lock(&trans->transaction->dirty_bgs_lock);
 	if (list_empty(&bg->dirty_list)) {
diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908d..93789d7 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -2018,8 +2018,16 @@ u64 btrfs_account_ro_block_groups_free_space(struct btrfs_space_info *sinfo)
 		}
 
 		factor = btrfs_bg_type_to_factor(block_group->flags);
-		free_bytes += (block_group->length -
-			       block_group->used) * factor;
+		free_bytes += block_group->length * factor;
+		/*
+		 * The extents of a fully remapped block group are somewhere
+		 * else, so nothing in it is used. Extents that were moved to
+		 * a block group are not part of its used bytes.
+		 */
+		if (!(block_group->flags & BTRFS_BLOCK_GROUP_REMAPPED) ||
+		    block_group->identity_remap_count != 0)
+			free_bytes -= (block_group->used +
+				       block_group->remap_bytes) * factor;
 
 		spin_unlock(&block_group->lock);
 	}
-- 
2.55.0

