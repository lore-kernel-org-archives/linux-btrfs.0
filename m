Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281887;
	b=fKY1VoptOlAxn1ID2hZqNw5W8+vbBrF2dGMkMFryprvkingBjLBiPcFy8JO9qa6vZNHv
	 DOkvgHcd1DM9T91sVrvV6O+ftafARZPxyWQ8nJtuwsYcKPMGgYVg2zvl818Q3D62SVzfw
	 WADyohssQo3Tnnsdh6qKLrjH8PUSOyV4fbCWhRMQPmRa+73CRnsGE4Xjpd+IIYELdAmLn
	 ocoANEcCrrF3Di3cIHc1AYjROhrH7ovGMy+aHzn3QIl2op5DjEBNuYZdoOmM56tw+4vdO
	 yfT8gd5Yp+DR8cTzQ57ZolAQ+pwVsb7kVnWbKaulraYjFybg2dl0+3F6q56pTeteYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j002UWrTvDSw9So1GBlo39uu1sG5QHEgUO4II/qmDpc=;
	b=Fvh64neAqCMlp1+D/9l/VcJBBCwkQWzulABq59ljs3XcyQAIVnCP0E9euy1YGWSzReLI
	 eUNhFb4xAnQmbQ0wVpvlWr0XAI6UQKXyTzswfysJh5PdrZlgSn3tI9YU+5BawbHoQnAk3
	 /q1S7rf+vqd+STE/CE8WQfeeFmEdDi6zPbvO5ZvUvpXkqac8OpH4Hte+inoYe1NWxc0z9
	 kwPnIk+hxNWslPBcXsMYejVthJYORN4Wt56h7HgtU2Mt/VH3IQXU9aalpDGIQpZaNxkbN
	 1jwM6kQQLuLrWqe3NFzd7qEK3WURX4FDdmUSuNvAAStGvJp+3qV3IY7TzNAZufCp9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fzmzs/yl";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C46606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 10:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzmzs/yl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so27576915e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 02:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281886; x=1798886686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j002UWrTvDSw9So1GBlo39uu1sG5QHEgUO4II/qmDpc=;
        b=Fzmzs/ylBnJtRuo6omqmLJLw1kLDVKSBUUQaOUnWB3vrtuvBDazcezfPP64U7cad0n
         /F2ecNtEOW8KMZ+x/GY+Tnbt+XNlPQSe2yApWPCOM5TxIqzLJLqn/ZAJuwoZ3Eo867Gp
         yIQXS3VqVALf8KIAKvCWqlKOFdwgNqqhy0dlbxaIfWoKoekwhbb/xr5GZb6A6JyeWbli
         I41zD1Gdvk7C8523jAmjh8j84S8UB08NXYfAUjbIo+FmbCw477SWM3E1y12X32ZQjynu
         GvzdN+zi9B6OnRcyjqQr/vvIFny6Pz2oEsSiEXkx3mgd2Kf10YFpzxaG82uZDOD1aR6l
         sqkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281886; x=1798886686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j002UWrTvDSw9So1GBlo39uu1sG5QHEgUO4II/qmDpc=;
        b=Uq0ms+dromNge4mV7vr2prXgwsGqyL2AL7grfd6C2AZqsGLNRWh8eF86fRwWPs++Ll
         Xlss6LeEyMy9EMElhNfKDfCHjLzDjhOwKSB5ygXbljD1+UFp+Z8mO6a2KirzJIJ7WkFQ
         yRlCMcnPydK0rKkfgod+BVmef/ympSeK2CDirpiiRmL0HLp+ZCk9CauE0dB/Ul/NtliY
         ZO7FnGrtGGW+m0OqQxs15BsQ3zgIzJ8ChLkh6vlM+2e6K1SoRCX/hsxcrlbsPxWnI5bb
         KYFP4ErMRdc/KLd58PkmpJJpsvfao6qJpIthTwpHm9F2+48sZOsAO+CnQelkB1QxCYUQ
         CHFQ==
X-Forwarded-Encrypted: i=1; AL+hErFuM4iFS2AMscMkIdYL0SAv1OVUh7us+1/IsudweHHg/rUjmPIitR+3JdO7xmSiP8snTn2BgJYbhTbt6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5xDJweHEcwrGJyKvK5/f7ZjvKaRRLTyLgtKRf64RASwcXiE6v
	+A+41kHLjfhDnA+YDufX5S9dllYUo9N13Ny0Hf+tOE1A4L1lv0BOIS3MqGIfvg==
X-Gm-Gg: AZFdTZfkDQBfHNXjm6Ihvf1+GrellCfjp7o8o/eUyKcOBFKrAFs9z5+6vWY966bT1LO
	XyH/semYmXkbzPfUTvEIzHsW143jNIX09OjZQwSnTIXTr/jytxSHFVmvnx2mFTcbWrnPhWRKSRc
	yLh0XLElmgT68OQsMK4xRFfs9lis6Mi0ZvOHEyr3iZBCfzUeCdYji72us/eiHluQzIm0V9h9MMC
	Q64bwTmE5ADpQnmKvppjdTiOk/7TZ2PzS5vAXS7Eh7x6q9ysqp2pbkLj2DZis0b/1RFc9k4QON2
	D0ov4nrz4vRxJQq8fR67iYmW2iShr1SDdY0yM/uL8sDtDikN5SUKdehLTxnxeMFghnQLVXvoHe9
	FO0jrt8LNdsKigUscqITOnizwsOxQ7v2zKDKSeNVfiSsDda4e3hG3J/rAvj2EkBF2K9KTbzvDJt
	EcP3fmlK2WgI3uZL8W3lP5sYCqTym4aqSYnkSg4Ia6VXmrn+i9z/NS1i9o07QMClj7vlRedTEaU
	Vwj1WLGRSKbxp/epP1Gada4ANysHM8wJdTQoajAQ7EEmvfpbKdtjvjRKQmIQe1cdlfHCTcGK+b9
	4q9HwaC7Fs86MNvKnKc8OxidzCPdEZYtGd4Jb/4BzIH5pbqTYYk+6sD52n2oFtw0+to3Y6k4BIX
	j0DJT2pNJuRYMmRwtcVKufLTWuusWWniEAyaUL/6/Z908jecE+VfTEEpbhXa5O0w=
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr142461355e9.14.1798281885434;
        Sat, 26 Dec 2026 02:44:45 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db35:e900:eab3:9fca:8314:a338])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm385656595e9.2.2026.12.26.02.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:44:45 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Umer Saleem <umer.saleem.lke@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for replace -r
Date: Sat, 26 Dec 2026 11:44:44 +0100
Message-ID: <20261226104444.269805-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <6e8fd5585a12260e1f0bbb73b7b2eb66@gmail.com>
References: <6e8fd5585a12260e1f0bbb73b7b2eb66@gmail.com>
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

Hi Umer,

thanks for the offer, that would be great. The patch is below. It goes on
top of patch 2/3 on for-next, without 1/3.

I could reproduce it on normal (not zoned) devices in a VM, with raid1 and
raid10 and garbage on the source device. Without the patch, data without a
checksum was wrong on the new device in 6 of 6 runs. With the patch
nothing was read from the source device, and all data was correct.

One thing it does not change: if the other mirror is bad, the errors are
still counted for the source device, and the bad mirror is not repaired.
The new device gets good data. It is the same without the stripe tree
today.

br
Christoph

Reproducer:

  #!/bin/bash
  # usage: replace-r-rst.sh <dev1> <dev2> <dev3>    ALL DATA ON THE DEVICES IS LOST
  # Needs CONFIG_BTRFS_EXPERIMENTAL=y and btrfs-progs with --enable-experimental.
  dev1=$1 dev2=$2 dev3=$3 mnt=$(mktemp -d)
  [ -b "$dev3" ] || { echo "usage: $0 <dev1> <dev2> <dev3>"; exit 1; }

  mkfs.btrfs -q -f -O raid-stripe-tree -d raid1 -m raid1 $dev1 $dev2 || exit 1
  mount -o nodatasum $dev1 $mnt || exit 1
  head -c 100M /dev/urandom > $mnt/file
  sync
  good=$(md5sum < $mnt/file)
  umount $mnt

  # Overwrite all data chunks on dev1 with garbage
  btrfs inspect-internal dump-tree -t chunk $dev1 |
  	awk '/ type /{len = $2; data = / type DATA/}
  	     data && /stripe [0-9]+ devid 1 offset/{print $6, len}' |
  	while read off len; do
  		dd if=/dev/urandom of=$dev1 bs=1M seek=$off count=$len \
  			oflag=seek_bytes iflag=count_bytes conv=notrunc status=none
  	done

  mount $dev2 $mnt || exit 1
  btrfs replace start -B -f -r 1 $dev3 $mnt || exit 1
  umount $mnt

  # Only use the new device
  btrfs device scan --forget
  mount -o degraded,ro $dev3 $mnt || exit 1
  if [ "$(md5sum < $mnt/file)" = "$good" ]; then
  	echo "OK: the new device has good data"
  else
  	echo "BAD: garbage was copied from the source device"
  fi
  umount $mnt; rmdir $mnt

-- >8 --
Subject: [PATCH] btrfs: scrub: avoid the source device for replace -r with the
 stripe tree

"btrfs replace start -r" should only read from the source device if there
is no other good copy. scrub_submit_initial_read() does this by starting
with the next mirror, but block groups using the raid stripe tree return
before that. scrub_submit_extent_sector_read() then always reads from the
source device.

For data without a checksum nobody notices if the source device returns
garbage. It is copied to the target device, although the other mirror is
good. Data with a checksum is read again from the other mirror.

Fix it by choosing the mirror before checking for the stripe tree, and
passing it to scrub_submit_extent_sector_read(). If the source device is
missing, this also avoids a failed read for each stripe.

Fixes: 9acaa64187f9 ("btrfs: scrub: implement raid stripe tree support")
Reported-by: Umer Saleem <umer.saleem.lke@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 50126a10ecf..56399e60753 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1825,14 +1825,13 @@ static u32 stripe_length(const struct scrub_stripe *stripe)
 		   stripe->bg->start + stripe->bg->length - stripe->logical);
 }
 
-static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe)
+static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mirror)
 {
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
 	struct btrfs_bio *bbio = NULL;
 	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->sectorsize_bits;
 	const unsigned long has_extent = scrub_bitmap_read_has_extent(stripe);
 	u64 stripe_len = stripe->stripe_len;
-	int mirror = stripe->mirror_num;
 	int i;
 
 	/* The extra ref is dropped after all bios are submitted. */
@@ -1939,8 +1938,15 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 	ASSERT(stripe->mirror_num > 0);
 	ASSERT(test_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state));
 
+	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
+		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
+						  stripe->bg->length);
+
+		mirror = calc_next_mirror(mirror, num_copies);
+	}
+
 	if (btrfs_need_stripe_tree_update(fs_info, stripe->bg->flags)) {
-		scrub_submit_extent_sector_read(stripe);
+		scrub_submit_extent_sector_read(stripe, mirror);
 		return;
 	}
 
@@ -1950,13 +1956,6 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 	for (unsigned int cur = 0; cur < nr_sectors; cur++)
 		scrub_bio_add_sector(bbio, stripe, cur);
 	scrub_stripe_get_io(stripe);
-
-	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
-		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
-						  stripe->bg->length);
-
-		mirror = calc_next_mirror(mirror, num_copies);
-	}
 	btrfs_submit_bbio(bbio, mirror);
 }
 
-- 
2.98.0

