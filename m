Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731072;
	b=yR3FQierK1uGxqubnRrj2kgj3cl6hKd+LTBF+bdvkUGfA3gQelJeoBrt7RWJAhlGMQ78
	 WBOiu7yM/cvQOohmPrPjWSLwr/9jTFcPvJsrYFZ19CZi6LhShR3Rf4PNqtRQRLxC8vhDy
	 +ko2CZot55cUTxanz3nqPTTly4gU6B05xj5GBo6l2eYLzRG9G+UeHcxhJ3P23HQOXvNPL
	 TiH5h1/vrOLNLujc7bvj8uzwwfYvQCgkmMBaoSpgGbn7MUtE9HeBt3sRQEFXDYsPqojy3
	 UNsqgmv/M+nE0QPmqkHH9koTZllDS1QARqMALC2Kc322kjSUe4QbWy2cCEbjmDcOiRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=dmQAssas7TszvacMvORnXDe/gwXMXDGUq7IukpBZRzM=;
	b=qgHWtDnCa7hMdpe99IydziMOBkx6KH8U+amrjaPx+zNi0D5obdjt6wrHsvYUg0qPpFOU
	 R9ODasN/pIwz7nd0uAUZV928O4GPlKR5BX5FynuuMwYAqGCXRPmDrJDQgZpcdU+2ActdV
	 TDR8e27IO9DYfdP7003SUXyxeBzYmtG5EkJqFPXPRYOiwfg4xurnhI5doMbznHSjkNKVc
	 lmVafQ8Ww/FTtuyQkqEAomgnspZ4Lo7qzkTpmbeKH/y5uNMN5im3UttBNJAvE9DItSZnW
	 Fg5RQ12q/NU9JBVLeyNw0e74G9GD//4dHLAgeB/zCA2jnaFna09UM6Ed+acjYiMy4Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="fZNm/iLa";
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4007E606A681;
	Tue,  8 Dec 2026 11:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4007E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=fZNm/iLa
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jkHXY67Shz5BNRf;
	Tue, 08 Dec 2026 19:57:49 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796731069;
	bh=WNpMTHnRd/hKqKEFfO8gN4r+LyYbC9IX+mO7WRF21S8=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=fZNm/iLat3349Djujge7fdybWQZhiibWmJXCrQzBJL4aUHR/Dmj7Ao4eLfys6WX1D
	 bI7qQCTble/VPqkSJfHtsi0N9NoU1XpMmIRjtRR0JZxE0SoAbuaMMItD0O3PezYgI2
	 4MfapnQnQ2eeeoLfgNRDPGq3JPmQGpL3CNkchbCNZYjKukT7qt2+MUgxrJZtIGXcac
	 7vTycCHsmNhodpthKZAJ2I8nOeJ+yjL+YZAo4fo7CL7RJF1mT5kpPTXhmcef/xEK8S
	 9Y5wQNbQViLMATRloLyo8ZTIESXcBWiXV5pnIpG5ixbO4iH0MiyPIxYpJtQ+63ROhb
	 J5XBCRI2dL5lg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B8BvfHh033605;
	Tue, 8 Dec 2026 19:57:41 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 8 Dec 2026 19:57:44 +0800 (CST)
X-Zmail-TransId: 2afb6b17f0b8290-2c075
X-Mailer: Zmail v1.0
Message-ID: <20261208195744289Vz-1d4NUTtNDis_gYAnip@zte.com.cn>
In-Reply-To: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn>
References: 20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn
Date: Tue, 8 Dec 2026 19:57:44 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDMvNF0gYnRyZnM6IGZpeCBzd2FwcGVkIFBFRUtfRklSU1QgYW5kIFBFRUtfTEFTVCBvZiBzdWJ2b2x1bWUgc3luYyB3YWl0?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B8BvfHh033605
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 08 Dec 2026 19:57:49 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B17F0BD.001/4jkHXY67Shz5BNRf

From: Shao Mingyin <shao.mingyin@zte.com.cn>

BTRFS_IOC_SUBVOL_SYNC_WAIT provides two non-blocking peek modes so that
user space can monitor the queue of subvolumes waiting for the cleaner:
BTRFS_SUBVOL_SYNC_PEEK_FIRST returns the first subvolume in the queue,
i.e. the one that is being cleaned or will be cleaned next, and
BTRFS_SUBVOL_SYNC_PEEK_LAST returns the last one, i.e. the most recently
deleted subvolume.  The documented way to wait for all queued deletions
is PEEK_LAST followed by WAIT_FOR_ONE: waiting for the newest deletion
implies that all older ones are cleaned, because the cleaner takes the
queue in FIFO order.

The dead roots list is FIFO: btrfs_add_dead_root() appends with
list_add_tail() and btrfs_clean_one_deleted_snapshot() takes the first
entry.  But the two peek modes read from the opposite ends of the list,
so PEEK_FIRST returns the most recently deleted subvolume and PEEK_LAST
returns the oldest one.  Waiting for the id returned by PEEK_LAST then
waits for the oldest deletion and returns while newer subvolumes are
still queued, and a monitor that samples the queue reports the wrong end
of it.

Swap the two list lookups so that the modes return what the UAPI
documents.

Fixes: 6c83d153ed86 ("btrfs: add new ioctl to wait for cleaned subvolumes")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=-1) with a 512 MiB
btrfs image created by mkfs.btrfs 5.4.1, using a static init as PID 1.
It creates a subvolume with 5000 small files, snapshots it 80 times,
deletes the 80 snapshots so that the cleaner has a queue to work on and
then samples BTRFS_IOC_SUBVOL_SYNC_WAIT with PEEK_FIRST and PEEK_LAST:

  base:  peek_first=336 (newest)  peek_last=257 (oldest)
  fixed: peek_first=257 (oldest)  peek_last=336 (newest)

The 80 deleted subvolumes have ids 257..336 and the first deleted one is
257.  On the base kernel the two modes return the opposite ends of the
queue: PEEK_FIRST returns the most recently deleted subvolume and
PEEK_LAST the oldest one, which is the subvolume the cleaner is already
working on.  With the fix PEEK_FIRST returns the first queued subvolume
and PEEK_LAST the last one, as documented.  Both runs used a fresh image
created in the same way, printed exactly one RESULT line and produced no
kernel warning or crash.

 fs/btrfs/ioctl.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 570f794d3fa2..431827e2a280 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -5124,10 +5124,10 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_fs_info *fs_info, void __user *a
 		return 0;
 	case BTRFS_SUBVOL_SYNC_PEEK_FIRST:
 		spin_lock(&fs_info->trans_lock);
-		/* Last in the list was deleted first. */
+		/* The list is in deletion order, the first one is cleaned first. */
 		if (!list_empty(&fs_info->dead_roots)) {
-			root = list_last_entry(&fs_info->dead_roots,
-					       struct btrfs_root, root_list);
+			root = list_first_entry(&fs_info->dead_roots,
+						struct btrfs_root, root_list);
 			args.subvolid = btrfs_root_id(root);
 		} else {
 			args.subvolid = 0;
@@ -5138,10 +5138,10 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_fs_info *fs_info, void __user *a
 		return 0;
 	case BTRFS_SUBVOL_SYNC_PEEK_LAST:
 		spin_lock(&fs_info->trans_lock);
-		/* First in the list was deleted last. */
+		/* The list is in deletion order, the last one was deleted last. */
 		if (!list_empty(&fs_info->dead_roots)) {
-			root = list_first_entry(&fs_info->dead_roots,
-						struct btrfs_root, root_list);
+			root = list_last_entry(&fs_info->dead_roots,
+					       struct btrfs_root, root_list);
 			args.subvolid = btrfs_root_id(root);
 		} else {
 			args.subvolid = 0;
