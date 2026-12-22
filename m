Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934962;
	b=rPd+BpVRPhwOZbIJo33o+npJAF48c1ZcoklNp51i2M/MQmVHw7LOzfRq2MtJ0Wf36fJC
	 aHJWrZujWSstjcC8te5FC3cjwpAp6YA8bvq/xBQOSDwT9Ft/wtF2qBdGjA+ZHRJOqUtDD
	 HuCNbHnhcWtrRuKCc/64dBgNk6BmxijsP/pOhysLIGd1xspN1X7jlaVVcxB8xVgm2pFwI
	 yPO6pfkBmeChc9auoNSMlasDpAjChkq/KeOkVZ5ZDChl/4mOvr1VC7OjclJyeNaBQjZDe
	 k42XkmGToj1nx8n2U3sj+jQuvug5931+kfpPc9UkMtNLbbeMmJ+1JOFooJbNgdC0VMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jVBneHoK4hpslXPqVuPR4V5ar/ji9UknqQUHC6xLJGY=;
	b=TMe7y8BOHioDRiTHkn8x+l90k0+mbSc0iiiwd/j0c5zKeXOnnWfcp4MEg8/88FwrmucZ
	 /N6RXk8DQ5vgcwTTyRWM0FxjnkH0BeI1uJbAoLWR1ObUQEfMsv+hm7fAeN2+xRf7o9VEp
	 s5vGybacjcTdPJ8nkAUekBVSMMg7g/5Th4igSWfj8H5B/EJdVIex10QEuEuY3DenTT03F
	 HtbXHGKXc+LBYTMrHYwh42uM36QRxpTR0RXIqTc4m06x9jqiJfraq5y9KNcp4l4ZzJ7WP
	 bMXuIvTaH2v8hmOFeIEVJ0LeXOP3x/DEF3DnsmWTZ65qxP1CuHSz9TkI3mws5GL442w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MX4FBIDV;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700C5606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MX4FBIDV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so4904295e9.2
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 02:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934961; x=1798539761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVBneHoK4hpslXPqVuPR4V5ar/ji9UknqQUHC6xLJGY=;
        b=MX4FBIDVZ7rtHIzNjZGfy6CLwrL5mC5yAa8oGKmTZ7m2e7CCiaYbfvC5bEUrsgNbuQ
         ZnjiRggMWRFR2CFFf/mLAmPVVGSwX0IrQtQeu9exICNHApHQIscn+gYGF1YPQF2Hq5wx
         22ZvnvzOhBdu0b2H84C+5Xqw2LNiW3BxaN5Y1a+DYQHXzi+hcLwCXudj76f1EHKv6iO2
         ThWjtj2mEwW4N1lBuyt8mWAJIrn2u9qLgaWfP+UtRI7sZa88Uj3gpFk4Uz4oa4WGSDkf
         oCeim5Xnl9QU7ItlOByfXswtqkoq0Jja7GObSw9+NsQdLraL/fidr+hXUDiQXEnnkfBi
         F/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934961; x=1798539761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVBneHoK4hpslXPqVuPR4V5ar/ji9UknqQUHC6xLJGY=;
        b=LWdAgp08hbhM0nmZ5J3WXCut/8kkuJcCSSO0VnEGxQ73UnM75UZPV8bM6QyhQGxJDp
         F6SL+2ZjmxbeRYwgWdb4ag3FsgztnS1cPXRjHJLE6uj3Vo1d1hBy7aktzoJw1atzZcUQ
         pwvNLMVJsBGYUv0fIOEqlqf9guwFTsTQAG9oOdYY7v5l2HSOJeV7Ukav9Muj12rcQT/5
         vQJJJ8+tPXDHByvbYDg84N2W+7mWWhMQgYM54XN9dEmWMKmz8hy1HhhqMbE7Hg/95Kw7
         c9lBgtSNUIDWAn+TT8G07ddSPCnVTAW1ezcG7i4Pc9/SJ+q8CEmKSfV9SE9kaGmeOfHd
         3E1Q==
X-Gm-Message-State: AB4q+uEJ3Kl1qDMRHAwKx13KOCmT/PsdMTIX/rHL9aXah12aKi1EQaD7
	+2qwe209dz/00GobfSKpW6uWv6II2DM8fRjtZxXFyeiubaC1q9Wa3l+fHZD0Cw==
X-Gm-Gg: AZFdTZfIKX6lKVFimSj9ThMp/qoIXIWlk8YWT0HgP1uoscyHhkmp/VvFIw0cq/dF01V
	VFvhs4e2fgGWui/7DIUuWkrhuhgw78QXctqOJbPrsBaearfNri0TqyxilVFEkp4RFBIiTzQYWaZ
	EKT7ill/cs6e2IpoYUUw1hS+bLKBl84u4h5K5nxVVn1tRFR4W05QO8rIYBrs95wmxxxcejqcy1s
	mE4gZauxzIiD2DKQWQss/wUGNcvWgo2BcjbAsqj1fhVp9UruLu4S8ytHZLcTlBJpJC7uHMhCcBC
	VX7U0i5VdaIBC8vEMc0JofVeag/BLITDNSS6i6B+E9dEkwziMZ8XmsDfufhi2ixuS4ShlPJSbIC
	k8Fb6LAQN+BSM0wcY8yQTE+tc92vhJwFnzvnT5eTWEY61yO2r9aecbqWap6iCua91mSwwtzbJTC
	1f3axDnb4ZJnhWDKLxZPkjHYpcai+CmiwkeTkyEwNc4s2IZSDJ6Ax2JI129B7yzEJBKymN6fUIB
	iZq4WPIfuJewRsVsuBFimAdVz9zamW6o44ktLw+dXwlKzMCsAzFH+KX3js8geDrQ2Vsgkffqf/o
	1g7WlxnEdbHW7BsArlC5WeGbtJVRhHuOm7OjRb0RbGaKyRXWqadR/9okqdzF3M4MBNmCmdd34/u
	UOlw7siuEMVcRJgQ4hEm2FvTLKFvpTm8hCefRsR0zGlzKO/4e9R+QdCPdCnp26Q==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr30645975e9.24.1797934960598;
        Tue, 22 Dec 2026 02:22:40 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db3d:8a00:7e0d:6f9:5d52:b09c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5683184f8f.33.2026.12.22.02.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:22:40 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH] btrfs: raid56: rebuild reads from a missing device in one go
Date: Tue, 22 Dec 2026 11:22:39 +0100
Message-ID: <20261222102239.289467-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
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

If a device is missing, btrfs still maps raid5/6 reads of its data to
that device. Such a read fails at once in btrfs_submit_dev_bio(), and
the repair code then rebuilds the range block by block. Each of these
rebuilds reads the full stripe from the remaining devices again: up to
16 times for one 64K data stripe with 4K blocks.

The rebuilds do not use cached sectors since commit f6065f8edeb2
("btrfs: raid56: don't trust any cached sector in
__raid56_parity_recover()"), because those can be stale. This patch does
not change that, it only avoids the many small rebuilds.

The mirrored profiles already check for a missing device before the read:
find_live_mirror(), used for raid1* and raid10, picks a mirror whose
device is present, if there is one. Add a similar check for raid5/6 when
the read is mapped. If the caller did not ask for a certain mirror and
the device is missing, use mirror 2, which rebuilds the whole range at
once. If the checksum of the result does not match, the repair code still
tries the other mirrors as before.

Also pass the mirror number of the mapping to raid56_parity_recover().
This is only a cleanup, 0 and 2 are handled the same way there.

Data read from the remaining devices with one device missing, average
over each device in turn, 400 MiB in large files and 52 MiB in 2000 small
files (VM):

                             before      after   change
  raid5, 3 devices, large  4534 MiB    534 MiB   -88%
  raid5, 3 devices, small   579 MiB    146 MiB   -75%
  raid6, 4 devices, large  5100 MiB    600 MiB   -88%
  raid6, 4 devices, small   652 MiB    165 MiB   -75%

Nothing changes if all devices are present. A device which is present but
returns errors is still repaired block by block.

Assisted-by: Claude
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
The patch and the tests were made with the help of an AI assistant
(Claude), only in a VM (4K sectors, 64K stripes).

No wrong data in the read tests, also with KASAN and large folios: raid5
with 3 and 4 devices, raid6 with 4 and 5 devices, one or two missing.

No data loss in the scrub and balance tests, with and without the patch
(one run each). The patch does not make a replace safer: if one more
device fails after a missing one was replaced, data can be lost with and
without the patch (raid5: 6 of 6 and 2 of 2 finished runs, raid6 with
two missing devices: 3 of 3 and 2 of 2).

7 more runs of the replace test (6 raid5, 1 raid6) hung at the end of the
replace and are not counted. All of them were on the unpatched kernel. No
run with the patch hung, but from the code I do not think that the patch
fixes the cause. I have not found it yet. Call traces and what I know so
far: https://github.com/Styx85/btrfs-raid5-raid1c3#under-investigation

 fs/btrfs/bio.c     |    2 +-
 fs/btrfs/raid56.c  |    8 ++++----
 fs/btrfs/volumes.c |   21 +++++++++++++++++++++
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c715c452ab9..74e4c01e5fd 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -566,7 +566,7 @@ static void btrfs_submit_bio(struct bio *bio, struct btrfs_io_context *bioc,
 		bio->bi_private = bioc;
 		bio->bi_end_io = btrfs_raid56_end_io;
 		if (bio_op(bio) == REQ_OP_READ)
-			raid56_parity_recover(bio, bioc, mirror_num);
+			raid56_parity_recover(bio, bioc, bioc->mirror_num);
 		else
 			raid56_parity_write(bio, bioc);
 	} else {
diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 60f270c3a33..6bf6d574020 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -2191,10 +2191,10 @@ static void set_rbio_raid6_extra_error(struct btrfs_raid_bio *rbio, int mirror_n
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
index b93fba0000c..e642182fb7a 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7249,6 +7249,18 @@ static void map_blocks_raid56_write(struct btrfs_chunk_map *map,
 	io_geom->stripe_offset = 0;
 }
 
+/* Check if the device with the data stripe of a RAID56 read is missing. */
+static bool raid56_data_dev_missing(const struct btrfs_chunk_map *map,
+				    const struct btrfs_io_geometry *io_geom)
+{
+	const int data_stripes = nr_data_stripes(map);
+	const u32 full_stripe_nr = io_geom->stripe_nr / data_stripes;
+	const u32 data_index = io_geom->stripe_nr % data_stripes;
+
+	/* The same rotation as in map_blocks_raid56_read(). */
+	return !map->stripes[(full_stripe_nr + data_index) % map->num_stripes].dev->bdev;
+}
+
 static void map_blocks_raid56_read(struct btrfs_chunk_map *map,
 				   struct btrfs_io_geometry *io_geom)
 {
@@ -7408,6 +7420,15 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		break;
 	case BTRFS_BLOCK_GROUP_RAID5:
 	case BTRFS_BLOCK_GROUP_RAID6:
+		/*
+		 * If the caller did not ask for a specific mirror, do not send
+		 * the read to a missing device. It would fail, and the repair
+		 * code would then rebuild the range block by block and read the
+		 * full stripe again for each block.
+		 */
+		if (op == BTRFS_MAP_READ && io_geom.mirror_num == 0 &&
+		    raid56_data_dev_missing(map, &io_geom))
+			io_geom.mirror_num = 2;
 		if (op != BTRFS_MAP_READ || io_geom.mirror_num > 1)
 			map_blocks_raid56_write(map, &io_geom, logical, length);
 		else

base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
-- 
2.56.1

