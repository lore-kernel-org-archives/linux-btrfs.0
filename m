Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171033;
	b=wB9ZBKCMQAQhN7bPX7QwVFmRzI2sfHZF2eR1qo7b080ds7AxRiUPZlcMcuI1UfuQQR88
	 UMIbeeI7aF3b15Fo3PHgv4UE0V5+f4V7dgYoW9h2PHXMHYyfM9mnihfyw8moG6ZEnm6hp
	 DznTl2Wh0AFDRwLlw5gw47ZNNGhgY1gX9sQ8ZEF3CiOOAieeFIEG6oc+PErp6pUAkqE/0
	 nsAZCgLnA3RhlYniGNNnHaURIsziokoIac8sbuKeOWJCLeha0SCxEaJR6Slaw2PvAS7CB
	 PHzl3i5SE7otg1RL6GaYbDmy6+fE3x9yTwvdv/JjCiLiAYMrUsQI4OHK2YJFGntew3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lqt86qvr4gHSPmFQSS3snc3HxAI2x7KZUX8um99OfvY=;
	b=ojR1ztblMuGwc8E1Wl4xpm6mQccIi2BEk9XITkcfoenAFn0jUf5J+zINfysnoWb3UgIK
	 vY3hBFCOlEJAaj2w1FHZnZXK9sotXlt07WQJJodZ2sXUHL/2L4A3rn/4SJmfEiZFKrL0L
	 Yz/InnFqdXMU2xDZD0jYeHtCuKRwpbnlYoDqEPbHrT48Q2RK5/1K3JbINdU8jLeMFYya9
	 ok3iuZRSuZIdNbK4F1pN1lOCA1eaaN88Rtm6Xd2I8T3lfBflvuqvndRg3YriM1sLlnK/O
	 AkIipdKB1ahBilp8tz7MJkhUbnthWpZ7eKlAkm/b28vaTomp5bbZfHlrkxfAbuu+K+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prSTHvz1;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C03D606A329
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 00:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C03D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prSTHvz1
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92125687442so120113996d6.2
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 16:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796171032; x=1796775832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lqt86qvr4gHSPmFQSS3snc3HxAI2x7KZUX8um99OfvY=;
        b=prSTHvz1i5XaeJdXcXb/bITWrtN+nrhCB77CVQV3HM+Gv+IvseNTFmpDpjJw0PfCVr
         TeyjU5sDNBW8RTHDb3MryZ6MNmzDZbjnHvrSDoWBrNOTeZ8j9HEPZ9rdhe+hn3gHIQHa
         /KpuVN0Nx69JpIYFKqSCC1pKkh+KTtYwPBzH/aK/uYE8TMt/Xm3XH6aIbGgr9Op6xFcl
         jckbFGu8mbgRhZoq8AOZW6d6Op3FIglsD4a5yUHIXw6DsZshy4BkoxET/GrRDEUGoSwR
         lKmWvK8xT2JkM6ywSmFh/T7xJL9xdCpPaE/8y5ZfPCyKoBVaYpAm3SYQNvI8GjCAYAA9
         EQ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171032; x=1796775832;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lqt86qvr4gHSPmFQSS3snc3HxAI2x7KZUX8um99OfvY=;
        b=BVB+w0S8OztYOLcHibzOCOi0TVdLYK8cBC6f/W2eCKrhZ97+mPHajKbcsVCL9vG7P0
         8SWjov8MWnTYIZyxYqq6S/gbB4hTgyA2/7+wkPuSEW9tmg6C7vsvJ/PdZkecCTpsqknF
         CTD0O/PDoEwIzLJnvUqQz+KC2AAHyJM/0IeYTMNcsI66bOhTxaTMjlTbhZfOgTrDRlKH
         N9b7otBm2oRtqA70PAoothAVkBm4yWoWEqvmlVRcI9mhbMTgxFJ5lONw5NJbBNctwW6h
         7xtrOQlrvtHIBM95eWRGD243qYj0txXtb9CbCCpGeml6JSyq+yriILwnHr4AdYWDKHOt
         MB5A==
X-Forwarded-Encrypted: i=1; AL+hErEz4lKcxUQ0t35YTm+oZBtef7bzM1yDm/85TXBf1Hs0OpSY1pmWAN5Y1bjjVXaIKGSToXvzw+IHHrWH+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WPRnikcJvSzII0a73Op+uIHjvKHDpqjoZaK2DD/l8gCC/nnUb
	h+YxKBydDddsUMvfrS0IHRiGkF4q9kR3cMwR2MUYyJ9HfLxuVm8In/s1
X-Gm-Gg: AZFdTZcEg5xK02af2IfDVbl0roOLwkD5k2cSSHFGCtkAhtUg/+UdjVKwNTNlvrmWCf/
	qA4NKGH22S5eahOzKXVarkU6U2pDV3pXs90rj3y+t6f1XTAu7xDWWq9Q61iO00WCZt/Gwus7CyV
	2HjxqcaKTawbk2hzeP1qt6qQppHNum2O+c5IP9BDkMTwXyEj0diD39kT6bQneyzQpleSPyf5r75
	WqXuWCfq6twFzrbrgoMnyj4BLoWMg6MZ/PZDgOra9rTgLEXMsAUZAs6j2U76PCsgPpJInIN2HUd
	mCGHR93IqffDxqXKxU80FmJWuKzfqFQbuMcc9ZFYWPMMrUXnjOMjkcRQwP3eAaDDKoHE8kiaU4z
	R4Ag5mtf2PH9WfCwp7wIbuSBCrvBcIsWvC5/neBk+jHuU5DwiLZfT1j7sjNcbujfLuL5aUT1oLq
	HUDVc68oZpjnVBq36g7/U4PxdHsozJFHZdTUt5XVLxUfAtYmay3NTw2rkCGNGTsm5cr4Lo7F/y6
	vlfTu6sxF0/fED3Uahp/PEFnLUs9q5POp1oW5m0211XQZO2SRKE4SO4nUSgJ2qTeV3J4aWbkpIr
	0bqWkgNNSpa/ypTWxUlSlMLdp+r3Ub6qL9qk02lwh+91X2zRvQf0UW/rikbTtY6OUwSuT2L8LNQ
	Z0KpgwLow/MwyuKdZPoB9ttQaLpzr/VuUGmyvtg==
X-Received: by 2002:a05:6214:c6d:b0:921:c8f6:3ed0 with SMTP id 6a1803df08f44-921c8f65995mr4271856d6.34.1796171032110;
        Tue, 01 Dec 2026 16:23:52 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bf848dsm339508896d6.44.2026.12.01.16.23.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:23:51 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
Date: Tue,  1 Dec 2026 16:22:43 -0800
Message-Id: <20261202002243.72027-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

btrfs_init_fs_context() sets SB_POSIXACL in every new context, and
btrfs_reconfigure() applies the flag when it differs from the mounted
one.  So a remount that names neither acl nor noacl switches a noacl
mount back to ACLs, and the ACLs stored on the files are enforced
again:

  # mount -o noacl /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,discard=async,noacl,space_cache=v2,subvolid=5,subvol=/
  # mount -o remount,noatime /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,discard=async,space_cache=v2,subvolid=5,subvol=/

mount(8) hides this when it is given the mount point only, because it
then passes the current options again.  Before the conversion to the
mount API the flag changed only when one of the two options was given.

For a remount, set the flag only if the mounted filesystem has it.

Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU with mount(2), mount(8) from util-linux 2.38.1 and fspick()/fsconfig(). fstests -g quick plus 71 acl and remount tests give the same results with and without the patch (BTRFS_DEBUG, btrfs-progs 6.2).
Found and written with the help of an AI coding assistant.

 fs/btrfs/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..2770ad797a21 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -2204,7 +2204,10 @@ static int btrfs_init_fs_context(struct fs_context *fc)
 	}
 
 #ifdef CONFIG_BTRFS_FS_POSIX_ACL
-	fc->sb_flags |= SB_POSIXACL;
+	/* A remount without acl or noacl keeps what is in use. */
+	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE ||
+	    (fc->root->d_sb->s_flags & SB_POSIXACL))
+		fc->sb_flags |= SB_POSIXACL;
 #endif
 	fc->sb_flags |= SB_I_VERSION;
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

