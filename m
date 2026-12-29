Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543932;
	b=zNAhM1cgkm09+EQhWQD6xjBgkFORk6FtZqpRUadvoWK79V5/n+kdQ6zEsgw5OScuc+1k
	 4+u6GFyMVUyr5893X5MJAv5Jq1x0CPSGoCY9Vagik6+/tcyLIBRhs7nNWcINxTbpSREsJ
	 SyiCVV9jgKqtvyuyTWYXbOE69vbhMUR6zitZaJ9gttMNsNSW4gkTeIg2J7FG/p9fNH3Dv
	 9mgsl53N1yERWj7OomvAtiTiKZ3TNaPZSUcFYtEm3VUA+stSt5nI9Uz/m+5Km+NrUOIjm
	 n0EDyjES467OALtNJrWiQ0KCX1QOus9XF7Gcd0w571lzZ7k7g6avl5gZUJRdK/mt/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543932;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:Message-Id:
	 Content-Type:Content-Transfer-Encoding:X-Lms-Return-Path:
	 X-Original-From:Cc:Subject:Mime-Version:Received:To:Date:X-Mailer;
	bh=eAraByEqfjfumU3Zu9nLQjyW7w8AESYlSRb0EvhUL1c=;
	b=tLvRf2PjbM85RpCkaMdBHcDSHMPu32caxgeS19CHxbMrSC93uDaCPzl2yTKjXHXcVlKV
	 6LVAvP+WaojJUiJmOO90r20g2t3qf1m74+6uIPVD6B6ITvgrJABrDgXuEpY3ra65vs0Bk
	 gG2RmcrSma0F6w0L5MPbZ0TEC+RujHmpi1GaGIb9IWfp9IrMCQTHVjthc0c0F4GsRCarb
	 TdpE3r5japyHwjkxrJH6HYkdtpm+AzWy5+CF8ansG9kaTAPJaWHuXbfjfWN4NFcnlYS6I
	 YskvlY4C6rTxd698FTr++aEhBu38cdFDrpLiJc5hljnQO3S+Xr9Le6hmapxgl5u75WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.89
Received: from out28-89.mail.aliyun.com (out28-89.mail.aliyun.com [115.124.28.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2392F606A682
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 11:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2392F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.197155|-1;BR=01201311R361S91rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00468913-0.000626404-0.994684;FP=1203020804996208378|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=zhangjiaqi@kaihong.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kYnm6wb_1798543918;
Received: from localhost(mailfrom:zhangjiaqi@kaihong.com fp:SMTPD_---.kYnm6wb_1798543918 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 19:31:58 +0800
From: "zhangjiaqi" <zhangjiaqi@kaihong.com>
Message-Id: <20261229113152.3584684-1-zhangjiaqi@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b339a2c+ae5258+suse.com+zhangjiaqi@kaihong.com>
X-Original-From: zhangjiaqi <zhangjiaqi@kaihong.com>
Cc: <mason@kernel.org>, <linux-btrfs@vger.kernel.org>, 
	"zhangjiaqi" <zhangjiaqi@kaihong.com>
Subject: [PATCH] btrfs: zoned: return -EIO when read_zone_info has no valid mirror
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from redroid-ThinkCentre-M920t-N000.. ([112.80.34.38]) by smtp.feishu.cn with ESMTPS; Tue, 29 Dec 2026 19:31:55 +0800
To: <dsterba@suse.com>
Date: Tue, 29 Dec 2026 19:31:52 +0800
X-Mailer: git-send-email 2.34.1

Make read_zone_info() return -EIO when every mirror is missing or only
reports -EIO/-EOPNOTSUPP, instead of returning success with an
uninitialized zone buffer.  This avoids btrfs_sync_zone_write_pointer()
using a bogus write pointer during scrub on a degraded zoned volume.

Fixes: 7db1c5d14dcd ("btrfs: zoned: support dev-replace in zoned filesystems")
Signed-off-by: zhangjiaqi <zhangjiaqi@kaihong.com>
Cc: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>
---
 fs/btrfs/zoned.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 3703450..5430618 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2368,8 +2368,13 @@ static int read_zone_info(struct btrfs_fs_info *fs_info, u64 logical,
 		/* Failing device */
 		if (ret == -EIO || ret == -EOPNOTSUPP)
 			continue;
-		break;
+		if (ret < 0)
+			break;
+		ret = 0;
+		goto out_restore_nofs;
 	}
+	ret = -EIO;
+out_restore_nofs:
 	memalloc_nofs_restore(nofs_flag);
 out_put_bioc:
 	btrfs_put_bioc(bioc);

base-commit: 791134590b0174913efc2207f4c44329769c4802
-- 
2.34.1
