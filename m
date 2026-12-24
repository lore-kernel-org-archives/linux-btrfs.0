Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119046;
	b=ZpsvSIjEt3qD7zKKqyekVcqxfTj3ApITHX/QHtwvfp9J3wjjYFCruECdEKQUuNbTnNkJ
	 XsxwdpFd6dL71pWhyqS5bpEc/9c+lx5GK4jhmVqT15mGzLZN3kO/lxij5trxQeAhkKuu3
	 wk2kgllx+97W6VbrCp7Jnc83gQwnFYod0+4MbyHzmYOIqLppbebBlBZr6QtS3dmLPleBZ
	 hww83GtvZOeKFYsOOfk64cv92UZV0BNrwvY67rp+yo1iAHiOEVOlOKa+RlKSe/kfeKRfn
	 Kql7qXFKRwRaQIrydUmPaJrrODjqPJ5w2B8fpBzkD+/8XpmiMiP2aFcL8drgFS1d0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mX/lwk3+20HRmgm060jH5FbfyfvpOGuhuw6D52TAYB0=;
	b=fMgCnPhgl09ON4pSx5ZssmcvoP7cxZRW7Ldss4Sj+1C0aB8t9VtBpt89QniIVGu1O5PX
	 h0K6h26X+tZdExRzZmQlGL5ekOfbORK74gSe3hstpCG6qo4tvDjWS+fWuCIn+M0ZMHQpJ
	 veoX/f1FRrW9TGHWxFB3q+ttEH1ql1QEYFhKsDsDzgGpdodUCHwiLgj3qB7v+t4/1/Y72
	 e+8TEIqQeGM+SK6UvF5j+QLxLQ/qRV6RyvqyHnl6o+nVmjFNzTAawKhg7U6kdRcKqT3aC
	 DLXxvtlaHnoww4YmoFxH4Nx/ez6pf8N94UkdgTGGR5AdgWOFZvQ5E7H1X2/n6TdWWIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="crBqQW/d";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D77606A320
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D77606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crBqQW/d
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so4123257a12.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119044; x=1798723844; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mX/lwk3+20HRmgm060jH5FbfyfvpOGuhuw6D52TAYB0=;
        b=crBqQW/dCGPD6gyJg4u4xgfQ4rWIE5I3t3w1v3VkAWcPmpPt+sxdKxoCzKWCz8uyXQ
         ZHqbjkzVgV4UsgUVk4y72zo15L2ICcgXx+GhKvHJNnW2zwSAchJArrI3S9GzgenRrxNm
         rMrnjgxtnVenJ6JKUFiz/eriyNRhHbnsKXiaaNpEiroLcUfhbA/jzx2D6mN7lg3R7Jbm
         LDM0qZRv/NKGjpC+60aW1T/LDz4u6MnbXYgb9kNQ5WLOZCW6pxSelmteOLqEPKVAJVwR
         hGj4vh2lMVS/by4i1aAZMfTieQFW2lpY7iUdlIMB4pVxJaD1ABvCCTSTjHAPOQrx8B8Y
         TtpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119044; x=1798723844;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mX/lwk3+20HRmgm060jH5FbfyfvpOGuhuw6D52TAYB0=;
        b=IJrOMLXOyHjdsC6eT+navQPuwHsmgISqoTjLvYvzKxEhXgUzNq1yqR2sWUM1Fxhyy9
         sz2JTlrXySW8dkO55CyUZkyrmnALKfZHZlmdMz32lbP8fvLkT6Yt9ev69QhTpxrW6BP7
         XMzmSVs6rHqYgqFsAT1iwHmnK20v3s9ajgLkzTf4mBTMBOz95eNBZLrthqT4dnQQc2H0
         u+sKC8cOEmSL8Zg2P4DwChBd8gGhfHaMa/t596aO9SUOeoDjyh8NWuomCZO8/Los1IpM
         lzIcVF3bB8O4YM0KlaeXzqK8xV6wSQ4mg39CqLlNjoVj7Bryu6tWYcJkLKWQcBl47MpW
         U9TQ==
X-Gm-Message-State: AB4q+uEF4QIuIOHNCMvcTSjpqa5CBhHc9iB9ihpLzpHUdgSR6vJ1tBo1
	0riDzYS72io6t0wqY6U5W2DW8jgh34GdDpwJbIhZ0GeQH1kBd6WJgMf7
X-Gm-Gg: AZFdTZfxT+e0/5/vBe+fpMuizvOFExzZO/flJmwvW/0WedWiQ1RoZyAJKnMOJ4ScasG
	YE7X1p+uPw2eNDy3W9JUaLAdvRMNhkgkZsbYGt4Phu4p89UCSce5NFIevYhau7+aDrzFAzh/7tR
	rIVwF+X+fAMlAv7BuizZ4KZZvIBA5WPX3ftVOzIvT1OL1i/GnCD/+OHrjA5i8c3tRORgHjQYgLU
	ZiM5YRvnI0rvJYRV8eqPG9iEombqeP6Ojqe8bpKFOelqSeZpJXyL0+mJ1e2T8+86+OImn9eFnBb
	1t6h15TKbWW+7U8moByPZHyRA151LV93xGEyuNRp6fJeZ/VSFk5rx/8m2L9yuZYMmbFjv6gnMRY
	uuTLRl/CGEDQbzgPfBR9GXvJliQJhWtFaNEPrbURiW1Da1gQoGZLe7P4FIzypZeht2GGgO5kW9v
	ds0ccaoVU/Kwi3PsvHcZi/NsFjRfDDtB8Ah/y51P8F8g7VEmKX9obIa0fGFuG2njbve5vJCRwjN
	tlKJFljGiAcr86CbFbI17g7zJMyzDjxFdMICVd9Y8s/w7twEfa9JDumpkJM5CrdfyU01e5devWl
	ZQ+UPbvQkxyWZTn5YSBMuwb6nmB567AZ+0fLxx/o0ywaIKMTz5AJnI2hFh4=
X-Received: by 2002:a05:6402:4591:b0:6ca:5eae:fa6 with SMTP id 4fb4d7f45d1cf-6d2ff301400mr5001077a12.24.1798119044101;
        Thu, 24 Dec 2026 05:30:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:42 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:24 +0100
Subject: [PATCH 6/6] btrfs: test writes during replace -r with a corrupt
 source
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-6-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=5331;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=zg1Bvq0Qp4AWLD4ZJW2wOubr9itvFw96YOfLK8/+8DM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QFTAiK2act8ZIKhaNsrK8+/No/yMpbDNY/pPgnbTMQy3OzyChJvWlkD5iypiHoC4caQApHYi5Tx
 uXIGPKYUYLQM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Test writes to a nocow file during "btrfs replace start -r" on RAID5 and
RAID6, when the old device has silent corruption in that file. The replace
rebuilds good data from P/Q, and a write to another data stripe must not
copy the bad data from the old device over it.

This currently passes, but fails with the following kernel patch, which
fixes other cases of data loss. There is no fix for this case yet:

  btrfs: raid56: write all data sectors to the dev-replace target

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 tests/btrfs/377     | 133 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/377.out |   2 +
 2 files changed, 135 insertions(+)

diff --git a/tests/btrfs/377 b/tests/btrfs/377
new file mode 100755
index 000000000000..7fd415009924
--- /dev/null
+++ b/tests/btrfs/377
@@ -0,0 +1,133 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
+#
+# FS QA Test 377
+#
+# Test sub-stripe writes behind the copy position of "btrfs replace start -r" on
+# RAID5/6, when the old device has silent corruption in a file without
+# checksums. The replace rebuilds the file from P/Q, so the new device gets good
+# data. A later write to another data stripe reads the bad data from the old
+# device to calculate P/Q. It must not write it over the good data on the new
+# device.
+#
+. ./common/preamble
+_begin_fstest auto replace raid volume
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT &> /dev/null
+		wait
+	fi
+	_scratch_unmount &> /dev/null
+	_dmsetup_remove $delay_name
+	rm -r -f $tmp.*
+	_btrfs_rescan_devices
+}
+
+. ./common/filter
+
+_require_xfs_io_command "falloc"
+_require_command "$FILEFRAG_PROG" filefrag
+_require_dm_target delay
+_require_chattr C
+_require_btrfs_command inspect-internal dump-tree
+_require_scratch_dev_pool 5
+_require_scratch_dev_pool_equal_size
+# checked after each workload
+_require_scratch_size_nocheck $((2 * 1024 * 1024))	# kB
+_require_btrfs_raid_type raid5
+_require_btrfs_raid_type raid6
+_require_btrfs_fs_feature raid1c34
+
+delay_name=delay-spare.$seq
+delay_dev=/dev/mapper/$delay_name
+dev_size=$((2 * 1024 * 1024 * 1024))
+
+# $1: data profile, $2: metadata profile, $3: number of devices
+workload()
+{
+	local data=$1 meta=$2 ndevs=$3
+	local file=$SCRATCH_MNT/nocow
+	local i f src physical first len
+
+	_scratch_dev_pool_get $ndevs
+	_spare_dev_get
+	src=${SCRATCH_DEV_NAME[1]}
+
+	_scratch_pool_mkfs -b $dev_size -d $data -m $meta \
+		>> $seqres.full 2>&1 || _fail "mkfs failed"
+	_scratch_mount
+
+	touch $file
+	$CHATTR_PROG +C $file
+	$XFS_IO_PROG -c "pwrite -q -i /dev/urandom -b 1M 0 32M" $file || \
+		_fail "write failed"
+	_scratch_sync
+	cp $file $tmp.good
+	# The data to copy goes to the second data chunk.
+	physical=$(_btrfs_fill_first_data_chunk)
+	[ -n "$physical" ] || _fail "no second data chunk"
+	$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom -b 1M 0 96M" \
+		$SCRATCH_MNT/fill || _fail "write failed"
+	rm $SCRATCH_MNT/pad*
+	_scratch_sync
+	read -r first len _ < <(_btrfs_get_raid56_data_chunks 2)
+	_scratch_unmount
+
+	# Corrupt all of the first data chunk on devid 2.
+	$XFS_IO_PROG -d -c "pwrite -q -i /dev/urandom -b 1M $first $len" $src || \
+		_fail "write to $src failed"
+	_scratch_mount
+	$FILEFRAG_PROG -v $file >> $seqres.full
+
+	# scrub_speed_max does not slow down "replace -r".
+	_dmsetup_create $delay_name --table \
+		"0 $(blockdev --getsz $SPARE_DEV) delay $SPARE_DEV 0 0 $SPARE_DEV 0 40" || \
+		_fail "dmsetup failed"
+	$BTRFS_UTIL_PROG replace start -B -f -r 2 $delay_dev $SCRATCH_MNT \
+		>> $seqres.full 2>&1 &
+	replace_pid=$!
+	if ! _btrfs_wait_replace_offset $replace_pid $physical $dev_size; then
+		wait $replace_pid || _fail "replace failed"
+		_notrun "replace finished before the writes"
+	fi
+
+	# The first data chunk is copied. Write one block in every second data
+	# stripe.
+	for f in $file $tmp.good; do
+		for ((i = 0; i < 256; i++)); do
+			echo "pwrite -q $((i * 128 + 8))K 4K"
+		done | $XFS_IO_PROG $f || _fail "write failed"
+	done
+	$XFS_IO_PROG -c fsync $file || _fail "fsync failed"
+	$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT > $tmp.status
+	cat $tmp.status >> $seqres.full
+	# A kernel can also avoid the problem with a write to a new place.
+	$FILEFRAG_PROG -v $file >> $seqres.full
+	if ! grep -q "% done" $tmp.status; then
+		wait $replace_pid || _fail "replace failed"
+		_notrun "replace finished before the writes"
+	fi
+	wait $replace_pid || _fail "replace failed"
+	replace_pid=
+
+	_scratch_unmount
+	_dmsetup_remove $delay_name
+	_btrfs_rescan_devices
+	_scratch_mount
+	cmp $tmp.good $file >> $seqres.full 2>&1 || \
+		_fail "$data: wrong data after the replace"
+	_scratch_unmount
+	_check_scratch_fs
+	_spare_dev_put
+	_scratch_dev_pool_put
+}
+
+workload raid5 raid1 3
+workload raid6 raid1c3 4
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/377.out b/tests/btrfs/377.out
new file mode 100644
index 000000000000..d14a51268998
--- /dev/null
+++ b/tests/btrfs/377.out
@@ -0,0 +1,2 @@
+QA output created by 377
+Silence is golden

-- 
2.53.0

