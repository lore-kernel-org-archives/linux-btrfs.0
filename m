Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390146;
	b=ZZtgjCDEMEn+YJBUsy67jf6N0f09Ai9Kv7yX0GjfrPhxqtYSsxKyqdyl/XYyN2zpJQ4p
	 7Vs6gkcjI+OJzLX2rqq/OR2hdamo4L5VtCrH54QJxDSmDauY85fgyhO0Tyks8FWUM/L1M
	 RXD9GJ6eQpC808K8S5HWB0LbMtbZ+X0MPNFbn8Cmu/vScCwPUsqGsgNzbf+XN4JfujpkT
	 ng+N/SqNI8xRcLpwiVmoGQyIoJs3tsJyKwhcW6gb6g74d6bDA5/fNj9aYM8LenHRt3pLv
	 etZ5FaCNEVcrQgXTC6yhh+Gb+zagZ2ovBVAch0KGcyMK7A9ZeDA3KE6SS34UhTw3EAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lYzhEzmOiSAZ9m2AhME6h2h2llaJfyF2NzqftIrFNdw=;
	b=gemM0iA70jibzmyyYqW7+ZJD8urNPqkEi85TtMAv6afLHsA1PcObNLtvFeOzf0GReMoN
	 UQQVrnevT+u4rKOlJ5AUvCP4mMs3MgWlY0orSgfvWbEzU8E388A5YZ4HteDCR6aDgmV1v
	 5TEHMxDVZx7h2Z3fzIc09apUhaJSC0FFgT1HVa9jKp7Em+4Df6WN512JmG8fZu4XE5Cfd
	 UijM6l1nORbhR7rfKt0f9vF0oIdNWaYbIKHfFYkUf4F0axl9qebKtBxnrnQ3xco/Tp8jZ
	 5UP3E6jDhDIaTlUVURHDiQomzyEa1DnTwrvHxkuQtkGhjHFUf4XGzhtP82L8WtyUnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Egfwgs3+;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B88606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Egfwgs3+
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59da68672dso726157166b.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390145; x=1798994945; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lYzhEzmOiSAZ9m2AhME6h2h2llaJfyF2NzqftIrFNdw=;
        b=Egfwgs3+ca31Ax4QU31l+vE8FOokM/SgYjFsqzGEA+jiDAzaefbTwnl5JDD9DwmneY
         2KAPYqilQ3XKnyPPQALN3ccK/tT6Wu/BP2D9qIK8NKBwLgvs2xFRMWwSuG4XdylmZlMs
         Kq19+2TMefstkS0MVc55nMYXEp4jI4IU7bE1Fl3mQiQrkVIyeVo3VvhxIuHbAzVqEmUg
         Ne2fRyRpI7dfdJhFgOeUZBoByurG/YW28cbudhUjBzTS1YLv7lKoTkzVygmtRGP5qqk3
         EpMG4rx6SIBdUlAciFcNT1A5HEpzbE3JZfcqAvcwK9BEGKDUvf5oSN2mzPsl8Qn23f3b
         XjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390145; x=1798994945;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lYzhEzmOiSAZ9m2AhME6h2h2llaJfyF2NzqftIrFNdw=;
        b=sbe3UNMUmvx1sCaes4F3TgtwFpR+V9ldCJNcupzEfOMgqydWc4XOC2BTK1yVmQdT1L
         cqKbSkXDcAunck1H9yegt3suZhclQmAngjvbuLrcn3ONne9xkdLeL0sldCbdEKJrJ3QT
         yyMjMciGFsahdp6NruUtROECJRM7FN32hI33obyOTjo+jxXgsVlgho617KgLZlxnWlLZ
         RAEUMfEfWBmgT84Cyfitj9RdQGFQ6rI8tyT9jWEi8Qm54sOiS7VbxoRgRcf9bU0Akpo/
         741M6g1d7qUYpGKTZf4Z3/xKfkopmLOpEx5+dT5OYDb1FykITzdLbExaGbtMMrK2i0CW
         JESA==
X-Forwarded-Encrypted: i=1; AL+hErEQi/mHxLqu8XEPcbsX+GgbTVkiGV5xKVK0YCQs8CoqSwWP821PEs881MJLPOGiNBIr/0flJhP4fxCSMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOBDcIvIL1Aa0oUxjBMIOItAOy0XBls36rofuDgzHHjysLXoSr
	FLrDBOmojar8bETcU8IyLAyS+0AdjkyJ6Yf6FfJrqG0UAIZtEeyXPlq/gEE4fTNdoWY=
X-Gm-Gg: AZFdTZdB1FtWVjH8ynh2NhB8XyMvv8TKN5t5gj41Bkq/oxRS6HNDcoM/MH6wxhj/EuZ
	/+QQN1omK4riLyJHOEUZLtdb09diFjrhHHQME3UKoaYqZmmDPyoiVHPYAPS4JsL8tlqnaXVgO+L
	pnZ/p4gcvMiva3p5pqweEzY1IrCPKspzEgv8AlMM0HQi5INzTYgLi7Sz2lgGPPU8RqDwHvkSyb+
	O6xO733aSGbL9RUifYh2+lfeA7+vMcevlTjAWkOvSfDVNVsxMS1e0e64G+2W/wl8Dt/eFSNrfzP
	bSP6bhoEX/Yz/W7F9zNXuzQa57dRGypjZgg/0pXHMjkTYGAS9fbavzh6hNun57nfsJiKQGt3zKp
	6H0GL8239Kcif1oqCo7IQBAd3SICYsAK8onwuSdJvbiJio5LLTZS5nw5xftrM0X7OGoFQqXFnXG
	gLoW2hZIGbFRGC8w/zgGeEwNphDuz6m5wl5nz5bL8S3D4oi7T277kSLGzu9lZbBEq1yVKMX15qc
	LOG//R17dtvCGmvKZ5JQjPxDOHd5VDceJxWXzRVUp4XQaLyb84vOLUtAQxitsebwvCoS6If0n6A
	C6yKFewGPNern3Rl52ER/5aoqdHhzs4sytVPnOHiymQ6BFjLZm5o1xhD8Cc=
X-Received: by 2002:a17:907:2d08:b0:c4c:c997:8711 with SMTP id a640c23a62f3a-c59ea931b0emr1045329866b.38.1798390144877;
        Sun, 27 Dec 2026 08:49:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:49:04 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:42 +0100
Subject: [PATCH v4 3/7] btrfs: dev-replace: drain bios and drop the rbio
 cache at the switch
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-3-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390133; l=5236;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=Jk8piwr4uYWXSK9zPzc+pdQb2OcXBvWp2Vwlq+9f+tQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QACWeX9g3ykJ6YeHvhstQ2YkchX5gm8XObIlOyzif1kMfLU2zLybP8sGNItWBxFjoXjLthi5hmG
 HkR8r79UizwQ=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

A file written after a RAID56 dev-replace can be lost if another device
fails later, because old content of the source is still in use after the
switch to the target.

The rbio cache has the content of the source, also for sectors without an
extent, which replace does not copy. A later sub-stripe write calculates
P/Q from it.

For example, data stripe 1 is on the replaced device. Both files in the
full stripe are deleted, so replace skips it:

                         disk    rbio cache
  data stripe 0   devA   0xff    0xff
  data stripe 1   devB   0xff    0xff
  parity          devC   0x00

After the replace, write 0x5d to data stripe 0:

  data stripe 0   devA   0x5d    0x5d
  data stripe 1   devT   0x00    0xff   <- devT never got 0xff
  parity          devC   0xa2           <- 0x5d ^ 0xff, should be 0x5d

Then devA is missing, rebuild:

  data stripe 0   devA   0xa2           <- 0xa2 ^ 0x00, csum error

The last command of this script fails with EIO:

  #!/bin/bash
  # $1-$3: RAID5, $4: replace target, all blank
  wr() { xfs_io -f -c "pwrite -q -S $2 0 $3" -c fsync /mnt/$1; }

  mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
  mount $1 /mnt
  wr keep 0x11 128k               # fill one full stripe
  wr old0 0xff 64k                # data stripe 0, on $1
  wr old1 0xff 64k                # data stripe 1, on $2
  sync
  rm /mnt/old*
  sync
  btrfs replace start -B $2 $4 /mnt
  wr new 0x5d 64k         # data stripe 0
  umount /mnt
  wipefs -q -a $1
  btrfs device scan --forget
  btrfs device scan > /dev/null
  mount -o degraded,ro $4 /mnt
  od -t x1 /mnt/new

Drop the rbio cache after the switch.

A write that was mapped before the switch has a similar problem. It can
run after a newer write, read old data from the source, and write that
data to the target. Wait for all bios before the switch, not after it.
This part comes from reading the code.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/dev-replace.c | 17 +++++++++++++++--
 fs/btrfs/raid56.c      |  3 ++-
 fs/btrfs/raid56.h      |  1 +
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 0a69d279a02a..500a27b5de87 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -21,6 +21,7 @@
 #include "block-group.h"
 #include "fs.h"
 #include "accessors.h"
+#include "raid56.h"
 #include "scrub.h"
 
 /*
@@ -914,6 +915,14 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		}
 	}
 
+	/*
+	 * Drain all bios before switching to the target device. Otherwise a
+	 * RAID56 write mapped before the switch could run after a write mapped
+	 * after it, read old data from the source device, and write that data
+	 * to the target device.
+	 */
+	btrfs_rm_dev_replace_blocked(fs_info);
+
 	down_write(&dev_replace->rwsem);
 	dev_replace->replace_state =
 		scrub_ret ? BTRFS_IOCTL_DEV_REPLACE_STATE_CANCELED
@@ -945,7 +954,6 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		up_write(&dev_replace->rwsem);
 		mutex_unlock(&fs_info->chunk_mutex);
 		mutex_unlock(&fs_devices->device_list_mutex);
-		btrfs_rm_dev_replace_blocked(fs_info);
 		if (tgt_device)
 			btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
 		/* The source stays a member; re-allow freezing it. */
@@ -981,7 +989,12 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 
 	dev_replace->replace_task = NULL;
 	up_write(&dev_replace->rwsem);
-	btrfs_rm_dev_replace_blocked(fs_info);
+
+	/*
+	 * The cached RAID56 stripes have the content of the source device, also
+	 * for the sectors which were not copied.
+	 */
+	btrfs_clear_rbio_cache(fs_info);
 
 	btrfs_rm_dev_replace_remove_srcdev(src_device);
 
diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 9c4e935c362a..109b1b39ec2a 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -470,7 +470,7 @@ static void remove_rbio_from_cache(struct btrfs_raid_bio *rbio)
 /*
  * remove everything in the cache
  */
-static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
+void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
 {
 	struct btrfs_stripe_hash_table *table;
 	struct btrfs_raid_bio *rbio;
@@ -482,6 +482,7 @@ static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
 		rbio = list_first_entry(&table->stripe_cache,
 					struct btrfs_raid_bio, stripe_cache);
 		__remove_rbio_from_cache(rbio);
+		cond_resched_lock(&table->cache_lock);
 	}
 	spin_unlock(&table->cache_lock);
 }
diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
index 54dd34581873..61113745bd8f 100644
--- a/fs/btrfs/raid56.h
+++ b/fs/btrfs/raid56.h
@@ -283,6 +283,7 @@ void raid56_parity_cache_data_folios(struct btrfs_raid_bio *rbio,
 				     void *vaddr, u64 data_logical);
 
 int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info);
+void btrfs_clear_rbio_cache(struct btrfs_fs_info *info);
 void btrfs_free_stripe_hash_table(struct btrfs_fs_info *info);
 
 #endif

-- 
2.53.0

