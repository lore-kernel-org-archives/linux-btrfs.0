Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113280;
	b=Txfl3H13mXLcBLKRBgTC4EbNXAwIxiDycamDwkxEatn/z0+d5il5Xzh221adHi19XYU+
	 cFJK/CoXG2gGEAPft67ZCiOIAZMV7YB6inA93uZs+n9BW8aKhCqxtlt7OEb6/WM7+gCNe
	 uB6pOhKh3qqrptcw3P4GWFLF1680giCljTKcLJDltnf+s9TdT0Lqk/a1bdZ7b64+WvLSY
	 0U3bBsUFxC/yJs117RStsHCMfn16Rbe87Jp5H2CqLIhlqGwO5cAgAcKuSL50ZoixfCOv6
	 EUGrRxycjbZhVJmlyAcQRIWuMcKHmnhhXgVcuF+Lzavd5IZHb4i9Rv6KbCGuP1k9/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
	b=AC9IqicQzD4Y0vtrizSM8Zko6FSfGGGkMndYH+MjwLu4eMjopPs9y5fH+2jpraGgMXiX
	 OH8YturNQz6kMuQQcmgchkUkkuvbEh3Z3XwU//b3euSy2exxRsq1SWEW723Gr4cmlvxF3
	 wVTZJjXNb9D8WVUKPRJlA9F9x0i43mlYqPzUAOtR9q2b6D/nGE7LxBgY3TOESoVFGuR2I
	 Ajz+if5TWOXSNoDgz3B7pi7hUi0SxS1oWF7dNnOeqGwwiUd+nKsswkLDdJgtQAcE2M7rl
	 d0prUMiW7uYDOzXYbM5hUb3RnweCtKG1BoTX1mjiaJUUJGGb4v791LEouC2g2Q8I0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiJmOawL;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5AF606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 11:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiJmOawL
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so19305895e9.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 03:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113279; x=1798718079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
        b=WiJmOawLPjKmoW4qCeL5yk4Q5hJf9VGdV2e9nCvV1PMhAK48yPOsXV3EL+/3Jd1Jva
         XmnvEb6CgHKRqtw2vCQOXtS6ot09isSF9W1BSeRSsTzEhxXuFknR2MutNvn3bAYgHqZg
         TKcHxF6m5DuaJD+w5tO4GHSZ0alv6UZqZyC7VyOaP2wn4M9dsk4OH8BaDkiUpdWB9aSd
         KUpHOJ4voQoaAgsx9r3uj29dkEPDshIpXC7P8D5/cVscnIIGbKThf+20QvrQMigeeTc2
         soxULU28WVpJQ2ilLNGKtacgr3+pzPo1gzcpzkewREQngY/qVsMsIJcYtFOojRhvbg93
         9mMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113279; x=1798718079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
        b=McAzhgEmKZ1MzPGpmfwqHZ2UBCGurZGyK/hPASN+4TP2uCtCpws5r5TOTjX1eS+WgC
         DsaD6S7rz+vVAi8AnmCuwB21pM4osp6LyLt9AOhk+zOybaUFreQM5eHuPUvT0cwzVG6r
         EISqHGNWULph0rK+q95ioMRHDn6A/BLsB3Ylp+YNU/RDgnay49V33Jho0bGn/aAhPgRz
         KhltVWhNlWE0wW3gXCL4SHpu2gR3kLnX9nvmHoHG+llXZeKf+7TaFsvTZYH305zCfDtJ
         xVEtx1+mb39qOcrxV4/bJl4IRbo7MOBn1yAfwthbolJp/o+Ww66yr2CzA7ZN2A4uJXRP
         hRbQ==
X-Gm-Message-State: AB4q+uFjQShRczVzO4VtvvfpjOao82vabUOzuIZwflxuJ+TuO4aRT24l
	QXwR+BVMSucPzxZkZ6Yn+SBUnQtZPs9/kaP/R4aEvwxR50ngSe/1Mcj1
X-Gm-Gg: AZFdTZdf8W1KlKH5MXsM0KEoLqNyVQiFWbNH+9uaDVoTQGMTDEaOIlUjC+O/G3aYP+J
	w8asZ7peQG7UaZsOo/4ZI7Kev0isRbLY6FXYPt0Q4KMGFAoJIjGdijydI0E7UvEc0okgNGsO0BS
	75B4nC9S2vItLwtFgmvibLXlQ1nndDyQLDth05FnbAA5izAhbX6r2O+v70EUR2J+bIvJPtSm1If
	HA0B7T/3cVBhJZ8Rqd0uBSPiCCg6EOzM5LugYqa7W3NfKNYiHhcro7K8wq/pk+VNitvejPmAfJ5
	ePKumQy3mRYAruPnruBT3yiwR5EvVdYYrzxIRlfq9wgufqONaITDGISxj/yIQ3Kt21TTJYWevtB
	FqDFL/AS6cbNnaK4Rf53TRyVgjPsdk/3pTSXUjPDzhzY/7/0ZGScJ3fwQDpNLUE3IBYekH3rjgS
	jPxhQHmKt+34Ys12JeJ+JSICDAsAHsYR4H9+xpApV31UNNhedP7BfeyDv1EKR8M6oEMNiA4Kw6S
	62Es07gShHAyDD3WxpRGj2CPvZ2ci6UIzxpnMOJGzVhrqAcYsD23f0mC8IbFooXom8PPaSuEi1s
	XnTrM5OgXUeo6gdj879p7KXa/BqQsgvqqOJRi7pa+OaWQZEqK7U9rli/q9lS09yPptvIfO4Kjcl
	nePf3IqZqvJH6URB6gB20Qx3BL6Hb1LxV7RSNIEYvGQ==
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr149428425e9.35.1798113278772;
        Thu, 24 Dec 2026 03:54:38 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm118344025e9.4.2026.12.24.03.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:38 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2 2/2] btrfs: test degraded RAID5 read with a bad block on another device
Date: Thu, 24 Dec 2026 12:54:36 +0100
Message-ID: <20261224115436.876387-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224115436.876387-1-caberliner@gmail.com>
References: <20261224115436.876387-1-caberliner@gmail.com>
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

Remove the device with the first 64K of a file, and make one block of the
parity unreadable. Then read these 64K block by block with direct IO.

Only the block that needs the unreadable one can not be rebuilt. But on an
unfixed kernel all blocks of the data stripe fail with -EIO, as the rebuild
always reads the full stripe, and one bad sector fails the whole 64K read
from that device. This is fixed by the following kernel patch:

  btrfs: raid56: only rebuild the vertical stripes covered by the read

Link: https://lore.kernel.org/linux-btrfs/20261224100735.564359-3-caberliner@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/370     | 83 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |  2 ++
 2 files changed, 85 insertions(+)
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

diff --git a/tests/btrfs/370 b/tests/btrfs/370
new file mode 100755
index 00000000..06a634a4
--- /dev/null
+++ b/tests/btrfs/370
@@ -0,0 +1,83 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 370
+#
+# Read from a RAID5 with a missing device, and with one unreadable block on
+# another device. Only the block that needs the unreadable one for the rebuild
+# can fail, all others in the same data stripe have to be readable.
+#
+. ./common/preamble
+_begin_fstest auto quick raid read_repair
+
+_cleanup()
+{
+	cd /
+	_cleanup_dust
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+. ./common/dmdust
+
+_require_scratch_dev_pool 3
+_require_btrfs_raid_type raid5
+_require_dm_target dust
+_require_odirect
+# The test needs the blocks next to each other on disk.
+_require_no_compress
+_require_command "$BTRFS_MAP_LOGICAL_PROG" btrfs-map-logical
+_require_btrfs_forget_or_module_loadable
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: only rebuild the vertical stripes covered by the read"
+
+_scratch_dev_pool_get 3
+_scratch_pool_mkfs -d raid5 -m raid1 >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount $(_btrfs_no_v1_cache_opt)
+
+blksz=$(_get_block_size $SCRATCH_MNT)
+stripe_len=65536
+[ $blksz -lt $stripe_len ] || _notrun "needs more than one block per stripe"
+
+# Write one full stripe with different data in each block. Only the first data
+# stripe is read later.
+seq 1 30000 | head -c 128k > $tmp.data
+$XFS_IO_PROG -f -d -c "pwrite -i $tmp.data -b 128k 0 128k" \
+	$SCRATCH_MNT/foobar >> $seqres.full
+sync
+logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foobar)
+
+# Mirror 1 is the data, mirror 2 is the parity.
+data_dev=$(_btrfs_get_device_path $logical 1)
+parity_dev=$(_btrfs_get_device_path $logical 2)
+physical=$(_btrfs_get_physical $logical 2)
+_scratch_unmount
+
+# Remove the data, and make the second block of the parity unreadable.
+$WIPEFS_PROG -a $data_dev >> $seqres.full 2>&1
+SCRATCH_DEV=$parity_dev _init_dust
+$DMSETUP_PROG message $DUST_NAME 0 addbadblock $(((physical + blksz) / 512))
+$DMSETUP_PROG message $DUST_NAME 0 enable
+_btrfs_forget_or_module_reload
+_btrfs_rescan_devices
+_mount_dust -o degraded,ro || _fail "mount failed"
+
+# Direct IO, to read each block on its own.
+for ((off = 0; off < stripe_len; off += blksz)); do
+	$XFS_IO_PROG -c "pread -q -v $off $blksz" $tmp.data > $tmp.expected
+	$XFS_IO_PROG -r -d -c "pread -q -v -b $blksz $off $blksz" \
+		$SCRATCH_MNT/foobar > $tmp.read 2>> $seqres.full
+	if [ ! -s $tmp.read ]; then
+		echo "cannot read block $((off / blksz))"
+	elif ! cmp -s $tmp.expected $tmp.read; then
+		echo "wrong data in block $((off / blksz))"
+	fi
+done
+
+_unmount_dust
+_scratch_dev_pool_put
+
+_exit 0
diff --git a/tests/btrfs/370.out b/tests/btrfs/370.out
new file mode 100644
index 00000000..a7a1593e
--- /dev/null
+++ b/tests/btrfs/370.out
@@ -0,0 +1,2 @@
+QA output created by 370
+cannot read block 1
-- 
2.98.0

