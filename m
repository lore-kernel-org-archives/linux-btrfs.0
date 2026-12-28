Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477698;
	b=UdKrx4BqbNAOujZyKiQlgqS+cvcnox9lRf5NYU5yQ5BC07m3OxEGD0JvGQwrPXs1puDn
	 GBCV+iarucueNGNwzF26nRFmikxshOo2qGUGk6WJcAdxPQvSfUiONHNCmK3OxvuUYgmqW
	 ful2hVnfa9zYPPoNM60ULAIeWUyay5dPw6rF2R6iRkDlUPoyGa9kI+zki9TlJRMpSzB1E
	 94n0COyDB5XLaw98hGsRb2KPsrHtYurklhPdfShcs6QxIVb151Dm70UzyFkNWpsl0RRVJ
	 14uGBNvE5tSwkb5yyQhp0xgt4vSKICPt3lQkeJxZkaBmacU/MWQ2RIgD4YJBGKiqHNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b98XsyHebu8PQYx3zhbKfmQmnGQMGCX7Q8pzAO/o5bg=;
	b=cTmi3xbyuncvwCOKUK4C+0YwDXJwgQKDHEkTpZBGUIVQ41c3p+Ja3kYCFOQ3EtVZaaKD
	 pYAwiX4gMSsO5/ldTozzbV4fMSZIt4U0S+IjFuTwMrZnE5lOzYCvdR+SdgNMKvz0NiGtu
	 u2uCfiJ0QdgpjxA/CUqbyr+yVlJvqraDbInKKOmBnmsUNh4yh0w9ceYml5/dcEER0FXdb
	 aziVy1QviN/kttvF2K92yyVNsekufq/3C9Mvvu1ou3ltVWoXxasDz9HMzi8nuwwKj7Dyf
	 HN00XRSmlQCLhCdKQpcej1jxu9RPiqWnffeJnnZbHF3ZaNvHW3JLSDynD51FvNc4SQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jQ/VtUu/";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A31A606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 17:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A31A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQ/VtUu/
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-513bdb69fa2so3786035fac.3
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477697; x=1799082497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b98XsyHebu8PQYx3zhbKfmQmnGQMGCX7Q8pzAO/o5bg=;
        b=jQ/VtUu/k2ujoFNKzaxPBy9NW94XTBuU2T0awRyV1mU2FJizh/u9H+5MRLwDt7aN6l
         Xwk8VtdK6Vw4AttyWrbzl3ilDdeVZGO9SENTy954gc4cIlmu0AA5AFn580UOWD/G5+L6
         PwH0h6KZ96BeAR3hS4os66MVHM2P87jbNEna+kUC5+Q6V58fejtuPnQ3906PZc3KUjEI
         A9orYnu13dUj0OS7eqUlUna0xdNN63WOiYMQkCbdkPkG234/3ZkjI62XophbjGO78Nd/
         pKFOvEnhp+XI80/Ro99mv64LUWz+vTQtF5zCN5fYRvpoR+bX8CsAqs8ZFcmdVa2BIljs
         9rcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477697; x=1799082497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b98XsyHebu8PQYx3zhbKfmQmnGQMGCX7Q8pzAO/o5bg=;
        b=0kMPN1raPe40ISRj7Stlsjub+BQxrVTTgeidVJTlIs+zvlVd8s4caYqSNWA7//gq0n
         EQ7Af4hjpvponWuH9tbM338xejdDm8DLCIxqmkj4cMAKE+vOBcwWf9ifPQjxMarioSlT
         XL+n1D4M3+UJsHX+++GbfLADyDA7DWo5phgyiXvZGdb4M/2CmqDjkhuoy7/AfCnpt/Qp
         +6yv7wXdOm4wjw+lUqg2B2ZP/MVk4Tg4M1JRojbWRZ6wHIIrc4lUKJNrUy/qGZpsLhQr
         rRv4R4waB/S/U9dA7l+FTvscQGOlRo9KEQlXTLB2mJ2kywqHXTlWdsgSMakhkqT1XD80
         mPLQ==
X-Gm-Message-State: AB4q+uGEbD0YCrP8gRxKNlEtiMxN9hnB6UBBifp8/9IB/8ntWD1PG6C4
	xvr15SepOlfeTvXxPGKX21plLbFUU3WJ+nY9UAmQBJl0vBMZAm14IknTlEG4vptTynw8Kg==
X-Gm-Gg: AZFdTZdoDNiwuqNBzbOLjYhzLynnjLfMl2fwcnM8YL6p2xCX7RbdjGTJLLrg/GkruM5
	RSmueCkRC2vcmgWahSDtxuv50P/ASbb52EhwI9IeDS9YEVp/tsEzwFIUzHd+zMc2Ltf1jQ8II0y
	zUO4zKViesSNCcu/2kWnCXxDv5p6/hlEB9iEBS5cYNyWL2jkY8Xnpsd037hNjwC71N2UgYHZjky
	+2TaMD6ZY/sPctkNbr8P+fZJy1Sh2vMZlyM1jJbBgoVTgn+e/260u6U0m2Lx/mcLAaAzqSV2cLb
	yM9iR6WG+eNBmUu2eqKB7XFWqeXAPQpsYwgPSJ2qXKMGNob+Ub2R8Lz0c82+HG+6C4nGmvevy4e
	W/SMVlgrNz7PI2UGiHfpuJsdTMWCjDLBo9oRc5Tg/BJQE+KnCGzeWpgUqzMRC4BBdKZ4l5Sh/1V
	e5/EzwQl7aNGBhhS74B40hoKUQMRqj9hJF1m+cDTtUCg0AlliiCMwCQ6QaWoMeSuJbNbYRHBPyk
	bGWyNSyxZDZsI32tkD7jIgmYaR8QNxMn5o29wK52iJFRJpVwlMpkP1FQmDXfCewS2wQ66FeN2D/
	nvg2KW3RHMlXIuhbPoY4umdJSNTIfppYsAMxhhDwXEAUpHOw4yYsXapKIjAcseuFZhKJ6qwCHDv
	61qO/eZFcF3g1+Q==
X-Received: by 2002:a05:6808:2203:b0:573:b76a:32c8 with SMTP id 5614622812f47-5899d0ab20fmr19113112b6e.42.1798477697523;
        Mon, 28 Dec 2026 09:08:17 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm19673737b6e.3.2026.12.28.09.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:08:16 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	boris@bur.io,
	hch@lst.de,
	josef@toxicpanda.com,
	illofspeed@gmail.com,
	mc@raidlab.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] btrfs: zoned: do not reset a block group with unwritten tree blocks
Date: Mon, 28 Dec 2026 17:07:16 +0000
Message-ID: <20261228170716.3821026-4-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
References: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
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

On a zoned filesystem that is nearly full, files can be lost although their
fsync succeeded. After a power cut the mount fails:

  bad tree block start, mirror 1 want 645955584 have 0
  failed to read log tree with error: -EIO
  open_ctree failed: -EIO

btrfs_reset_unused_block_groups() resets the zones of an unused metadata
block group and allocates from its beginning again. Freed blocks of a log
tree can still be dirty and not written at that point. When they are written
later, they move the write pointer past the allocated space. The next blocks
of the log are then behind it and are skipped, but the super block points to
them.

Skip such a block group, like btrfs_delete_unused_bgs() does since commit
306180142046 ("btrfs: zoned: do not remove unwritten non-data block group").
Move has_unwritten_metadata() to zoned.h for that. The block group can be
used again after the writeback of the btree inode has written the blocks.

Fsyncs of small files are enough to reset such a block group. To lose the
log, the writer of the old blocks also has to stop in the middle of them. A
test change made it pause there, then a power cut was simulated. Runs in
which the log was lost:

  kernel    | before | with this change
  ----------+--------+-----------------
  for-next  | 4/16   | 0/8
  7.3.9     | 6/8    | 0/8
  7.2.15    | 7/20   | 0/14
  6.18.71   | 15/24  | 0/10

"Before" is without the two previous patches. With them the fsync commits
the transaction instead: the same state was reached in 6 of 16 runs on
for-next, and no log was lost.

Fixes: 453a73c3069a ("btrfs: zoned: reclaim unused zone by zone resetting")
CC: stable@vger.kernel.org # 6.14+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
"[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and
unmount" from Miroslav Cimerman changes the condition right above the new
check. Both are needed, git am -3 merges them.
https://lore.kernel.org/linux-btrfs/20261221032424.399036-3-mc@raidlab.org/

 fs/btrfs/block-group.c | 13 -------------
 fs/btrfs/zoned.c       |  8 ++++++++
 fs/btrfs/zoned.h       | 13 +++++++++++++
 3 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f08..d06c7a2fe9d94 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -62,19 +62,6 @@ int btrfs_should_fragment_free_space(const struct btrfs_block_group *block_group
 }
 #endif
 
-static inline bool has_unwritten_metadata(struct btrfs_block_group *block_group)
-{
-	/* The meta_write_pointer is available only on the zoned setup. */
-	if (!btrfs_is_zoned(block_group->fs_info))
-		return false;
-
-	if (block_group->flags & BTRFS_BLOCK_GROUP_DATA)
-		return false;
-
-	return block_group->start + block_group->alloc_offset >
-		block_group->meta_write_pointer;
-}
-
 /*
  * Return target flags in extended format or 0 if restripe for this chunk_type
  * is not in progress
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 9deb37640df6e..1e22760cfb862 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3332,6 +3332,14 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 				spin_unlock(&bg->lock);
 				continue;
 			}
+			/*
+			 * Freed blocks of a log tree may not be written yet. They
+			 * must not end up in the zones after the reset.
+			 */
+			if (has_unwritten_metadata(bg)) {
+				spin_unlock(&bg->lock);
+				continue;
+			}
 			spin_unlock(&bg->lock);
 			found = true;
 			break;
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 5d2236a96da02..d114a8238788a 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -438,4 +438,17 @@ static inline bool btrfs_zoned_bg_is_full(const struct btrfs_block_group *bg)
 	return (bg->alloc_offset == bg->zone_capacity);
 }
 
+static inline bool has_unwritten_metadata(struct btrfs_block_group *block_group)
+{
+	/* The meta_write_pointer is available only on the zoned setup. */
+	if (!btrfs_is_zoned(block_group->fs_info))
+		return false;
+
+	if (block_group->flags & BTRFS_BLOCK_GROUP_DATA)
+		return false;
+
+	return block_group->start + block_group->alloc_offset >
+		block_group->meta_write_pointer;
+}
+
 #endif
-- 
2.56.1

