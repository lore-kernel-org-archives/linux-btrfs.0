Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383184;
	b=5lFM5ThRol5Nsh67m06ASXES7dmG93AxU1OInavOuDxKjXXFtC7QpfbdM7YX7zaWGGJq
	 eZ5aTtWsHjUGvEBWMlIbpMrBugiIn4jLqLfG9sR2zW+i/3EDhWvqt6y7rQyCmdYPhIcpV
	 HSohWC0rmqT20tk+tdz3OA180oCBeMlE23CBjdTdywxWSw9T2ewrHroH77WJyZhc00uVE
	 y68WQA3VrvR3oPbmXblICI5O4FwRzJZjPJ73qCmHoARuvOtxIOR+hqBFVTer/c/8VNBTX
	 ThR2PP5rZBJ7y8C00bdc06WdD5KRbAUPnO+FBwE5C06eXVS5jM7vGOmpMymI63FnyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YvDOWMnKgdoGq1FWEdTW9tKqudruM5eVmpCGHy+r3B4=;
	b=TItD1PHtg0yB9TQYW0pg0Qu4xR1CCvYTekoRT3Zak9fX/Rcn07qdkhKfkije7ZNCsO9J
	 0FeqYAKArCTW/nXVsJSt8cHHDqf8RKlNeHe/7++PVNuN+hMDcn9hgT5WxOjVWH3Fq79l9
	 vNWReQVfs1hZ4F/GLVzFhnqPNHs5jp+W7eG6c20Luq+HJy1Lnqexc3KTPDZj2PSn/nZ5z
	 f6zXN2UAP20NAjaepKxehKUp5fUebybhQCANyN5+1GHy1wJvxhOEDiVF4Dqt9zjks3QyE
	 RkQuagMUrrbdwvio1ZJPG45YaPXJlgow/BFaYY/6iOUCsnZEIMCst/nXgu0VUjc2Nwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9CUsSxa;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F0C606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 14:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9CUsSxa
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so28085655e9.2
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 06:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383183; x=1798987983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YvDOWMnKgdoGq1FWEdTW9tKqudruM5eVmpCGHy+r3B4=;
        b=K9CUsSxa5gb+KUJ+6RlvuvINLm1FQH6vQyMYbj5GfNqlCknCBjqbD9cH6DYWB2r06k
         qAigESOK0is5N/S7O4qh7aCzDdvUH07C44YWzqFee2urLy4v2WvpNR//uPT7lsJdAcBD
         F80yCZ/ybGVqHqrTfpvHOW5JsttJMmltCePvxwS+J/X7rqQZOUsP/kVSzHP0t6Laudhz
         VAn4OI+hUCs6tUbFjvcoF5NH6OlqBHRcZ4Eg1MSwlR3JYwRmFRAwWc/orBzWeHY+aUDo
         yBpQO7j3cnF6trpp2MtarcifbgOVVoJhcn/doYXClPn155yfp621nfrqAzOgaxGkY2pF
         Wvqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383183; x=1798987983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvDOWMnKgdoGq1FWEdTW9tKqudruM5eVmpCGHy+r3B4=;
        b=UTTXVtN+1g6VzI5TZgPpmdfFDzCNr8cLDUq1oECthmbZSEIYl2bBvlH9cDL5kjrWoA
         s8t2fnsclKrclGD1ybdIAC/Xkxb9pr93AKNR6Ht+kfSrNXWACeq6Cfy3z70iSz3qf3RC
         RnSQJm/6CInK7k2Fe9R7a2Ntpnm/M8QJZ1GSId55IE4JQdm+Z1pWZkI6Iu7UJm82hgWm
         +jiVoWBcj0HJnAKSBL4DvJZGDJ8oheRRhXtykEb0z5xre7DoNQTiNN+oonDvDc5FFllj
         kCrsNRdN5iz3BuIK+XdmfL2RFXmt41fkFVTsEAvYyztcETTQg65z3wl5FGc3W4b2NSkI
         qglg==
X-Gm-Message-State: AB4q+uGNrpsDpEvZS+NgX+Ay4z8sqwBXG/zVCBLArIX5Lqh2hXBkLwCZ
	WlMt6yJNb6tO4lZZO4Bwh6Y602E0WITCP2v7O3MzJAT09D+bkdrw7ww8433OTQ==
X-Gm-Gg: AZFdTZdkRuSm3itd1wSOTiX+3lb/WjZ/gmm+mrP14gkn6e7c8wrULUIjPfPfKhE4Hmp
	JTcBR1Fw9WFkIJHEqjPltIfWLwlkOVn6f+wly9v1TFTNr97MLSx2SmUB5dFhAHcNOFxI8zGZ7MD
	uf+xsuKixZrHS/5TC1hw+5iKvzLHdgAemyRPlKrhDefEvqOULMmOYIUzlfIukfVO5LoUSphOLXN
	o/5CgUclXgYmHq8pfJViuSPSsYdXolDmc7jfk71+sXCFCMJUInj9yDZVNbnjux6PiFxdVpb8r8n
	5ru9lgyvQNNcG+CO9fj+KfzKugA/3PC2+aUypH6WVNMVSnrcnaTIkacIkYm2nW+dteA+3vGPsRW
	MAylUUwTXRSyELqjsAzqt2mZtAC8y/na9m3qQWmjqp2PyIFwCuc60baP09tfavzB4rgv8blUT0W
	iMeRi/2fvlCDApuENCBOCvPz2LviCFeuuMZMs7Sfgfzd0J958qMhYOkZDJezL4Qba09PFV4H2TK
	2uGRSKbyEfkSnXAcIdqFSVEk86BEcHW0MF4+RY3vpX4wuMCnOecojUQX98rB/wUqPGCQTgeBSlr
	d9Xt7YKZiQSzHRcvCmEI9xuJZUwz3mfy1IAb7y2IeQc5Bzj+dv4NvafFnAMK3SJaNt8XlAEvVsA
	rrumXgJc6zgaJyvpYlyF4x554CAgoPsUAfCZxwu+i05HZHZuDgAsNzEjd4FBN6z0=
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr211804175e9.1.1798383182556;
        Sun, 27 Dec 2026 06:53:02 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm645563195e9.12.2026.12.27.06.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:53:02 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH] btrfs: scrub: do not use a wrong rebuild for readable sectors
Date: Sun, 27 Dec 2026 15:53:01 +0100
Message-ID: <20261227145301.1108975-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The initial read of a scrub stripe is one 64K bio, so a single bad sector
fails the read of all 16 sectors. scrub_stripe_read_repair_worker() then
reads all of them from the next mirror, and only goes back to the original
mirror sector-by-sector if that fails.

Sectors without a checksum cannot be verified, so whatever the next mirror
returns is accepted. Sectors without an extent never have their error
cleared, so all mirrors are tried and the last one is used. For RAID5 and
RAID6 both the next and the last mirror are rebuilds, which are wrong if
the parity is wrong. If the device with that parity is replaced, there are
two problems:

- Files with checksums are affected if other sectors of the same vertical
  stripe are free. The wrong rebuild of the free sectors is used to
  calculate the new parity, so it is wrong as well. The replace reports
  success, but the files cannot be rebuilt from it if another device fails.

- For files without checksums, the wrong rebuild is also written back over
  the 15 sectors which were fine.

The first one happens with and without -r. The second one is an old
problem too, but with -r it was hidden, as the data stripes were rebuilt
right away and not written back. Commit 8d515f556810 ("btrfs: scrub: do
not rebuild healthy data stripes for replace -r") exposed it there.

Read the failed sectors without a checksum again one by one, from the
mirror used by the initial read. Then only the sectors that are really
unreadable are taken from another mirror. This includes sectors without an
extent.

If no failed sector is left after that, the failed read is counted in
unverified_errors. This does not apply to the data stripes which are read
to check or replace P/Q, as their errors are not reported there.

This costs up to 16 more reads for each stripe with a read error, which all
fail if the device rejects every read. If the initial read was a rebuild,
each of them is a rebuild too. Metadata and sectors with a checksum are
handled as before.

This does not fix free sectors which are really unreadable. The last mirror
is still used for them, even if it could not be read. For RAID6 that is a
rebuild from both P and Q, so it is wrong if one of them is wrong, even if
another mirror was good.

Fixes: 9ecb5ef543d3 ("btrfs: scrub: introduce the main read repair worker for scrub_stripe")
Fixes: 8d515f556810 ("btrfs: scrub: do not rebuild healthy data stripes for replace -r")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---

This was patch 1/3 of v1 of the scrub series, and I dropped it as it looked
like a NODATASUM only problem. It is not: files with checksums can be lost
too, with and without -r. Sashiko pointed at the free sectors when I checked
v2, and a test with a read error and a wrong parity confirmed it today.

In that test 192 of 2880 files with checksums were lost after another device
failed (3 of 3 runs), and none with this patch.

8d515f556810 from the same series also exposed the NODATASUM part for -r, so
this should go in together with it. The only change to v1 is how
unverified_errors is counted.

This script prints BAD without the patch and good with it. With
"-o nodatasum", count=32 and "replace start -r", the file is already wrong
before the device is lost.

  set -e
  mkfs.btrfs -q -f -d raid5 -m raid1 $dev1 $dev2 $dev3
  mount $dev1 $mnt
  # Fill one data stripe, and only the first block of the other one.
  dd if=/dev/urandom of=$mnt/file bs=4K count=17 status=none
  sync
  sum=$(md5sum < $mnt/file)
  start=$(filefrag -v $mnt/file | awk '$1 == "0:" { print $4 * 4096 }')
  # map <logical> <mirror>: mirror 1 is the data, mirror 2 the parity.
  map() {
  	btrfs-map-logical -l $start -b 131072 $dev1 |
  		awk -v l=$1 -v m=$2 '$2 == m && $4 == l { print $6, $8; exit }'
  }
  read _ data <<< "$(map $start 1)"
  read phys parity <<< "$(map $start 2)"
  read bad other <<< "$(map $((start + 65536)) 1)"
  umount $mnt

  # Make the parity wrong, except for the first block.
  dd if=/dev/urandom of=$parity bs=4K seek=$((phys / 4096 + 1)) count=15 \
  	conv=notrunc,fsync status=none
  # Make the only used block of the other data stripe unreadable.
  dmsetup create dust --table \
  	"0 $(blockdev --getsz $other) dust $other 0 4096"
  dmsetup message dust 0 addbadblock $((bad / 4096))
  dmsetup message dust 0 enable
  udevadm settle
  btrfs device scan --forget

  mount -o device=/dev/mapper/dust,device=$parity $data $mnt
  btrfs replace start -B -f $parity $dev4 $mnt
  umount $mnt
  dmsetup remove dust

  # Now lose the first data stripe, and rebuild it from the new parity.
  wipefs -q -a $data
  btrfs device scan --forget
  mount -o ro,degraded,device=$dev4 $other $mnt
  [ "$(md5sum < $mnt/file)" = "$sum" ] && echo good || echo BAD
  umount $mnt

 fs/btrfs/scrub.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index e19e2b30780..aa9b1458612 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -136,6 +136,9 @@ struct scrub_stripe {
 
 	u16 mirror_num;
 
+	/* The mirror used by the initial read, see scrub_submit_initial_read(). */
+	u16 initial_read_mirror;
+
 	/* Should be stripe_len / sectorsize. */
 	u16 nr_sectors;
 
@@ -330,6 +333,7 @@ struct scrub_error_records {
 	unsigned int nr_csum_errors;
 	unsigned int nr_meta_errors;
 	unsigned int nr_meta_gen_errors;
+	bool unverified_error;
 };
 
 static void release_scrub_stripe(struct scrub_stripe *stripe)
@@ -1170,16 +1174,57 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 	sctx->stat.uncorrectable_errors +=
 		bitmap_weight(&error_bitmap, stripe->nr_sectors);
 	sctx->stat.corrected_errors += nr_repaired_sectors;
+	sctx->stat.unverified_errors += errors->unverified_error;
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
+ * Return true if the initial read failed, but no failed sector is left now.
+ */
+static bool scrub_reread_nocsum_sectors(struct scrub_stripe *stripe)
+{
+	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
+	const unsigned long io_error_bitmap = scrub_bitmap_read_io_error(stripe);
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
+		if (!scrub_bitmap_test_bit_io_error(stripe, i))
+			scrub_bitmap_clear_bit_error(stripe, i);
+	}
+	return io_error_bitmap && scrub_bitmap_empty_io_error(stripe);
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
@@ -1205,6 +1250,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 	ASSERT(stripe->mirror_num >= 1, "stripe->mirror_num=%d", stripe->mirror_num);
 
 	wait_scrub_stripe_io(stripe);
+	errors.unverified_error = scrub_reread_nocsum_sectors(stripe);
 	scrub_verify_one_stripe(stripe, scrub_bitmap_read_has_extent(stripe));
 	/* Save the initial failed bitmap for later repair and report usage. */
 	errors.init_error_bitmap = scrub_bitmap_read_error(stripe);
@@ -1837,6 +1883,7 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mir
 	u64 stripe_len = stripe->stripe_len;
 	int i;
 
+	stripe->initial_read_mirror = mirror;
 	/* The extra ref is dropped after all bios are submitted. */
 	scrub_stripe_get_io(stripe);
 
@@ -1957,6 +2004,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 	for (unsigned int cur = 0; cur < nr_sectors; cur++)
 		scrub_bio_add_sector(bbio, stripe, cur);
 	scrub_stripe_get_io(stripe);
+	stripe->initial_read_mirror = mirror;
 	btrfs_submit_bbio(bbio, mirror);
 }
 

base-commit: bd31419c44f2e448345b959c53f709ae31a42407
-- 
2.98.0

