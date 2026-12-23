Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013876;
	b=FuTdU5YlUZw8yKfCFkhGfuUFTr1NeZUwxfn8jJahyXF5NUUxNOVUFwgGHJIldZJ+3XXy
	 cPy1vrkNXrNmFefSB3PFsS9/x6yML3FMEXS4E6vVEqdwTgzR6tTKsfzE1s+47vxnYzXCP
	 z8eZKeknOFUqmcDmQ9UQfgsp3PvZ0Bl4bzIregKvqZCwcl6BWS5ZRzn5gFo3zjwGetkpJ
	 VUJ6OV+9c3BOtr8kcvUla+MhJ+mYlg16yp7j7fQd8LTAjhWioHoDBkErnQXacS8dzeb+f
	 m/chvsuAJ6sY+dRImTg7d5KoYYBWQKd53hERbBGUij4RPC1lLQHrcBrPdBV/lIu5tBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x6Gx4ws5VjfRaL1xQhMhAFwWNw+ZbUCOFBiQKIeb55w=;
	b=OFqDtvtqpEyGozw1riEaD+npXqUkGV4rk3SIPdD1m5v0K2pV+Vlm0DdI14EyFWAFnK+v
	 LlhXT9oO82HdA+sNZ5YrL9ajFgLUEa4i1y+h7UuaNYcZSwyk65K2WyhnUWQ1nyKJ0vOBB
	 EqYhiKjJ/os4KgEdxVjawy+wN96C6epKAfVgKSgkYnRYSp7pfPo+ETxWzrwuYaDyjcnXS
	 u99dvLWvOuGveYL5c5JkpMmQ2vzEHD3u3Oku6q3tTVohvWgAHr11imWgMaOAv//yVFU5J
	 a+kx8n+HSBgymARIC47seEz65RWcxLTOxeEm4+WgWpcv63UadzCjMzggPjk6pTKIXcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EglmxW6J;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DF3606A333
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 08:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DF3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EglmxW6J
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1075872f8f.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 00:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013874; x=1798618674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6Gx4ws5VjfRaL1xQhMhAFwWNw+ZbUCOFBiQKIeb55w=;
        b=EglmxW6JBm4lOX2IW3DRkpeonQHGAN6PdkSnTBdmn8e6SC7lo8WZNqjJ4hyqGQlwQp
         We3ElL6b1d0WRxGTIUT4GcP45bnP7ca/mqFt0OtMw32frt31LhrcYKWAkmU4P23i/P5m
         3axXL6Gx971rO1FmADaJrUE0CVLxz5wGXVUNCCgHUKQ+N3sJ/LgKndu77YoHb2hFur3w
         lFfw/Bn8m2Qix0DPhSHWYCc6U0cqv0faamnACYyQtKymu+H2xnsbrIOZRSVgr1vkRMPh
         pDjanyw92AKEF8myCCLW0YpUeiSvlaMKVegz60WjVzyC4mMcnM09q5cCZ0942kM6cTpC
         HAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013874; x=1798618674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6Gx4ws5VjfRaL1xQhMhAFwWNw+ZbUCOFBiQKIeb55w=;
        b=f9iCjvjEmo/16qiPABtP8MdLO59ciBcfKhWk/XR4Zhr2ZD7cx5wJ5yfLfw4y86T1M9
         pv8EnVjxQcgjDyXXuYKKek/e6ZYmn80NedKr4PUlSJ6Bai09/HhdIigaDuT4SHIDyjaT
         eGWBacbvhd4XKHi9QCmpSUHBlANgtK6ILwzCjy1y3OJWOTWVF/+e9Z7/dHO48LBWU8uF
         hdQPrIOpGQ3sOucDna9+/IXDbtOKBon6WBDX9MlNlP6+LH91U2Hlv+hup2iFrippErPa
         pn7V4BOXrH7bXWOV+HV5eZEpD6uSB8QUe3GZLxKmBNMpAFTc3VyvgdckCgskhKXcYw32
         2kHg==
X-Gm-Message-State: AB4q+uHNTb3phQBoJ+mpemMIRvtKKbIMeip68kQZyseU96rlS7on7CEN
	iU4U5YI2QqW5jCBzBilEGlgcpZe4M8kAPJABSo7aXduV2KMl08uruiEEyO4GeXss
X-Gm-Gg: AZFdTZf0TV6wqMdtE1jjA+udFWdeUJ5Fbh+g3r8bnk17vo7a5cabTB+9KvCyjFj35DD
	c3IJnqHq+FMvQP0ozx/XxNXZSjcoZO4cx2HvsXojbZdJCdJwbDtROJRC9TJKPubDlGVtpOc53OY
	zkosvR/EmrXwe11z0Yuy3zY1NixO+BJ7/YUdFysl58c7ACY1RbJu1VRjna09/Z7SQ4nOCvtNCvW
	8XDYasdq3KgWFbaMDJob9/rxpO3eGvhzHZpXwmSVzckeJWO2tQaUOzv8aD1MPNasCYB+wndv7Jb
	6eI7t8ud90f+4emmcAj4UBsnYMqys06CuFpxJ0Iw1oUUcoj7WS3scCzx5CgyKE/dLjZIbU5gzDE
	r/0j/73vkEC1GPwOSpukRQKgWgeINzFsn4aFid0V3FKnjmrqpq1g1d8c+XDP2JFTdntsbdJo81Q
	pQlQ2iFUZgrkU7IIqoCPa8g8alXoUTjpKteV/VsbaFQNhV7AsT+CB3I+YcB00+QEOEuq9rMPSt3
	aXoGPuapNLvQCwNmcLrvy0S6tSoYCV/5CtpLzO2DWuXto99C8+GP0KYOOTrwmaCXHbnQofIHGPL
	Lr3KvGVN1i2fk6X5MQE9FqvfAyQaxRhaHddHp5wQljNpmnIUcjKTs+uCwPTjNF217LVepMIA+uG
	GB/KN+lzBBqCjXKvn9JLdzZVDp6WM7ntBoMxKBuINBuA=
X-Received: by 2002:a05:6000:1ac5:b0:4ef:f627:8c5b with SMTP id ffacd0b85a97d-4f00dfeb135mr9860872f8f.22.1798013874009;
        Wed, 23 Dec 2026 00:17:54 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm9710939f8f.41.2026.12.23.00.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:17:53 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test resuming an interrupted device replace
Date: Wed, 23 Dec 2026 09:17:52 +0100
Message-ID: <20261223080000.362001-1-caberliner@gmail.com>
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

Interrupt a slow device replace with a remount to read-only while it copies
a data chunk, and let the next mount resume it. Then read the data back from
the new device only.

On an unfixed kernel the resumed replace skips the rest of that chunk. This
is fixed by the following kernel patch:

  btrfs: dev-replace: only advance the cursor after a complete chunk

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/362     | 104 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/362.out |   2 +
 2 files changed, 106 insertions(+)
 create mode 100755 tests/btrfs/362
 create mode 100644 tests/btrfs/362.out

diff --git a/tests/btrfs/362 b/tests/btrfs/362
new file mode 100755
index 00000000..26e3fa99
--- /dev/null
+++ b/tests/btrfs/362
@@ -0,0 +1,104 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 362
+#
+# Test that a device replace that got interrupted by a read-only remount in the
+# middle of a chunk copies all the data after it is resumed at the next mount.
+# Verify that by reading the data from the new device only.
+#
+. ./common/preamble
+_begin_fstest auto quick raid remount replace volume
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		echo 0 > $speed_max
+		# Without a running replace the cancel does nothing.
+		kill $replace_pid &> /dev/null
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT &> /dev/null
+		wait $replace_pid &> /dev/null
+	fi
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 3
+_require_scratch_dev_pool_equal_size
+# No check of the scratch device, its superblock is wiped in the end.
+_require_scratch_size_nocheck $((4 * 1024 * 1024))
+_require_non_zoned_device "$SCRATCH_DEV"	# no falloc on zoned devices
+_require_xfs_io_command "falloc"
+_require_btrfs_command inspect-internal dump-tree
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: dev-replace: only advance the cursor after a complete chunk"
+
+_scratch_dev_pool_get 2
+_spare_dev_get
+dev1=$(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $1 }')
+dev2=$(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $2 }')
+
+_scratch_pool_mkfs "-m raid1 -d raid1" >> $seqres.full 2>&1 || _fail "mkfs failed"
+# With async discard unused block groups are not deleted by the remount.
+_scratch_mount -o nodiscard
+
+speed_max=/sys/fs/btrfs/$(_btrfs_get_fsid $SCRATCH_MNT)/devinfo/2/scrub_speed_max
+[ -f $speed_max ] || _notrun "kernel can not limit the speed of a replace"
+
+$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 200M" $SCRATCH_MNT/data >> $seqres.full
+sync
+# More than two data chunks, so that at least one contains nothing else.
+$XFS_IO_PROG -f -c "falloc 0 2500M" $SCRATCH_MNT/prealloc
+sync
+md5sum $SCRATCH_MNT/data > $tmp.md5
+
+# The copy of the data needs 20 seconds, interrupt it after 3 seconds.
+echo 10M > $speed_max
+$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT >> $seqres.full 2>&1 &
+replace_pid=$!
+# It may trim the new device first, wait until it really copies or gave up.
+while kill -0 $replace_pid 2> /dev/null; do
+	$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "% done" && break
+	sleep 0.1
+done
+sleep 3
+kill -0 $replace_pid 2> /dev/null || _fail "replace did not start"
+
+# Leave unused block groups behind. The remount deletes them, stops the replace
+# and then commits the transaction, which also writes the replace item.
+rm $SCRATCH_MNT/prealloc
+_scratch_remount ro,nodiscard || _fail "remount failed"
+wait $replace_pid
+unset replace_pid
+# The limit survives the unmount and would slow down the resumed replace.
+echo 0 > $speed_max
+_scratch_unmount
+
+$BTRFS_UTIL_PROG inspect-internal dump-tree -t dev $dev1 | \
+	grep -A 5 "DEV_REPLACE" > $tmp.item
+cat $tmp.item >> $seqres.full
+grep -q "state SUSPENDED" $tmp.item || \
+	_notrun "the interrupted replace was not written to the replace item"
+
+# The mount resumes the replace, the status command waits until it is done.
+_scratch_mount
+$BTRFS_UTIL_PROG replace status $SCRATCH_MNT >> $seqres.full
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "finished" || \
+	_fail "resumed replace did not finish"
+_scratch_unmount
+
+# Read the data from the new device.
+$WIPEFS_PROG -a $dev1 $dev2 >> $seqres.full 2>&1
+_mount -o degraded $SPARE_DEV $SCRATCH_MNT
+md5sum -c --quiet $tmp.md5
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/362.out b/tests/btrfs/362.out
new file mode 100644
index 00000000..0ff40905
--- /dev/null
+++ b/tests/btrfs/362.out
@@ -0,0 +1,2 @@
+QA output created by 362
+Silence is golden
-- 
2.98.0

