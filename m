Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731067;
	b=PBK6T1a3BEEFteBhwtF5ZIVroBumCOobbPgh3ioHExooGGKwYxmqwTasQjvR51vvPBgV
	 syNAm4W7vdWs/m7MYbeJ9EZ7cVzzsfIz/MhRsx7MBwAVf9tnQnRMEEXYmRImLWTywiQd+
	 NvBJC1nFZ0Ueh/Low3HsbXtJAip3ChgOong8dcBV2CQCLXmlZ7lfEq7yw2+rnvC/bqruZ
	 Lf0Mu1GmrxCDgdZXAlzIqbQe7y4xKlKQZFGDM7CJ1w+zI+mxWzCYSlOozCjPn4vTT5fUT
	 VtkYtVJ3RCR9jtk/PEkux+HK9FTUIGD0BGxlZASfshxE7Oz2ryu9hDUSlIVMhVfv1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Lldhv1NnQCAZiR5BwM+4q6eCRzKd4/QFmPiZzuPKhd8=;
	b=zAaVnMzpdgObmejLJD8Zz16WruqTRRe4nnQNJH7v0GKUI2SBGnIzryGpalFXSfToWmH1
	 Aaw7/G8Zx0ZFVpVfcpJYoTUY0FoSYjUHJDhLyIiGj81UPkmeHV7tPMCPFYYx9a29aYSMz
	 XL3yEFi7lEAzCzJoYC/w34giVj4qs7ns1bhMGjl2Ex8VUelxzivwMfT8rmAfKJGpHKJZ5
	 b5Y8cK11j29Z0rT6YW5b7xSmNabsg0OY5otpyxR48oidWh3UqQythKBTj00YWMkXKdEe7
	 MzDGLhwVmj8++9CIGz2QtPqr44OzzndJVFT89sr8Wo8o9RHTpxi6JpQtll0SZFzDKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=SxV6Xviu;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C11606A33B;
	Tue,  8 Dec 2026 11:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C11606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=SxV6Xviu
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jkHXT2666z8Xrrd;
	Tue, 08 Dec 2026 19:57:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796731065;
	bh=ekreDLDMQKUvbLxkrpgZ4FxFEkvqdtgLKiZRLWWWAc8=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=SxV6XviutY0e3HyPqRD7CAXMoehi+rpKDmJ+XGEJrzoKbvXi6i60aWosMIFoJDFKf
	 WvGUCUaYi6jvecNZDKvzvaETe8qObgE7Ze6WmDYaJ3Ai+C0r7glnGTmZRCxaWgE13M
	 x4mX5pq9OjiJPXsGCmvnc9dGo4or82mf4sjg42jDVYYy4kgLYbwiQ5Q67r8l7adHSX
	 RHIdZgsKw4vJDvwGSQzd/D/5gIo/TMqAOYi6CLc0Lt0ki5GozYFJHyDGS+epNXKAn6
	 EI8nw20NhSYFi4G64Qe/saHyAi/oQChXBnZGwpvPbc08GJVwnV2JlIFs3AiPG08iy9
	 bFD2lYL1nxxtQ==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6B8BvdD7033603;
	Tue, 8 Dec 2026 19:57:39 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 8 Dec 2026 19:57:42 +0800 (CST)
X-Zmail-TransId: 2afa6b17f0b6119-2eefb
X-Mailer: Zmail v1.0
Message-ID: <20261208195742041QL-je2BSMR-AuETz0bZPy@zte.com.cn>
In-Reply-To: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn>
References: 20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn
Date: Tue, 8 Dec 2026 19:57:42 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDIvNF0gYnRyZnM6IHJldHVybiBhIE5VTC10ZXJtaW5hdGVkIGxhYmVsIGZyb20gRlNfSU9DX0dFVEZTTEFCRUw=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B8BvdD7033603
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 08 Dec 2026 19:57:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B17F0B9.001/4jkHXT2666z8Xrrd

From: Shao Mingyin <shao.mingyin@zte.com.cn>

btrfs_ioctl_get_fslabel() copies the label to user space with the length
returned by strnlen(), so the trailing NUL byte is not included.  The
FS_IOC_GETFSLABEL contract is a NUL-terminated string in the
FSLABEL_MAX-sized buffer, which is what ext4 and xfs return, and callers
are not required to pre-zero their buffer: the bytes after the label
keep whatever they contained before the ioctl, so a caller that prints
the label reads past its end.

The same problem was fixed for erofs in commit d6250d49da4d ("erofs:
include the trailing NUL in FS_IOC_GETFSLABEL"), which describes the
uninitialised memory read.  Fix btrfs the same way: copy len + 1 bytes
and, in the too-long case, terminate the label at BTRFS_LABEL_SIZE - 1,
where the byte is not a NUL either.

Fixes: 867ab667e743 ("Btrfs: Add a new ioctl to get the label of a mounted file system")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=-1) with a 512 MiB
btrfs image created by mkfs.btrfs 5.4.1, using a static init as PID 1.
The init mounts the image, sets the label "LBL0182" with
FS_IOC_SETFSLABEL, fills a 256-byte buffer with 0xAA, calls
FS_IOC_GETFSLABEL and prints the returned bytes:

  base:  4c424c30313832 aa aa ... (7 label bytes, no NUL)
  fixed: 4c424c30313832 00 aa ... (label plus the trailing NUL)

Both runs returned the label correctly and printed exactly one RESULT
line; the base kernel left the byte after the label untouched, so a
caller that does not pre-zero its buffer gets a string that is not
terminated, while the fixed kernel returns the NUL-terminated label that
the ioctl contract (and ext4, xfs and erofs) promise.  Neither run
produced a kernel warning or crash.

 fs/btrfs/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 570f794d3fa2..813ed284683d 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4148,9 +4148,10 @@ static int btrfs_ioctl_get_fslabel(struct btrfs_fs_info *fs_info,
 		btrfs_warn(fs_info,
 			   "label is too long, return the first %zu bytes",
 			   --len);
+		label[len] = 0;
 	}
 
-	ret = copy_to_user(arg, label, len);
+	ret = copy_to_user(arg, label, len + 1);
 
 	return ret ? -EFAULT : 0;
 }
