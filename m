Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029876;
	b=qVmyjv63ek3yp7fs380jwJoTVKmwAPryNV+zPPxtePa+uX15HonyoDjEvCk2qe7DICux
	 wKOfcKOfg8YjTG0zPXk/d9prW/0GDKniQwkAdvKfKSv/YKOOT485CMEkRefWYzdFtlCzu
	 5gGQe8kp+AGK/5NLIGkOJPi+jph9vnMINzp/oYMCvI7Ag6b/enmvx22Hi0Lp1Vsc+5hP0
	 CTLuF1Ul7YGdBKgmQ1KsxRG5tXcNVaGtd6Id9CcxXOM+YvE/HA0JNBqvLnGV11er3boQG
	 JXCN8noiJyvYt+TxfP7ITAQdPgLWtkqyzOki8Bb8hyE2KkZl8uA9k//9/rMMdKPC03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1ndXl8VYbk1FSBIcrzW2z1omaWbKheGIIkTfF3L7NHM=;
	b=UxRV9uOXFE0ZLOUU2cxkBrFd5aZqeR2LmB7p7ubL3xhjjwutFYRKvXxtLSHRkKVI9gr1
	 7SbtegO3bKaIk1lzAKbRZ1aD6bZ09HU8YzEU4Ej04jrovsIHe3/CySqM/lT06HoLhe36h
	 qSGoN3dhBrx6u50BZutHZOilVAEZsEI9+Hcbb96QEYPMLM94HVi51H5RycAE79+jRt4wj
	 FCGfDyocc3cvN4LE8WKJeENjkOK07APPRMaNxiB637kJgspcWzSR4KW4+rtR0qCvwMt5v
	 r6R6bYPzAkPXR2TZv3si9fuo73UU3cAExg/OFXXP+KbQyRWZy4ypwgBHTfgcXCZP3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCV3pTtN;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A11606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCV3pTtN
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1937902a12.3
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 04:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029874; x=1798634674; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ndXl8VYbk1FSBIcrzW2z1omaWbKheGIIkTfF3L7NHM=;
        b=tCV3pTtNr+wyEc96XjExmSPTLZ1mTfCbGyGmiVAHPmvr4fBm3+svwtwxMbx3w/KUbl
         Fata46IT8JQ/zwOolMTmIFHVKaZzi69ZrMH32vcdGcrWXy3/7meJpsY8i84O510Ob2aQ
         TYCQ+W/+W+3IlHCHXAEg9kgVzamZtsbCjh7X1xN2hOLU9VYq9nwGgE65M07pNOfq5xRU
         cMnCEBhLdO8LhpG2bDbtrbkHXpwJl5j9psx3NrCG7x+79DA08fAr8BkD4BQJZO4Ce5iw
         2hmdiSLbR+F/w6pGekTfbUl3mP634tv3lh3IOrW9Wf5ijKY8orZ4BgodFTGm86XeuW0j
         mMjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029874; x=1798634674;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ndXl8VYbk1FSBIcrzW2z1omaWbKheGIIkTfF3L7NHM=;
        b=dR3PHAXyraavp67ZSougN6Qeu4gYVMDbWDbtpuLOCEWjVtBHZpyicH/+6PQdr3IYjU
         flOnZt8ZVKMMrpOLtBKMupRQdNk2Wy0o6HmNoAvcrQ2mk4YWQacS0WHTfMBQ55yWVvCO
         D7aSsyMTa6IMJVXbjpz09GPYhcT9tQiiY/ODiz5k/LXLee0/CVOHlHNsULVExRQEM2gd
         uSfg+Y8DkjLgnr4zyLOhm20LBQel0iZ9fHckBcUuY8/iccoFy/EZj01kxLf5plCparXK
         i/cE7xA0ZlAA1RZIAVcXNTJ24aYWgMf3pSpR42IcMzJ2if2ck5blLBC+IK+t883qUCGD
         1HWw==
X-Forwarded-Encrypted: i=1; AL+hErHiaVZJb7X8sx/ZT5fD5aHlyThkyzsF9Xg30O8y0J7iTWcLFVRU8J+AtEqKxChx9vnPNu8AgLoiWnEu8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxJdPSGHGiRzDfBMT/bThe47G3s25ppjso4YjY2AnvY1GzmGW8
	XJT/VSQxBOy6G4+WrCFg5Ih9rR2+FWUXS5+/4eBeSRVr5xn1q1jg/a4i1Doj2xWf
X-Gm-Gg: AZFdTZf1m1vNyud27NsSXNyPBE4keQpL/VgkCJj9ia8Kfd+NUVIqUqLuuIN4yDetCz5
	dWg0WHAgldcD5SczgQuadg84FB1GaVQ+asTJAF0AD3WJL0HDQXypfVTgR+LsbubM1mwKMMhWJzF
	BRNCAf89mIEhmL4EG4hb9DY/4o/DCSuv1A5UBKdknNFlkU9A9/znDbariptKy8zO8Jma39z6MMO
	E1OSICvNoUBuWSS0B4NVeNAftciaySVNa7i2GTx3Agt5kOOYU+Mf7wvkSqQ3BxXYUaHXgil2r2J
	VdTNo/Kq3TBcFCSM8RcTkJfnC6h3krqxgrkpSwsn29xGQsgr7gsv0Cvr5qGPsleZQN2tt7xdG48
	GILjWA5DbRH4fr86MgUC4CuZmN8ODTAUHX4CbYHjQpkErrBa98IPy8L+H+spVzXCrsokyxm7KVk
	IOSO1EkQxpz5WSELK6EmhO9W1z2ZpVWF9ZDQb+oiUeXgy69476u4zX+KU+538QupjbXcbhRF3qs
	4YjR/IIs13h/rZYrJ87hscEezkA3xFEYRo8TEq7A6v49de5TwI6PNk+QXaD4n1ap3FmNHrUcN9/
	PJHtFQuoBfX6ZgAeyc9GYUAblSJhebF2dzvSWCnFkuPUX0XpqIzMipohYg==
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id 4fb4d7f45d1cf-6d30e9bfb5cmr3003316a12.40.1798029874310;
        Wed, 23 Dec 2026 04:44:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:808:8e5a:c793:918f])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44824a0csm3570750a12.20.2026.12.23.04.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:44:32 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Wed, 23 Dec 2026 13:44:21 +0100
Subject: [PATCH v2 2/4] btrfs: dev-replace: drain bios and drop the rbio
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
Message-Id: <20261223-btrfs-raid56-replace-parity-v2-2-d994f401eff9@gmail.com>
References: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
In-Reply-To: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798029868; l=3596;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=O5qbu3MMeQ/7NcEIQuHYzm3njzDsFyV8+BmxjmAZsaM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QM6fUUpeceQQGi3XqBDPRSxc50QwpjYOVXVD5D7+GMb//WdYp9b1xHP2d+F7tNhxe6AYGoUQIUM
 Sb6RfLUGrQgM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

[PROBLEM]
At the end of a RAID56 dev-replace, a write can use old content of the
source device. P/Q then do not match the target.

This comes from reading the code. It was not seen in a test.

[CAUSE]
Content of the source can outlive the switch to the target:

- A write that was mapped before the switch can run after a newer write.
- Cached rbios have the content of the source, also for sectors that were
  not copied.

[FIX]
Wait for all bios before the switch, and drop the rbio cache after it.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
[ Torstein: split from one patch, dropped a NULL check, new commit message ]
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/dev-replace.c | 17 +++++++++++++++--
 fs/btrfs/raid56.c      |  2 +-
 fs/btrfs/raid56.h      |  1 +
 3 files changed, 17 insertions(+), 3 deletions(-)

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
index 2d8874a5e879..33754fb902e3 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -467,7 +467,7 @@ static void remove_rbio_from_cache(struct btrfs_raid_bio *rbio)
 /*
  * remove everything in the cache
  */
-static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
+void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
 {
 	struct btrfs_stripe_hash_table *table;
 	struct btrfs_raid_bio *rbio;
diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
index c86ffd655360..2509344bd123 100644
--- a/fs/btrfs/raid56.h
+++ b/fs/btrfs/raid56.h
@@ -282,6 +282,7 @@ void raid56_parity_cache_data_folios(struct btrfs_raid_bio *rbio,
 				     void *vaddr, u64 data_logical);
 
 int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info);
+void btrfs_clear_rbio_cache(struct btrfs_fs_info *info);
 void btrfs_free_stripe_hash_table(struct btrfs_fs_info *info);
 
 #endif

-- 
2.53.0

