Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731071;
	b=pLdTNmJv1WrF1IaCj8md8A1DO+jhCU8D7RcZ607EcvKWb4pb8RRE/tI68L2N9qWMwx1k
	 62l0ZbJ6aoSJFWfa3yZHPsO66Mo0YA/YOKywphDeP/Uf5fZDxU82YHy0Tql61yV/rOiP5
	 U+q2Ziv2xhlRORUe/ue+Udogaen9uTOZxFivXJcfraaEbRzl48DbjCgWoDyiDvDWyTjjn
	 +tkQVWxnt8T15pw2FxqXfkUokGovKAnujlxqrKai9YGccu7V3PPz/jwM9uOzPqBHfCbsx
	 U4gM/wyIQKHrMTzL9LuwASVbmV1GbdMPJ/I/mZcSNNOw9nahd3R3XW+0rb2CK5oepYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=A99VvgeANA9ehdaE2WVmyABb9aJLCjUqj5KY8ouE1kI=;
	b=F4OQI64gT8EYewoKU6bIJyCA26Y36WgZjScqStsqnxFNmKjJ8VOEcxDpfRPdqGspmNpm
	 kJr9LOgvkkPWxlpM7Q8LCb/u0QfAVI8DyOu3yydpQ/qVU5Th1eLDkNI/J8K4kFn3su2s5
	 haTWxUtMLJiwjdzckhorvZlB7ACi65Fx7cZYdo/StxhXLyLJh1r/pThGaBf9RjACyyvmq
	 7h3z9lOtX1pAUY3B5L1+taWCTt8UZIOiA5m8uKRSRdms8kltTtnTW3UWhS25UTpL29B5L
	 dvHfP1SeJLVP+HuzDw2pF4YSesNz0PwD3Xa4v8KxXTfSdBewcK6SJ+V9dh/M3g1MN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=DuNg3r6I;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB66F606A68E;
	Tue,  8 Dec 2026 11:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB66F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=DuNg3r6I
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jkHXP2HbFz5B7RM;
	Tue, 08 Dec 2026 19:57:41 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796731061;
	bh=cTd7t14ynBxcmSvxudZ+2OKn76m4F7omp6v342TovMA=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=DuNg3r6IwXpCIfr4SW1vzxG/DOCmU0aTWOFECBTB8LYcOzbo2P9PgSJTc+7+BFSle
	 sm4Midvk6OQa81zy1OmX0KF6SfMbzB9HGapMki8Qr63Q9Bukr7CprHrFmV70f5SDGm
	 6rPXqqCUarlvyl4f3XRIr/oD8vPXQu7KTeDwAMLihMCqlFgLKIqtybq7yFqCdK3xHU
	 eZh0GrL51LVxq6ufjaq94BgrJwKunM5Am0LKWAA2qWZFRtbZjaUGiBHUNv9vjnyX07
	 uKM1299Uy8GBPeWebeay4FKFACpnH9k9psu6Zl95axdVTU8YDjSHDKy46hGc8pndHB
	 9qjvQWBoYz7iQ==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6B8BvaQ3033601;
	Tue, 8 Dec 2026 19:57:36 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 8 Dec 2026 19:57:39 +0800 (CST)
X-Zmail-TransId: 2afb6b17f0b30ad-2be92
X-Mailer: Zmail v1.0
Message-ID: <20261208195739799JhnUEUoZOFLzraxTpSQ7O@zte.com.cn>
In-Reply-To: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn>
References: 20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn
Date: Tue, 8 Dec 2026 19:57:39 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDEvNF0gYnRyZnM6IGRlZnJhZzogc2V0IHRoZSBjb21wcmVzc2lvbiBpbmNvbXBhdCBmbGFncyB3aXRoIGEgY29tcHJlc3Npb24gbGV2ZWw=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B8BvaQ3033601
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 08 Dec 2026 19:57:41 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B17F0B5.000/4jkHXP2HbFz5B7RM

From: Shao Mingyin <shao.mingyin@zte.com.cn>

BTRFS_IOC_DEFRAG_RANGE takes a compression type and a compression level
(commit fc5c0c582587 ("btrfs: defrag: extend ioctl to accept compression
levels")).  Both are stored in the same 32-bit union member of struct
btrfs_ioctl_defrag_range_args, with the level in the second byte.

btrfs_defrag_file() decodes them into the local compress_type and
compress_level and uses those for the rewrite, but the code that sets
the incompat feature after a successful defrag still compares
range->compress_type against BTRFS_COMPRESS_LZO and
BTRFS_COMPRESS_ZSTD.  With a level the union value is type | level << 8,
so the comparison never matches and btrfs_set_fs_incompat() is not
called.

A filesystem can then contain ZSTD compressed extents without
BTRFS_FEATURE_INCOMPAT_COMPRESS_ZSTD, for example after "btrfs
filesystem defrag -c zstd:9" on a filesystem that was not mounted with a
compression option.  The superblock feature set no longer describes the
extents, which user space (dump-super, sysfs features) and non-Linux
btrfs readers rely on.

Compare the decoded compress_type, as the rest of the function does.

Fixes: fc5c0c582587 ("btrfs: defrag: extend ioctl to accept compression levels")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=-1) with a 512 MiB
btrfs image created by mkfs.btrfs 5.4.1.  A static PID 1 init mounts it
without compression options, writes a fragmented 1 MiB file and defrags
it with BTRFS_IOC_DEFRAG_RANGE using COMPRESS | COMPRESS_LEVEL, type
ZSTD, level 9, then verifies the data, counts FIEMAP_EXTENT_ENCODED
extents and reads the incompat flags with BTRFS_IOC_GET_FEATURES:

  base:  fiemap_encoded=8  incompat=0x161 (no COMPRESS_ZSTD)
  fixed: fiemap_encoded=8  incompat=0x171 (COMPRESS_ZSTD set)

Both runs compressed the file into 8 extents and read the data back
unchanged, but only the fixed kernel set the flag (kernel log:
"setting incompat feature flag for COMPRESS_ZSTD (0x10)").  Both used a
fresh image and produced no kernel warning or crash.

 fs/btrfs/defrag.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index c6482aefa2a5..6de6571dc346 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -1490,9 +1490,9 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 				     &inode->runtime_flags))
 				filemap_flush(inode->vfs_inode.i_mapping);
 		}
-		if (range->compress_type == BTRFS_COMPRESS_LZO)
+		if (compress_type == BTRFS_COMPRESS_LZO)
 			btrfs_set_fs_incompat(fs_info, COMPRESS_LZO);
-		else if (range->compress_type == BTRFS_COMPRESS_ZSTD)
+		else if (compress_type == BTRFS_COMPRESS_ZSTD)
 			btrfs_set_fs_incompat(fs_info, COMPRESS_ZSTD);
 		ret = sectors_defragged;
 	}
