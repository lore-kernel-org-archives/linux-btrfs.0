Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113280;
	b=BLNXXSSZ53grt1TNXf1F9hjTzw2CqNp1Eprl/d80rDYz9c6T7tIpH5Ulx9EQfmWOscdT
	 9KeZXXpqOxJpsNbVvggyvCB0yjTu1Do5vX0N30ct5i7oRfcAGYgKg6HkP8lGx1RRi40WY
	 16mGDYJmpzJfonBcwnyngRFNer5LdnNbLjww/iytTjYVAuDMOyxvatp4X57a7f1R/R09C
	 +1ch1kNQpcTCq6VfL7iql/dgEqYPqXE4IwaNoH/crsbEBjOm/cNk6e9IoL7iPozP8SbH3
	 +oUNnLwd8377C3/ftqSgZNMXVrYloRI3bZhB88X2dj9BVO6pQK34hPR9SyUv76/HZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xv8aHx4S7TDbKU3jcnak7iJK8uuGtqGT0JEv+MCtzKQ=;
	b=Ozm/Fb82PIEKxxnnl8zfM3YxHsZzYx7MIMSB5ESagnCtJgBrwgfRZ22iEIbitAQL/yGq
	 W6XmhzGJAlCuHN92Rx2s8gP88Eb0u5VTSAYYYpXxHww7ySX76NU0mMVRQPjhmBbU/m0b8
	 9sX0vyefBuxj3UN4VDRghltdIAr/yFrdyOS7W72A2weVjkjuJ1H3yfHl1vQD/YBW4l693
	 0/6JVtKDmd85K7MioXgqyCJxTqthmBH/9BDrq7I4jjXserwPU2XWMx8l27RLg4rJL4cBk
	 xl7fM2q8gIiDL6CArS9eKuxzv4p+Qb7N43yd8bAF8HZ39AAyjLxwrUMzPyFAIzUAYZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxqDkvEh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E403606A322
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 11:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E403606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxqDkvEh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so20617755e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 03:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113278; x=1798718078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xv8aHx4S7TDbKU3jcnak7iJK8uuGtqGT0JEv+MCtzKQ=;
        b=bxqDkvEhRFi3NcS/xJjJgMb5/oh1M332cLLRECKHBWOMCNswBRHA839R+VCZph7NMP
         28GRaOdHy2YYsu0bguHJlBhGDZSqQbcdK3lUE6ctbUv6+Qr1jPeT81qbQFjLUsdV7OqV
         f6dfGVJ0P5f5i8kJtIf/cpe3nGoBQScSAuzyXe6moJuDR9VLQE9vr5MKzkrS3tGBRxah
         5Sz5qSRmo1rLJ6yb65rrMiNYO9dMaqizWPGEV3x2SgETCurIK1PvJtHG4CiFiYuIUdu0
         rkJgWe0Rsxi1FSKmpCoxedN4Mb5HxjCDzfZoJMcqiRegKhvoer6xkpxr27BK6Kk0/cSa
         +5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113278; x=1798718078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xv8aHx4S7TDbKU3jcnak7iJK8uuGtqGT0JEv+MCtzKQ=;
        b=wp9sIY6CP+Y7diGWA/j9FJWpB0ft0/AQW9LHQUWiZHYTR6E+iNJQ2cTgBMePVnogK5
         BnG0bDHIrldiWH5m3Ph/aI63MjYSL6EnFpm58dzZgPtAb94kUDD/bRd2NjxmTOsflf3W
         ZGXv9U8RO+kXIoWf2d+V4UR7hOVwbs/Y/ylTgzGv22XoZ7IT6d7lA0kNWfehDsjq+UNH
         RdjHru6w3U+L5yssUKgtb5mae6rG56oy420QNTRUmRrNjEXpOk4DqRJj7pumndfTKQHq
         zwtD5ySg4XFAudsPbVCcN111qKyIeUDRYhA8XZ6sVDRLHGXmd3OXCVKliwwIrkRK4VHL
         NpCw==
X-Gm-Message-State: AB4q+uG2kX6XN+sl+UUlCYftGFc9gqcBg728Bs9/rZ2+xffaQx4vDUqp
	Hh9gwBgA0mcGTIw0iLWUn8qhSSDKJWNo55IZY3j1WVRABKRofItbJjcqVedmVh7s
X-Gm-Gg: AZFdTZd1iYIQS5DYCrFR/pRDkXZ73m6BXCxHn2egijjTYl8qDu/YZPhGdsPLPvqCTj6
	dFSCB3J/3hdBW4LoLD4Y/EAtJNLhSNi+QxyP4BerpvY7XzRQFmpqzxd1t0Hyfmefy22dAdB+l8l
	Q3oDeQ02+mRYPM1MMCEbCKVRNVrJQlOxoN0BRSntltivSuJGhzDWt4EHSV7Pix33reSC8vS8kk0
	RCPPcLApWFXMPyd81OwhvWo85/lF0OlQ2ywidjASFGopFbSDv/wyqK+5e2UX/3ldLHgHQTwl2Yk
	/RZ9tpWsNKaE0iOiPgDo3XyTtiJIaIZ9uP1DPilnSP32yax9Rw6CnZWukmWogyuynN6BSnN3N2G
	jZ/jelCbBGgN5Wfa30zbtKWacrEows3DqtE6DpV/Xe8gxDLy4lGBf0b6yfANQCGPVO0JeJZvGpK
	ajAd4hHYGnf6yhrNvA3GEXAGAdF1Jh+sNNd5wRiHAWsp29xCJkK4lv4rDYuyKLookI7vAtqG9lZ
	okWhNlnlGZHVjvqgy6mGEOQ6bbvOXUlBd6GI6q1T9wq8lZNOk2qFBM60wKfaDABFKf6cyIICHvL
	k4pTXK1IpSJCDcwG+EyRZfiKfbCw+FDKoRRa37ZvK9wfegaqr/EvG35pAPKqo4MU4aS0/hnbEEG
	IVCbwlkomIfoHMGzfrIlh/Sa4YjnJa18kkGJLvomNpA==
X-Received: by 2002:a05:600c:37c9:b0:4bd:c36a:5583 with SMTP id 5b1f17b1804b1-4bdcf8c0f59mr144193235e9.15.1798113278206;
        Thu, 24 Dec 2026 03:54:38 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm118344025e9.4.2026.12.24.03.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:37 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2 1/2] btrfs: test read repair with a different bad block on each mirror
Date: Thu, 24 Dec 2026 12:54:35 +0100
Message-ID: <20261224115436.876387-2-caberliner@gmail.com>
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

Read two blocks of a RAID1 file with one direct read. The first block is
unreadable on one device, and the second block on the other one.

On an unfixed kernel the read fails with -EIO, although there is a good
copy of each block. The bad block fails the whole read on the first
mirror, and the repair then never tries that mirror again for the other
block. This is fixed by the following kernel patch:

  btrfs: retry the failed mirror for each block in the read repair

Link: https://lore.kernel.org/linux-btrfs/20261224100735.564359-4-caberliner@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/369     | 99 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |  2 +
 2 files changed, 101 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out

diff --git a/tests/btrfs/369 b/tests/btrfs/369
new file mode 100755
index 00000000..7ad44dba
--- /dev/null
+++ b/tests/btrfs/369
@@ -0,0 +1,99 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 369
+#
+# Read two blocks of a RAID1 file with one read. The first block is unreadable
+# on one device and the second block on the other one, so no mirror can serve
+# the whole read, but there is still a good copy of each block.
+#
+. ./common/preamble
+_begin_fstest auto quick raid read_repair
+
+dust1=dust-test.$seq.1
+dust2=dust-test.$seq.2
+
+_cleanup()
+{
+	cd /
+	_unmount $SCRATCH_MNT &> /dev/null
+	_dmsetup_remove $dust1
+	_dmsetup_remove $dust2
+	# The devices are still registered with the removed dust devices.
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 2
+_require_dm_target dust
+_require_odirect
+# The test needs the two blocks next to each other on disk.
+_require_no_compress
+# No RAID1 for data without the raid-stripe-tree feature on zoned devices.
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_command "$BTRFS_MAP_LOGICAL_PROG" btrfs-map-logical
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: retry the failed mirror for each block in the read repair"
+
+# Create the dust device $1 on top of $2, with an unreadable block at $3.
+create_dust()
+{
+	local size=$(blockdev --getsz $2)
+	local sector_size=$(blockdev --getss $2)
+
+	_dmsetup_create $1 --table "0 $size dust $2 0 $sector_size" || \
+		_fail "failed to create dust device"
+	$DMSETUP_PROG message $1 0 addbadblock $(($3 / sector_size))
+	$DMSETUP_PROG message $1 0 enable
+}
+
+_scratch_dev_pool_get 2
+_scratch_pool_mkfs -d raid1 -m raid1 >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount $(_btrfs_no_v1_cache_opt)
+
+# Write both blocks with one direct write to get one extent.
+blksz=$(_get_block_size $SCRATCH_MNT)
+size=$((2 * blksz))
+$XFS_IO_PROG -f -c "pwrite -S 0xaa 0 $blksz" -c "pwrite -S 0xbb $blksz $blksz" \
+	$tmp.data >> $seqres.full
+$XFS_IO_PROG -f -d -c "pwrite -i $tmp.data -b $size 0 $size" \
+	$SCRATCH_MNT/foobar >> $seqres.full
+sync
+
+logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foobar)
+dev1=$(_btrfs_get_device_path $logical 1)
+dev2=$(_btrfs_get_device_path $logical 2)
+physical1=$(_btrfs_get_physical $logical 1)
+physical2=$(_btrfs_get_physical $logical 2)
+_scratch_unmount
+
+create_dust $dust1 $dev1 $physical1
+create_dust $dust2 $dev2 $((physical2 + blksz))
+_btrfs_forget_or_module_reload
+_mount $(_common_dev_mount_options) -o device=/dev/mapper/$dust2 \
+	/dev/mapper/$dust1 $SCRATCH_MNT || _fail "mount failed"
+
+# Direct IO, as a buffered read would try the blocks again one by one.
+$XFS_IO_PROG -c "pread -q -v 0 $size" $tmp.data > $tmp.expected
+$XFS_IO_PROG -d -c "pread -q -v -b $size 0 $size" $SCRATCH_MNT/foobar \
+	> $tmp.read
+cmp $tmp.expected $tmp.read
+
+# Make sure that the read did hit both bad blocks.
+$BTRFS_UTIL_PROG device stats $SCRATCH_MNT > $tmp.stats
+cat $tmp.stats >> $seqres.full
+[ $(grep -c "read_io_errs *[1-9]" $tmp.stats) -eq 2 ] || \
+	echo "no read error on at least one device"
+
+_unmount $SCRATCH_MNT
+_dmsetup_remove $dust1
+_dmsetup_remove $dust2
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/369.out b/tests/btrfs/369.out
new file mode 100644
index 00000000..65fd0b64
--- /dev/null
+++ b/tests/btrfs/369.out
@@ -0,0 +1,2 @@
+QA output created by 369
+Silence is golden
-- 
2.98.0

