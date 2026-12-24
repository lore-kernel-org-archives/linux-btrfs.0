Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119034;
	b=G/vipg02kiYH7VY3SOkR72oSr7XkAQujFFnAxCp8WRPmzc+dEK21H0NZDuGsfyV/T/Et
	 QzAI+IiOAh30xtq0HEfNjiWD5DIttB7xh+ie2EKFjTAw0f39v2uC7SBHZQFZaGcyujG1a
	 AUFNrKtN3nyGIfMzndegFVT8yb5h0KhIh64Xedvy1yWZYc4w8f5pv1EW64l+4X0qgoBKP
	 9AUYeG/8llP7oe63m1CzizpVRaehwVa0Djhz0cK3v8z/RDLCXFAB6Y2/JVaOkQTR3AqWt
	 Ck5+D3ga5RSzyp+PUqH5Lsx497mPByrR1oaMKMC8VZjdjP2NIuPoQMiFa8rwKCjE7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Wyn55OmSGVSwFeVWkjamvx1Wf500bo/f8bI18JsX3qY=;
	b=lkkcPfbhQZn43XSCsjYGb7/ZfxHdxOZqHdCYwL4o54N/8ymxMutWARpr2hDkQySlTOsX
	 N2kJtJ8QlIZRIW/F9L1RQmkbaEK7XcWcyeyTEfyTmJ+uGuq45oLwFwVwSc62mcStjBwDj
	 A0nnmVaMjFs0W6ISDLcxumiMnCUsdgm5/OQox+5Y6KZdVI5fWFhbR4fhbt8TCH7iXjQjA
	 4pVSGIVIO3BLbpnmDe/tAfd0f+vaAcWJYu+Oe9GAgE4f9vzYihBO71gexLBxYIrLGOHXg
	 1xJn63PVXXTU+EUKHY1TfD6JaH5X9MCJwvK3EEIJ3NvnhI7C3Rc4dzWfES+K3Nqwytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bl/JQl8I";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2120606A322
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2120606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bl/JQl8I
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3114040a12.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119032; x=1798723832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wyn55OmSGVSwFeVWkjamvx1Wf500bo/f8bI18JsX3qY=;
        b=Bl/JQl8InIOzM1smQJIFmPj9QIeZTRdJc0ejTowj/E/CVwWckW3KBf5tN0Y/epGo2R
         xrC0wfxYoI2WIkI6OutonbokuIQlrVC9OzCCBlKbdkg83iE7ZiK7dOcREZoZ6J50e0cI
         tovAn8iPeL+fbcOvP/dl2zWkYno9vpw51HgjLVyIWg/TkmyWrWWAr5F+v6vnPQBxW4nF
         xhf4Jw9sgpLWsJjHOVgRIDVv5TWDs5nMz5BXwVFyHt8+Ruh7nm7l8EXjwOGEcIAj9Epw
         OfZupfKa/01rzn1KzhhOLeh7i4ddxgmjrwIlNPlKW0vL7Xy51nLKwyCjuz0qm+EwX7jM
         Pb/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119032; x=1798723832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyn55OmSGVSwFeVWkjamvx1Wf500bo/f8bI18JsX3qY=;
        b=zkfWNOn5wtJd+fPjManPmZbP0D0LE6HWQroUU+zaqpvgPY/v+B0yV9cJpz/SQ2OWx2
         x4H5jDrEToSa4kU/BGgNWXZ1ATOzwR7uKgeDeMtm1jIpcZNZovBBOGVGeSac5m7lpoGj
         BPn5FJZZaeiBjlhjuO3WpMvTncgwtnyKUtW7qocXFmBBjT3CTzPSql4rH3Om1iMJYP/1
         0j49ezf4+D48+pSdhZZVeS8OlKMmv8hf6SOEDBXAr0sEsjJJoUPpsb1zFnmjr2T2nmu3
         UPRwSD/2WjDO+3NR2QHnVxSGf8PBebHiCO7tBGbrV7Hjg0nLCk+a4Eg4bbOJMKuxMO5x
         TQFQ==
X-Gm-Message-State: AB4q+uGOZMHCIVbTo17dvKZ0uMxHgIjmLxl9arrs/Vy/XqdjYn7bAEGO
	+yzkAF37u6a6fxBZdvxBfakHnnCKBvwOfJ3wSpMpXjArHnK8aMoDRAvV
X-Gm-Gg: AZFdTZcZSPomQwXdGPmdiRLlfwwsDsYZKoqP3fwLPiHk/XACDCRB+8xxo4omx/AXLVO
	d9P2SjvuHPKazb7/0CONjNrgut3QYMfUh81Pn4S5Ev6IGbnn9alnVqfWCpPxSyj7qlVGB3m/xZ9
	sEF3XHpX/G17BikDgpCO1pSf192JQt6LIDV3G0YtRFTxZFI9vK65mx7O9hDnHglF4qnaNLGKhs1
	gaiycbOssquAJz4C+/LJBVTdkRb5ePVkoyaqCZ48YSfgPJRiQsi5d+Tg7hnamBM3djQ9EFUU49b
	J3IGyA5ECLEV+ZEsa0DPSZ2zUoDCnuq3CaqZtOhJgMzDP12Vr0WVeLX0LX7oluAzbmVETCe5fAl
	o313i2mUt4f0pC/y7DF09rmONTCPXjaFmP3NzTUVOBkUFsUwTfLDPoTDZ2LTx6mcQur3QoZhS7P
	/Ug6SSp597C5FTLoz9PhbC2ENq81KaTgRxtTvOQ/lFlC+tDjlInPhzTtjfTxsyQ9Q9wP3mxBgbh
	c2+7zrb1Pqo3nMMeAXPxmnvHLcVE+SlBlyXldE/GV9HSD4FUYEJpoXsFCvuc5Jvb+XQov7GT6U3
	jTglhEGUGZjoIS8USHpUnJO1uAkNWOZ9r3MSpk5vSHLWPBFJmZ+KKRXFCAg=
X-Received: by 2002:a05:6402:4441:b0:6d2:95aa:b99 with SMTP id 4fb4d7f45d1cf-6d2fa0cd1f9mr4972029a12.0.1798119032041;
        Thu, 24 Dec 2026 05:30:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:30 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:20 +0100
Subject: [PATCH 2/6] btrfs: test RAID6 P/Q after a device replace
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
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-2-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=3559;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=fy284jaAIZ0PgiXiHuy1ixhNi8rm5tAYE9LLfPp521E=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QLs13500pHA5THIz4o8JvMQ7fBRr5q6hVl7u+1OtzCblOtU4UQ/XxR+KZnPaVOU5RS05Wb7ri04
 3BSDjHri8+gI=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Test that all files can be read with any two other devices missing after a
device replace of RAID6, when some full stripes have sectors without an
extent. P/Q still cover the old content of these sectors, so the replace
must copy them too. Test with and without a remount after the conversion to
RAID6.

This currently fails and is fixed by the following kernel patches:

  btrfs: fix full stripe length of the first new raid56 block group
  btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 tests/btrfs/373     | 84 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/373.out |  2 ++
 2 files changed, 86 insertions(+)

diff --git a/tests/btrfs/373 b/tests/btrfs/373
new file mode 100755
index 000000000000..a996494929bd
--- /dev/null
+++ b/tests/btrfs/373
@@ -0,0 +1,84 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
+#
+# FS QA Test 373
+#
+# Test that P/Q match the new device after a device replace of RAID6, also for
+# sectors that have no extent. P/Q still cover the old content of such sectors.
+# If the replace does not copy them, other files are lost when two other devices
+# fail later.
+#
+# The first RAID5/6 block group of a filesystem can have a wrong full stripe
+# length until the next mount, so test with and without a remount after the
+# conversion.
+#
+. ./common/preamble
+_begin_fstest auto replace balance raid volume
+
+_cleanup()
+{
+	cd /
+	rm -r -f $tmp.*
+	_btrfs_rescan_devices
+}
+
+. ./common/filter
+
+_require_scratch_nocheck	# checked after each workload
+_require_scratch_dev_pool 5
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid6
+_require_btrfs_fs_feature raid1c34
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: fix full stripe length of the first new raid56 block group"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace"
+
+# $1: "remount" or ""
+workload()
+{
+	local remount=$1
+	local what="converted${remount:+, $remount}"
+	local i
+
+	_scratch_pool_mkfs -d raid1 -m raid1c3 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount
+
+	# Each file fills one data stripe of 64K after the conversion.
+	for ((i = 0; i < 300; i++)); do
+		$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom 0 64K" \
+			$SCRATCH_MNT/file$i || _fail "write failed"
+	done
+	_scratch_sync
+	$BTRFS_UTIL_PROG balance start -dconvert=raid6 $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "conversion failed"
+	[ -z "$remount" ] || _scratch_cycle_mount
+
+	# Free one of the two data stripes of each full stripe.
+	for ((i = 0; i < 300; i += 2)); do
+		rm $SCRATCH_MNT/file$i
+	done
+	_scratch_sync
+	md5sum $SCRATCH_MNT/file* > $tmp.md5
+
+	$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace failed"
+	_btrfs_check_files_degraded $tmp.md5 "$what" "1 3" "1 4" "3 4"
+	_check_scratch_fs
+}
+
+_scratch_dev_pool_get 4
+_spare_dev_get
+
+workload
+workload remount
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/373.out b/tests/btrfs/373.out
new file mode 100644
index 000000000000..0384bb4cc251
--- /dev/null
+++ b/tests/btrfs/373.out
@@ -0,0 +1,2 @@
+QA output created by 373
+Silence is golden

-- 
2.53.0

