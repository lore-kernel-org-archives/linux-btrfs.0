Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056482;
	b=JhwO5czR/PT9lWEm12FnJlUu6Q8Eo8frMDhJSUEdcoFf283L58trb9HvYPzxH91J16ZG
	 zpU/rH4G4RuxEExpRmEum0H9C4DAiXGXA63lRvgur9wsw6Z5UA/ZpW8cbfg18X029olO3
	 XxkhZMeqpnBwlmUa1wbxnYIlW15so39LoHdt0gPwdiO2LsUMLa48m5I4389MzD0n7SiEB
	 rhqZuYdZv/biteCnKJfMYJ/uDgqbMKY6Xlso0l9xjfnTvj79et3D6fljrsI3/NhgMiw50
	 oYh+jgIn3k2uWH+oqmgoT/1w8vj/s5C1wavq0alG+W7eNeuhN+eI/1eGl/yRewHf6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Tfz4pa61lJweBUBs3SFSWMGGsMFLOczJm2gbJ9+aM0Y=;
	b=YHgMdrY1f0hXOpVQy7q67HXkNcswnbUPMw9VZWmx0EouJpXhPxhU6IGAmi7G5m7tQU0v
	 35UcxfCM9caeUHwoLNIomPCiPI34dXWj7lwbLaumgZC87smLQl3QUTA4cMxHy6aq+WzO0
	 6I8wcVdDWBUjWe7nPZnB5z1ZfcVXkMLn+Gin4vxezz2MyWJ470RgOWhoz4hM7uLQL24ll
	 PjV3xrnP0yeRmr1zJuUga1Drx4a/uG9v2MDGhPkgTZLLrgb7ScjG7kMKHU3PQ2qYpNI4e
	 i3t5DPRK73vRhcqsFmzaStypKIwQogcXYrT52HPNgFXAGxvFGmZnh10eL94uE7dMyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF3bTMfK;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF17D606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF17D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF3bTMfK
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f13c94e364so931195f8f.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056480; x=1798661280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tfz4pa61lJweBUBs3SFSWMGGsMFLOczJm2gbJ9+aM0Y=;
        b=pF3bTMfKSKo5GSLqqy96b5JdM0krm9pxqqbyPEwLH4wjYSuh/n7Gn+lpFq4go1LyLO
         +2iaVOUI4oC/+OSKFHE2dgN4susq40FJ0Cz5Z667xTa03zthfPU+kzt6dBFMTlvdcIvE
         B13xPpRjgbXcANN4QxZPnKM2EKKStHbClkz+g5YjmXpTBxDJA/oWwhJ1W5n0WBtPRL4V
         KjDi0tMLp3J+Vfesw70XRSRVO4UTdNOMPs6JGuU+JOtUiH2ieetHBgYXV+/zYRLrgGuh
         6yuDbPkk0GjpVAWt8srUlndLjtrU5+tQNoEkSVW+pWUMYPYbGon9zWeHUUb2kafqLJ4a
         ZWmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056480; x=1798661280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tfz4pa61lJweBUBs3SFSWMGGsMFLOczJm2gbJ9+aM0Y=;
        b=t8jLtjNutkcDblERK4wp+CGZMbOmABPTBfcxPDIcjXth5pK8KLonUljnOthkGyM3Ry
         gf5OrEMDxn0vq6azC890wKXLuEaodqlHU09YZI4iBW6cO50963aaRiGgM7YPIvPq+3FA
         PnRO6cT8TjLrlrcM3KXqAqmrIHQR8T9YlYyeCrv5tDhw/TgSzzVv8AtMkUnocQbkJYoK
         nWYsWipM6WchUqRn+2UUs5jbln7fKLtlt/77eT2OnSatOtEvR9u8cXgao5Cbw6QTGMim
         +rGc63VuTBpt6yWWi0qRtPaBa8fUQ30qPEBPvUGHtZZ6Zi/kFZ1kKRd+zdSSahcDtB11
         7QMA==
X-Gm-Message-State: AB4q+uFdGFy3KtwYI9xk+HbSs27ejpXVU5o8j+ORevg3WztsOIwfuM+h
	QBvXsJO5rGXfhxLOZOdUEyUPAPwtMTRjvNjlBJt2GQwyzuJreuK3pz0JYZm54ZAO
X-Gm-Gg: AZFdTZce1saio8C3UYXVs6kgDsF6bynGXwMKk3F5uEASgFUoiwzRu0UV92dwzpg+Lvd
	IuoTkqCojfH1kfmyRFEdIM8BjfmCxNfQnHIoaZcX90WTjNs3ikEHOzuoTGwHyzEKt842Sb1CDXN
	8qKLnxBh8rvX2N3QkdSsv+3wHzWI6TUB+3AY6/MMUVeOfPibVM/oTIZKSVsQ30lAVs1ehahx3vC
	bSxq+6WnsZeCnk2li5pZBoafEuVuBZ+BmeE2USeH1h5Wqq9LO06y9HzgN1/iTJGNDRyjlhiG63X
	r10wEDWLgjyye0sS+BGABtZwbm3iC0amHlgQKSYZXpxif8AQ9t7+8Y3iAF4LXvyGEE3m5/hxnrd
	9Rot1Xp07jvOSU3sEe+plH+qLL699c4WAwVa5v3DcX6uwS6sfxMDgN+sBTxa4n7hJnbPDEWxcEI
	1yzVxj09yS2RCD4zYRMLDgx/ZH2O7VXf7rwk3uekJ8Xg5IHg9vECF9hKBcCjUxHY3YtRXJhuS62
	XA7ruHmVKtTeKEiE2GUjvGthYaWpVHI6AIcUHIthBF4/BleaR25ChGkKkuE+eMMb/gFzOg+lV4d
	GcYPQt2Q01xsyIBelkBjPdZmt2Q1kJBbu3lhvXadzz20coHGV+VUBwdobWyHqy+/s06u+HoBPfK
	rrr907Ta5KScY7f9S3ZsV7qEW/Yi8chf3HYiWFeCwHQ==
X-Received: by 2002:a05:6000:26d2:b0:4f1:4b09:431f with SMTP id ffacd0b85a97d-4f14b094542mr3299510f8f.18.1798056479784;
        Wed, 23 Dec 2026 12:07:59 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm28390170f8f.58.2026.12.23.12.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:07:59 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH] btrfs: scrub: only update the replace cursor for a replace
Date: Wed, 23 Dec 2026 21:07:58 +0100
Message-ID: <20261223200758.1494579-1-caberliner@gmail.com>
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

scrub_enumerate_chunks() is used for scrub and dev-replace, but it moves
cursor_left and cursor_right of the replace in both cases.

No scrub can be started while a replace is running, but a scrub of another
device can already be running when the replace starts. For example, a scrub
of the whole filesystem may already be done with the source device, but not
with the others. Then the scrub sets the cursor to the offsets of its own
device.

If a transaction is committed after that, this cursor is written to the
replace item. If the scrub was ahead of the replace and the replace is
interrupted before it moves the cursor again, the resumed replace starts at
the wrong chunk. It finishes without any error, but the chunks before that
are missing or incomplete on the new device. Everything can still be read as
long as the other devices are fine, but these chunks lost their redundancy.

This can be reproduced with the following script:

  #!/bin/bash
  # Needs root and about 1G of free space in the current directory.
  mnt=$(mktemp -d)
  for i in 1 2 3; do
        truncate -s 6G img$i
        dev[$i]=$(losetup -f --show img$i)
  done

  mkfs.btrfs -q -f -d raid1 -m raid1 ${dev[1]} ${dev[2]}
  mount ${dev[1]} $mnt
  dd if=/dev/urandom of=$mnt/data bs=1M count=300 status=none
  sync

  # Start a slow scrub of device 1, and then a slow replace of device 2.
  info=/sys/fs/btrfs/$(findmnt -no UUID $mnt)/devinfo
  # Older btrfs-progs drop --limit too early, so set it here, too.
  echo 10M > $info/1/scrub_speed_max
  echo 10M > $info/2/scrub_speed_max
  btrfs scrub start -B --limit 10M ${dev[1]} &
  scrub=$!
  sleep 2
  btrfs replace start -B -f 2 ${dev[3]} $mnt &
  sleep 3

  # Let the scrub finish, then commit a transaction and interrupt the replace.
  echo 0 > $info/1/scrub_speed_max
  wait $scrub
  btrfs filesystem sync $mnt
  btrfs replace status -1 $mnt
  mount -o remount,ro $mnt
  wait
  echo 0 > $info/2/scrub_speed_max
  umount $mnt

  # Resume the replace, wait for it and check the result.
  mount ${dev[1]} $mnt
  btrfs replace status $mnt
  btrfs scrub start -B $mnt

  umount $mnt
  losetup -d ${dev[@]}
  rm img[123]
  rmdir $mnt

Without the fix, the scrub at the end finds csum errors for 252 of the
300 MiB of data on the new device, and a bad tree block. Only the first
48 MiB were copied before the interruption, but the resumed replace skipped
the rest.

Fix it by updating the cursor only if the chunk is copied for a replace.

Fixes: ff023aac3119 ("Btrfs: add code to scrub to copy read data to another disk")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
This applies on top of the following patch, which touches the same lines:

https://lore.kernel.org/linux-btrfs/20261223080100.362002-1-caberliner@gmail.com/

That one fixes the cursor after an interrupted chunk. It doesn't help here,
as the scrub also moves the cursor after its own chunks are complete.

 fs/btrfs/scrub.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index e70e5b4be2b..f230f4baaa3 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2933,11 +2933,14 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		}
 
 		scrub_pause_off(fs_info);
-		down_write(&dev_replace->rwsem);
-		dev_replace->cursor_right = found_key.offset + dev_extent_len;
-		dev_replace->cursor_left = found_key.offset;
-		dev_replace->item_needs_writeback = true;
-		up_write(&dev_replace->rwsem);
+		/* A scrub of another device can run at the same time. */
+		if (sctx->is_dev_replace) {
+			down_write(&dev_replace->rwsem);
+			dev_replace->cursor_right = found_key.offset + dev_extent_len;
+			dev_replace->cursor_left = found_key.offset;
+			dev_replace->item_needs_writeback = true;
+			up_write(&dev_replace->rwsem);
+		}
 
 		ret = scrub_chunk(sctx, cache, scrub_dev, found_key.offset,
 				  dev_extent_len);
@@ -2950,7 +2953,7 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		 * If the copy got interrupted, keep the cursor at the start of
 		 * this chunk, so that a resumed replace copies all of it.
 		 */
-		if (!ret) {
+		if (!ret && sctx->is_dev_replace) {
 			down_write(&dev_replace->rwsem);
 			dev_replace->cursor_left = dev_replace->cursor_right;
 			dev_replace->item_needs_writeback = true;

base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
prerequisite-patch-id: ebdb10a4e18e478cea77902f4e386b5b61096f97
-- 
2.98.0

