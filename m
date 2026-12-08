Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731064;
	b=k4JVMY613MzXhLFeXE1gBwGDhQhk/IJ2OR3wkvxcHqeZibYJ3gnPItxQdmavP0jHpUa/
	 rPH8Q7J9KjZkypbF4H+IBm0wZbt9dnCAeJagzVDdxysgqJRBQUJ77vFUsCSozxX5Hclu7
	 X//NlwtBvA/LrhL65TYIsjXBBFJfRRf9MpkmHBXHOgXLxCe3Gxh/UWMCGgxQu++X+f41s
	 Yxe2HNVvWoQWbQVy5p+yEiO6TEuf5dixyhscPd2DwpNSaKQNkYZfT1sAJPHUKjAglzlNM
	 c5h7jwBNFp8O65ieTFuToQH5ejHjxmslGgDnnALauflzEe03SheYcRmNkqeynho+Uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=/V8zdbIGIWlgcUOTwn9ZSfMr/eA8BvMpCm+SyOFTpkE=;
	b=QAGtDdNYQXsBf3kZjxcRLAT4YPuDUIf2Rka8T55wmoSAyjNBdq5LVWl0eVODz0oWfMvb
	 QuD6UGTWO1S/wLiKgkeuAa7wGgiKMcRZbdTqzQm80YbqF69w+cTaKB6VE2y18oI9gdhno
	 kRQRvhffksaXQNRrqYOcYeFR2Tv9cMPGNHEbUGZDhvX1XY55zZv91HBx1yIdmnzLysgxi
	 YNNqMNtdjJ/anReUxh36En9+J++uwbIm9NAwu8OY0rQEh2f52demmAzi31z8GRGpsZBRX
	 MPrKIwDuqhlgYuf93lQp4U0+Whlic4A5KcXjwtAgYWD+B29HbHxoNFrNRM+ronX69dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=c0h+HYHz;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932DC606A335;
	Tue,  8 Dec 2026 11:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=c0h+HYHz
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jkHXH1PKQz4yjSh;
	Tue, 08 Dec 2026 19:57:35 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796731055;
	bh=VBV0NxUfY37RbJZbFWPZK/SZLhaHqoACAvSqzjEL36U=;
	h=Date:From:To:Cc:Subject;
	b=c0h+HYHzH50VEhpNrc9+NLsCMUbBO9sf3ltd+XBUcHOpR+irAFqkBRVf08qqxcvQu
	 9HGji2Pb3HSvfG/gxMl6fc4b/NpE0ZXFOZVTD83xctd5soNMHQdOCT9XtBO0wMgXcw
	 lo5mbmNn5IXDosrnGuOByvZ9vITHDsYyX4+yP5/weaexBncX+0nsDnMt06Ipd+c2hk
	 p0FjQ+6HJ60Xgtn1g1ffVzawfLvUaoaiFO9Rr3MpIymOG6g4zI1+FvCidYG79HkyeQ
	 L6sbbGRm8PXKkp3Wg3uSjqz/ZKgNGq1JjvMp5Cy2BBFDIh14q6hd1AD0JyCmGK/NMj
	 3baOqC/aw2LSw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6B8BvTqq033505;
	Tue, 8 Dec 2026 19:57:29 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 8 Dec 2026 19:57:32 +0800 (CST)
X-Zmail-TransId: 2afc6b17f0acfd4-2cdb9
X-Mailer: Zmail v1.0
Message-ID: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn>
Date: Tue, 8 Dec 2026 19:57:32 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDAvNF0gYnRyZnM6IHNtYWxsIGZpeGVzIGZvciBkZWZyYWcsIGZzbGFiZWwgYW5kIHN1YnZvbHVtZSBzeW5j?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B8BvTqq033505
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 08 Dec 2026 19:57:35 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B17F0AF.000/4jkHXH1PKQz4yjSh

This series fixes four independent defects in btrfs.  Each patch is
small and self-contained, and there are no dependencies between them,
so they can be applied in any order.

The patches are ordered by importance, with the two two-line fixes
first; the one that needs the most context is last.

Patch 1 fixes a defrag with BTRFS_DEFRAG_RANGE_COMPRESS_LEVEL.  The code
that sets the compression incompat feature compares the raw union value
(type | level << 8) instead of the decoded type, so "defrag -c zstd:9"
writes ZSTD extents without setting COMPRESS_ZSTD in the superblock and
the feature set no longer describes the extents.  Regression from
fc5c0c582587; two lines.

Patch 2 fixes FS_IOC_GETFSLABEL, which copies only strnlen() bytes and
returns a label without its trailing NUL, leaving the caller's buffer
unterminated.  ext4, xfs and erofs all copy len + 1, and erofs fixed
the same bug in d6250d49da4d.  Two lines.

Patch 3 fixes the swapped PEEK_FIRST and PEEK_LAST of
BTRFS_IOC_SUBVOL_SYNC_WAIT: the two peek modes read from opposite ends of
the FIFO dead-roots list, so a caller that waits for the id returned by
PEEK_LAST returns while newer deletions are still queued.

Patch 4 makes BTRFS_SUBVOL_SYNC_WAIT with WAIT_FOR_ONE return success
when the waited subvolume has just been deleted; it reports -ENOENT
today, which is indistinguishable from an id that never existed and
breaks the delete-wait-reclaim flow of backup tools.

Testing: each patch was verified with an unpatched and a patched kernel
under QEMU/TCG on next-20261204 (7.4.0-rc5); the observed values and the
test setup are in the individual patches.  Patch 2 was also re-run
independently with a second setup.

Shao Mingyin (4):
  btrfs: defrag: set the compression incompat flags with a compression level
  btrfs: return a NUL-terminated label from FS_IOC_GETFSLABEL
  btrfs: fix swapped PEEK_FIRST and PEEK_LAST of subvolume sync wait
  btrfs: return success when the waited subvolume is gone

 fs/btrfs/defrag.c |  4 ++--
 fs/btrfs/ioctl.c  | 36 ++++++++++++++++++++----------------
 2 files changed, 22 insertions(+), 18 deletions(-)

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
