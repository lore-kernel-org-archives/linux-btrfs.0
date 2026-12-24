Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119208;
	b=yZbKLqTp/2/SyxM7YF75p65yGwa8kbeXyOp3G11B0YMuIpKS6uwpKNZx1NfrUjVloTQt
	 hshJLJ4OCkZ+eyB/gKoPOxRmbpdkf1rjf6X2avQXxZorkVuzF0gj5uyMalCgG1iet64ni
	 sI6eEAlOjsZpzs7+KWWOqsgLwGGlX8cil/nbywehxkpNVGSfglOigM6+Y7iCi4WL4NzxA
	 /HXDay6BG3Ji3AMll+DAKqgBnbTIbwW9+LqYemDtnpPJnygaihlWdDEvvgW1pFytVEsFP
	 t5+i5IXKOpQOvKSpHbC5HUc921WtBJmcEJr8xAJXTOVApEZS09lz97bQ09LD8rHTcaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DbrIEMA7OVd9o8nvDxBw/JmyGIJq0XLw6h5PdG04spk=;
	b=VEsWxWjPBr4bUIzjAwbPrZfzm4xH6P+p5/6peOrEzd3s+bqg2CneYtz/4yeK0eYRQ/Qo
	 q0BGDsTWHOac9ZA2rbnGQkfd3LHkXWO6z+uW/6sRVvh4tdC2XSyB9QR56lSWIh/QyeoT2
	 4UJfn16TgAD62EtWvxJ5+LyOf0Q84pGYzoixjUuy/NkfBVHbOUvA1TZjAbMqsCBf4sfF0
	 OULJ5QnqypsaHCENl6xMayJ4SMdTKJiHaASfsPF7oVYn75ATOEEhz/lbpoCLZCeF01l+g
	 8T5JSm+ADD41Z/g9Fgb9m3l/gYKbAVxoX7xFK1c5cWREV9LlXZTw4uMvqjWZw11xovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJi3Zo7b;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E14D606A322
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E14D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJi3Zo7b
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59a1620ef2so458334666b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119206; x=1798724006; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DbrIEMA7OVd9o8nvDxBw/JmyGIJq0XLw6h5PdG04spk=;
        b=TJi3Zo7bedd+cUJor72ieGMGTibItPtx1Kl3aTfHtHktCHdT3690r/UWSFvDAIMQP2
         MQygcPy+vIoV7DhDeWC8jrUzaavkmATQ79uLGRPCFgj2rBu6SCw82hCGh9qMGjiXSWNz
         1/qhtSCSbyP8JrB3iE4QdlUqzrWYXFzX0Tlr2SBsrAPIzpU53PuRxvQPNRCcAjBVaH41
         mu6h+9LYIvZXjNwudZAhMymXXzOFsnSD4zcJ8DjeaslnuDUa6f5FSywjSUJvybdOLb6j
         Jpe09BimhuHeMZDHjOkJeVo8cFxhl+dynbnBzS8OySMBAZlHPUzlj3hjbX4F4Pkyucqv
         yMxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119206; x=1798724006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DbrIEMA7OVd9o8nvDxBw/JmyGIJq0XLw6h5PdG04spk=;
        b=PvKakOcK/SNi+8kXOdmdF1F/CwmWy2Wi1vFdyrkmHPOszjVvx29ZPDmea8n3tX5k6B
         uNzO6MwrMMkIMTjgWZm/O29GmoFT2CC4nGPTizsaiuAl0sdI7Hs/lYuL7eoODRdAPR7W
         trCnoRxTfkcag3Of4AS1hJ4Nj/eVvfZXsFJhP6sfv1/TMz+urwXMqkaWMlIh6e/dVgrM
         ycNqaFHkQCBxICZJ4r4Wn2P0srNKendWO+o3mT7SaY2TIY67EvmYxaboabS8B5xaxNBr
         bG2F2djK+EJ4VuXhPTlxNQl0tt5mZSEQ1p6nxZGtsgsz/o/swJA7ocZtZyivMguAOWFE
         fT8Q==
X-Forwarded-Encrypted: i=1; AL+hErHV0RpZ2pwRVQMhCfjF9jLPsx2cbJeVpU6ZACy8PIBTgPd5x3EaT5QZPMtfzg/B17S2QRtzPLjxgFP0nQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8PLVKCch3swSIyGTM0sxbFQHLl/rpzx//rk396zIXaURXGRWi
	rQtmlRRGZbi7GRIXjrAFN4o9Y0h6M8YVe8G5ThYKQZeqDuJd+aSI1WpG
X-Gm-Gg: AZFdTZfe5OITY89U98oy83zlNfAD0HZ9g3+utq1wiA5hLokjWQRrmCR3DOWcbZK1qq/
	dzxtscBryAXel9avGFUBqiRqg8EUOXafIAOK8nZBBAcCcS4E279W8N4oBWZl2krKF62T6SfpZkz
	cizwiBQ/balfiaY/kAoCewCVeXpIdXlPRfXg31YRc0s7kvQDsEsaQ9hKooPo7N+Sl7L2hKqqPxj
	GxYsNDIQ0UMR+TuOLBhCY62XoFOQJKVKpa6Z6AVvV9CNow8vowgOr4/8eVUNJQH0dqvOIBuC4ZK
	HBB2Q/tTIneNaE0emwj8kC2iVz79d3DT5fh7yApSS51kJxWT1an7BEtoHoitqCqvdVSDkLPufF+
	F+KUjDTYRbdxa8LfBvBMFxRkYtBTcBAWrI1/w1SVx7VDVuLjk6KJI7UXn9/Sy9xXL7Rt0+gbG2d
	HfdLhYwzoHtVjQLEFwIIRsB5DySaIQ6prxb7Q6U1Np5zvQo/V1aI8K3dWllTytXQ4ns0F18wLmp
	yf+S1Cu+cUsUm9EXAm1PkNbEcJX+/SdowKcWRoysVegO85AYVonjfSbwpeWo/HBqYXnxNZKP9EN
	wpcyqwnXUfOJMQwnZRZNgwTrbiVxyuJRwtlcWEVLbR3Q561JAnKWtEC/9f4=
X-Received: by 2002:a17:907:d9f:b0:c56:42e0:c2db with SMTP id a640c23a62f3a-c59ea827591mr566133366b.44.1798119206002;
        Thu, 24 Dec 2026 05:33:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm442500566b.31.2026.12.24.05.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:33:25 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:33:19 +0100
Subject: [PATCH v3 2/5] btrfs: dev-replace: drain bios and drop the rbio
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
Message-Id: <20261224-btrfs-raid56-replace-parity-v3-2-0eb557702f85@gmail.com>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119200; l=3900;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=Nm44bhmD1B34otcLzrUrV96Sm87MI6GrM7YMDSi5UPU=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QIm0epBwJfsD4QxGVbDREjm7iW3gGOnJ5cqbJsFJoyG4gbzWUFNvXWfj+9KHW9vmK6AymDbwLl/
 apfv4dUhsCg8=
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
index 2d8874a5e879..1ecf859b45d0 100644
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
@@ -479,6 +479,7 @@ static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
 		rbio = list_first_entry(&table->stripe_cache,
 					struct btrfs_raid_bio, stripe_cache);
 		__remove_rbio_from_cache(rbio);
+		cond_resched_lock(&table->cache_lock);
 	}
 	spin_unlock(&table->cache_lock);
 }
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

