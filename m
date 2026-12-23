Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056727;
	b=yFbqHrcVOLZRlwUy0C6+8QAyAMqRpjh+0hxN0Dw/LBMwgTrpzsBXjCM/r6JhYiMB6osw
	 ZLgieLJYBnf5p6Xa8w4fHXKulPAL3wIt6vasL6UqkFK3T56fnAewtfLdZx+B+fUEesXnZ
	 8FrvMBx66hOsnV5t/vCDFQoPchyHZoW0/3Vv7WiyFmLL06MN5UJR9EQe68iwOhqz+ZGNJ
	 xLOwBxn8j1T62VuCDDA9FzJtkWOucLpCi+/Q3y5wLrdusrNqkB0AjMjGuYQg5lW6EuV28
	 KWd0+Bhp/5lskWU1RZrHiitRVRSF/tWVhCiFGzKpRJv1fjASvXm8LzfM8CyYf+xp9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XY2Gwr5G8h/dS9qu871nEj1Kl4GZrFlnZ0qX2uwiZ1I=;
	b=vkPNPnNAedLzFB0N1Buuc6fZwBC0L0FBFLIdom/uS6YUWRNUZKvvQa0+BP6usHH69e/j
	 w6wB1IEDQsN1Rde88rgtpfcJc3MC+P1bl4RUDPLk+LXb8tc3Au9b5gT3Hbov/PzRsUN7/
	 WR6bAdbyGB+oLfdP4qlxAV3SCDzAJZdfcp35+UYX5Hv51qG09mEplyE0Oj2yFznKTJefE
	 XgWSLU0DN9r1pyi/Z/RvOlF7z1I/OpREhxA+ZZNjSL1QUfDi42uLrvfCfiCSrMwYe77yw
	 Fc3TKbPqLePa3r+PCJJf1TPEQYUJIXqNZ5MfOF2k7ORKOa+NkYW96EuvDTzD3FMiPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmxHh5Wn;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4207606A681
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4207606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmxHh5Wn
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so16297375e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056725; x=1798661525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XY2Gwr5G8h/dS9qu871nEj1Kl4GZrFlnZ0qX2uwiZ1I=;
        b=xmxHh5WnRu/uLganZ55PEEOWaO/CaHN2DvCqtCBdqGkLMiF/5lrzlYOeDUKn6P2HVB
         UhwlEepcxQ0G1ArCkcwt8ecdZvmkvWqtmxzgLv3nKp8L0GLakXgEUhjM4oXNkzu+PReO
         h04GtQKvrw9aZvcG194NS397tKwmoxS89E6dzy/d79O/eSvQiA3ST8ImpCuK9KlNY1q0
         FWW82wUp+9DbVvZON1j5leEoL0ppAu86rbse/j4Rmdx2upaCHNUDCawoIWIBjTjJ4ANn
         4fsGsNAeedwR9ak7Utvl2ZaGUkT9NKq7u8oWGVtwOjpiJz7vfqSUHezfVAEnwcgWII+Z
         zj4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056725; x=1798661525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XY2Gwr5G8h/dS9qu871nEj1Kl4GZrFlnZ0qX2uwiZ1I=;
        b=xhbzEYaVvPR6WbigKkeH+zdnb5ktHOkqDY8Qz3pxW5Mr3oBOjoOmP8oeN0iEf2RKHB
         xfhNyZ9BApBP9dmtbxiplXp9tp1959AAYZVGDggpo37l1u5utlrQ0vPPTWwkJxjuaMK2
         wmkxqR8P86NIXwCQS8M/qpnGcKbnH4flhp50O95FcRSX7VUm/YIxrvOnPCOYvP/c2HJf
         WC1Ru+VRtYjTabOCBmlb2AbrYHk3VztBAWooWOWSztlJUgv7+tvUGR27MOigp56V/WSJ
         BZGpFNGWLoYr8RMdxQ2W2VG9xI8AvFTYG/8Iv2UHCCf97j8MGxz/Z+CiYf3oAfGdpxca
         yMFw==
X-Gm-Message-State: AB4q+uFzD8iwONIFEjP+IrnUSTfvw5S7GpN7RoDYWzMgVfCU0pMj5JOv
	9uhqAGOka9JIcm5Gttets9BSCxo2TyScMnf6wF463ilAiYDP15eMlpLNJCaM6PAr
X-Gm-Gg: AZFdTZc2d30I124/OcpBPeH/h1S+HfYVYy+elTL4j4GGYKYzaWzzUd+A6Tc2/f3S2kB
	wLefTKJfIjoifnfwH9lliSRT4eXubguYjgaQitqZe1VsUXjcHHV9T+GrQdj6J4gDPtG6Ov/TFBL
	NSbuwjV9iDNwa3K5VSG55/JljpWN5+ulCbqfYayO7MDz2RuM0s4NPg6aWUZSbB0mlivrgYE0uyJ
	2f3C5JLcwihNt5zR4ov+v5E2xW/uK50SJAdkRtwjHl5YeT9MHOOERgYv964PJsgcOvhUfAeR0dP
	LyPyDnS/quewtyzgpxhqUMJJZABdJJKnDRNQd3XIHm5KqQi342azFiGLakdqgPv4OJANYP1xa/f
	Ngv5st4AzeQpdAndyx3aeRiVfhdsk3boQCvjPpwL52xO3Jrvx8db8GS8iQQ78HvrehjDVd0uF6t
	gH95m6cK2n0F+Zacne4c6mPbFgEiC9F6kNq0CSiW6OKxnbPIZKs1GAfXYIQ582eyFuuaRZxBhLx
	a+v/M5skIARgqBLSnz1Knr3hzZ0oOkpSsUZjfJUpmydWRINCJ+Tp7pWpDU8I4of1pE34vCrGgC7
	B5FRlvoXlNA3+ILRKO0hwjIATNuF1Ma5kdfUgso9/yW+4jD2T9b6ba1Bf4Z4DOJB1hOD8WSv+M3
	YEquk5M5HzoNZ+MyIuO+aQsbjv6y/PFlrf4emkMplMndi2c6gHL0n7zUKadue4DY=
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr134052425e9.8.1798056725179;
        Wed, 23 Dec 2026 12:12:05 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm14926520f8f.33.2026.12.23.12.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:12:04 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v2 3/3] btrfs: raid56: rebuild reads from a missing device in one go
Date: Wed, 23 Dec 2026 21:12:01 +0100
Message-ID: <20261223201201.1496716-4-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223201201.1496716-1-caberliner@gmail.com>
References: <20261223201201.1496716-1-caberliner@gmail.com>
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

A raid5/6 data read is always mapped to the device with the data first,
even if that device is missing. The read fails without any I/O, but then
btrfs_check_read_bio() calls repair_one_sector() for each block, and each
of these single block reads is a rebuild of its own. Rebuilds are never
merged, see rbio_can_merge().

For one 64K data stripe with 4K blocks on a 3 device raid5 this means:

  before: 16 * 2 reads of 4K
  after:       2 reads of 64K

Fix it by mapping such a read to a rebuild right away, like
find_live_mirror() avoids a missing device for the mirrored profiles.

If the rebuild fails, the repair code still tries all other mirrors block
by block as before. Metadata is not changed, as a tree block is always
rebuilt as a whole. Remapped block groups are not changed either, as the
bio still has the old logical address there.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/raid56.c  |  8 ++++----
 fs/btrfs/volumes.c | 47 +++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index bc7315ce13e..f4ff850725d 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -2196,10 +2196,10 @@ static void set_rbio_raid6_extra_error(struct btrfs_raid_bio *rbio, int mirror_n
 }
 
 /*
- * the main entry point for reads from the higher layers.  This
- * is really only called when the normal read path had a failure,
- * so we assume the bio they send down corresponds to a failed part
- * of the drive.
+ * The main entry point for reads from the higher layers that need a rebuild.
+ * This is called when the normal read path had a failure or when the device of
+ * the data stripe is missing, so we assume the bio they send down corresponds
+ * to a failed part of the drive.
  */
 void raid56_parity_recover(struct bio *bio, struct btrfs_io_context *bioc,
 			   int mirror_num)
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index b93fba0000c..0a91cb51ec4 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7249,6 +7249,40 @@ static void map_blocks_raid56_write(struct btrfs_chunk_map *map,
 	io_geom->stripe_offset = 0;
 }
 
+/*
+ * Check if a RAID56 read should be rebuilt right away, because the device with
+ * the data stripe is missing.
+ */
+static bool raid56_need_rebuild(const struct btrfs_chunk_map *map,
+				const struct btrfs_io_geometry *io_geom)
+{
+	const int data_stripes = nr_data_stripes(map);
+	const struct btrfs_device *dev;
+	u32 stripe_index;
+
+	if (io_geom->op != BTRFS_MAP_READ)
+		return false;
+
+	/* The caller wants a specific mirror. */
+	if (io_geom->mirror_num)
+		return false;
+
+	/*
+	 * A tree block is always rebuilt as a whole, nothing to gain. Also skip
+	 * mixed block groups, as they can contain tree blocks.
+	 */
+	if ((map->type & BTRFS_BLOCK_GROUP_TYPE_MASK) != BTRFS_BLOCK_GROUP_DATA)
+		return false;
+
+	/* The same rotation as in map_blocks_raid56_read(). */
+	stripe_index = io_geom->stripe_nr / data_stripes +
+		       io_geom->stripe_nr % data_stripes;
+	dev = map->stripes[stripe_index % map->num_stripes].dev;
+
+	/* A device removed at runtime is marked missing, but keeps its bdev. */
+	return !dev->bdev || test_bit(BTRFS_DEV_STATE_MISSING, &dev->dev_state);
+}
+
 static void map_blocks_raid56_read(struct btrfs_chunk_map *map,
 				   struct btrfs_io_geometry *io_geom)
 {
@@ -7324,6 +7358,8 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
 	bool dev_replace_is_ongoing = false;
 	bool commit_root_locked = false;
+	bool rebuild_missing = false;
+	bool remapped = false;
 	u16 num_alloc_stripes;
 	u64 max_len;
 
@@ -7353,6 +7389,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 				return PTR_ERR(map);
 
 			logical = new_logical;
+			remapped = true;
 		}
 	}
 
@@ -7408,6 +7445,10 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		break;
 	case BTRFS_BLOCK_GROUP_RAID5:
 	case BTRFS_BLOCK_GROUP_RAID6:
+		/* The bio of a remapped read still has the old logical. */
+		rebuild_missing = !remapped && raid56_need_rebuild(map, &io_geom);
+		if (rebuild_missing)
+			io_geom.mirror_num = 2;
 		if (op != BTRFS_MAP_READ || io_geom.mirror_num > 1)
 			map_blocks_raid56_write(map, &io_geom, logical, length);
 		else
@@ -7528,7 +7569,11 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	*bioc_ret = bioc;
 	bioc->num_stripes = io_geom.num_stripes;
 	bioc->max_errors = io_geom.max_errors;
-	bioc->mirror_num = io_geom.mirror_num;
+	/*
+	 * Report the rebuild for a missing device as mirror 1. If it fails, the
+	 * repair code still tries all other mirrors for each block.
+	 */
+	bioc->mirror_num = rebuild_missing ? 1 : io_geom.mirror_num;
 
 out:
 	if (dev_replace_is_ongoing && dev_replace->replace_task != current) {
-- 
2.98.0

