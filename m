Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697568;
	b=pboY2QBbf23qrgVtd5845q7nNXDnT0PPTPRZGfN5aPpgQyCvVsVEewOYxUja1B5Bw9sY
	 IPVkoCgmPuYVZx7DSi5hntaPfY1asodAmHH+3Yhrinr+zmch/iKSBR42/zOoE33/ExEnw
	 xcL/p7mhuKeSOCgtrd1De4e5ERZJCZxntZmtF1yrpSRuPWEGdYPU8LBfTLp93N5n7qdJ5
	 K7WCcEQi9/tgRy8xXnWxko36gh1f4HQFaGJH/A8yAQSDO33r/j+6fIKohODD0Z2rX9p08
	 wAX1471J6HcX6j0+nkxKggM28Jeax6oYW7srO7kEF9HpYjYnvBQ5AdyKp3QSAlWTuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dz3C9Nj4Pox//eXQx2eoEYjfb/kV3+FuRDDKDa5WKR4=;
	b=FPcwhijaLxuBjQIS6LD6IJfdPJfJDp9plyFMDlSa4mgSXDJVXx7pqM9P5Q2sVphtcdYK
	 acVJvMirsprroN1xtG2IAi3QaJmZWsPgKd3WCpf0VG7FIjgic1IqAopIX2HPgF/vF1CW8
	 Ej5+EsOvwe72rILhsnlJk8Erp0pytYX3jzdwa7/U4qeppLSoKsgIxgu8xlSsK6sd6z1yh
	 HUlPKEQxSeF3UpnxE0En0hDdrUzVuD2kJBGN+CrmHaM7JeyMh70Xzp9U5mzjCYW5IFE1J
	 KO8SIRBu7UU/oC4/iQRopCtMF4jsfKHgn0G/aL/jFg35c7z23Jr6ZFegsQXlY+gWFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpKV+EQk;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6CB606A68E
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6CB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpKV+EQk
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so12950168eec.1
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697567; x=1799302367; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dz3C9Nj4Pox//eXQx2eoEYjfb/kV3+FuRDDKDa5WKR4=;
        b=lpKV+EQkDnM65VPZiENCzIjkDyOH/tYk4Nn2XZfubqRgy3qjpSDXILB7hbsspdG+Ak
         s9xwqxWmrvh/olxP9etodKNKHF0EVbUlzv2c6N3Hqm+7VVt+sCXOWQwFZuZYnOLGKwQT
         D/P/I+IJphdZas9ldvxWq1WVaIe4/TLyoYq2FYfeJLM72laQ9NkaNWC6usr6yVgma86a
         CLdSpKuw6zQ7TqQ1oSbj+NnHdl67WNjYzBATJseGEFVWtsySm6shddBC3bkOIbfkbuO/
         ZouAxK+kv0Wlf82PDzyqg9fedLShhvLipufYQQ5h02wmSKRabWXKPnkHqdWyXwTIt5Ob
         w5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697567; x=1799302367;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dz3C9Nj4Pox//eXQx2eoEYjfb/kV3+FuRDDKDa5WKR4=;
        b=Bv0GkhCAaKNHNiS8GqjpussFV4XsY4eCrpzcjYvwBSaHmxWLrDsGAKYTL64KHKpULo
         1lvvDII9ypCAbPSkSfCPYUDpxIt+h3WgEraYXnCMYEuHEeFrldB2Rew6SLQxuA8UOBLw
         IT3zq7XzqYxYldITUKTvS4TNY7+0wpTsGjeGHZ3Xi1f9sLI9vROHPvVbeoocqHwchr62
         QxG0cdIBgLQV42g2GhAW0p9MqoNHFLZha5n9Ra00bIKRs6PHDHh2e1CrpNQi/L9zFbHi
         THxGVOFIX02C/gN1kz+9paAsf2ksrEKklL1us6Htcb+4tVI3LHzbDQuJOTS+NZYylQXG
         tgnw==
X-Gm-Message-State: AB4q+uHElWSDHrIRukMreg6l//8m43GoGYJfg1psSE1hcF7OFuxMOeGg
	UKeYc2srBK8UK2TdafyrbDNGgrWYRJ3iJxprElS/hVDJjhmwE6kRHhEfsek3AYlxT64=
X-Gm-Gg: AZFdTZfkVNe3JoIuh3MbD4B+yjKLRgOIX1/mw3QmCqFNdDvQWFrTam2y2dcbbGhqLIb
	AG3yc1ZAnBB53UPLg5bc8M2geiSl+msKGiO9ABXZTozDlsx1c+iBO7bWJT55edUytxz62lCr6Re
	vr4jrvpWrw+4gQ8JhIHWM2rcaGzHimKN9r9s2LkMuK06nBVF8PnuXOikAF5szwCFvMu8iKMRh8S
	cjvb1O7tcLL70tNaNTpWy6lZcC2IclHRTJmUoL9OS3GWhd9+XTRAfmtb9mCcwFRqOF9bLSFAhiU
	VSOsOnucmdrMzK8q5K2CuACPiUAw3z6/ZLr4TeeTjzvumNtgVXrcmfnhBbHddiTpDLgOYtJSo/+
	vpl/0Cp/r3cZYNjBX8BdtWpWsy3Ft7WaM073HiBOVikJ49rYbtAFfRtqpZbuOunfpiqc21sWV/o
	qVNC/M1waXCitY8C+1GBV6g25AzuMtidwJSz0WMP3Po9rFx+0hu2L5QBpQV0oy+GJ2Y+9MasMR3
	1obFCNJqG7dP/ngnPeHuPMFJ18K2Bnobr8TuFezniFUkkwqiNeszhOTZuhfbOmOfmh6c5k5688W
	+7zJAKkyLFVdRr7vqdiqh1KJ6779IchKiEbNESwCNVMYqCs9dvDJfzL/QjwLxxw2d9IBhHiaV/F
	xmTS3OQ2LWY0SY1EGUQ==
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr42165998eec.19.1798697567475;
        Wed, 30 Dec 2026 22:12:47 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm133377527eec.24.2026.12.30.22.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:47 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 7/8] btrfs: refuse device replace if data was moved with the remap tree
Date: Thu, 31 Dec 2026 03:12:07 -0300
Message-ID: <20261231031202.7-ciro.iriarte+software@gmail.com>
In-Reply-To: <20261231031202.0-ciro.iriarte+software@gmail.com>
References: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Device replace copies the extents it finds in the address range of each
block group. An extent that was moved with the remap tree still has its
extent item at the old address. The block group it was moved to only has a
backref for it in the remap tree, which device replace does not look at.
So the extent is not copied to the new device, but the replace reports
success. With RAID1 the other copy hides that, with SINGLE and RAID0 the
data is lost.

If a block group was only partially moved, for example because a balance
ran out of space, its moved blocks are mapped to their new address, which
can be on another device:

  assertion failed: smap.dev == fs_info->dev_replace.srcdev, in fs/btrfs/bio.c:931

Without CONFIG_BTRFS_ASSERT, they are written to the address they have on
that other device, over other blocks of the new device.

Copying moved extents needs a walk through the backrefs in the remap tree.
Until somebody implements that, refuse to start or resume a device replace
if there is any moved data. As automatic reclaim moves data as well, this
can happen without a balance. It lasts until all moved extents have been
deleted and the filesystem has been mounted again without discard=async.
After a conversion it can be permanent, as the last block group of the old
profile is never removed.

A replace that cannot be resumed stays suspended and can be cancelled.

This does not leave a good way to exchange a device then, because removing
one can fail as well: btrfs_shrink_device() sets its size to 0 while the
cleaner has not yet removed the stripes of relocated block groups, and the
tree checker aborts the transaction with "invalid bytes used". That needs a
separate fix.

Fixes: 18ba64992871 ("btrfs: redirect I/O for remapped block groups")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/block-group.c | 26 ++++++++++++++++++++++++++
 fs/btrfs/block-group.h |  1 +
 fs/btrfs/dev-replace.c | 17 +++++++++++++++++
 3 files changed, 44 insertions(+)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index bdf4871..1cf368b 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -310,6 +310,32 @@ struct btrfs_block_group *btrfs_lookup_block_group(
 	return block_group_cache_tree_search(info, bytenr, 1);
 }
 
+/*
+ * Check if the filesystem has blocks that were moved with the remap tree, or
+ * block groups they were moved from.
+ */
+bool btrfs_has_remapped_blocks(struct btrfs_fs_info *fs_info)
+{
+	bool ret = false;
+
+	if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
+		return false;
+
+	read_lock(&fs_info->block_group_cache_lock);
+	for (struct rb_node *node = rb_first_cached(&fs_info->block_group_cache_tree);
+	     node && !ret; node = rb_next(node)) {
+		struct btrfs_block_group *bg;
+
+		bg = rb_entry(node, struct btrfs_block_group, cache_node);
+		spin_lock(&bg->lock);
+		ret = (bg->flags & BTRFS_BLOCK_GROUP_REMAPPED) || bg->remap_bytes;
+		spin_unlock(&bg->lock);
+	}
+	read_unlock(&fs_info->block_group_cache_lock);
+
+	return ret;
+}
+
 struct btrfs_block_group *btrfs_next_block_group(
 		struct btrfs_block_group *cache)
 {
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index 47e1af6..5f59764 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -318,6 +318,7 @@ struct btrfs_block_group *btrfs_lookup_first_block_group(
 		struct btrfs_fs_info *info, u64 bytenr);
 struct btrfs_block_group *btrfs_lookup_block_group(
 		struct btrfs_fs_info *info, u64 bytenr);
+bool btrfs_has_remapped_blocks(struct btrfs_fs_info *fs_info);
 struct btrfs_block_group *btrfs_next_block_group(
 		struct btrfs_block_group *cache);
 void btrfs_get_block_group(struct btrfs_block_group *cache);
diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 0a69d27..ac6d424 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -579,6 +579,14 @@ static int btrfs_dev_replace_start(struct btrfs_fs_info *fs_info,
 	if (IS_ERR(src_device))
 		return PTR_ERR(src_device);
 
+	/* Balance cannot run at the same time, so this does not change later. */
+	if (btrfs_has_remapped_blocks(fs_info)) {
+		btrfs_warn(fs_info,
+	  "cannot replace device %s (devid %llu), not supported with remapped data",
+			btrfs_dev_name(src_device), src_device->devid);
+		return -EOPNOTSUPP;
+	}
+
 	if (btrfs_pinned_by_swapfile(fs_info, src_device)) {
 		btrfs_warn(fs_info,
 	  "cannot replace device %s (devid %llu) due to active swapfile",
@@ -1253,6 +1261,15 @@ int btrfs_resume_dev_replace_async(struct btrfs_fs_info *fs_info)
 		return 0;
 	}
 
+	/* A balance may have run while the replace was suspended. */
+	if (btrfs_has_remapped_blocks(fs_info)) {
+		btrfs_warn(fs_info,
+		"cannot resume dev-replace, not supported with remapped data");
+		btrfs_warn(fs_info,
+		"you may cancel the operation with 'btrfs replace cancel'");
+		goto suspend;
+	}
+
 	/* Re-deny for the resumed replace; stay suspended if frozen now. */
 	if (dev_replace->srcdev->bdev &&
 	    bdev_deny_freeze(dev_replace->srcdev->bdev))
-- 
2.55.0

