Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014177;
	b=P7xiQRoe18ASbU5YBQF4aJpoUd6XRjMVrjArJhCsnn/WLEi3xmQtCby1TtaU9j9OH80H
	 I9G6ZPH3pdkzKRrFf6rMDQSRYQA2mQX8LRwGJPKwhdE06ta/7+yaHJR0X+z7R2ujrsNd5
	 WL1s4jLWN1jwUNBjVlMjVLffPiEM/+IEnygQjAcSsG9H90ItrIwB9nbqDspcSFQYgs5Lp
	 Q8Yr70fhejvWhhzOuaA6YmWdHaQ+jYiz9QsydlnIVPI+5w3e3QRYLwXXPgeLHKBvrNY1V
	 +Q45c86yymRA5Zz9ufgY5++JuWWUzUqXrOIo4jVPT4Ph8KKLHyhlhd92zEhX7exSPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MUsynp94WLc7mmLF3VtaZjYh7ghK8F92ji/7oogvneY=;
	b=mKWZCU9rpbzm9cnvv9UNWmdMdtK2mEI+BA27YT+nTQUp6X4OHX+v3AYzlJFILqEPMLWC
	 7TLandHc0ofqqZ3QqD0Q+fy7A79ISe7PREW6MO4lIfTH4xqXKPnq0HH/7vCpSz+5IFXjM
	 tMbq1pWum1Stx1OLTnaYaaj5B4Q//3fSKQglFr1hhZ8hY9OGRx3kPgZvsWLbCxVsD/wAh
	 EynrxunYqi1KOL0EH7/z665WkJDycoSveayfRaZYBI0A7+nxn0UhJ254Y9K54tdsIS9NU
	 Rq27LDM1BP2N6v7IIMHYz5DptyEy4yQSTbvGaczZNJeZd2kCjZuMZwajsSpGjjd8kQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLxGjIaY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D42606A333
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 08:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D42606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLxGjIaY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso13044705e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 00:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014176; x=1798618976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MUsynp94WLc7mmLF3VtaZjYh7ghK8F92ji/7oogvneY=;
        b=hLxGjIaYVLin8qXHnxU7CdRYNfDgUbiN97j4+p6c1AM7XLEtvP9IVfR5wDbPSEGlHY
         XerabbkXq1wZmm15GBFqlimirXUl1TZEbh3FwxsdXpEIEkN92StZDJWTai3oEqpwxjJT
         TQZqi+MYBOs8UrYETc0qxQYgjgde5K5PTdEc6/IAi9sbtpTLMLLphSm0Z5cUQxirg4Bn
         M7TG66IP4C6vrlKoc6nIakFhCYSCA8dq4X2X+U3e6fwT3LnwlsFGz5BmwBTLQtx+FDbe
         klbVFhiMrqI0h+KayUlzlkHKlyqNbHvY3q458CPm3FKK3Y3zYWiLhFWsI3btsPSvZddv
         teLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014176; x=1798618976;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUsynp94WLc7mmLF3VtaZjYh7ghK8F92ji/7oogvneY=;
        b=nY1YCRf1JjmNEKdRdNWBC77nchkcQbdmkK3dxFHskG5nsASsrw0cmeNnjNywGMk5mS
         PqEgmv7pxtoTGKRhsmJ20atRiZ6t7iTbhteS+w2XJ+lo2P9cxXyEO9mTFHwZkLfUiiMm
         Zs9abdIMxB02PV+w4EW4lkZq01FnpdSxwsRAg16xeWUNFM4GLzm4J3vfK8MFhmBMCbc3
         J+luWoTGAP8Pe3NBEMCZsj+sskZaQNtT9mfFnoEjKFwzl+uCZLAVmPUK/raTjub9Gxry
         JJyeuTW6CO5xROPCXBti9GyYBOVB6tmMic+/FoGStNdV+7z+UyoHtlrKxDWhI9JckWdk
         8gvg==
X-Gm-Message-State: AB4q+uGJBB9FH9U7NNI9UgjbpdfnoqQYjq7kUza+DB8FIWB9oPatNSaG
	XsANltaYZo/QWhXdXAJP87FQDwbiLPyxrCbme6P0B44bXbi/Lkroik6zK9HHgDk7
X-Gm-Gg: AZFdTZczTDQxOQNZrIV7o0exnuS4lFP4Ege9/kD54VbbFiCpQSXfhPIgBP99s1W9BFZ
	LI4HM5acL6Np6zZfzba1VUgjVjYAtKo1voDoCX2QmYnoEB+xH61MlmDka+fZiYXAZc459hFwSq1
	fQxKYozUQyGIXWPl/qvfjZpN2AfnnNvO3UCeg4PQ7Td7Y+VOyPjWScdtSAljiyIPPIyBmYshgBd
	EWYkBqLuoleh6yAYM2cKWJspGn/bd084lpc6Wn53qdOhPipPNq2nVOfh22GL6H6PGRL3ErHVAEt
	D9QMRJutSvYibdEpAWWebTvcuVCVWoUVE5e8/h+ySGxh/3CL8ME9C22U0EUy+dW1xVmQ1dnCvar
	bypwm4+zICKWCo+sTX7Zc98VZpwRoaw9gWVHou1ZMUscyDXvI5Ru8Rme5BlnYy7VCWl9R52f4i8
	+47gb+yckVVzV7N8nRgMbJl31/OwfgAsXoZGRI3AvSFCxvxoplXa8dIPWIIqh4185p+emn6J6QQ
	q36UC2VMo71SjVgQtc0ywqQd9lZHfNhKOEWj6e/5/bhdFCdxJz5iKeMZx8awgntgM1dGkbcGXJ2
	VdlOSo3NJrQ5+w50OwqB8jP5s32NuxBq/kDppXE9FkyWCf8O9pC0H9aKUXQpTVjqlq2hligssju
	WtQeFgnPDuyj2WHf2dX1PpHbjnzpfTkFo/+mznip8pQ==
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr83794135e9.4.1798014175617;
        Wed, 23 Dec 2026 00:22:55 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm360285485e9.3.2026.12.23.00.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:22:55 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@kernel.org>
Subject: [PATCH v2] btrfs: dev-replace: only advance the cursor after a complete chunk
Date: Wed, 23 Dec 2026 09:22:54 +0100
Message-ID: <20261223080100.362002-1-caberliner@gmail.com>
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

If a running replace is interrupted by a remount to read-only,
scrub_chunk() returns -ECANCELED in the middle of a chunk. But
scrub_enumerate_chunks() still sets cursor_left to cursor_right, which is
the end of that chunk.

If a transaction is committed after that, this cursor is written to the
replace item. The resumed replace then starts at the next chunk and
finishes without any error, but the rest of the interrupted chunk is
missing on the new device.

This can be reproduced with the following script:

  #!/bin/bash
  # Needs root and about 1G of free space in the current directory.
  mnt=$(mktemp -d)
  for i in 1 2 3; do
        truncate -s 6G img$i
        dev[$i]=$(losetup -f --show img$i)
  done

  mkfs.btrfs -q -f -d raid1 -m raid1 ${dev[1]} ${dev[2]}
  # With async discard the unused block groups are not deleted right away.
  mount -o nodiscard ${dev[1]} $mnt
  dd if=/dev/urandom of=$mnt/data bs=1M count=300 status=none
  sync
  fallocate -l 3G $mnt/prealloc
  sync

  # Slow down the replace, and interrupt it in the middle of the data.
  speed=/sys/fs/btrfs/$(findmnt -no UUID $mnt)/devinfo/2/scrub_speed_max
  echo 10M > $speed
  btrfs replace start -B -f 2 ${dev[3]} $mnt &
  sleep 3

  # The remount deletes the now unused block groups, stops the replace and
  # then commits the transaction.
  rm $mnt/prealloc
  mount -o remount,ro $mnt
  wait
  echo 0 > $speed
  umount $mnt

  # Resume the replace, wait for it and check the result.
  mount ${dev[1]} $mnt
  btrfs replace status $mnt
  btrfs scrub start -B $mnt

  umount $mnt
  losetup -d ${dev[@]}
  rm img[123]
  rmdir $mnt

Without the fix, the scrub at the end finds csum errors for about 270 MiB
on the new device, which is everything after the first 30 MiB copied before
the interruption.

Fix it by moving cursor_left only if scrub_chunk() returned 0, so that the
resumed replace copies the whole chunk again. The update stays before
btrfs_dec_block_group_ro(), as it has to be since commit 1a1a8b732c7e
("Btrfs: fix race setting block group back to RW mode during device
replace").

Fixes: 1a1a8b732c7e ("Btrfs: fix race setting block group back to RW mode during device replace")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Changelog:
v2:
- Rework the commit message
- Replace the test results with a script to reproduce the bug

Zoned devices are not covered, a resumed replace seems to skip block groups
there for another reason.

v1: https://lore.kernel.org/linux-btrfs/20261222094754.244112-1-caberliner@gmail.com/
fstests: https://lore.kernel.org/fstests/20261223080000.362001-1-caberliner@gmail.com/

 fs/btrfs/scrub.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 1a721623813..e70e5b4be2b 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2946,10 +2946,16 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 						      cache, found_key.offset))
 			ro_set = 0;
 
-		down_write(&dev_replace->rwsem);
-		dev_replace->cursor_left = dev_replace->cursor_right;
-		dev_replace->item_needs_writeback = true;
-		up_write(&dev_replace->rwsem);
+		/*
+		 * If the copy got interrupted, keep the cursor at the start of
+		 * this chunk, so that a resumed replace copies all of it.
+		 */
+		if (!ret) {
+			down_write(&dev_replace->rwsem);
+			dev_replace->cursor_left = dev_replace->cursor_right;
+			dev_replace->item_needs_writeback = true;
+			up_write(&dev_replace->rwsem);
+		}
 
 		if (ro_set)
 			btrfs_dec_block_group_ro(cache);

base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
-- 
2.98.0

