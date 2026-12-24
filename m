Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113283;
	b=0bcc4o725E2kZhbsXkzTE6ffQNQOxleg8ZSzeCTSZGjNp+BkSkOs08/QEp5AnRUcQZiw
	 U9Nzuz2fbpe6ceNltvON+bLsztp6QBFgfWFiyCPUXgnb39WXoBxN0HfZ+4hNgepAQIrTA
	 dZce3GBgOXqChu+5dI5g982/DPBKZZtbneGIGj/oGqZ5l3spy5JO4SLKVAPYXCZOw44Xj
	 UhSjKFIH/79nolrUJlyhiS6vOVrTyssMOF3jffvhxZvF/4ddRnU6IuiheogfjH2Q3gmYw
	 ApmTDS991xb00Uqjs/KN9PZGtHRuk0mL4T60wjvo/AhwwlvOUHTeK7qvPtMAungl8QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lAOs2fmI4U+/PDOYNM6L2Gl1P4QtSdbA9O4nJe1xYHQ=;
	b=oe+AoJ7jmH2llNhGkLPTy4+KlFrLDE3XB1RdD+d6kDO22/hLnwwSwHqJrxAZAVHHZ5m0
	 4TNMOsg3PbB8gDmksQF9qkvWdRdXCCAwixCL4GImMxkTEqXDSSCz5WNN8w7jKKJmA24Fy
	 v20SfKFRDxG4TlZjLs+dGH5L55INcFpKYFvr6Lt9accLzGhXqwW3+QKD2xuvblBao0KCK
	 ZUCko3iHwcr587381kboNToFwAkrJ3nkb9xw4fETzCN1y4Zs3GJl2AzlVxlVsLACN3dhT
	 yNRLvOUFhWsJWwyCDd74mxc/BIYiTLynPE0mEnn00B9yYMOxV3e8XatKyWzaB37FEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn+8VH26;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5645606A336
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 11:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5645606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn+8VH26
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so22769195e9.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 03:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113281; x=1798718081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAOs2fmI4U+/PDOYNM6L2Gl1P4QtSdbA9O4nJe1xYHQ=;
        b=Bn+8VH26E2sPsRkcQR0u6lHfLl6biEzf8iPu3hEZUd+CvSBnvsA1is3P5MyTeZscWY
         RjN2A7d54IcPq/ehyDQ0etC8f1IpWIxfD3fDFPLfuzAXXfeyybZR2vHdBk3tjIaCAl64
         g/2Ok1eZPokcmuKRChbWy3YBDSaoTuMZS3LkSrGxGL78AL3f4+VHXDmKq7+wuD9p9HBm
         7/I06T+NqOcYPuahWFgIUdAYgZFVq5i+GzeAGrmeoGc9A/ElL2NDC85vW81gVN1Q1Vsm
         J/KAOB2MmQk0H+9HxdKy43fLCG/gEMravS8dcbJxvZs9dqFcHbXSfufkLGbaucI09dtE
         SRyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113281; x=1798718081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAOs2fmI4U+/PDOYNM6L2Gl1P4QtSdbA9O4nJe1xYHQ=;
        b=NZnReg0VXtnaiukR4drb74SV+SRBhWxhNC+fVUtubyDXMXiFPiFvnfbapIeXgYLM+h
         f9zRHnqmyawfWrxdlCuSRE/qjYVvRFsPLqj9PQOd/wEA3XFNRUfaWYSGH3qySt/gtuwN
         770cKPJavNRYaTjN+aq98gwQJP20tb3uFWvgFo9gCzNz2WJwm36IMIQOfJ+aE+pgGmQB
         1/pkRunfR8DZ1Fn7MHo/unNpCJLJc7KmKM9bduyk0HMKqLgoMxCt5qj9R9WrqXYRWzJb
         fJf+3aC4qh/2JpNN1zhf0U2Z4E0e+oihnM7enh1ACgTLLfn/DPxsNGBGrtud+DmxFCDF
         tgjg==
X-Gm-Message-State: AB4q+uFM0wymFZX5zl8YaPwQSq54IZkOioaH48swGd/0qWh0O/K7itj+
	VkwilBKH+SxCAms4V255Z9hL1gz7IJrBCl8+mVByFFkTXEOE2O8xeUro
X-Gm-Gg: AZFdTZc/wO1zWg38K7XrAb+VJVH+l1mApFBFIkTI8ygkhTNMnnWwcwr6h8v6ZTkh72e
	l4F3SetSl4kxIdAbVOQc6+BqfOCwgjxRXv9EWajuEso+Q9FGocSuFGOe2jNy7CcnBxuIaF1Lztg
	aZiyTMngvhu+IcsRFV5Z+tLO4nfL8s9CuCi2T9JaIzh0YGnwaqhJIzjylxThAhD0O3VQ+e6Vg1t
	t3/StD/7Hnrr9ZR16gc0iKIZPq1bv+LGGCnGJ8iyCyDiKnQIns+SlBypsOFHOv8iAJG/Q85telH
	s1gs6S2XcRTEqXdRzl31OoCN96Q3rEiIcLef/5BXUV70dOz4bo3yFj03INdiYQM4ZKjK+RcWvjU
	JvhLy18QgaK+xashkzzwzfxmDPtsuDrwYJGpp2eEXVXbB1t2DCHxBbApvKRW/ybzrILO9Q/v/MD
	gzqp9B6Q+wa2G2G0uB42LM1KeAD24CLTxp/lZDH6VqxAN85Qx0xP0/d19Mf5Fu+khH0XZ2J4+0M
	HLmjn0CTMdbHW8diebwXgH2CwVxIO3885PfCQKfMxhuoUWmNLLqeSOxydaTfrVifAnVLju5858n
	vKGXK5MemBCLLNGBAAdWFIsy5ENvcc0uV1GzudxORBZbZOJgYLG23yVykTyTamrznzfkfXXoVjM
	UF05Zq61tAuX3JoSWR/rcrNSE0gr6Ntd5Qnm7eBSlUA==
X-Received: by 2002:a05:600c:c107:b0:4bd:c0ee:2035 with SMTP id 5b1f17b1804b1-4bdcf8bdd54mr118716145e9.30.1798113281127;
        Thu, 24 Dec 2026 03:54:41 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm34255250f8f.21.2026.12.24.03.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:40 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH fstests 1/2] btrfs: test that RAID5 parity matches the new device after a replace
Date: Thu, 24 Dec 2026 12:54:37 +0100
Message-ID: <20261224115438.876450-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224115438.876450-1-caberliner@gmail.com>
References: <20261224115438.876450-1-caberliner@gmail.com>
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

Write 64K files to a RAID5, delete every second one, and replace a device.
Then read all files with each device missing once.

The parity still covers the deleted data. But on an unfixed kernel the
replace does not copy it, as there is no extent any more. So the parity does
not match the new device, and the live data in the same full stripe is
rebuilt wrong when another device is missing.

Do this for a RAID5 made by mkfs, and for one that was just converted from
RAID1. In the second case the full stripe length of the first RAID5 block
group is wrong until the next mount, so a fix can miss it.

The first case is fixed by the following kernel patch [1]. The second one also
needs the change in my reply to it [2].

  btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

[1] https://lore.kernel.org/linux-btrfs/20261223-btrfs-raid56-replace-parity-v2-4-d994f401eff9@gmail.com/
[2] https://lore.kernel.org/linux-btrfs/20261224082522.400128-1-caberliner@gmail.com/

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/371     | 91 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/371.out |  3 ++
 2 files changed, 94 insertions(+)
 create mode 100755 tests/btrfs/371
 create mode 100644 tests/btrfs/371.out

diff --git a/tests/btrfs/371 b/tests/btrfs/371
new file mode 100755
index 00000000..a1bad239
--- /dev/null
+++ b/tests/btrfs/371
@@ -0,0 +1,91 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 371
+#
+# Replace a device of a RAID5 after half of each full stripe was deleted. The
+# parity still covers the deleted data, so it has to match the new device too.
+# If not, files are lost when another device is missing later.
+#
+. ./common/preamble
+_begin_fstest auto quick raid replace balance
+
+_cleanup()
+{
+	cd /
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid5
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace"
+
+# $1: data profile for mkfs, converted to raid5 if it is a different one
+run_test()
+{
+	local profile=$1
+	local devs
+	local i
+
+	_scratch_pool_mkfs -d $profile -m raid1 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount
+
+	# Each file fills one data stripe of 64K.
+	for ((i = 0; i < 300; i++)); do
+		head -c 64k /dev/urandom > $SCRATCH_MNT/file$i
+	done
+	sync
+
+	# Do not mount again after this, to test the new block groups as they are.
+	if [ $profile != raid5 ]; then
+		_btrfs balance start -f -dconvert=raid5 $SCRATCH_MNT
+	fi
+
+	# Delete every second file, that is one of the two data stripes in each
+	# full stripe.
+	for ((i = 0; i < 300; i += 2)); do
+		rm $SCRATCH_MNT/file$i
+	done
+	sync
+	(cd $SCRATCH_MNT; md5sum file*) > $tmp.md5
+
+	_btrfs replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT
+	_scratch_unmount
+	# Or udev can scan the devices again after the forget below.
+	$UDEV_SETTLE_PROG >/dev/null 2>&1
+
+	# Read all files with each device missing once.
+	devs=(${SCRATCH_DEV_POOL})
+	devs[1]=$SPARE_DEV
+	for i in 0 1 2; do
+		_btrfs_forget_or_module_reload
+		_mount -o ro,degraded,device=${devs[(i + 1) % 3]} \
+			${devs[(i + 2) % 3]} $SCRATCH_MNT || _fail "mount failed"
+		echo "$profile, devid $((i + 1)) missing:" >> $seqres.full
+		(cd $SCRATCH_MNT; md5sum -c --quiet $tmp.md5) >> $seqres.full 2>&1 || \
+			echo "$profile: files lost with devid $((i + 1)) missing"
+		_scratch_unmount
+	done
+}
+
+_scratch_dev_pool_get 3
+_spare_dev_get
+
+echo "Created as raid5"
+run_test raid5
+echo "Converted from raid1"
+run_test raid1
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+_exit 0
diff --git a/tests/btrfs/371.out b/tests/btrfs/371.out
new file mode 100644
index 00000000..dc52ad3b
--- /dev/null
+++ b/tests/btrfs/371.out
@@ -0,0 +1,3 @@
+QA output created by 371
+Created as raid5
+Converted from raid1
-- 
2.98.0

