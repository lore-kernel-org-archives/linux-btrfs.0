Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357277;
	b=cVu2vlZRw+v5AQV6Ce2oQdi3nTaxNnpRBEVjXENipJsWMwx/qw3jv0/NEdcBtPkEDd36
	 gPbSLHsB8vTnRvgU80MhGePdp9XMSn/epuRQ0qcqOnBZogVUzYgiP4M4ozOdIk3cpx7Jb
	 8C5pmI09E3lbuxjbzvnSDxhKP+/vA9V3Za4SvADUfxlnLjFcZJVnwPXJoZ/mK8Cyu91wU
	 inuaT7+40v2Ttbs23ZrGMSnquDcy0hqkBGxAhHsxjnuIaT7765AESxvaoQgAn0jqP4OM/
	 EQ5oZyE/ZC/6PodDPYY683aN2Csd89PL5yWNqPpU2Yz+0S3oMEpHy4r3XT5PW6uTKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pxedhW8YOtM22Z365elyPbkcpcntoE9+mpUSbGavBpc=;
	b=UKYx0t7tzR4GQX9RvyIvGvLLVD48ke3nPHtRMw9Jz/7l/uQj+Uw6hQr40a2upBuoEEnF
	 qVq2kFjrnHtCv5/EnZ3ixe5ugptbT7A027fMUTafFVFUi/5JjlD2m9CHKE050mUKMmL74
	 87rdXxLjI+9zxz8lf9jvSFmAjxsvItrE+M6GHBgkEp7OmGyaJQDF/unhilgOeDuR0ruIz
	 uJEJCQfJ4DqdbGToc5+I5qK3mdyCgM4IDh2iifybkS51kb9CdSuPkWI5SRXlgS9+LbYwQ
	 mRM3h46y+3bsb5e28TNgSWt9OvkHAi2Sy2xBpUlfnBgHj+h/mgzgL2Qm2x7S6yG0/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dg+ghyJU;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33910606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 07:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33910606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dg+ghyJU
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so30224125e9.3
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 23:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357276; x=1798962076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pxedhW8YOtM22Z365elyPbkcpcntoE9+mpUSbGavBpc=;
        b=Dg+ghyJUe7DZ6LuXawwwsEUZWINO5Ll33MobGIpRQzkeW0oYVG0B1o432CcT2uKipu
         9dKCSHrhGlf1GMszwV7c4nWw8GLLMioHbAH/lR5VIY7iBhTtTDaP/Rh34X7urTL2Uveu
         7VfTBgK/mLpXDYaeA71z0rxGaXG0BemGoRj/lUhWI2DUOnliyCu4UcXIQuh71AnpdCUQ
         OajxWskx8501y9p9eE8AYcZgY39w3V8Sv6l5SPhUqad/Vm2oPYsL77HuParMrp+S0u5t
         xWpxFcG4w3Y2MOeByPn+hya4mG7AsrvvqedRPoIyFrLIJKpKehKr0P4gnB+28OIk2Per
         KZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357276; x=1798962076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxedhW8YOtM22Z365elyPbkcpcntoE9+mpUSbGavBpc=;
        b=fkb9WVOIObOs3hNtiLz2fwx+pCMZ7mmEZA448MX7Cx/M9Tlf6DJxENisOMlZG3O/0j
         DT2Xi8X98FvL2+DpDwi3N+x6JeGL50fP39WdeO+SVARZnQPz0qponvLIsBS2IKTsQnvq
         py0WEHrfBqKF0gtzaTLit06FC85QCXsk1Un0SmHE+rrWzJqK6JrHZy4sG2FOR7bEYFBh
         TUE/YgWFP9Muw4qONnjIotr4nvnZgiQCBUh9Tk2VDgNGL/CW3g4oR1RpRpffZ1yQY+7u
         6Aimq5KbOh4gMX58+gI4NVAdeJstUl+aBr0B9WEeD3kC10tKHMyREHQbZMDFwaAOp7V2
         aexA==
X-Gm-Message-State: AB4q+uGY9yzqSl9Te5U3dYc7n+MoKWpZoA12/trl6AUBdBKHk17igSVI
	sdVTlzj9x2ZtY5LVvX5BOPgl4fZBHRCxTrubj900ShG7ZsI4jcoanNrjTB68VA==
X-Gm-Gg: AZFdTZfI4/vJ9OtWmRTtJ9yZYSzuo/OO8rs7LoWGQiiy86qAv9UMvTN5UvsoNfHAcJa
	ZMvXV1JdRTMI+yB1J4pkxsZqyaqQrprRZGIjR3PQq2mAOyGXRCBusU4V6K2y/CqwDiFWNw26N/x
	78VfhFdXBrCF5UjUXie4PWaiKY2tqucjbjrFK/97eGuCEGXrbsshdWF5MeA3hqWY3jtjP8La3v8
	+manh4ARjUc9Ffsjb8o94xIQxAM54/yMb8BkEgUGxAcU7igm0aAiXo0vvP4nXyPD9Crq1zTNNGz
	MDsKPZEANyRw7863wsbKxFGh1ryXwHdW1ADkX9km+Lz6zYYTM2fIuTJh/29vbkt2KISDKWocfLs
	RiydF065JQJD+WFvVeYdNI+SDcsTVIeG4hTMBJjCOmynW61Uer5JCX4JweqNye9kiceG4HXXu5s
	KwYJilJRmwngTdTYEuPZqU0eZp2XfQOV0eSbuszGlQ9HAt1lzbydgbIR6bbphC4dLx8Rs94fHxG
	3K9m5gDMTEP/MTSU8DED7Hr84al9AZ8iAr+u7A61qPVgTc4X6gRhgy4e5v279N0DPpFOaVhkuRf
	Iq38J5nM/WzFReDQwOJLdD79cs3bVSi1FNNoOMuB6zCX+n8gm3XD9QjV5QODSfCLn05Kie1X3mI
	nERm7jh4jgcYXnzj7hIhU1Dcj7vzlL0z+3u0jq8X8iWo=
X-Received: by 2002:a05:600c:4e91:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bdcf8bfc73mr242884985e9.32.1798357275552;
        Sat, 26 Dec 2026 23:41:15 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm223675705e9.0.2026.12.26.23.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:41:15 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH] btrfs: update available space after replacing a missing device
Date: Sun, 27 Dec 2026 08:41:14 +0100
Message-ID: <20261227074114.245323-1-caberliner@gmail.com>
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

btrfs_update_per_profile_avail() only counts writable devices, so a missing
device is left out. When it has been replaced,
btrfs_dev_replace_finishing() adds the new device to the alloc list, but
does not update the values. They stay too small until the next update, e.g.
when a chunk is allocated.

The next replace can then fail with -ENOSPC, although there is enough
unallocated space:

  BTRFS warning (device loop0): scrub: failed setting block group ro: -28

btrfs_inc_block_group_ro() needs btrfs_can_overcommit() to set the only
system block group read-only, as btrfs_chunk_alloc() never allocates a
system chunk.

This script loses and replaces one device of a RAID1, and then replaces
another one:

  mkfs.btrfs -f -b 300M -d raid1 -m raid1 $dev1 $dev2
  mount $dev1 $mnt
  btrfs filesystem resize 2:max $mnt
  btrfs device add -f $dev3 $mnt
  umount $mnt

  wipefs -a $dev3
  btrfs device scan --forget
  btrfs device scan $dev2
  mount -o degraded $dev1 $mnt
  btrfs replace start -B -f 3 $dev3 $mnt
  btrfs replace start -B -f 2 $dev4 $mnt

With devices of 3G, only 195M of dev1 can be used for RAID1 while dev3 is
missing. calc_available_free_space() subtracts 10% of the writable space,
337M, so nothing is left for overcommit. This is still the case after dev3
was replaced, although dev2 and dev3 now have almost 3G unallocated each.

The full flag of the space infos is not cleared either. If the filesystem
ran out of space while the device was missing, writes still fail with
-ENOSPC after the replace, until something else clears the flag, e.g. a new
mount.

Fix both when the replace has finished, like btrfs_init_new_device() and
btrfs_grow_device() already do.

Fixes: c84053d9f7f7 ("btrfs: update per-profile available estimation")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
total_rw_bytes and free_chunk_space do not include the new device either,
until the filesystem is mounted again. That is older, and not changed here.

 fs/btrfs/dev-replace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 0a69d279a02..0a679510591 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -22,6 +22,7 @@
 #include "fs.h"
 #include "accessors.h"
 #include "scrub.h"
+#include "space-info.h"
 
 /*
  * Device replace overview
@@ -993,6 +994,9 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	 */
 	atomic_inc(&tgt_device->dev_stats_ccnt);
 
+	btrfs_clear_space_info_full(fs_info);
+	btrfs_update_per_profile_avail(fs_info);
+
 	/*
 	 * this is again a consistent state where no dev_replace procedure
 	 * is running, the target device is part of the filesystem, the
-- 
2.98.0

