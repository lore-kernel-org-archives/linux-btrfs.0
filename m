Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106862;
	b=fOO9pbZv5T9TpJuDiDNQOjiDacqcaeueo+R2OY6ohEomIryDwnM/eq97LrF2erxCLj2Q
	 +qwTZ5JApoEAZ9HNbeiPXBmFAJXaIvjUrghsGaYG0ocjyO88ZtVikqjYxJPCot/H6NhlW
	 pZ3GS9U8VaUbZQsWScBPq6yv4pTlfrpg2W8QJ/uXuZCI4OopJGhbDklWXM/TgnZzZLhZx
	 q5YX97sdGIiGOytRWNdgbUFzWGMjhR0WDnR+RxYGMWLL7uBFX9opjdQloQI3jhDKopZOy
	 q65H2G4DuC5Z6dueTkbikrcNeZRLB2+wXK+AYsgY9fcXXyPz/SF3mBilgr93dc5JsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nmSFpfhnRRNdYjjSrTFwh6aoxmwxNypATgzcPWdrVAM=;
	b=gsA3uswQnkK1aDh2+IJa0vJi1kwLhrptYpI5heTxxIYsxCjkhMmAkvjeEoZw118AwGvk
	 vP2cTbuAmU4zOlLsTs4q6VW/FwhXa2ZHJpExivna/XJd7QwPko4JsmEJ6g+YmuAEX8d9c
	 rYGpYN/8byJ6OU7xPKK/ocqwvUUrs8/4Gt0sWHL3fQRSuO4Kb4/UcatqEGUIQsOJyk5HT
	 TpClHy6d3sKw67ry7ifcGvq0qJM7+tjITBiTL4oCN9NrP1rARpvXg8bMST2sj0RHVNQ1L
	 sbyyANdcty1OxoHzJFSSntO7KXXJiYUw1bKvo3jzszvi24yOBngqMRcc84UWduJRwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcV3FH+W;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A607D606A32A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A607D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcV3FH+W
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so24938115e9.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106860; x=1798711660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmSFpfhnRRNdYjjSrTFwh6aoxmwxNypATgzcPWdrVAM=;
        b=tcV3FH+W+Jyyw7qvLs6QN0Dwuqf/G2soxrm43F2RUa8LU2nUQgzKZwqHeXjOrUivUU
         YmqM4n5WrRHec3dwkh2Vs67/N7kPNZSwmcYH/HyYtbNK95Fb3gxd6FKazYiK59hITzbA
         63juZ//ZqH88cQT88iJRhsHHqVCNChPVPOq3iCpNuIylR6LN4hxSREbTRwmZtUyctoED
         8NxHNW5Eb1JfCfC7o/L6Wl6rCAzynby/tbYYvNs07F8Ld/8MLsuk+mz6l+1fPs0umY0B
         LjGH6mujHNwGKo/Fpn5/OQfzz7NIrIuW4eFIYHx/in6Cl8EVfaYBIgCEbNr0797rU0mf
         whvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106860; x=1798711660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nmSFpfhnRRNdYjjSrTFwh6aoxmwxNypATgzcPWdrVAM=;
        b=ldEc0LDc/VdOmqPKTu0e47+5dcY4Yb6aoeg79gb2g/RbRbhQzrzEYTjn1AXGwoKkzd
         BwhJGb4yyMuW8f738ZGHncl1p6hzTkmNOckeaHcZLdceJrmYTyz5o2vdbK0qGecOFeks
         4EhMaMN3Gg/VbEaNoNS21nMO5gVFkWDi4ScS0ScR1/BPOxsD5VI5jEbvDcYn9CeqsxeG
         28+qGnje92GMoAgupe4YGkajAnTqfHwjt9r2PsOhYbDRjdGyeie5kvRAc0CqVaDa3ueW
         vhgIWO9SF+vu/bc1W/7vPcVS4j0tobqxMpEW46YwreMiyEh6OYRqdKckJlp6+SA/qnvL
         KRjg==
X-Gm-Message-State: AB4q+uEFwgOPkCTXIkPpEOP3lsp4PnFV7cBquemS22XOpep9U+pQkRqJ
	/c1YeIdirqLSH2mt+X8No8HT1X1qz1ad70/bz+Jm80hW5jJ9PTFWFJMTrOzyfe5/
X-Gm-Gg: AZFdTZd1cFfLZi/PTsh2YVHFGrd2wczwlPMFI3dFi66tClLbjUWx6+k9nn+joPyC6Zz
	hefFx3mgBBeUHLydoHSlPd7CRbgAoYAowDNKLG64pxyv9Z6p8vmxFQrZcTjV4ntp/6anF+Q5ckD
	cGAdut/vtnTQMz0Uv3YzFVYtcjxiOkW4t5bl4UTs8Nq1zu1A213oRWShCdMk40UBFwF6sEtMfNa
	4BTIO6BjtuK7S7GXvLukR2fXkzzCkyThIiOMiWcYwAr5InXL1Rv8PZxSV1Ul1ow7ACo6a+T9riM
	shu/+kggt8XE1JKbw0OiqOpFbOM+Ff0JtBC0gl9OMLx4yDjg+iu0c/ASmRxDZGcgYwA2B0doZJO
	h5KLG24HKeI2C+fe5DMN6RfSz5ujHcou6lZD9Z1WfXJKF2gjbg7zigv+9I+03IJ93wlyl38eTkf
	rBn42Jl5kZHOc4yI8OXPo7A542sAac6/qDxeZuXUd22TUX6wW/0lNtgAiuU9qCLXo25fyNXaYi4
	ImmS3hqr7Z5tgDEqL17rk1qwc3BoR6CX6Gjef7U2NvK0YEbqWjvqLzDa94d8fR1+Slwvx+dAV01
	ygpWcvockzSHHpiPPwnP96gK9nnR6ZkLewMtC8bmfdYGq/VF9CbQSK5rbYmCzJH9ZZcisKUWbO/
	Lom4cC2Krhi6LKZaBEjU54rdvkj+/010NiwL+ehNwlw==
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr142487895e9.11.1798106859758;
        Thu, 24 Dec 2026 02:07:39 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm459496055e9.3.2026.12.24.02.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:39 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v3 4/4] btrfs: raid56: rebuild reads from a missing device in one go
Date: Thu, 24 Dec 2026 11:07:35 +0100
Message-ID: <20261224100735.564359-5-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224100735.564359-1-caberliner@gmail.com>
References: <20261224100735.564359-1-caberliner@gmail.com>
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

Since a rebuild only reads the vertical stripes it needs, this does not
read more data than necessary, but it needs a lot of read requests. For one
64K data stripe with 4K blocks on a 3 device raid5:

  before: 16 * 2 reads of 4K
  after:       2 reads of 64K

Reading 512M in 4 large files from 3 old hard disks (raid5, first device
missing):

            before    after
  read        683M     683M
  I/Os       90206     7450
  time        408s      59s

Fix it by mapping such a read to a rebuild right away, similar to
find_live_mirror() for the mirrored profiles, but also for a device removed
at runtime. The read is reported as mirror 2, which is what was really
used.

If the rebuild fails, the repair code tries all mirrors block by block,
since the previous patch including this rebuild as the last one. So one
unreadable sector on another device does not prevent the rebuild of the
other blocks.

Metadata and mixed block groups are not changed, as a tree block is always
rebuilt as a whole.
Reads redirected by the remap tree are not changed either, as the bio still
has the old logical address there. The same goes for the reads of
copy_remapped_data_io(), as they have neither checksums nor read repair.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/bio.c     |  2 ++
 fs/btrfs/raid56.c  |  8 ++++----
 fs/btrfs/volumes.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/volumes.h |  2 ++
 4 files changed, 50 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index fc1887c2f97..c2416d867f9 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -643,6 +643,8 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 		smap.rst_search_commit_root = true;
 	else
 		smap.rst_search_commit_root = false;
+	/* A copy for the remap tree has neither checksums nor read repair. */
+	smap.can_rebuild = !bbio->is_remap;
 
 	btrfs_bio_counter_inc_blocked(fs_info);
 	ret = btrfs_map_block(fs_info, btrfs_op(bio), logical, &map_length,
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
index b93fba0000c..e2b2e007ed0 100644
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
@@ -7324,6 +7358,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
 	bool dev_replace_is_ongoing = false;
 	bool commit_root_locked = false;
+	bool remapped = false;
 	u16 num_alloc_stripes;
 	u64 max_len;
 
@@ -7353,6 +7388,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 				return PTR_ERR(map);
 
 			logical = new_logical;
+			remapped = true;
 		}
 	}
 
@@ -7408,6 +7444,12 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		break;
 	case BTRFS_BLOCK_GROUP_RAID5:
 	case BTRFS_BLOCK_GROUP_RAID6:
+		/* The bio of a remapped read still has the old logical. */
+		if (!remapped && smap && smap->can_rebuild &&
+		    raid56_need_rebuild(map, &io_geom)) {
+			io_geom.mirror_num = 2;
+			*mirror_num_ret = 2;
+		}
 		if (op != BTRFS_MAP_READ || io_geom.mirror_num > 1)
 			map_blocks_raid56_write(map, &io_geom, logical, length);
 		else
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271..95edf3bc690 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -487,6 +487,8 @@ struct btrfs_io_stripe {
 	/* Block mapping. */
 	u64 physical;
 	bool rst_search_commit_root;
+	/* A RAID56 read from a missing device can be mapped to a rebuild. */
+	bool can_rebuild;
 	/* For the endio handler. */
 	struct btrfs_io_context *bioc;
 };
-- 
2.98.0

