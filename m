Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119043;
	b=Y21yPUlSzVjadaBFXjWTY+Ce1h6JHEeiKwsa/rYCfruSD1wtqhb91gwICKZypqr7euZq
	 iy2qjzw+6y5h4SjU5UUV3gw7gzNmMJwATRAUw7r5MVFLFe2xPrKmUAto7uZDoOWGG18Bh
	 AC2flJtUfajfOlVMQi+B2H2ELg+3nby4sbdEHJaMOWXHuoBXxogFh720puaRG6MZmKzDV
	 mRwhFWtYpja/vYuCKvkQ8km4lS3Nvn68n+YqiYyrymjpCYhQjxpGf/UbOAHqGSIOkiULT
	 G8UcfZCeuPZsDII7wxcl0GeQ6XgtofixuKvChydHr11bbC7tD/A+f6D58UOmRs5sywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=93BjEc7/wnraJZCLAA9KRbOzwi5rt0yvDfm3SY11HVc=;
	b=oHgTk7zWQSl+eRDTjCnecdHEpfnrh++wYUVO8Bd/ceqANbuGPn61iy0qFcWzZpP8a3lH
	 cCejcOUcw5LuqK2zUVNBqjqpr6Y1vc6tvSFrEbdc9+LQYBXRQrajjqSeli90gtjBLTSNy
	 Uy+cycdJMGJ2H7h0a9FQF54ZBoKLQCIwE6fGHseB5DNPaMY8EwusovudQY0hQCFaOMKa6
	 sUxdLK4vjycm5hMaRULGpQ3oOr1+mDwjCvWPXkOv4TRt4uNrabUeTXgzZDGsud9q6DMpl
	 IsL0/fIZY2PWCT8WeDwwMNXyrSlWVfQ70i/nGTDHas2qZNd4m/lYHQYCNjD57IaaVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdRAWIUp;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07835606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07835606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdRAWIUp
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so2982663a12.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119041; x=1798723841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=93BjEc7/wnraJZCLAA9KRbOzwi5rt0yvDfm3SY11HVc=;
        b=hdRAWIUpgiF2arbCgJKzyr7FBgvMObtmL5R4YX3fT21IUPQfx9KiWuv2SzNRSWrg2v
         Xz9sQOeKW912ywQw0HqNxkCeOBEesshnej+NwdFyJQ/MqF/YXDvcizIwWCKH3v/JAeWR
         hTlMA2oha9SuoU7XIcDiPlezyExE8MQVX2GMhjWawr1BVGHC0fvntdgb9zzKejNQCEFZ
         chh+XuC2M8/2ZT+bfdQMoPetjca58yZYrm4tRuOg7VAb1AQFcCbOV+5TLf05wqep7AnW
         eIl/tHfhQljNJfY8gLAYU8E2zKugTo32Rs9YRqVt/f4j7SJX4dOq3sfimGb8bTQPTJyN
         fLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119041; x=1798723841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93BjEc7/wnraJZCLAA9KRbOzwi5rt0yvDfm3SY11HVc=;
        b=QhETxw71jVLd1FAyggsRa/DrlxP7jJF/hfybx3VR5lHs4+Bt5mame7iO0vkr5uviXH
         qSOs5+Taw0FXm67OzFB/u6K0dImEgqKVkqf11241B8k3Vip9IQWhvVA0oPfTyG11SAjJ
         4StB8gY9B/x/rmjXr2RkoiCL5uD3FxdN9qRyQo6LS+RBsXizx+AJfmcKyWuDTCVr64Fh
         0zM4dLDQQGxUpyEc2Qiod0Rk9KCaZaoxRe6PwsOX+Sm3NMsTUgxuvdWsEdaTyBKBefzC
         5nB0vQ5RV67GjWL4j1VT3t5OeE3Ml4pWIWVRjM3PMVgGZDnSa8uu7bH0Ge6akZ5yXNdi
         T2tQ==
X-Gm-Message-State: AB4q+uHnHuY04hwOOKRNJyBeLo5DGqqcTMh5GaH5tREvI5DPLNqK6mgI
	x05a6IQSiZG92VBsMzWUTh/tg+Zl3FWv04MHmtO4Tku596jJNowzIvtc
X-Gm-Gg: AZFdTZeu+rQQMKJ4tctBwLi43F5wINTof/S2iX5uK6DbgYoMAmgFQBovDk2xUejWc2u
	L/2jfGI0UsF0av0irjCcNzUCi7szmlfE5R5BGBVOb/2O4F/ZSh2pQfAA46T52k6k6Td5ecW5o95
	cW/7MuHh1CFSgAFjoEhCG93Tz6atNAc4hfoT89Tq+h3j9WJrS9/PJEdm0Xj6q2d1tj1x5nmF76+
	t2khCNrSlcxga8E6oybBUQuDKEIab90AmZxGcV9k7UTKVCpSv3HGi9YX6g5avSRB8wgQR3xX5z+
	8Ex3YRetAZ6nZZa+vlPQNB0BtIJRDL+Fl0uCzruk68u/eIh1xpjMrLPrl9eCvnPDOCQ1OdroGlN
	3eqe7bLPkAwfLBUwi/VLN/kg37NwDSxrkLidqsoHsOR2DN2XvvsLHEqQKvk9SvcHLEz38UO40Ux
	uX/Cl47/5EkU4vlpvO0yhyaoXSqKr+s/MxXS4lVfiHgab912hgtNMGhVRWesB7VZnIVkiXTyeyY
	T7E/U1yf07HM6Sx07SHWegGR8mTsX3ZTJP47d1x5pxHjtcF0wfNcvWVxDmxW2JMZahnLdkUtjkZ
	EZAVeORKlhY/ufdgavMGQ2x1/Dqe8MUCxagM2cSYe76O3KzrT5MBsnsfuZs=
X-Received: by 2002:a05:6402:2713:b0:6d2:f173:66df with SMTP id 4fb4d7f45d1cf-6d300559a48mr5507429a12.45.1798119040969;
        Thu, 24 Dec 2026 05:30:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:39 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:23 +0100
Subject: [PATCH 5/6] btrfs: test a RAID5/6 device replace with an
 unreadable source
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
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-5-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=4014;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=/w6gYMhnNbSgRVJdXLRpNKQ7Xy8wraMIGMlGar/UtHQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QN8YuAeJ0Ru/dbhC5tHeszAj9WVMxfv1pAwxTTy21J+3+FMsNX/01Dx6FCaU20W5j2Ao0HJ6v0D
 2UP5SRGMWugE=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Test that all files can be read with other devices missing after a device
replace of RAID5 and RAID6, when all reads from the data chunk of the old
device fail. The replace must also rebuild the sectors without an extent,
as P/Q still cover their old content.

This currently fails and is fixed by the following kernel patch:

  btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 tests/btrfs/376     | 99 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/376.out |  2 ++
 2 files changed, 101 insertions(+)

diff --git a/tests/btrfs/376 b/tests/btrfs/376
new file mode 100755
index 000000000000..b9f44cf21c05
--- /dev/null
+++ b/tests/btrfs/376
@@ -0,0 +1,99 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
+#
+# FS QA Test 376
+#
+# Test a device replace of RAID5/6 when the old device cannot read its data
+# chunks. All its sectors must be rebuilt, also those without an extent: P/Q
+# still cover their old content. There is no csum for them, and a failed read
+# must not stop the replace.
+#
+. ./common/preamble
+_begin_fstest auto replace raid volume eio
+
+_cleanup()
+{
+	cd /
+	_dmerror_cleanup
+	rm -r -f $tmp.*
+	_btrfs_rescan_devices
+}
+
+. ./common/filter
+. ./common/dmerror
+
+_require_dm_target error
+# checked after each workload
+_require_scratch_size_nocheck $((2 * 1024 * 1024))	# kB
+_require_btrfs_command inspect-internal dump-tree
+_require_scratch_dev_pool 5
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid5
+_require_btrfs_raid_type raid6
+_require_btrfs_fs_feature raid1c34
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace"
+
+# $1: data profile, $2: metadata profile, $3: number of devices,
+# $4...: sets of devids to lose
+workload()
+{
+	local data=$1 meta=$2 ndevs=$3
+	local i dev opts physical len
+
+	shift 3
+	_scratch_dev_pool_get $ndevs
+	_spare_dev_get
+
+	_scratch_pool_mkfs -b 2G -d $data -m $meta >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount
+	# Each file fills one data stripe of 64K.
+	for ((i = 0; i < 300; i++)); do
+		$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom 0 64K" \
+			$SCRATCH_MNT/file$i || _fail "write failed"
+	done
+	_scratch_sync
+	# Free one of the two data stripes of each full stripe.
+	for ((i = 0; i < 300; i += 2)); do
+		rm $SCRATCH_MNT/file$i
+	done
+	_scratch_sync
+	md5sum $SCRATCH_MNT/file* > $tmp.md5
+	_scratch_unmount
+
+	# All reads in the data chunk of devid 1 fail.
+	_btrfs_get_raid56_data_chunks 1 > $tmp.chunks
+	[ $(wc -l < $tmp.chunks) -eq 1 ] || _fail "expected one data chunk"
+	read -r physical len _ < $tmp.chunks
+	_dmerror_init
+	_dmerror_reset_table
+	_dmerror_mark_range_bad $((physical / 512)) $((len / 512))
+	_dmerror_load_error_table
+	$UDEV_SETTLE_PROG > /dev/null 2>&1
+	_btrfs_forget_or_module_reload
+	opts="device=$DMERROR_DEV"
+	for dev in ${SCRATCH_DEV_NAME[@]:1}; do
+		opts+=",device=$dev"
+	done
+	_dmerror_mount -o $opts || _fail "mount failed"
+
+	$BTRFS_UTIL_PROG replace start -B -f 1 $SPARE_DEV $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace failed"
+	$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT >> $seqres.full
+	_btrfs_check_files_degraded $tmp.md5 "$data" "$@"
+	_dmerror_cleanup
+	# SCRATCH_DEV is not in the filesystem any more.
+	_check_dev_fs $SPARE_DEV
+	_spare_dev_put
+	_scratch_dev_pool_put
+}
+
+workload raid5 raid1 3 "2" "3"
+workload raid6 raid1c3 4 "2 3" "2 4" "3 4"
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/376.out b/tests/btrfs/376.out
new file mode 100644
index 000000000000..d4176d911720
--- /dev/null
+++ b/tests/btrfs/376.out
@@ -0,0 +1,2 @@
+QA output created by 376
+Silence is golden

-- 
2.53.0

