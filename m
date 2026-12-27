Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370290;
	b=dP+IPzcvxw3qBSMkLVql6K3fzFt1ZLhO/ekRV4B1bpUr2ZYmtC7l1g+6wbLJtaOL4WGp
	 HZ2GzwzKYgwQkvsJtVlIKdIkV0PnBF+r9zJIl5/Wv3FNRs43yfhNs91gp0rnq+h64lcJz
	 dD/eAAPrlcsG4f/57u/YbZc8ZH4Tej6BL02MZkZe9tnQqob9CkAztqWuB+GbVirqtGcPO
	 sI8mVaVe5C0b4T6d9BvfluOm1jIC8fsTPFFTseT03rsbqfWTtfQ9AvXOj0ydYt8ZVHSGF
	 yuX91j9QvL7cHRJl1JoJOs2COsBw3/KLsDK3wNG0/O7DNypPGX+UvpKcvw3TDQv5BIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RJ/kMVMUQrLNfPju60Ynn2xh1plP5KFyt9SuaZaM4BQ=;
	b=2alhu6K60/m2lOggWsIEj4s0gpih1rzJnKTBmBAEbngMHgVDvyP0l0cE1jqldvjhEcEO
	 /F5saGhXHt3Q8UJv3qg2xutl34x51YcnjM17V/ATPUxawGpLywC6oWEYJ2Iet+GlNSefy
	 4sK8/okUy2Id2ubYIyPAgF4PvfYgcpxGySzIgmL9kdWKQjSyG8tMrZnswdsTwldIMdfY4
	 YIER6ggSMchvzphV+lv9npg0oVTly8kJ0/TEuU/LnopwxVRZdNo7x0jvqHmrwX9ATjZrl
	 KZzZFe4mF/SUc17aDJBRsZZ9RfMfLM4ABpt97p9RMkNN3iqa8mUXThQ/EU7IoGiVavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJBtXgiU;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02990606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 11:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02990606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJBtXgiU
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso28609245e9.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 03:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370288; x=1798975088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJ/kMVMUQrLNfPju60Ynn2xh1plP5KFyt9SuaZaM4BQ=;
        b=EJBtXgiUTZ3zXWjhaUc8ypxa8iT2VjjezK5vekrpxCqymtwPQaHZBykp0l67qH+LX6
         6EIYukIGHhLwPGG53uigmoayorDd3Tin1HkK2/d1szbKz3aQUXg4gjrkwSM5+AjoDMR1
         vxknZJhYnTabPW4UnFLv4UdNT6ZeJoz69p5hJKLOp7GKVyZFGB7AUnnVSxSsFBeWOueP
         sa4z5mIMfvXmWvOGpTF/0+Qm435T3YDqqkEkomDoPK7UfnruyI4g4Pwx6+0v4Y1/Gwlj
         jOivLoFSzq1St9ZHE6/VcLbSVINk+hC2DJUKUgQscUduejAYyx65S7kLWICxSdNpYECg
         pikA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370288; x=1798975088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJ/kMVMUQrLNfPju60Ynn2xh1plP5KFyt9SuaZaM4BQ=;
        b=qtMo5QuQK1Q08yvPORr4QeAjlINso6FHJbNg77eN6XvnmOTPxzyht/64yk7eKMBSZD
         yXP7bTdxvu793dRdEZbfURPCGLcrVpJQ16sO0zDVrH0WYJ/7MAuFMPKu3H4pJmAprq6w
         ExAI8ox4hmGqY+l0kMofC7+hh3hyCeTmIAHj+zDcHcUOe3w532Brd7Y5mhb2DPP2gJXs
         1RdWBNjUCAURPgBxb/U0lihBlz42LnHj3pKzHlHwGLlIGjEr8ONN30FrgCP4s9z7Jnq7
         vRNNiqNE6qcGH5v437AcQigSwja32de6n6K0qKEjcebwTDcY8GYKXnKpVNLVH6Aepb3W
         LaTQ==
X-Gm-Message-State: AB4q+uFNMVxSKaCKzrXOFDoV78IoddWj1DdQk3iTcwVB/HbAVR6BZRHx
	3Cn61zKVgx521KeBuPQgrXjhVnL/NGr4Zbd7RwuzAJGbDXF2lV9GmK1pNlGaBA==
X-Gm-Gg: AZFdTZeomizDmJlk+mzfAT2WU1mVuG9hgk4mYKZ4dxvift6Js/OaFQwXtewoP2USKHI
	/F5/yIlsJM1AAwS9uJoBAMb9kUQCMlP1oIIQRw8aTSnLCwDmxNUn+iDWKPVRKlWAbil/EVz+nEo
	oaUwYTOpFzA8BY6rr2p78Yfhk5yjFFpbJjHPvdUr0nQg+j3Bt934hpJetYPiObR1FHsdRZNsm0L
	OS8yq1gBafzy2Az9ccEDpn5n+6asicX6ygYYhMFSu9af0SGJf9MgnylUZ7q5QemZMrnOxpcxTZK
	SOtdUE47hkz7aV8+xYtXS86ni4YEfn9jMPzqlofubpHSRFBmNysVxYjmDhd7mikyguyLWYarXuX
	+zZB+DsXA16Rp/xOthyQKxbX6lYpDz0B38BZQF7uZhmAxas/LElFAknYN5/okY3oxMd1bKRYzKX
	Fv0TtGe3RaCAveLpqCbP44snuDFdCHPj5eLd4Mam59h+M6IDz604Hzl87XRJxwRi9pvagLnAtR5
	4IuBPVFLceCG/4kO+NLxVeOmjyRzac9BhjOfZ2pNNgm3jr09wen/aofRwQkK6RGvMSJsyNyX20R
	oCFQqdNvf4Vuwuc12IyVQY+PA2+VaK81RrX/7kF1XLGdPdZkb++bhXIh0PFz4vXheXxa/cps3zD
	ThITXvHTpJ5h7Dj62mfQAJ0tALx1IhruFpvUC/Hvotw==
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdcf8dc7f9mr220368025e9.25.1798370288166;
        Sun, 27 Dec 2026 03:18:08 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm56758642f8f.53.2026.12.27.03.18.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:18:07 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH v2] btrfs: update available space after replacing a missing device
Date: Sun, 27 Dec 2026 12:18:06 +0100
Message-ID: <20261227111806.527788-1-caberliner@gmail.com>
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
btrfs_grow_device() already do. This is only needed if the source device
was missing. A regular replace does not add any writable space, as the new
device takes over the size and the used bytes of the old one.

Fixes: c84053d9f7f7 ("btrfs: update per-profile available estimation")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
total_rw_bytes and free_chunk_space do not include the new device either,
until the filesystem is mounted again. That is older, and not changed here.

Changes in v2:
- Only do it after replacing a missing device, as requested by Qu
- Check for !BTRFS_DEV_STATE_WRITEABLE, as a missing device that re-appears
  by a scan is not marked as missing any more, but is still not writeable
- My reply to v1 was wrong about seed devices, replacing one is rejected
  with -EINVAL

v1: https://lore.kernel.org/linux-btrfs/20261227074114.245323-1-caberliner@gmail.com/

 fs/btrfs/dev-replace.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 0a69d279a02..870b51c7152 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -22,6 +22,7 @@
 #include "fs.h"
 #include "accessors.h"
 #include "scrub.h"
+#include "space-info.h"
 
 /*
  * Device replace overview
@@ -993,6 +994,16 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	 */
 	atomic_inc(&tgt_device->dev_stats_ccnt);
 
+	/*
+	 * A missing source device was not writeable, so its unallocated space
+	 * was not available. Now it is, on the new device. Replacing a
+	 * writeable device does not change the available space.
+	 */
+	if (!test_bit(BTRFS_DEV_STATE_WRITEABLE, &src_device->dev_state)) {
+		btrfs_clear_space_info_full(fs_info);
+		btrfs_update_per_profile_avail(fs_info);
+	}
+
 	/*
 	 * this is again a consistent state where no dev_replace procedure
 	 * is running, the target device is part of the filesystem, the
-- 
2.98.0

