Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573605;
	b=r3aieHHMlYbkWaBYtBs51kXi4uyp0JTAOQp6ViHR6f01Hu035psRnz93blfJUnwSrjQK
	 4WE6ZFHUNAoQN88TnlcFMysZL4avW7ONC8Pm67da45S1y/VjdNQyG3QbqQdgijpMWsA0J
	 Vy/9YbyL8S8VRvfMxt9FhSvtf/Xw7WWtYYxqf2NwE76aA0krb21wISDRMNz0D03c16iGB
	 UbH0Xdlgk4fDb1Q8YEi51R69agB0fU+tsrtcfajkxnP88YeH3XHiNUlNGLRwlfJGkd+KA
	 sqva0buYW5zJqQTt07VhoY2eYZdITI+NV7l185yjxjZk2PnWR50229gxpAUQwEXN4wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v8pqwUXSgfLeZ82V1eKPlLhaC5zhoTzsdWpwhgfnWsQ=;
	b=1HXLiRJZGJWoUHNuxmBHXpexsuVcuSre3LiVbFBjlM6+FuHgyoLllxMdByC23GhtN6Sg
	 eF2Df/9Y7xxDR8ts8yU9nEnVQvwV7m+qcaKkJupEsapAO232jzR/l19zIhbUOI411Q4GD
	 ePMq5wpxlZj1sX0xVOMF6gb4NImTpY0VhUyprD6iZBqYT8c67MVsEsL8sqGRmHIqEcHKH
	 sMfKVv9iPH8OX6rqO1BJDe9T3BCG+H59A1Ft/xSBTYeI2ciBLWcCLIjYAdth19Bsedi2o
	 vgU9EmxQ4mlKHqbzwuaM8cJeWEdoio20gnXMHNTtr5/aKvpZeQrPH2nin+6xyR0BSLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOc1bPxw;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E05A606A332
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 16:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E05A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOc1bPxw
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso8092865ad.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 08:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573605; x=1797178405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8pqwUXSgfLeZ82V1eKPlLhaC5zhoTzsdWpwhgfnWsQ=;
        b=pOc1bPxwIkWztdzi9QNtfCkP5yW7nheLgMsTEuLIVMedrTxm9jQN5GhCYLtmY5GiVa
         9nRB957od46WuZe51cXMvKfeADIIN2QPw2rx9H+xw0jOisikYW6gSRrvCPWm5uMbce/0
         3MnQRsNi934BJUOOhSNSFTwZNghI5RWvqMMZ8877+lrtQ6fGfzBuV3ECE4F1k0EMJWeD
         a2K+UdnoEFSCqS6flBVRb48KEeNi4ZSME5yVeC9vWx7NM5dVbtRMavCsfYOfiDzqgidu
         9DpzIC9hmr1wPc/Ca99THQ/ci8P546CswK4jFdY7EQCEAPDyKeU5AxMiVldokZxk1Nzo
         Rgvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573605; x=1797178405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8pqwUXSgfLeZ82V1eKPlLhaC5zhoTzsdWpwhgfnWsQ=;
        b=twoutDawBZDrOpIpWx0ILIxJkku4VoTAlPR9LdMww7UjOqzE18pKVsqtLcFc7MyP3p
         f3c2LJARTRP/XF1Z2NKUtldmz7Tfy7cSYBu6j0975qI9Ezvh0X47jS2ob3pOH+GTiFj3
         uT+D18HcvxLhSG6YfD220zOKB1YQtqm5n9hasUeu5tMwKq4XyJqJ/lhvNaHq3mTCLkKe
         qMJnLo3j+tJN8e9srqyUVxyVFvyEU/ntbG9Md8JopRS17etSMTyyzl9R4ZwQ/RtMiyfX
         0lxlSHSuU8+OQusNtX22vCpqLvZprw+x+sIs8pmA6+emcN1sxt8jZVzOcmwD3V8XL6a1
         dYRg==
X-Gm-Message-State: AB4q+uE6lVY/WnYYYYvwjQMhpwSNslL/Uu798mmUushioAnfFbTZLzzF
	fqleAbkiUMoOmsiAUt51iCRhiNkWQzWLMGkxN021iKTodqIOltqn9rK471bhn7V8rfUN/9ms
X-Gm-Gg: AZFdTZcAhRh5A2GL4cECmui8XILKakXSFMhQnTwlgpSrCrrGL+kGJbZGas9Xud39YYy
	+Vh6wBGIF3TOm/3F1eFlL660zZ8+MCEBIFlTeoc2FCWeqe3lilfwYVlJuRAsqMXaB3GROEw6wOw
	gTBw4cfBum3/JAK+Ka1JEooBhPQxOX1AinplMw73TptmSKM9hBXM9Pr0qFzGLpY/ioPQb9jkzQX
	HAt6wA+hw4qjrLZj63DM+KFqXArUUsNclGudvw/5OkxNoYTAqwpy5hYP02LX950g+ftmzKHMtnA
	JAnFYxyU7kPV6QhQCTsoXzfBkkIdYvUyZreup0AuaRSR6HE4mL2yL6NcUxa3J5Lzsl5FYrXrTeu
	+Qj4xRqvDu4C4YrwotPwqDd0YXBNZFAx62fBvKg37H7tMtR6komx2IIFqjkspThnD2LUEiXFrAH
	Ne+hTRAmy/qQV573l15N4Y4Fb3WuNxPXsZ/RbV0uRqq2lvLeVODfK0klK/7JJISdRXMB68vJhR8
	Q4LvFZo23iJMv2kni2SbcTnSlmf+deWGdljcD0A16k3Hby0hvN032QYksUfJ9JpXkbFhOQWaTp/
	IfO2/pm9BO/S7ILWohY4sY9nRQ==
X-Received: by 2002:a17:902:da91:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f1ba15a35cmr84183005ad.23.1796573604579;
        Sun, 06 Dec 2026 08:13:24 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::4e8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm37395915ad.66.2026.12.06.08.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:13:22 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	naohiro.aota@wdc.com,
	johannes.thumshirn@wdc.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [REF 1/3] btrfs: zoned: avoid partial zone activation leak on failure
Date: Mon,  7 Dec 2026 00:10:15 +0800
Message-ID: <20261206161017.50644-2-waautomata@gmail.com>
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

In btrfs_zone_activate(), each stripe is activated and accounted in
zinfo->active_zones, zinfo->active_zones_left, and (for non-data block
groups) zinfo->reserved_active_zones inside a single loop. If a later
stripe fails the active zone check -- for example, the second stripe of a
DUP metadata/system/tree-log block group when active_zones_left is 1, or
another device in a multi-device profile -- earlier stripes are never
rolled back. Their bits stay set in zinfo->active_zones, leaking
active_zones_left and decrementing reserved_active_zones without marking
the block group active or adding it to fs_info->zone_active_bgs.

In addition, if a stripe's zone bit is already set in zinfo->active_zones
(such as during mount recovery of a partially activated multi-stripe block
group), checking active_zones_left <= reserved before testing the bitmap
can reject an activation that does not need a new zone slot for that
stripe.

Pre-check all stripes under fs_info->zone_active_bgs_lock (which
serializes all callers of btrfs_dev_set_active_zone()), skipping stripes
already marked active and counting multiple not-yet-active stripes
targeting the same device (DUP), before mutating any device's active zone
state.

Disclosure: Root-cause analysis, QEMU null_blk reproduction, patch
implementation, and changelog drafting were assisted by an AI coding
assistant (Antigravity / Gemini) based on a production zoned btrfs
incident report; see the bug report email for full details and testing
scope.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
---
 fs/btrfs/zoned.c | 47 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index cab12a8374ce..08065e9ca41b 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2443,20 +2443,47 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 		WARN_ON_ONCE(block_group->meta_write_pointer != block_group->start);
 	}
 
+	/*
+	 * Pre-check that every stripe needing a new active zone has enough
+	 * active zones left before activating any stripe. Otherwise a failure
+	 * on a later stripe (e.g. second stripe of DUP or another device in
+	 * RAID1/RAID0/RAID10) would leave earlier stripes active and leak
+	 * active_zones_left and reserved_active_zones.
+	 */
 	for (i = 0; i < map->num_stripes; i++) {
 		struct btrfs_zoned_device_info *zinfo;
+		unsigned int zno;
 		int reserved = 0;
+		int need = 1;
 
 		device = map->stripes[i].dev;
 		physical = map->stripes[i].physical;
-		zinfo = device->zone_info;
 
 		if (!device->bdev)
 			continue;
 
+		zinfo = device->zone_info;
 		if (zinfo->max_active_zones == 0)
 			continue;
 
+		zno = physical >> zinfo->zone_size_shift;
+		if (test_bit(zno, zinfo->active_zones))
+			continue;
+
+		/*
+		 * Account for earlier stripes on the same device (e.g. DUP)
+		 * that also need to be activated.
+		 */
+		for (int j = 0; j < i; j++) {
+			unsigned int prev_zno;
+
+			if (map->stripes[j].dev != device)
+				continue;
+			prev_zno = map->stripes[j].physical >> zinfo->zone_size_shift;
+			if (prev_zno != zno && !test_bit(prev_zno, zinfo->active_zones))
+				need++;
+		}
+
 		/*
 		 * For the data block group, leave the active zones reserved
 		 * for metadata, tree-log and system block groups. A negative
@@ -2464,12 +2491,26 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 		 */
 		if (is_data)
 			reserved = max(zinfo->reserved_active_zones, 0);
-		if (atomic_read(&zinfo->active_zones_left) <= reserved) {
+		if (atomic_read(&zinfo->active_zones_left) < need + reserved) {
 			ret = false;
 			goto out_unlock;
 		}
+	}
+
+	for (i = 0; i < map->num_stripes; i++) {
+		struct btrfs_zoned_device_info *zinfo;
+
+		device = map->stripes[i].dev;
+		physical = map->stripes[i].physical;
+
+		if (!device->bdev)
+			continue;
+
+		zinfo = device->zone_info;
+		if (zinfo->max_active_zones == 0)
+			continue;
 
-		if (!btrfs_dev_set_active_zone(device, physical, &new)) {
+		if (WARN_ON_ONCE(!btrfs_dev_set_active_zone(device, physical, &new))) {
 			/* Cannot activate the zone */
 			ret = false;
 			goto out_unlock;
-- 
2.56.1

