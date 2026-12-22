Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917831;
	b=5HciwhLcTpmw1S9ElAY23mktYnW1gbuCipGJMLcqrsxJlVKBRQd5B7IM//rj3nVCRFf8
	 kc49EqtmPpVJR+XcKGc7Z/fAT2paTD7yrVVWrKG9565kJJUpVVm8UbmNc/Ynsrxelds/D
	 EF1gbgkMn/7yZ0/Jsq7OZITUCHuSIe4SFaPAyz2mHFpOoOW3KwWaNlWbiJPVF+T0wxCGr
	 Xxe0LRMQ1dUcHrSxT3C2IIA6WKvlfD64xz/4GXQAUXrjJnAXS6j+Xtr1PxEy6iJ3X9s94
	 WjGNVzxUXNe23Ve3Pp2usVzvCNLdz8AhTkcqr//ffAAIvVpg7fXv4emTJXSAuXJjFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kdbPTrOQpEVR02bRL1JXbZ3aCY7hYwtjDEG5kG/dK58=;
	b=KscmFC86aJUVO3njVPHmobDX+6hqzZL5QiUPjJHryd1CgXE/tHOCi/hg+FBDPU5oiCeo
	 Kg3qZ9Whq2MSO4nXbbycQgVuxYxS9VrGeqt/bGoGzJN4ryB1jBxaOcGXw+xnMknN/z9xe
	 N9ThMasy15+ffJw5mh2xhBNUJ4Sh83Y88sorXAoF2MZQw9k4eAjtcL+Az7CF1ayvDRTcb
	 VZ4jHk+7qDwJEeVYkwRsZ9sLyX2CZt5cDkDOgUWdw3r4YOBpJ8y/NaaZ8Y4T0OaL9D2Ia
	 2bKWMRJLpRWvm0+rzx1odnXVEX0H3tjrWdEogZE0LaD75l3oQwwMmm2ysgSqUWg05bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tEKcBHi;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A17606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 05:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tEKcBHi
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso189736f8f.3
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797917829; x=1798522629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kdbPTrOQpEVR02bRL1JXbZ3aCY7hYwtjDEG5kG/dK58=;
        b=0tEKcBHi7pmfxUkdaI78XGbCqONv32HDuNL2Gex7PmbM/ncizIY2yICYMm1iwbNk+C
         ULdmwctDYyPjgtfC2yNSWTU85HB2EW/wBc3o2aKjiBZm6CklCTZZJVL7ywNz5M+25E4q
         ZNmZO5w9vPP7YdSxWHz+r4Ux3N9iDCZ94+TIsXThoHuFU+eibJ1s4lZjnFzEIeYJP8KG
         KtXwUfm+zjXBcRNJiRf2edGcQIYv4JxIIzzl1sP18BwOM+xIWfO09p1ZF9ou8rKwVIX2
         Succ+WiJm0MsYS9Uk7/gY8CQAQbxu9NYk8Ucp1LbDkKQ4xE3FnrpECJ1Ow8kQ/XfwCw7
         v24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797917829; x=1798522629;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdbPTrOQpEVR02bRL1JXbZ3aCY7hYwtjDEG5kG/dK58=;
        b=eA/tdrmDIR774j23P0Zz3GkMA5srumTxdG+/m9L9g/2es9o24Qmb0ErqlTiZZDjBXn
         3ALGXOZhZNwDo1m+RCFmjH32z3FNHR219YkzBzZR1+k7m7gDhiShQgYwhLz7S+f1u0Gp
         ki/1zVUXFp9VCkhsu/rUyo2Fjl3BbTNVtDbc5aIIn5q+P5FSOfTvVm3gEvseSz4tgvtF
         vYKd3Md4JMpzmtQPinNmI/9b5oyN0Dj63ZD8IDQ4n/PPSKIp8jH1sHe2MbTt/xszKdLa
         mbMtYF3/uhWcMUFzpth4ckvX/KIkqIxHq6D5YokuONQT0/vmaw42i3gGgAOen4bjDhTZ
         2LSQ==
X-Forwarded-Encrypted: i=1; AL+hErFoLwoclQYABtLW87HiELXmd6txyXAY50nDXiHdh0voIuTjAlXviAh2hBqu/r9NUDC2KPvaPOwjHqTImw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtFimqfcLjnJEAuK7S4WqXh1lUXKq88UL6oXshojP1WvHppcEk
	HL+3t+Pz2RriVoj7HpXwvr/IXJsvz6+TD/k1BJhZSWyTVA//B3HbuCYiKnGruQ==
X-Gm-Gg: AZFdTZdY/cImepQEuujcNx3hBhNo49l/WhFMapLtCea8kgskoZPHkP31MZEzY98dNrn
	kqfuq2iaULwTmT5owXrqca0/m+o6EguYff3QKXUawWV6MDQPHSqGW0nquPfJq6vB/C+dxC3RDxk
	Y7jJ6/fT3+r+IXSd6XLaPRimYvQH/tWRN6zpzDyS9i9td23kTGAjQDD/+0rP2eDLP4K7wnt/H5W
	/JVMxtVXrDpteefQFdm/E0+5rL/y7zEQ5hQ7RHAJTwiAH/v4tHVQRoGvQJTga+di2altYbq69cV
	UkDJEmswCqGDnm2osWZ851X49ogeGgq+WXUC7RZTWIyf9DZif1b9frHabPK20FgvuQKwYOc2Szk
	fxqvSk6+AWhhWQPHr3KLZ49Rx9MLm/3N4QL0XegOfR1evj2yVwDMF1FL5cyvDxKd8NupwBciIoW
	E6tmRzeKP42RZBeNs6/TfTEyp/zftXITiChfEnctl5GxaCjb7em0irNHnYr6KNAQ0mUJVD6DktM
	BP+fJujFSGhl6hogGZptHbvI9r3hBvvGvp3mQjnS0TicYuRUjxqursotsDAynnv62dm5ZxnTh/N
	0249DMb4sHMoJjEaWyWY4+2GfSHtRmOVUKXfUMZHil6A7HktBcc93Oz77lmCKyoF2/9cQqwdevJ
	BgVRYti0KtTBWto5ZyHDXXXKpaxd3nvtQ9sc5nM4G
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr1286379f8f.2.1797917829288;
        Mon, 21 Dec 2026 21:37:09 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db3d:8a00:7e0d:6f9:5d52:b09c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm3549698f8f.47.2026.12.21.21.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:37:08 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Torstein Eide <torsteine+linux@gmail.com>
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace
Date: Tue, 22 Dec 2026 06:37:07 +0100
Message-ID: <20261222053707.23227-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============2361544047659928290=="
Content-Transfer-Encoding: 8bit

--===============2361544047659928290==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Torstein,

thank you, your patch fixes what I reported. I am not a kernel
developer, so I can only offer test results (VM, loop devices,
for-next fbedd949320, last hunk ported by hand).

My sparse replace test (raid5 on 3 devices, raid6 on 4, with and
without nodatasum, with and without a missing source) shows 0 of 128
replaces with loss, against 16 of 128 unpatched.

One observation on a corner case: on raid5, files written during
a running replace into previously freed space can later read back
with EIO (or wrong content with nodatasum) when one device is
missing. I saw that in 4 of 4 runs (2 of them with nodatasum), same
as unpatched. A small RMW write there sends only its new sectors to
the new device, while parity is computed from the old device's
content of the other sectors.

In case it is useful, I attached a small add-on on top of your patch
that writes all of these sectors to the new device during a replace,
plus two smaller changes described in its commit message. With it the
same test shows 0 of 4. It was written with an AI assistant (Claude)
while testing and has only been tested in a VM so far. Please use,
change or ignore it as you like.

All results and some of the test scripts are here:
https://github.com/Styx85/btrfs-raid5-raid1c3
I have also started tests outside a VM, on three old PATA drives, but
not with your patch yet.

Christoph

--===============2361544047659928290==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="0001-btrfs-raid56-keep-the-replace-target-in-sync-with-P-Q.patch"
MIME-Version: 1.0

From 0ffbd3b32ac7ba1d69a484f59970d40e202b2247 Mon Sep 17 00:00:00 2001
From: Christoph Berliner <caberliner@gmail.com>
Date: Tue, 22 Dec 2026 06:25:44 +0100
Subject: [PATCH] btrfs: raid56: keep the replace target in sync with P/Q
 during dev-replace

On top of "btrfs: scrub: copy free sectors of raid56 data stripes on
dev-replace" by Torstein Eide.

That patch copies the free sectors of a full stripe that has an extent
when it is copied. Writes during the replace can still leave the target
out of sync with P/Q: a sub-stripe RMW write into a full stripe that was
empty when it was copied sends only its new sectors to the target, while
P/Q are computed from the source's content of the other sectors.

- Let a sub-stripe write send every data sector that P/Q cover to the
  target device, not only the sectors with new data.
- Wait for all bios mapped with the old device before switching to the
  target, and drop the stripe cache after the switch.
- Commit the transaction before a RAID56 block group is copied, as is
  already done for zoned filesystems, so that no sector copied as free
  is allocated by the running transaction. This race comes from reading
  the code, it was not observed in tests. Also unfreeze the block group
  on that error path, which was missing for zoned.

Tested in a VM with loop devices only.

Assisted-by: Claude
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/dev-replace.c | 17 +++++++++++++++--
 fs/btrfs/raid56.c      | 19 ++++++++++++-------
 fs/btrfs/raid56.h      |  1 +
 fs/btrfs/scrub.c       | 20 ++++++++++++++++----
 4 files changed, 44 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 8516227c01f..3881794c3e0 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -21,6 +21,7 @@
 #include "block-group.h"
 #include "fs.h"
 #include "accessors.h"
+#include "raid56.h"
 #include "scrub.h"
 
 /*
@@ -939,6 +940,14 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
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
@@ -970,7 +979,6 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		up_write(&dev_replace->rwsem);
 		mutex_unlock(&fs_info->chunk_mutex);
 		mutex_unlock(&fs_devices->device_list_mutex);
-		btrfs_rm_dev_replace_blocked(fs_info);
 		if (tgt_device)
 			btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
 		/* The source stays a member; re-allow freezing it. */
@@ -1006,7 +1014,12 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 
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
index 60f270c3a33..836a46e80b2 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -467,12 +467,14 @@ static void remove_rbio_from_cache(struct btrfs_raid_bio *rbio)
 /*
  * remove everything in the cache
  */
-static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
+void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
 {
 	struct btrfs_stripe_hash_table *table;
 	struct btrfs_raid_bio *rbio;
 
 	table = info->stripe_hash_table;
+	if (!table)
+		return;
 
 	spin_lock(&table->cache_lock);
 	while (!list_empty(&table->stripe_cache)) {
@@ -1448,13 +1450,16 @@ static int rmw_assemble_write_bios(struct btrfs_raid_bio *rbio,
 		if (!test_bit(sectornr, &rbio->dbitmap))
 			continue;
 
-		if (stripe < rbio->nr_data) {
-			paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 1);
-			if (paddrs == NULL)
-				continue;
-		} else {
+		/*
+		 * P/Q are calculated from all data sectors of the vertical
+		 * stripe, not only from the ones we got a bio for.  So the
+		 * target device needs the sector in any case, as it may not be
+		 * copied by dev-replace, e.g. if there was no extent.
+		 */
+		if (stripe < rbio->nr_data)
+			paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 0);
+		else
 			paddrs = rbio_stripe_paddrs(rbio, stripe, sectornr);
-		}
 
 		ret = rbio_add_io_paddrs(rbio, bio_list, paddrs,
 					 rbio->real_stripes,
diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
index c86ffd65536..2509344bd12 100644
--- a/fs/btrfs/raid56.h
+++ b/fs/btrfs/raid56.h
@@ -282,6 +282,7 @@ void raid56_parity_cache_data_folios(struct btrfs_raid_bio *rbio,
 				     void *vaddr, u64 data_logical);
 
 int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info);
+void btrfs_clear_rbio_cache(struct btrfs_fs_info *info);
 void btrfs_free_stripe_hash_table(struct btrfs_fs_info *info);
 
 #endif
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 5fbca4ef68d..f5e0c6e60f5 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2774,12 +2774,23 @@ static noinline_for_stack int scrub_chunk(struct scrub_ctx *sctx,
 	return ret;
 }
 
-static int finish_extent_writes_for_zoned(struct btrfs_root *root,
-					  struct btrfs_block_group *cache)
+/*
+ * Make sure everything allocated from the read-only block group is written and
+ * committed before dev-replace copies it.
+ *
+ * For zoned the target has to be written sequentially.
+ *
+ * For RAID56 we also copy sectors which have no extent in the commit root.  They
+ * must not be allocated by the running transaction, or we would overwrite the
+ * new content on the target device with the old one.
+ */
+static int finish_extent_writes(struct btrfs_root *root,
+				struct btrfs_block_group *cache)
 {
 	struct btrfs_fs_info *fs_info = cache->fs_info;
 
-	if (!btrfs_is_zoned(fs_info))
+	if (!btrfs_is_zoned(fs_info) &&
+	    !(cache->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
 		return 0;
 
 	btrfs_wait_block_group_reservations(cache);
@@ -2967,9 +2978,10 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		 */
 		ret = btrfs_inc_block_group_ro(cache, sctx->is_dev_replace);
 		if (!ret && sctx->is_dev_replace) {
-			ret = finish_extent_writes_for_zoned(root, cache);
+			ret = finish_extent_writes(root, cache);
 			if (ret) {
 				btrfs_dec_block_group_ro(cache);
+				btrfs_unfreeze_block_group(cache);
 				scrub_pause_off(fs_info);
 				btrfs_put_block_group(cache);
 				break;
-- 
2.56.1


--===============2361544047659928290==--
