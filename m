Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357279;
	b=bBORBHvLmkwNWOPADKNz73YMFkeKRLBGexwiWEQSQTn5IpZwZsl+rqC0Ue8naOzYaIB8
	 XT+BQJx0jYqlQi11X7ScVurJ7sIom+CbKspXtVvpYDGKSl5MGLbEBgTEPTtAODQNm1ecH
	 p6ZhvZyXcFbfhVmxJFtpLFkH/TyIjPksMb9/OAofRkw4ooQT0do0VWqWzjd2vBIxKpFdH
	 wChQ+ncaSZ1CR8jZaxg2J7lz4boGmyM6eZXQJWmFViLtzsxbG+Oeke1Hxd7wt2QCwAob1
	 iX0lkn4QPKFaVWNfmWoGSGBztkO0B4k5kfsHYd8v8gFz1B7G16gKaqcoWje9arCAI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dUpV2sNNHbAzaez/QoO3XNCFga5iwrl2Odw+VANNjLA=;
	b=V5ISJSm7hSl5z7Y8x3Qb5t4x/pkSipkU1C145WxG+fKGQ7TDBfLpKYoZgn11pfa9uNqx
	 CEcYqylUyTCkXRoz+o4H7UlwbfCqT1t79J1nYe+azJYEJaz0Ol0BrRndeKf11NQ1OcqDM
	 a+KQyvfKnZz/9aeCnXAREIN1D2AX28Dv7hjQNorVXD4g48VykPNxn+SpbBJRLasFbNwEe
	 me6myVeUl5KE7hwwE/svNJx6kZGMKoeFj8leyqnrNBx7C6sYI/9uhyqvbkMWHcXNJjghV
	 D1+yrbgAOxlzgCF6xu0s0j7EJjbA2Ms6k/M9ZO/h73t3ze9fKoibNiZzk5H0zEvewVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PdFQPn2/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D192A606A327
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 07:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D192A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdFQPn2/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so30641195e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 23:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357277; x=1798962077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUpV2sNNHbAzaez/QoO3XNCFga5iwrl2Odw+VANNjLA=;
        b=PdFQPn2/S9VlPJbSTRj5QKUxgD639TkmtcSGhILJFEo0hx5uD6E4s2tJRlbN4tDE7M
         IWDMfqaY695oAsAWHr4IL2Xvo9Fojy1jgxrL18lYzbf7dMD8qj2D67GKyGMombW2vkyf
         WCWTkeKd8aotqDlX/mQCszx9WHDLI5lrmEKb9H/4Ko9YsZG7R+Nz65wD1RZ6olkUtEW7
         sujtqDFNg24wGZYnb6zWq0w6gEsKgtnmkrxQRdo9wPAj57to1t4BnHBAns6N6HO0okBe
         L67wh+31OLNZO2c62fs3/7vIr0QR3gA9lAbkD7w/8h9d/geHd3qPtevO8XUmuNgfQq79
         Qs5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357277; x=1798962077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUpV2sNNHbAzaez/QoO3XNCFga5iwrl2Odw+VANNjLA=;
        b=abMCGayZEkLBpqmjXbjKYtn5KqRY9sA6kwARrwLREhWF02qxJhCUjHMlpI73Yyt8wb
         JshQAonqUdnChAEk/QOZUXt2TenyYd+udrpywFK5/BjJ21fQAD0zwrmrp+FwTogNcs53
         5b+N8LxGJy/DYUhAcjySm8BDorvdsPEbkXiBmAjzz+pKOrSFjQqxbiZ7XSjnWYoUPy7k
         w9YXfobJwssTV38zgesLcp9fEYNmyOqi1niRjj37FiwaIYeWG6qqCiG4ZjnFFsG3ZQDN
         iT50o6l5dx6WlZ/eOkZ0OmHmAxYjMyAJ8dwMJuvmcMbsuuThu3HCxkaJ6tmd7AiOzEru
         T2Cw==
X-Gm-Message-State: AB4q+uHJB8E5lbGnwkYL77qqNez5bbvUNLICK+V4bLoqD+jU7VmnPHfN
	8NHgbeeUC0M9L42Avj66CiD5cO4NjV2XJK/74uO+gq0eutBen4zedxnM
X-Gm-Gg: AZFdTZcIrfjkNQpamnknaTUAFme8hLQh2kzA+MllbmafddXBVHKLwp7XXL3SF/RbyG8
	l5HQEPUEesFwqI+74dCUdPGutkQlI9XoTY4+kpw02LRepf/UiNwQXJy03VwpUCfEJTqW6eEfUsT
	gv1q0x1zenD96Wsd59xORVFCIszvFjtvRYEwAQmcL+Tj9hnwXq3vLocB89FWdCZEB7WeAglAbRt
	yoQTDLXtQPp6t6VYn9FV+eproy/Ikg2pRI5mdEVEplkUY7AMJPfJk+QR9WhyHAbnXDLtGLzrRtp
	iRfMDesMVe9c9M+dg6ilMEaJXXiLBn7vgIwYl/dbJ3ZrQoT0FvcAnPwqESL3bI5FdC+Nai8j9Uq
	/8VqT2SxxxQhswp/ibw7gc895jFPHLtbE0CvEcb94wvrCyIHZgyqefQNEjltqrgkTxN7bXXCGEx
	r8gn57pK3f4ymKkdm4reDz652Z3I7tDaAu32moL1i2cAECYwUC2oST/QhhxnkjiylXcssarfIOa
	JO0e9m4zgN1+CJZsZkS+qJLEy/QRHlrkCbJkjoCaximoXq8Hh4FSmtkcnWCpxVL0m1McX5ktWD1
	+eAssldArPhTxorznWPS7x4ZSxxQTcUBrbLCRyeXJato1syHDrJEEaehBcbhO2ok4hCSkWH5lku
	7szKns3wqgOezOlr6lcDgmGgI55ETey47jcUBPVLNbw==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr279573985e9.2.1798357277141;
        Sat, 26 Dec 2026 23:41:17 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm492272915e9.2.2026.12.26.23.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:41:16 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test the available space after a missing device was replaced
Date: Sun, 27 Dec 2026 08:41:15 +0100
Message-ID: <20261227074115.245350-1-caberliner@gmail.com>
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
 tests/btrfs/405     | 83 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/405.out |  2 ++
 2 files changed, 85 insertions(+)
 create mode 100755 tests/btrfs/405
 create mode 100644 tests/btrfs/405.out

diff --git a/tests/btrfs/405 b/tests/btrfs/405
new file mode 100755
index 00000000..bf60958c
--- /dev/null
+++ b/tests/btrfs/405
@@ -0,0 +1,83 @@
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
+_cleanup()
+{
+	cd /
+	_scratch_unmount &> /dev/null
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_scratch_size $((3 * 1024 * 1024))
+_require_non_zoned_device "$SCRATCH_DEV"	# the test needs a size of 300M
+_require_btrfs_forget_or_module_loadable
+_require_command "$WIPEFS_PROG" wipefs
+_require_xfs_io_command "falloc"
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: update available space after replacing a missing device"
+
+_scratch_dev_pool_get 4
+devs=( $SCRATCH_DEV_POOL )
+
+# Create a RAID1, lose its third device and replace it.
+# The system chunk is on the first two devices. The first one stays small, so
+# there is not much space for RAID1 chunks while the third one is missing.
+# $1: "fill" to use all of that space before the replace
+replace_missing()
+{
+	# The layout depends on these options, so ignore MKFS_OPTIONS.
+	$MKFS_BTRFS_PROG -f -b 300M -d raid1 -m raid1 ${devs[0]} ${devs[1]} \
+		>> $seqres.full 2>&1 || _fail "mkfs failed"
+	_scratch_mount
+	_btrfs filesystem resize 2:max $SCRATCH_MNT
+	_btrfs device add -f ${devs[2]} $SCRATCH_MNT
+	_scratch_unmount
+
+	$WIPEFS_PROG -a ${devs[2]} >> $seqres.full
+	_btrfs_forget_or_module_reload
+	_btrfs device scan ${devs[1]}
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

