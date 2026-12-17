Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499847;
	b=pGEGw+9aveMKYPofPkuh7LaCZh04+W6faoov4QMJgh0W1wJCXiqnDayzWoo4jUzKZXzz
	 LzruuRFONnph6fPzyANpHuYJJeMhhoIy20QU3ancKk3E+QA8yQxrgQOWfhv953G9p8bks
	 2M0os1KREDkpSYmBFnsBAR+UtdbO0GjxcRwpTnxifDRiTCFirK5leE2OhH51P/+B8C75j
	 qZBQSdbfGN0ClvfNLdInEmF7POWoyoYvOu4DL2kPX0mehzUKU+rvrJ53LtZiBM2rZuuvk
	 8qlgZl7sYtaPrsSu3BynQN0CSyt/oGD4gt3/1lUbxgzeCrEdD4ahjpfoD/F/9V1aP9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4MVnd6tj497HmRnfHoAV+h8puuMSI8DEXytH9U3sB7w=;
	b=uky8+V8M5US/GTRrWWcqiS/iOk5tic3KlbXNUK2250PKtBsi6/IPumz0xkRJtcq8CFYH
	 keNvhir37t5ehsdhDWhXGtnUUBTbco5iFYbDVeaqZ1zaCUuhVVXP6XrAxTVfuWe2ZK4PE
	 f6oXJ7Gyb+JGtfyt3+n/Q56BpEql5xss2xh37FmxZd5U1PIF7xnlKKJi0QOSLFYRi+aTh
	 F7msmuE8M1GejbfY5RaiehMDJCvM5Z4jKQ8B4e1a15+u98O6vYlzhLDNHXAGcpkPTof1z
	 jgQ2voIXeUSGzDHri4kdzDKICGbrzbIUwAzDIX/MMUfR/4wzIP4EkdvQYflTx8jLT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxqS1mMQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A43606A329
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 09:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A43606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxqS1mMQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d60183f9so433104c88.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 01:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499846; x=1798104646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4MVnd6tj497HmRnfHoAV+h8puuMSI8DEXytH9U3sB7w=;
        b=pxqS1mMQ/Gz7tBXZTFtZgv9rfweeywtSFg4mVIAyIvEa3QwlTYUjkITnTIJ80MyTZw
         hXiK0Y5Q2zbPI0F9DMt+6/B3qwRbkmtZ9CtW5Hk2Nvfa/kQrTJMKCtaGoK3CtGNS6/jh
         A3ef1R29nJKvUm5pnPT+djyiAA7I3WpbEpnWQGU/aPbZyh58OpPnHx2H2cb1VJkitlV9
         FZe3we8r+b0volimcMWpMbsiht/ZdUiK9zmaKuVSU+aqSQt7qd1BKaBGCmOPbksWWW0l
         1B4czgqPwsPSe+fie+/+ivPrlZr0QtBKNBpilH5JLrJBSn0xo/DIo9H0VF8jjMvlBaWV
         Slag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499846; x=1798104646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MVnd6tj497HmRnfHoAV+h8puuMSI8DEXytH9U3sB7w=;
        b=h7lguD9uzqDEDQnFd16CROwI2RY0YwbWiHfajU11EX/1aIZ8mtWJI8twX4WJVk5zWk
         RzD6smQ5KPPVZxIWwQJhvSVIXGkIxcMyX2kA2M05VhwBanD6/OXNshNJKpBVt4E5HS8G
         iVyAEfl4cCtKSR8pTDFFGfCmfa9lXtPakEJ4ytsCwK0jJLLFMqvKWhNGSoO8J8Zz1tzV
         bAtfUmCDjZ3Glpa50bxLFjdKD2YMDtzNaJR9JRaX/WlyL4b49Env97bMB/w5oA3nWlbf
         BdG57x2tZkUdfHmyghtcO1Y5/K6XWr/7TgU8yvqcQ32x7ootsdDXYPof1D64kX8oFP+z
         jLdQ==
X-Forwarded-Encrypted: i=1; AL+hErHbsUcJ3diapgM+AUuTxF9d0yDVE8Mg3vvY6rsop/8CmLsUiymKEHBLx0PzUAtBnlHU5M9k3nwTCLXVjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1zA1p0J+s1yEBy2LZR4wAOtTyqAVEvrwEqiW2BJ//QmHmQ4YF
	52yp3cVKW67Mf8DYgBjuIdjRTtuic9wC92oIdPBFzW0xV2KetLBAtADOMJAoEJezcLk=
X-Gm-Gg: AZFdTZdw3CIcFcunAZ/Rr7Av5V49QUxKJETQT/oE3fo0QXH997UiB39HyV3xE8MH9ei
	UObZBIX3wx5w6Lzy8qY0RAzxTdIZhrtoCk8D+B05jJ4A2Q86CWzGXkP4mQSJeivhMqjE7T5t2pf
	HpEmkBw53wQ9T0UwQhwWThRo4HXSFKQRbeeCO2p5AIquQ9FubROMo+g8NKllhop3/xto0YfIP6r
	ER6EGP5/wMb+7MLQBJTkNMT+x0adgmU50sc63IO+z63ItsXasWOnLjP3oh93ypBesS2PeGBZXzm
	ys4r+nJXKF6WCDrrmmFJtwvC+9/I680Jdgk0BhpwZz0hQjpO1/q2cpe5zbm1KWtK30YzTKu73ir
	6ykffVFWJU/e2lrv8s0pkJeDtThF2GQ4SOY7uZTDE4p3mVB7A44LZDwiAVvMHh1NooJdi21tPCk
	wxoBjvkgQvXpxPh8cG0d/wMHWVVrOErN3VWiCbTniOyqBnbtax0eASBktmdx7Pt9HccrdWAquJs
	QaAdfJFy+A25W2Oa/O3lxP4EoeGBRkSv8Elt/V1zIfg/OoV02XrmfBZXnD1jM/uL0KnsS9/zoXg
	1mEsxjAbBC4lhLTycPMnGTAZXtB5GYhu0jJ+qeZYqa/4TZjAovYX2+aX2ZguSvkIkoN2lvViG8j
	GStVH8X+H0n011VP/gmRkt1gDeV4=
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2eff:956 with SMTP id a92af1059eb24-1bc0948d9e5mr1012161c88.25.1797499845407;
        Thu, 17 Dec 2026 01:30:45 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm17196531c88.7.2026.12.17.01.30.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 01:30:44 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] btrfs: tree-checker: reject non-dir inode sizes above S64_MAX
Date: Thu, 17 Dec 2026 17:30:35 +0800
Message-Id: <20261217093035.78465-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

check_inode_item() currently skips all validation of the on-disk
btrfs_inode_item::size field.  Because VFS represents inode->i_size
as a signed 64-bit loff_t, any non-directory inode item whose unsigned
64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
btrfs_read_locked_inode().

For a regular file, this directly breaks the buffered write path:
during a buffered write, btrfs_dirty_folio() compares the unsigned
u64 end position with the signed loff_t i_size, converting the negative
i_size to a large unsigned value so i_size is not updated.  A subsequent
call to pagecache_isize_extended() then triggers its signed
WARN_ON(to > inode->i_size):

  WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
  Call Trace:
   btrfs_buffered_write+0xf82/0x15f0
   btrfs_do_write_iter+0x6c2/0x8d0
   btrfs_file_write_iter+0x28/0x30
   vfs_write+0x610/0xee0

More generally, no non-directory inode should carry an on-disk size
that cannot be represented in a nonnegative loff_t.  Reject such inode
items in check_inode_item() with -EUCLEAN while continuing to exempt
directories so legacy filesystems with historical directory i_size
accounting errors remain mountable.

Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
in a freshly created mkfs.btrfs image and recalculating the leaf
CRC32C checksum so metadata csum validation passes: unpatched kernels
reproduce the pagecache_isize_extended() WARNING (3/3), while the
patched kernel rejects the corrupt leaf at read time:

  BTRFS critical (device vda): corrupt leaf: root=5 block=5242880
    slot=4 ino=257, invalid inode size: has 9223372036854775820
    expect [0, 9223372036854775807]

A matching legacy directory underflow image (0xfffffffffffffff0)
continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y
selftests pass.

Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changelog:
v2:
- Remove the Fixes tag as suggested by Qu Wenruo.

 fs/btrfs/tree-checker.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index a2aa4013e..70b3fe31d 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
-	/*
-	 * For size and nbytes it's better not to be too strict, as for dir
-	 * item its size/nbytes can easily get wrong, but doesn't affect
-	 * anything in the fs. So here we skip the check.
-	 */
 	mode = btrfs_inode_mode(leaf, iitem);
 	if (unlikely(mode & ~valid_mask)) {
 		inode_item_err(leaf, slot,
@@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer *leaf,
 			btrfs_inode_nlink(leaf, iitem));
 		return -EUCLEAN;
 	}
+	/*
+	 * The on-disk size must fit in a signed loff_t.  Skip directories
+	 * as their size accounting may be incorrect on older filesystems.
+	 * Leave nbytes unchecked for the same compatibility reasons.
+	 */
+	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX)) {
+		inode_item_err(leaf, slot,
+			       "invalid inode size: has %llu expect [0, %lld]",
+			       btrfs_inode_size(leaf, iitem), S64_MAX);
+		return -EUCLEAN;
+	}
 	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_flags);
 	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
 		inode_item_err(leaf, slot,
-- 
2.53.0

