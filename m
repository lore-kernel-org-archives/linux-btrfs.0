Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383186;
	b=l62ElizZuFslOgpNHWIWxTVMLvgRDpAqP/gV/Fo4ROCVneEtMn9urjpKbnawpPtLSptr
	 oYqBbX7pp8ItYuroRzep0ku7iqVGv3Y9Zb6YLKGcUzRI3Gir53XlhsARuB/WquMU7aK2q
	 L5f3BCJkVx+zjqpV3i3nWnH8kwkhW8ssv+Xs6ozaYi0WqanQRvDQO4Xmj22U3a1kik/Rm
	 /iS6FKWnR70LciikGeIaaAQtPDNyR/zccsb5K8sAfeGFonetsMUucdhYEQYsw5BLNCWEo
	 15YbMTgVcBB8sh4jDUlQurPA2EVaPRnXugdGvsASY1RR+WbEcOH5Yc53hZe2N7V4+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PtzLc+LiE1K7xYqwZeRPabN77xQL3zqUvj6AoPMl1jE=;
	b=4FgKzQbFhPwv7mSHxUJfE9Z3szfanIo6/ZlBqpElHD4xpzVySqjAtCZaGfy+hOqqjBYR
	 bWWfCl5BL116alNFc8AVOP5OkCh7otc6oCFH4oaB9zm28NfqeM14V3EaSDkk6o9IGHGcp
	 yT7ZqKhJ01vkv884qfCmyr1UjEnpmUP0Xm70vkTK6uidB6w9rQ3Vl/uL0e3X4uhopCMXo
	 FdDfVgp0Jo3X2/wE2jF5yv6rwNtjAJ1z7nJ1zt+67mjOMJXnUuee4UVN3/kdu4PTmnJOg
	 uVHenZ9Q4lD3LUz1JPp0tLfh+49z4DckwswvhMG7GwNLhOYaih8Wjoq1q4DMeHPV3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aikUy5kT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A3D606A324
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 14:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A3D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aikUy5kT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f13c94e364so2054428f8f.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 06:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383184; x=1798987984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtzLc+LiE1K7xYqwZeRPabN77xQL3zqUvj6AoPMl1jE=;
        b=aikUy5kTCgYbang4t09GA6bpUz4zuESCmOqZDO6WEWvRZZeCYMu2JRBu4kLzwLH8ld
         3CBSbWgj8LL3wrsMLye/yjcdJiL2ni5axjEq2KipXr+U3STeeXpqUUbCUAq88ZyqeqgF
         y0N+OaJ4rpytTB3Ba3fGAsZnZr4p9SHsOy5ZKF+5kO0rm7a8U7PZyYyF8R2yd7o41ubM
         0zQKmCyuwjTzojiGnf1YSvQkit1W12sO1/8ROjjliBD+uJlycRSMe7YTcINC1Ka5gtc8
         g/tk8RGQ6e5uEmekdK78qJKZBhtQWw4ymxQLUglNc/39+vmWdk1b87Nzr24npJMjxSb1
         R5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383184; x=1798987984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtzLc+LiE1K7xYqwZeRPabN77xQL3zqUvj6AoPMl1jE=;
        b=bH4G/pRozgePAVZOGosb8hmw8W6+5NwPgOCVTYTMQBa25gQmSB8lTIAQ27gTMdC+Ur
         ThMM9bOU0Rqy5ibu+iGbsWQj4e/RZycpn8ncuFOv4gNMC+HWzg3NKQwqA/QVDy9DWlnc
         GdkWHl4iR12fObvOwIaZa9YNCT40epASLD6Uc9kjqY/Ze8bCJ7FzKYBDkivAF2nH6ac+
         vFaWNd4UTeg52nFbyeo0ohpcoRsD+OXVjmiux1+gy153hAgdx2jLpTlAiL/d8JvckJym
         xxI7+BLXy6He96pvTZi3d8RW3PllaFI5XWEj/lz214dcaXjlpqRaAnmdpIzSA4DOsNJT
         +rEw==
X-Gm-Message-State: AB4q+uEsb8gVj0Wc73x97+LR1PbyjWBYKogUGl+z+fcEp+o7BCqoxzOa
	ymO1xQ3w1gPkvnUesvKQ5QHOP4b+7otKBKOdM0N3YSghul2awcI2UVBx
X-Gm-Gg: AZFdTZdxpuO9d5VJZSLbfGCxl1qKYXJVztdTWsSFMvRwXs7haSxRxCgT62Tw6B/Akje
	r4jr0rMhUFQbRO2sklpCV8PfTnIOVDnTdiKoyUiFKfVxZ/arxj398yBJeyRn7GX13uVag+PhLbG
	foVYnQAFT7fVnLPcR/Hf4u/JSTGGK8hyeMPzk6qMNozIFDev8mbYwH5dB6fkuZ3NrOh+xY7/oJc
	52HIOlw+DGUzRRE2u85p5RA8MHHqANxfjELHNLdbnK4HKLu8JCIiMcY2Zc/L2hxusbuPWbAkZ1w
	kMc3cVuaWrQnviBA15Fak4838063qJXybTkz2e6AwhgzVsK2LOJRCAu6DXPPaAAE3cdMe5K3pH4
	XbuWseKSI8ntHU51yXBQKK67VUhspXqLA95r5ZieOUm8riuan+FmrwoS3SMS/rwVBXJ6rnZ4NUJ
	XC3yt6iQ8OSg5f3UQV224H0RChhdx83FaEpXO881KPOMPZamv7Ixbf0hwVtd31hvl9V5gIa4Jsi
	5bfm8rIzjTULvo7nox/UIbCVsja6om8AwsZPsyLmEtOP+bbCyV8Iyi0nv5FY5yfDPJmkyiT3/1W
	ID1u6ogjY1S4csHiwgOYvi345u/vk2+vScZDctALi5dQvZjPu0hzeKQsbfzKMw7r+wmgu+yC7KP
	s/FFi9Fr3uh0giJJnVgATWPdAmeLCKR/4IgB8Ax/n5g==
X-Received: by 2002:a05:6000:2384:b0:4ef:fae8:75bd with SMTP id ffacd0b85a97d-4effbcc95e7mr25588173f8f.34.1798383184148;
        Sun, 27 Dec 2026 06:53:04 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm36759518f8f.33.2026.12.27.06.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:53:03 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test replace with a read error and a wrong parity
Date: Sun, 27 Dec 2026 15:53:02 +0100
Message-ID: <20261227145302.1109021-1-caberliner@gmail.com>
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

Replace a RAID5 device with a wrong parity, while one block on another
device is unreadable. Make sure that the readable blocks next to it are not
overwritten with a rebuild from the wrong parity, and that the new parity
is correct.

This is a regression test for the kernel patch "btrfs: scrub: do not use a
wrong rebuild for readable sectors".

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/430     | 142 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/430.out |   2 +
 2 files changed, 144 insertions(+)
 create mode 100755 tests/btrfs/430
 create mode 100644 tests/btrfs/430.out

diff --git a/tests/btrfs/430 b/tests/btrfs/430
new file mode 100755
index 00000000..bf3662b3
--- /dev/null
+++ b/tests/btrfs/430
@@ -0,0 +1,142 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 430
+#
+# Replace a RAID5 device that has a wrong parity, with and without the -r option,
+# while one block on another device is unreadable. The parity of that block is
+# good. The readable blocks next to it must neither be overwritten nor be used
+# with a rebuild from the wrong parity.
+#
+. ./common/preamble
+_begin_fstest auto quick raid replace
+
+dust=dust-test.$seq
+
+_cleanup()
+{
+	cd /
+	_unmount $SCRATCH_MNT &> /dev/null
+	_dmsetup_remove $dust
+	# The devices may be registered with the removed dust device.
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid5
+_require_dm_target dust
+# Scrub reads 64K at once, so use a smaller block size.
+_require_btrfs_support_sectorsize 4096
+# The test needs uncompressed extents, and csums in the first workload.
+_require_no_compress
+_require_btrfs_no_nodatacow
+_require_btrfs_no_nodatasum
+_require_command "$WIPEFS_PROG" wipefs
+_require_command "$BTRFS_MAP_LOGICAL_PROG" btrfs-map-logical
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: do not use a wrong rebuild for readable sectors"
+
+# $1: name, $2: free the blocks next to the unreadable one, $3: replace options,
+# $4: mount options
+workload()
+{
+	local name=$1 free=$2 replace_opts=$3 opts=$4
+	local logical data_dev parity_dev bad_dev physical bad sector_size
+
+	_scratch_pool_mkfs -s 4096 -d raid5 -m raid1 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	opts+=" $(_btrfs_no_v1_cache_opt)"
+	_scratch_mount $opts
+
+	# foo fills the first data stripe, bar and baz the second one.
+	_pwrite_byte 0xaa 0 64k $SCRATCH_MNT/foo >> $seqres.full
+	sync
+	_pwrite_byte 0xbb 0 4k $SCRATCH_MNT/bar >> $seqres.full
+	sync
+	_pwrite_byte 0xbb 0 60k $SCRATCH_MNT/baz >> $seqres.full
+	sync
+
+	# Mirror 1 is the data, mirror 2 is the parity.
+	logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foo)
+	data_dev=$(_btrfs_get_device_path $logical 1)
+	parity_dev=$(_btrfs_get_device_path $logical 2)
+	physical=$(_btrfs_get_physical $logical 2)
+	[ $(_btrfs_get_first_logical $SCRATCH_MNT/bar) -eq $((logical + 65536)) ] && \
+	[ $(_btrfs_get_first_logical $SCRATCH_MNT/baz) -eq $((logical + 69632)) ] || \
+		_fail "unexpected extent layout"
+	# The range looked up also covers baz, only use the line for bar.
+	bad_dev=$(_btrfs_get_device_path $((logical + 65536)) 1 | head -n 1)
+	bad=$(_btrfs_get_physical $((logical + 65536)) 1 | head -n 1)
+
+	[ $free = yes ] && rm $SCRATCH_MNT/baz
+	md5sum $SCRATCH_MNT/* > $tmp.md5
+	sync
+	_scratch_unmount
+
+	# Make sure that this is the parity, and overwrite all but the first block.
+	$XFS_IO_PROG -f -c "pwrite -S 0x11 0 64k" $tmp.parity >> $seqres.full
+	cmp -n 64K -i 0:$physical $tmp.parity $parity_dev >> $seqres.full 2>&1 || \
+		_fail "parity not found"
+	_pwrite_byte 0xff $((physical + 4096)) 60k $parity_dev >> $seqres.full
+
+	# Make the block of bar unreadable.
+	sector_size=$(blockdev --getss $bad_dev)
+	_dmsetup_create $dust --table \
+		"0 $(blockdev --getsz $bad_dev) dust $bad_dev 0 $sector_size" || \
+		_fail "failed to create dust device"
+	$DMSETUP_PROG message $dust 0 addbadblock $((bad / sector_size))
+	$DMSETUP_PROG message $dust 0 enable
+
+	# A late udev event could register the device below the dust device.
+	$UDEV_SETTLE_PROG > /dev/null 2>&1
+	_btrfs_forget_or_module_reload
+	_mount -o device=/dev/mapper/$dust,device=$parity_dev $opts $data_dev \
+		$SCRATCH_MNT || _fail "mount failed"
+	$BTRFS_UTIL_PROG replace start -B -f $replace_opts $parity_dev \
+		$SPARE_DEV $SCRATCH_MNT >> $seqres.full 2>&1 || _fail "replace failed"
+
+	# Make sure that the replace did hit the unreadable block.
+	$BTRFS_UTIL_PROG device stats $SCRATCH_MNT > $tmp.stats
+	cat $tmp.stats >> $seqres.full
+	grep -q "$dust\].read_io_errs *[1-9]" $tmp.stats || \
+		echo "$name: no read error"
+	_unmount $SCRATCH_MNT
+	_dmsetup_remove $dust
+
+	# The data on the other devices must be unchanged.
+	_btrfs_forget_or_module_reload
+	_mount -o ro,device=$bad_dev,device=$SPARE_DEV $data_dev $SCRATCH_MNT || \
+		_fail "mount failed"
+	md5sum -c $tmp.md5 >> $seqres.full 2>&1 || echo "$name: wrong data"
+	_unmount $SCRATCH_MNT
+
+	# Read foo without its data stripe, so it is rebuilt from the new parity.
+	$WIPEFS_PROG -a $data_dev >> $seqres.full 2>&1 || _fail "wipefs failed"
+	_btrfs_forget_or_module_reload
+	_mount -o ro,degraded,device=$bad_dev $SPARE_DEV $SCRATCH_MNT || \
+		_fail "degraded mount failed"
+	md5sum -c $tmp.md5 >> $seqres.full 2>&1 || \
+		echo "$name: wrong data with a missing device"
+	_unmount $SCRATCH_MNT
+}
+
+_scratch_dev_pool_get 3
+_spare_dev_get
+
+workload "free blocks" yes ""
+workload "free blocks, -r" yes "-r"
+workload "nodatasum" no "" "-o nodatasum"
+workload "nodatasum, -r" no "-r" "-o nodatasum"
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/430.out b/tests/btrfs/430.out
new file mode 100644
index 00000000..ce48ccb7
--- /dev/null
+++ b/tests/btrfs/430.out
@@ -0,0 +1,2 @@
+QA output created by 430
+Silence is golden

base-commit: a4e24f0a007b57bb9f910dbd83e645ae331a87e0
-- 
2.98.0

