Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731071;
	b=A+Bt0qr6pB+KNc5+V/bqvqitbFuoAjJxVhx9HykDAxQCR2CqdM4IgRTlJ6+fJ3kPqNKX
	 WgQL2zli2IZ/6F8P6s65A/IryrbJy0vBGr0nOYNEudYs5nDsIP1RpPv/YvM0W0ic7fZKf
	 E5g0ByN9K2c2U7hGZWUwEva1Kgoq+hEmk/XipzIjj5umOkGagLpM1t2TI6WTgAIqLl+d7
	 VcyEgBJQUSvU4Zi9fbXR6OmIkrv43De8hUSESgLsUnErb2V9iRNVWnZO6HpkFbSnHbcbo
	 UiilsAhGzuhG6lzSz/rpDDOomByDvvtYFeukR6RUbjnXBg2Zl+v+7LCGsQNl9UNWa5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=DiYsj+Yz4MLYuFwo3HNfgF70HYB6QThXufIXx0SecP4=;
	b=YpJANVrwPDATd89QVXSjVTvd6F1SEzWSb+9yTYObV0Qi4+xr3OHWHKj13UNHMVFTGYjs
	 O7YzHS4jrodvrLnADnMpvs9JfHUwVLQt00T66u+xH60+JS4ELWsNvz6RHufWxRZ1xGJO4
	 lz2KzhkAh7HMLBBmM9cUZMLYS+P8mIcW62cYiaXMLLSeJp5TxkYqGLbgIDtl6cxvGFq9O
	 oD5x+PP836SEpmDTSTgRWSOV8cq+NFOlQijtMxhGFhi+12ZWWdwKEDBQkLtEo3ZoHsWEg
	 2oDpqDJ1G1Ko9vLTity6qT9MsFTHiB3YeGUjzqWHpOUGDnv1N0/t+kTPDfahVd65oDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=JRm3JMzA;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A60606A698;
	Tue,  8 Dec 2026 11:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A60606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=JRm3JMzA
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jkHXY6P75z8XrrZ;
	Tue, 08 Dec 2026 19:57:49 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796731069;
	bh=gly5+MWi2XMvPt2+PDkjtYZbnjPdb3p7W51CcyYKgKo=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=JRm3JMzA9zu1HeTCNO4i/eEnW0xRa5zP7fqJnQGhVPVok+1+VWEp8vvUusRIN11ag
	 iOD12aouDcql+2gLzYZSMkUyPe1XtYTvqi+LV/TAWpLnrsYZLhNb7P3+WmzEqHyp+d
	 MpgxvjtFkvoITrsXY1NXLAs5U0S9RVG82Kj7ka1srLj89V3MHGDBR48V2KfZEzbILA
	 RKInCopU/JWtU9MR2lCWAhFxQCfoC0wB2KRM865IZmH6KVqzgv2iptwShZi9KfYGMi
	 /1srNAvOJvBby9xZ4Ys3MvTapgWRrIbTOqHEi2iV5Th9pN7pmiPUPAtlYltBYkgeDv
	 +MvSCjqtzkmgg==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B8BvhLM038467;
	Tue, 8 Dec 2026 19:57:43 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 8 Dec 2026 19:57:46 +0800 (CST)
X-Zmail-TransId: 2af96b17f0baaca-328a9
X-Mailer: Zmail v1.0
Message-ID: <20261208195746503ELuv9mAP0O4BIZSHwMmVi@zte.com.cn>
In-Reply-To: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn>
References: 20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn
Date: Tue, 8 Dec 2026 19:57:46 +0800 (CST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <dsterba@suse.com>, <linux-btrfs@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, <neelx@suse.com>
Subject: =?UTF-8?B?W1BBVENIIDQvNF0gYnRyZnM6IHJldHVybiBzdWNjZXNzIHdoZW4gdGhlIHdhaXRlZCBzdWJ2b2x1bWUgaXMgZ29uZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B8BvhLM038467
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 08 Dec 2026 19:57:49 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B17F0BD.001/4jkHXY6P75z8XrrZ

From: Shao Mingyin <shao.mingyin@zte.com.cn>

BTRFS_IOC_SUBVOL_SYNC_WAIT with BTRFS_SUBVOL_SYNC_WAIT_FOR_ONE is meant
to block until the cleaner drops the deleted subvolume and then report
success, with the waited subvolume id copied back to user space.  The
branch that does that checks `wait_for_deletion && refs == -1`, which
can never be true: `refs` is initialized to -1 and only set when the
root is found in fs_roots_radix, and the `!root` case returns -ENOENT
before the check is reached.  When the root is found, `refs` holds the
value from btrfs_root_refs() and a subvolume queued for cleaning has
refs == 0, never -1.

As a result the ioctl returns -ENOENT after the cleaner is done, which
is indistinguishable from a subvolume id that never existed.  This
breaks the main use case of the ioctl: backup applications delete a
subvolume, wait for the cleaning to finish and check the freed space;
they get an error instead of success and cannot tell a completed wait
from an invalid id.

Return success when the waited subvolume is gone, and keep returning
-ENOENT for an id that does not exist when no wait was started.

Fixes: 6c83d153ed86 ("btrfs: add new ioctl to wait for cleaned subvolumes")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=-1) with a 2 GiB btrfs
image created by mkfs.btrfs 5.4.1, using a static init as PID 1 that
creates a subvolume, fills it with 8000 small files so that the cleaner
has work to do, deletes the subvolume and immediately calls
BTRFS_IOC_SUBVOL_SYNC_WAIT with BTRFS_SUBVOL_SYNC_WAIT_FOR_ONE:

  base:  waited 32.7 s for the cleaner, then ret=-1 errno=ENOENT
  fixed: waited 31.7 s for the cleaner, then ret=0

The elapsed time is spent inside the ioctl (1 s poll interval), so both
runs did reach the waited-then-gone path; the subvolume id and the payload
were identical in both runs, each run used a fresh image created the same
way.

 fs/btrfs/ioctl.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 570f794..8f2a32d 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -5177,20 +5177,23 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_fs_info *fs_info, void __user *a
 		up_read(&fs_info->subvol_sem);
 
 		/* Subvolume does not exist. */
-		if (!root)
-			return -ENOENT;
-
-		/* Subvolume not deleted at all. */
-		if (refs > 0)
-			return -EEXIST;
-		/* We've waited and now the subvolume is gone. */
-		if (wait_for_deletion && refs == -1) {
-			/* Return the one we waited for as the last one. */
+		if (!root) {
+			if (!wait_for_deletion)
+				return -ENOENT;
+			/*
+			 * We've waited for the cleaner and the subvolume is
+			 * gone now.  Return the one we waited for as the last
+			 * one.
+			 */
 			if (copy_to_user(argp, &args, sizeof(args)))
 				return -EFAULT;
 			return 0;
 		}
 
+		/* Subvolume not deleted at all. */
+		if (refs > 0)
+			return -EEXIST;
+
 		/* Subvolume not found on the first try (deleted or never existed). */
 		if (refs == -1)
 			return -ENOENT;
-- 
2.27.0
