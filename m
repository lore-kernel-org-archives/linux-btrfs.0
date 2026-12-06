Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573613;
	b=jLVM4KxcC/XnxfKV00/q7zIWKF1dg70UDLcM96rypXliKPUDr0m8YImuc3fEYWmMCN2t
	 1n4FXw4I+Wn+eYI5AWMTTmpALUG87C6DW3+SEY1tb6qh6Jp+XPtBCzUYBWlIBsIvKFr4w
	 AsNV5J0b/yQBNJPRAvscacDeKvqVWFcg1bX1426qjyMDjyVEZFwx70yXiymSI3zJprK/b
	 YGGWoVkPj1+Vt3ylMe3SXAYlDq8slqkaL1ReESthRZq6ocECOhgwS7Be2IXDMNnFW/dgF
	 OKDNbWxN4egtdQyfJt73JhbNJViu7fiMKEZQyAmxlyT7cDUmFNeTqcNq1q3TiDHiHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2JYDkzquHs5c48OoP3vqxeh0stcg2c5tXbW2CIhvxE0=;
	b=W2A0kGytc7ItD5tsXjJDzIZcNzFiEIVKTZ0FT3yjGLz+6C2mJ3MEYiwCdMpoW5GY7xPL
	 xiVnwUodqlX0+JF/gVcYm62dD5ah6eRzo6kSdbkQJTTU6H2QgJLGO3FvLoPo7B5/LexS4
	 DthLl4tAmoCypLBFbRHQCS/njlgRTswfYuT4waFwDRFAJ4U4o0uJoe079xke/sgPQGVTX
	 jMLxQZFTVwnyy9qOGNXbrt5pg52UptVLWj9/78J9nSSPObtenB+CeUXEco0qnKF3QnNOe
	 53RGgtUWxNA7LtgZOnnyvdJIhV6n6d5sMWAs+mCKekGFEspeMYnq2RhpZ97yxwDpbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPLF6AD;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E22606A338
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 16:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E22606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPLF6AD
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso11028255ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 08:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573612; x=1797178412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JYDkzquHs5c48OoP3vqxeh0stcg2c5tXbW2CIhvxE0=;
        b=BwPLF6AD0e9vhJyr5gm6d5ZfyWVhAcmHMdvbjWv095iQ/afa13cwRSsxbbN+nH06EY
         x8zazbSvveIflfkW2OGwuy9AysV7FNkn7/ZSKwEwWowzZ+k5o7WMBxRvIlvbmSwrBTuT
         MsZlQ3S1MtKNF/W4mdEh6/39UaSV2jOzEZE/xx3zDK9VjmySmRJiGGGXtnWYikvWLDP6
         vbH3xNA3VfaXtDBGxV4yhxEHbC6Lg93WJppFFvJNxSJQGCyPyflWcCDtxj+4Xc9TWZpi
         l3Abo2Ca3kOujovx4oOrL2u2wysPchefpr0j9yKAKJCUdrwrUW7hIRhPlnIBf0nXczyM
         aI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573612; x=1797178412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JYDkzquHs5c48OoP3vqxeh0stcg2c5tXbW2CIhvxE0=;
        b=o7vQGUeoI+1fETkmAApt+FYGzYqOxSgq5XNHBUh4+9QujIi59F85Y0mpPElM89QxfO
         p+YLMIPpVMrriamwiOd5BynLIxLfeLv/zx7sH8B/mD6ARWz1kNej3nJ7lgxMqFW49Ki8
         EMqC33KZvYaXxkfruU+FggQDqRM/GbBn2EeNSxAs+RxrjnRrFC/nY1kYstsSieY51gG8
         KyLm8s1bvsyTIg/7xL/BtVpwjOAQzXv4QnJ7ELtuWE2KrFjBW6kQpe+NmDTWyfGpt/NO
         n0edZConWdFeccPoRCZ3JwBsgWU5TREFlHy1Bhod84YUJgi1hJ8+0qa3aiSZomthLFOG
         cAGg==
X-Gm-Message-State: AB4q+uEkKcbJE8EU/MXJl74AyqlZIknYX87BcKR7flPeRG+VwMox6E4w
	GDmn/QETwziezTZe2PEdtcSvstOsbEI4uev9vbv33JJ9nY3Aay3eJSeaJav3up1fR2eZ2ctJ
X-Gm-Gg: AZFdTZd/aM9dxbaC5mMz+Bbl27nGYe6kaEUPd09P4JoI+YVmN94R4NTQ9+ntp1U4u0g
	oalLqM7xUMUpfM1TiCkDTSCexKuw+n4qpioPK+cnhBXyZCoi8A3AXfkPrGaF5VL7SBLpzSaT2yP
	oAdZ3nRH8V3es+qamsYKYHtbLXoVSx4BrNoYt3NoGyztx8G9HMnYeNtnWdfCM3ghPa8lqXbHv1C
	PjEew1Dcv1374yFgyTqwOK/jSNtsxBwOxgUmZ0mIB4EFJwostiyWTeTFfABX3Qb7BMQ/TieX4jd
	9tTpwEi0mHwgUx35P1evDmcpg+/pxNa99YLYsj7WDrv3IjPYno2qVMwuoRg3hGcVlBGitC1uoBE
	6G2Q2pRSCwKQ5oWfMGupE9F5P9BeoMzeD9A4/DOBg5mcn5ibvfVUPWLw2Cz+dwTr7qlr18ek2sq
	cDpj+VJXRXYvjvsJ9hpml3x2XXyX9HmXjE5mnUFwHbmal6al+VJswRpXUFAdW3GyE1Z55tpIomb
	8vZVkxTTU8Re0RLWqlNRbUsYDINTVrInQBtiNPyod43vcniVhng6ePDYo4Okuf7xEFlT3g2uZIl
	VLzlz5lNwU+4rwpyS00dBMC4Zg==
X-Received: by 2002:a17:902:ec8c:b0:2f0:7707:22a0 with SMTP id d9443c01a7336-2f1ba0c8428mr70564985ad.16.1796573611968;
        Sun, 06 Dec 2026 08:13:31 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::4e8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm37395915ad.66.2026.12.06.08.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:13:31 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	naohiro.aota@wdc.com,
	johannes.thumshirn@wdc.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [REF 2/3] btrfs: zoned: track active metadata and system block groups on mount
Date: Mon,  7 Dec 2026 00:10:16 +0800
Message-ID: <20261206161017.50644-3-waautomata@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206161017.50644-1-waautomata@gmail.com>
References: <20261206161017.50644-1-waautomata@gmail.com>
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

On mount, btrfs_load_block_group_zone_info() loads already-active
sequential metadata and system block groups into fs_info->zone_active_bgs
with BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE set, and
btrfs_check_active_zone_reservation() deducts their stripes from
reserved_active_zones. However, fs_info->active_meta_bg and
fs_info->active_system_bg are left NULL.

As a result, after remounting, when metadata or system writeback moves to
a new sequential block group, check_bg_is_active() sees *active_bg == NULL
and activates the new block group without pivoting and finishing the
previously active one. Across mounts, untracked active sequential metadata
and system block groups accumulate, driving reserved_active_zones negative
and eventually exhausting active_zones_left until
btrfs_commit_transaction() aborts with -EAGAIN and forces the filesystem
read-only.

Initialize fs_info->active_meta_bg and fs_info->active_system_bg in
btrfs_check_active_zone_reservation() when active sequential metadata or
system block groups are found on mount. The reference taken is released
when pivoting in check_bg_is_active() or during unmount in
btrfs_free_block_groups().

Disclosure: Root-cause analysis, QEMU null_blk reproduction, patch
implementation, and changelog drafting were assisted by an AI coding
assistant (Antigravity / Gemini) based on a production zoned btrfs
incident report; see the bug report email for full details and testing
scope.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
---
 fs/btrfs/zoned.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 08065e9ca41b..67790900aee5 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3187,6 +3187,7 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
 	spin_lock(&fs_info->zone_active_bgs_lock);
 	list_for_each_entry(block_group, &fs_info->zone_active_bgs, active_bg_list) {
 		struct btrfs_chunk_map *map = block_group->physical_map;
+		bool has_active_zone = false;
 
 		if (!(block_group->flags &
 		      (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM)))
@@ -3205,6 +3206,24 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
 				continue;
 
 			zinfo->reserved_active_zones--;
+			has_active_zone = true;
+		}
+
+		/*
+		 * Record an active sequential metadata/system block group so
+		 * check_bg_is_active() can pivot and finish it when metadata
+		 * writeback switches to another block group after remount.
+		 */
+		if (has_active_zone) {
+			if ((block_group->flags & BTRFS_BLOCK_GROUP_SYSTEM) &&
+			    !fs_info->active_system_bg) {
+				btrfs_get_block_group(block_group);
+				fs_info->active_system_bg = block_group;
+			} else if ((block_group->flags & BTRFS_BLOCK_GROUP_METADATA) &&
+				   !fs_info->active_meta_bg) {
+				btrfs_get_block_group(block_group);
+				fs_info->active_meta_bg = block_group;
+			}
 		}
 	}
 	spin_unlock(&fs_info->zone_active_bgs_lock);
-- 
2.56.1

