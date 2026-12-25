Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218119;
	b=NGRhAaLBqJzPTZn89EpRqCfBK8rfc+ULAftCoQDvfIgdcaYXsNNz/IfkGw+YSg4YcF4L
	 xqzOGhogdU0HzqmxmVP6hUNNaX9W9EhSBa/z9lUGkbmlB8saY/7T7ym6d9WXCrflu+41r
	 MObIDWwP0p1TvmSSIaMR+obq+YsHMc7Zlx6i2Zp2CgyrwiXwBVXVXv9sWsAp8COl9MtA+
	 sEZ/2TWfu5pk1FD6xM44vkyjVc6Tz4Gs4aLOuxZih5Hl5VBlXFttD1QnPo+0hKz+IJ+gk
	 Omvh80VBJ0pkGFPKTXD1F++LMba/XaMQKlHyQ7HnpCCZFm53hu66p8i6ZRWqKy6lhxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QJ5zFG+dX7bHbya9/IvZr2VKSp6qQIA9Zsy2+ab2xh0=;
	b=T8yyvw3ltTp5/Yb+Z4PdvYrgoFpniauMbncAtVq3ygCb2mSBAEENHsG0TFCADB/MBvIo
	 oTUPNhZfxB8B94zl+lVYZRTFymVRVRpD9i87UZPg9bJqyvWPPcRt7xySSo6dnyIyp1BYC
	 19Sy2pml4r4jcwSRGdVbBJ6WyZfnExzptUbPMc+ZJ97OG+xdvSDBUkb8P9RADC+hRwFh7
	 GffZKFCtDkuMKDkk+RFjWOygu+GZOGUJHorXREifLz7wCQeZ1hdujAt1rPepZoqKbnl3l
	 1mJjDvzT9XvNQuQQUCVz5XUTSKT/o135CifiDfLYMH11+HQlcUn6igiskd4rk6lU5VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXQLPpkE;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A30606A326
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 17:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A30606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXQLPpkE
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff4679153so2899616f8f.2
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 09:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218117; x=1798822917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QJ5zFG+dX7bHbya9/IvZr2VKSp6qQIA9Zsy2+ab2xh0=;
        b=mXQLPpkEgz0saeQpJuySFVwYE/huzQjjeQ1RjgXB28p3INWMEqsTQsRjQ78aQBZCtH
         uJwsakHgS6xUA7tq1TIT4I5wg4NoSJ+4wJ7W89y8OfF4cf3iaRCpGI999pAG2wvIv4C8
         uLfZcJ0vbA1zRAsVXnS59Vy1101OCn2DNppt0DczCry/LJ3VySXU+JnJKSxASb/w0VIE
         vOmF1yhJavdAn9UmEFw2W4qQ5FiDT9lZfb5W4IWndgTcBFIF1ojzvmibPb0PElFCMhSz
         jnnZKWWKQvGkNt/0xeI88pnW0CLXHeXLsUU2UIVp9jcpECOe5L+ZUU2k6aLqIghfVpo0
         q98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218117; x=1798822917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QJ5zFG+dX7bHbya9/IvZr2VKSp6qQIA9Zsy2+ab2xh0=;
        b=cKP7ZbWlC0T+lKj++ayHvGE6qBwXPj8yn5qaIDa1W1l4yFqbzuuhr+RJ2LO15sQE6b
         375fzJ/Et0t5/0RKn3oFH/lEmYCwhNZPBO5qj1ifJc3PC3zffAyz7XWexOz53ZW+NPzv
         0YkoVIG0P3yBiDmWzUXK9PEsz4USg7ZnJkGDrCVcO825I9fpUGGSyyXeioCenPPi2c6F
         Zwfct7eEOMfrDxEpDCciQDsMVUFKYn75y3yrm7XRZfVOP6SQO5V1/QptmD0ehCFZY7Cg
         X8+I//+FvbAcP1FWE9C+HgHN4DKruz8pYsOiWkr0rgY2yZdOpqb5HaGsGRenhubEQ2ih
         kQdA==
X-Gm-Message-State: AB4q+uGC9ZUATUefbujej2gLc1MWjNEIhInNhDMfZUFssnLDqgDFPO0U
	ZKDyBWGNKgtVN5rNx+vomg39j8CjLTND6EJTZSeFWzxgjZqvmJOI0/ESU0mtnA==
X-Gm-Gg: AZFdTZe0LLu0fFus5q+KK/zkVb/eXbRdhJ0SfGNzRfns/KzWVVqDyVnPDpBxECez7ME
	4GEevb5fPlZGRcXmHNa4s2hUQsnP4A76FzpT316LdwJf13Q/z7hIGz2/TcYtOoJvbL9+Duvmnph
	guah5/9r8bDA7hdXMz5hkJPKf88CBukDdRjpGFCZ0ogU1dfnjKTUtYaFd6G/s84bNV9SQhdmaQW
	Qg7nO14xgGM2T2lWqQsBLr0tBsJcTnzk7LbUusl+wS9L56Lg+uWsUD6YF2Aof2HlsmgyTzooqbK
	lqYLjej/g7dRnOetXKONk89R5oHUt5JJXxdZYsncZLBADb5sU+VAFSExNMOtV/WiNbfpGRfzN9d
	GVLF7BH5EeT3wGG51iKDuSeiocGKHESOJSM5CQ3xY8MyVK3uQ2r9dVZJa9f3/EF0NtQ1bL6VV5C
	KFjovDlCC2sRQ26W5xCvJkGSgF7vkP+Bgudx1tQ9T/81Opcq+ULH765ZS/9zJI5M4wQIemcipHC
	26H8VcMUPw50CnI4HvSL98udeypsqSkZglAbXwxiv5QWeOmWhbv93E8PdMfFN7ITOTf3mdlUJLh
	iTuwZSZgag2ICubI8HZw8cpCjILm2exgxJXx1IC8I8T2ZO+GScKnACnAKB69JTqFdiQ6a1Fxr8S
	KyMy+ZPG2jZb3Ahzg2jbuF9/5Uq3mQKsT0yEJ6eUAWw==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id ffacd0b85a97d-4f00dbfff8dmr21652027f8f.23.1798218116851;
        Fri, 25 Dec 2026 09:01:56 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm44148695f8f.17.2026.12.25.09.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:01:56 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 1/3] btrfs: scrub: do not overwrite good sectors without a checksum
Date: Fri, 25 Dec 2026 18:01:52 +0100
Message-ID: <20261225170154.784839-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170154.784839-1-caberliner@gmail.com>
References: <20261225170154.784839-1-caberliner@gmail.com>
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

The initial read of a scrub stripe is one 64K bio, so with a single bad
sector the whole stripe (16 sectors of 4K) is marked as failed.
scrub_stripe_read_repair_worker() then reads all of it from the other
mirrors, and only tries the original mirror again sector-by-sector if that
fails.

Sectors without a checksum cannot be verified, and anything a mirror
returns is accepted. If that mirror, or the P/Q used for the rebuild, is
stale, the stale content is written back over the 15 sectors which were
fine, and scrub reports them as corrected.

This can be reproduced with a RAID1 device that was missing for some time:

  mkfs.btrfs -f -m raid1 -d raid1 $dev1 $dev2
  mount -o nodatacow $dev1 $mnt
  xfs_io -f -c "pwrite -S 0xaa 0 64K" $mnt/file
  umount $mnt
  btrfs device scan --forget
  mount -o degraded,nodatacow $dev2 $mnt
  xfs_io -c "pwrite -S 0xbb 0 64K" $mnt/file
  umount $mnt
  # $dev1 is back, and sector 4 of the file is unreadable on $dev2.
  # /dev/mapper/bad is $dev2 with a dm-error target for that sector.
  btrfs device scan $dev1
  mount -o nodatacow /dev/mapper/bad $mnt
  btrfs scrub start -B $mnt

After that 15 of the 16 sectors on $dev2 are back to 0xaa.

Before the scrub_stripe rework only RAID56 had this problem, as it handled
a whole data stripe as one block. All other profiles used single sectors:
scrub_handle_errored_block() read the sector from the failed mirror again,
and only used another mirror if that failed too.

Do that for all profiles: read the failed sectors without a checksum one by
one, from the mirror used by the initial read. Then only the sectors that
are really unreadable are taken from another mirror. This includes sectors
without an extent, as RAID56 uses them to calculate P/Q.

Sectors which can be read this time are counted as unverified_errors, as
scrub did for non-RAID56 data before the rework. Otherwise the failed read
would not show up in the scrub statistics if all of them are fine.

This costs up to 16 more reads for each stripe with a read error. If the
source device of a RAID56 dev-replace is missing or avoided, each of them
is a rebuild of its own.

Metadata and sectors with a checksum are not affected, they are verified
after each read and still go to the other mirrors first.

Fixes: 9ecb5ef543d3 ("btrfs: scrub: introduce the main read repair worker for scrub_stripe")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index a7aa41cc6fd..60eb8004a3b 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -136,6 +136,9 @@ struct scrub_stripe {
 
 	u16 mirror_num;
 
+	/* The mirror used by the initial read, see scrub_submit_initial_read(). */
+	u16 initial_read_mirror;
+
 	/* Should be stripe_len / sectorsize. */
 	u16 nr_sectors;
 
@@ -328,6 +331,7 @@ struct scrub_error_records {
 	unsigned int nr_csum_errors;
 	unsigned int nr_meta_errors;
 	unsigned int nr_meta_gen_errors;
+	unsigned int nr_unverified_errors;
 };
 
 static void release_scrub_stripe(struct scrub_stripe *stripe)
@@ -1167,16 +1171,61 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 	sctx->stat.uncorrectable_errors +=
 		bitmap_weight(&error_bitmap, stripe->nr_sectors);
 	sctx->stat.corrected_errors += nr_repaired_sectors;
+	sctx->stat.unverified_errors += errors->nr_unverified_errors;
 	spin_unlock(&sctx->stat_lock);
 }
 
 static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *stripe,
 				unsigned long write_bitmap, bool dev_replace);
 
+/*
+ * Re-read the failed sectors which have no checksum, sector-by-sector and from
+ * the same mirror.
+ *
+ * One bad sector fails the whole read, thus most of the failed sectors may be
+ * fine.  Without a checksum a bad copy or rebuild from another mirror would be
+ * accepted, and overwrite the good sector.  So only use other mirrors for the
+ * sectors which cannot be read.
+ *
+ * This includes sectors without an extent.  RAID56 needs them to calculate P/Q.
+ *
+ * Return the number of sectors with an extent which can be read this time.
+ */
+static unsigned int scrub_reread_nocsum_sectors(struct scrub_stripe *stripe)
+{
+	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
+	const unsigned long io_error_bitmap = scrub_bitmap_read_io_error(stripe);
+	unsigned int nr_good = 0;
+	int i;
+
+	for_each_set_bit(i, &io_error_bitmap, stripe->nr_sectors) {
+		struct btrfs_bio *bbio;
+
+		if (scrub_bitmap_test_bit_is_metadata(stripe, i) ||
+		    stripe->sectors[i].csum)
+			continue;
+
+		bbio = alloc_scrub_bbio(fs_info, REQ_OP_READ,
+					stripe->logical +
+					(i << fs_info->sectorsize_bits),
+					scrub_repair_read_endio, stripe);
+		scrub_bio_add_sector(bbio, stripe, i);
+		scrub_submit_repair_read_bio(stripe, bbio,
+					     stripe->initial_read_mirror, true);
+		if (scrub_bitmap_test_bit_io_error(stripe, i))
+			continue;
+		scrub_bitmap_clear_bit_error(stripe, i);
+		if (scrub_bitmap_test_bit_has_extent(stripe, i))
+			nr_good++;
+	}
+	return nr_good;
+}
+
 /*
  * The main entrance for all read related scrub work, including:
  *
  * - Wait for the initial read to finish
+ * - Re-read failed sectors without a checksum, sector-by-sector
  * - Verify and locate any bad sectors
  * - Go through the remaining mirrors and try to read as large blocksize as
  *   possible
@@ -1202,6 +1251,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 	ASSERT(stripe->mirror_num >= 1, "stripe->mirror_num=%d", stripe->mirror_num);
 
 	wait_scrub_stripe_io(stripe);
+	errors.nr_unverified_errors = scrub_reread_nocsum_sectors(stripe);
 	scrub_verify_one_stripe(stripe, scrub_bitmap_read_has_extent(stripe));
 	/* Save the initial failed bitmap for later repair and report usage. */
 	errors.init_error_bitmap = scrub_bitmap_read_error(stripe);
@@ -1835,6 +1885,7 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe)
 	int mirror = stripe->mirror_num;
 	int i;
 
+	stripe->initial_read_mirror = mirror;
 	/* The extra ref is dropped after all bios are submitted. */
 	scrub_stripe_get_io(stripe);
 
@@ -1941,6 +1992,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 
 		mirror = calc_next_mirror(mirror, num_copies);
 	}
+	stripe->initial_read_mirror = mirror;
 	btrfs_submit_bbio(bbio, mirror);
 }
 
-- 
2.98.0

