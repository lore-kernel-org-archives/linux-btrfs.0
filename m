Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370291;
	b=t3mX1B2oHn1hi6BKy7fvVlDsnABo8O5cBTkzlveFS9BdWUyeJyXPxqNVCV+jFPVyevUA
	 /hE1P5YgEFO+62P6ErF30+D1RA96ZTG9NRW62Odkqb2YcSU6hx/eXrqX2WayQlmg8+1Hm
	 duB+C5yPCQHJ9YtaKq1hnWdIUQ/bbEwH/kqAg12Zi08x6tdTWlRvilryOwaeYlin1qzKG
	 0I8cEmkku3oLodJ264GmxM49AwGQbD/PJc0gkMIEx/6I+TZh1m4BW1bE8kEwY/acQ3FrH
	 3GRJIEaNXAXSHypcwxiY7dusBETCSWGpdzoYiXa9IWZKZOUv/MDyN8i/W9utfF853cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iQOlByltzxHZTk1wOHgJLyCNvvtssfZD09vrT3D+ubo=;
	b=SPDBedQNSHHTVtPjnZM4CEEtW20Ea+AeQziJ70fVjblwgHjAkyDvCKFx2cbBKIQp/N8d
	 4RU777SXreEC5s2TtAst9qeRUKnqbqnyqa7BMo6yvwS8Jz30baaZd3H9WEg2Q0XSTIEMi
	 5ZL3c/oIGLgf/nrPa/GBjvbxzrjM4mi1Zdd8yw3ICMO/ClZ089/tAECLvZZ/DK2i/MwXj
	 jJWg1p8To41xb+FI0s56dHPoIVCpclcwPHj+4554GN3536Gz5GQcLQtZGF71iVMa9zF0l
	 RDh6BOMpnChKxdMXPPeWFTea/Plo5C1X/XwbkDH660y/rS4FSGG21XylQvCAv9c1c3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjxCCBiI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B310606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 11:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B310606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjxCCBiI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso956758f8f.2
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 03:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370290; x=1798975090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQOlByltzxHZTk1wOHgJLyCNvvtssfZD09vrT3D+ubo=;
        b=HjxCCBiIfMaHmdCC+MSQn0be2TApS7fqX4jCJgQ9gC3Dpj+QBhB5B4uFLEGrHivj8X
         DUUxb/JFcP2GmO2Nj18CxWntyzZ620aHIWTRl/IV54m5nb4TsrmNd87OyslosoNhg2K1
         IBGgX+L2p+NExitznuHT0wZ9IS8zWyDQO/X0OKjAFe9eYzlXV86ao58QA1TTLQ+N3JMR
         OCn8M74kOqsgaHYx0t5K+GMpnhDQRB9434r3KhPI5ewVy34Dn8asNJgnAA7YDkSob0Ni
         49UEaDHDxFCVflMdG6RcxUjs0Ap/RGHSzd0zzTjI2zteHlzNH/j6Gy49MKYE1HxGMU8X
         OfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370290; x=1798975090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQOlByltzxHZTk1wOHgJLyCNvvtssfZD09vrT3D+ubo=;
        b=ndx+CqAuY69kv90ezP545ZgD5Uk7hIj9dJPwyaRhEqe2mvp9dT3HRXNqzNW50Frtw9
         0Cy7wwuFFZGfnidjQhg0OCeqMnwiosU3NR9sUTEF+vr432Yy9NpSe5e11uI9l9eFvmpD
         a+Bp7Xsz0jY//rnuSif9y/m17QQIdzbtA5v4+La4TmXeBJu/9cAXHMThZ++c9wLuJYO+
         sp5uYt/k1ip9pjFyQ0Skc4u0EebgFJaSm72+3jBtI4pAu8veweT4xtVBF9y+2vNSxNBL
         JRlbp5shOijBfH3bzPX90MDlj/gYX5Hch0Qhqhn4y7kkLmJluO2TeHm8mg1j/0rvpEih
         lTBg==
X-Gm-Message-State: AB4q+uEMYRH1SevQ3BF1gAknVeDpbIzaveb7DJmvgRLz6md3jIMBKmpF
	SUN46RuNTDMHfDd0MPbqFJCALrdszyYmrQxYUFUjuHV4YDFvXKTh/y6+
X-Gm-Gg: AZFdTZdpa9u6xMXc0wmu4SxAe2tkMQ+j1dCCA+PoTg4RmwYd+tQbSdatG9lWyDR7EyJ
	BVMIIH1trAsjo1UmDRG931XJ7A81qTYe90lZj5ccrOad88BDYxN7JFBonV2ykRJtQr2lUDjvif1
	SZtyxaMVI9pyYgBpp8bqfStDKxLsV2Fxy3grf3f8oN0qZ3ncywQ+PG+xZi4RHQwKafDC7CNrrma
	NfUbOueBKQMqP3x7X8VP8V4qnaR/MVex89+CP2FAyp5nBl4Jeoa5SwwbxItr6GwJzSnvUNexKKp
	MNJ65xGjVYAos/kFMwUQyOnfpTmqcXnYlQiVqH9vhldD+JKBmR0aLaLPaz8Qf4KARFuukxBsF8O
	RjKfFQd/w4fAinLtHHs+Uo+kf6rLU4WQUkBHFDIBM6mLLantz9Zr/00V+nsEiHggiKam4BYsfKC
	CbHTH/zk15L+FfBDUdg+Bd3LjTy2D3OzAK/k7sDTTPX9Gj+aeq91Mnk2jE2+c8UTfxc/ra7hgJb
	ovbRkmXKJOta/z/YBPsy+P5oUxRsOiZ4HTyzoA12i9PBspk2dxUcnXAOuSumibQ7ZtNeo0gpIr2
	ru+gJL2eXICRt4b3oSAI25B8IweJxt2px0AURX15dkveC10pEHdZu/udOm3cLjM8pDLXw3ZQZWT
	0xrtWnJLq9EzvQgQSJf1Ukv6CD1lgvO9h8zjF/HKeuQ==
X-Received: by 2002:a05:6000:2b94:b0:4f1:4b09:4334 with SMTP id ffacd0b85a97d-4f14b0944fbmr13037008f8f.20.1798370289680;
        Sun, 27 Dec 2026 03:18:09 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm2372062f8f.0.2026.12.27.03.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:18:09 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2] btrfs: test the available space after a missing device was replaced
Date: Sun, 27 Dec 2026 12:18:08 +0100
Message-ID: <20261227111808.527814-1-caberliner@gmail.com>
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

Replace a missing device of a RAID1, and then a second device without
unmounting. On an unfixed kernel the second replace fails with -ENOSPC, as
the space of the first new device is not taken into account.

Also fill the filesystem before the missing device is replaced, and check
that new data can be written after it.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Changes in v2, all requested by Qu:
- Only get two devices for mkfs, and use _scratch_pool_mkfs() so that
  MKFS_OPTIONS are not ignored
- Wipe the missing device and wait for udev, without forget and scan

v1: https://lore.kernel.org/linux-btrfs/20261227074115.245350-1-caberliner@gmail.com/

 tests/btrfs/405     | 73 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/405.out |  2 ++
 2 files changed, 75 insertions(+)
 create mode 100755 tests/btrfs/405
 create mode 100644 tests/btrfs/405.out

diff --git a/tests/btrfs/405 b/tests/btrfs/405
new file mode 100755
index 00000000..22b4a463
--- /dev/null
+++ b/tests/btrfs/405
@@ -0,0 +1,73 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 405
+#
+# Replace a missing device of a RAID1, and then replace another device without
+# unmounting. The second replace must be able to use the unallocated space of
+# the first new device. The same goes for new data, if the filesystem was full
+# before the missing device was replaced.
+#
+. ./common/preamble
+_begin_fstest auto quick raid replace volume enospc
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_scratch_size $((3 * 1024 * 1024))
+_require_non_zoned_device "$SCRATCH_DEV"	# the test needs a size of 300M
+_require_command "$WIPEFS_PROG" wipefs
+_require_xfs_io_command "falloc"
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: update available space after replacing a missing device"
+
+# mkfs only uses the first two devices, the others are added later.
+devs=( $SCRATCH_DEV_POOL )
+_scratch_dev_pool_get 2
+
+# Create a RAID1, lose its third device and replace it.
+# The system chunk is on the first two devices. The first one stays small, so
+# there is not much space for RAID1 chunks while the third one is missing.
+# $1: "fill" to use all of that space before the replace
+replace_missing()
+{
+	_scratch_pool_mkfs -b 300M -d raid1 -m raid1 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount
+	_btrfs filesystem resize 2:max $SCRATCH_MNT
+	_btrfs device add -f ${devs[2]} $SCRATCH_MNT
+	_scratch_unmount
+
+	$WIPEFS_PROG -a ${devs[2]} >> $seqres.full
+	$UDEV_SETTLE_PROG >> $seqres.full 2>&1
+	_scratch_mount -o degraded
+
+	if [ "$1" == "fill" ]; then
+		for ((i = 0; i < 100; i++)); do
+			$XFS_IO_PROG -f -c "falloc 0 8M" $SCRATCH_MNT/old$i \
+				>> $seqres.full 2>&1 || break
+		done
+		[ $i -lt 100 ] || _fail "the filesystem is not full"
+	fi
+
+	_btrfs replace start -B -f 3 ${devs[2]} $SCRATCH_MNT
+	$BTRFS_UTIL_PROG filesystem usage -T $SCRATCH_MNT >> $seqres.full
+}
+
+replace_missing
+$BTRFS_UTIL_PROG replace start -B -f 2 ${devs[3]} $SCRATCH_MNT \
+	>> $seqres.full 2>&1 || echo "second replace failed"
+_scratch_unmount
+_check_scratch_fs
+
+replace_missing fill
+$XFS_IO_PROG -f -c "falloc 0 100M" $SCRATCH_MNT/new >> $seqres.full 2>&1 || \
+	echo "no space after the replace"
+_scratch_unmount
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/405.out b/tests/btrfs/405.out
new file mode 100644
index 00000000..bae761d2
--- /dev/null
+++ b/tests/btrfs/405.out
@@ -0,0 +1,2 @@
+QA output created by 405
+Silence is golden
-- 
2.98.0

