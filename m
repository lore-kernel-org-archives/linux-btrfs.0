Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485890;
	b=b998ExqP/l2PEYJe0rNzj8Qz+Pys5rS79Dwx7DdcBDhc/LkeTtX1UcI6AJTLhYOlN/Pk
	 YdqJUwazgBAqmuj5kj52Dbi1OGNm3NvaiQJhEd3NITSWrggMRzgAWo2laOZodbDWulRWM
	 AEuvj78jMVD/CCi1dpwdeYQgbZgT9hqv1VTszcj60tupJfIdzQcJuyReGalfwE02867Ov
	 hRmTpaNHRDT+24LbxBZV/nsEy6Ivo2vQcFPJ0rkm7J1wLk0OfQnJRWu/EsLM3mMEUayog
	 ez0a1JO+A2SuhrBTak/2hEbMjiln2zU2eZqspWTKEH0GdvX8mI4bi6w1bTD5cwpuPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xY0NGNGnlX0gG71D4vyBLton7Zo+a9llK/ll+Fd3ZF8=;
	b=4N7UAfGMZc40TWjm0mZXgmQAKMHaQKVEuT1BxRExtdP5jy7sQVSIuNKolnik8hfaIPgF
	 F7lJxdw5ZqIcm5/uNLrG7Y0LV0g4ashdILUiZioafzbmE6kiyi0qFv42d++lqclfeIWDa
	 90G1yQtCWh4dX+jQ6hlsMV6gFsiH10bdZWb5wgxMFatbYSIaPdpaNgRZRao6MJ0YtuD9/
	 9GBSGp2sTGPpCJVD7DZ80qF0PFBYMRRJ/xJ9Yd+3HHff609ZHR5TDM7VcyK5c90xCLxFu
	 +ndqpxyd1djGn3Yl/EBz/KQ7P4sqDE/J+OZXm8C36dg1kpRuoJ/uiKkX3SxfL8c4wUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04PjVtC3;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CE1606A335
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 19:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CE1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04PjVtC3
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-865e37abe77so3810840a34.2
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 11:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485888; x=1799090688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xY0NGNGnlX0gG71D4vyBLton7Zo+a9llK/ll+Fd3ZF8=;
        b=04PjVtC3y8LmpVUH5h30cize5XiyxQNNEJHVFw4eZNNRhFXzAGpxDOTBiCfdXhr/ZV
         xNHGVatKlrrKabC0VVhHCf+xrzlLJRznTFN8CJDmDIBczWRet2NY+AokqzuvfcdMwanR
         hac/R+XX7YSfGWc/Uw3AWGjp3dlVkHpRId41AJ+08PjbRKJOzF+8POmZptl2o/lxQuCZ
         4mTo9VkJknEoBQPMCF+Gksk/NYHq7RR/y1maNXURtYFrVIwidWYQ6rZeXBWu0xI1h5NU
         G8J8BCbCZlvW2vu2+HRPV6W+AaJKdfLQfPEfcw3lA2D3XLCFm1GkIXRAyYTtVRQKuOrA
         cISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485888; x=1799090688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xY0NGNGnlX0gG71D4vyBLton7Zo+a9llK/ll+Fd3ZF8=;
        b=VxTdBOBxueLZ2pGzatEyhuJjkAoWMmnMKZgofFDQRxiUEbbRE/qZnlqB5nh/Bhs07G
         pBGMn23ACUhiMe+jyJeZB5zixVGSL/WKOcXPXSCRNfMf6LwU42B2/Btg8w0psI1+f27u
         RHTr5WZXqLhwFmBtFW2DyEALrSbJb2DXB0MqdZl4CmaBaaXmstR1rcDpDm4LvaHcgtOm
         inptVOCF2B5GayExv4aWsWyc6ZWuCOj9ov95ISy1pPwtkVMQwTwXLmdoFV7DbH1qB/YQ
         ygvEkIX0LAytIJ8PVSrehmiOnW294LmpEf9SKdP0Fp/iQbdAGqupP5nD+lqd6DR89xHa
         C5Sg==
X-Gm-Message-State: AB4q+uGfGzNT5FXdhsFAasTdXnJGUsW8ZBZA1gtgTbBbt4bFmro3ohHX
	8R1nQXFC+KMm0dXK5vHprz6o+CHJTfCxbbGLOUITHgH8JxYSi/sW3Dvh
X-Gm-Gg: AZFdTZeXViWk5dCCgailtqs03KUmU9BFjkhjlGxq4pBKsN88TB/rX3aY+9WUNPzm3Gz
	gdnvfJZMWpD+pw/aRw8mD9r2OrsfoVw9BJ90uqshsDYduV3qlhCxK9Ptt7cWvvvVuKFEYKFMN5p
	ALiiOa5yryJWqGYvo2mPUSDTBl8XOJQkfOfakXc2i9gSjAd9+tEemG4WeR1KdQhlCwjjIQyCOE5
	ZLX4FH9OqU+3i5jIfckuSJ7hae/delrKqecKbhwapmVO/5hPfcxeRpgAt+DtoQnVWgg83IHXYoz
	9pXc0DvXxAjQGUpqp/weeEXZHHnQ8WVJRMnss8eRUKHGEPyP4vQ2FGSosKG+Ph5f5vxjx/ERY32
	JCwih7hEKmfu/3eQFmOiJ+KpKwwXQqkdZPaUmIhiwaj/7fdiwhYWx1ScmRk98/MO98HJF996GhW
	3euijul5M4mNXXYTNoKI46EIyshl0Kx+9/+eqh58lZInqkQHX9V47us5V0R+LMDKbMsxlFjXiVg
	T+70KfhiL0ngxF+yDAKm2MAIxn7T3BuPJrkONoLQWmdaXjPcZ6riOnzQ2rV+tlsd+FzXNp29PXX
	WiSKlgnPGLSBA0Lrcfr1hk3B6TJL7x7xzS6V/TRk3XklGYzxNPC67wdHhue/nhCLR32OmC0Jq2w
	v7C0i9tJKdQsnni7Rp49kWSvUAc1AQ8We4aw=
X-Received: by 2002:a05:6830:314a:b0:866:70ac:c1be with SMTP id 46e09a7af769-86684018e06mr16206851a34.20.1798485888420;
        Mon, 28 Dec 2026 11:24:48 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:48 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>
Subject: [PATCH 0/2] btrfs: zoned: filesystem can not be mounted after a clean unmount since 7.4
Date: Mon, 28 Dec 2026 19:24:05 +0000
Message-ID: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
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

Since v7.4 a zoned filesystem no longer removes its used-up SYSTEM block
groups. The sys_chunk_array of the super block has room for 21 (single
profile; 15 with DUP or RAID1), the error for the next one is ignored, and
after a clean unmount the mount fails:

  BTRFS critical (device zloop0): unable to find chunk map for logical 16907173888 length 16384
  BTRFS error (device zloop0): failed to read chunk root
  BTRFS error (device zloop0): open_ctree failed: -EIO

#regzbot introduced: cd5e2d2f2ea2
#regzbot title: btrfs: zoned: SYSTEM block groups pile up until the filesystem can not be mounted

Reproducer (needs CONFIG_BLK_DEV_ZONED_LOOP, v6.16+):

  modprobe zloop
  mkdir -p /tmp/zloop/0 /mnt/zoned
  echo "add id=0,capacity_mb=768,zone_size_mb=4,conv_zones=0,base_dir=/tmp/zloop" \
        > /dev/zloop-control
  mkfs.btrfs -f -m single -d single /dev/zloop0
  mount /dev/zloop0 /mnt/zoned
  head -c 100M /dev/zero > /mnt/zoned/file
  for i in $(seq 130); do
          btrfs balance start -d /mnt/zoned
          btrfs filesystem sync /mnt/zoned; sleep 1
  done
  btrfs filesystem df /mnt/zoned    # System total: 108 MiB instead of 4
  umount /mnt/zoned
  mount /dev/zloop0 /mnt/zoned

To clean up: umount /mnt/zoned; echo "remove id=0" > /dev/zloop-control;
rm -r /tmp/zloop

SYSTEM block groups (4 MiB each) after 10, 20, 30 ... 130 balances with these
commands (for-next is 305eb10105bd; a scripted version on null_blk with more
checks gave the same picture in 3 or more runs per kernel):

  v7.3, cd5e2d2f2ea2~1     1 1 1 ... 1 1       mounts
  cd5e2d2f2ea2             3 5 7 ... 25 27     mount fails
  v7.4, for-next           3 5 7 ... 25 27     mount fails
  for-next + patch 1       1 1 1 ... 1 1       mounts

The balance is only the fastest way to allocate and remove block groups. The
automatic reclaim does the same: I first saw it with fsyncs of small files on
a nearly full disk.

Cause: the commit added a condition to btrfs_delete_unused_bgs() that keeps a
SYSTEM block group if the space info without it would be smaller than
system_space_target(), and that target counts zone_unusable. A zoned block
group that was written to its end is all zone_unusable, so it is nearly
always kept. Patch 1 changes that. Regular disks are not affected,
zone_unusable is 0 there. The early allocation in reserve_chunk_space() and
the follow-up 5612507486cdb are not involved: with the early allocation
switched off the count grows in the same way.

Patch 2 is an older problem (v5.14) that turns this into a filesystem that
can not be mounted: the -EFBIG of the full array is ignored. With patch 2 the
22nd allocation aborts instead; such a filesystem mounts and recovers with
patch 1 (with -o skip_balance if a balance was running). Patch 1 is for 7.4
stable, patch 2 for 5.15 and later.

On a real disk it takes longer, some 40 TB written and freed again with
256 MiB zones. But it never recovers: unmounting and mounting does not remove
them on 7.4.

Workaround on 7.4: "btrfs balance start -f -s" removes them while the
filesystem is mounted (8 > 1 and 5 > 1 here), but only before the array is
full: with up to 21 SYSTEM block groups (single profile) the filesystem
still mounts. After that I found no way back: mount -o ro, rescue=all,
usebackuproot, btrfs check and btrfs restore all fail on such a disk.

George Gaidarov (2):
  btrfs: zoned: remove used-up SYSTEM block groups again
  btrfs: abort the transaction if the system chunk array is full

 fs/btrfs/block-group.c |  8 ++++++--
 fs/btrfs/volumes.c     | 10 +++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

-- 
2.56.1

