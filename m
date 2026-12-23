Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016971;
	b=vKLcPeKlGzmbC8C02OeLj7v6hPE7RE+4N3NPsW5wV57N1NvNQBOcjVZVE93HfEcO5AwX
	 QdFj7Rypb/w92eHmuTRvf1dLovw4ZTaiWwOKGmperxwLL5MAEO0idZsWCetxPf6RUm9ok
	 sBsjgYmfgc0wDABgKG9iJjxRlCXMhS/u75ZUdYGn9sO+1ScdtRwCLXiafeQhs5SViSF/Z
	 fVjq/sYMFZln9qUIW2Cn9XwoK6rl8ge+/G+EZ+O8E+Lcll81t6CbP2olNHb3JEiU7UHUM
	 0YlJ8woRHTGZvGQ9+SkXUxBoQxwUwi6QUyxCN8D07NZ3lXUwY52QPr3TlVvvLhfOjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W415vJ54yYDmsctJ3jiptqxq22THRZMhUB+INzQ0JAc=;
	b=mwM5v7d4Rk/veTp9B4WAeOkYZxeHqz9NDYjp7w9d2JrK29syTuVqy9mDSoCOtd/Zs8ko
	 Gzv/Rn/9Td0CblczxMza/ZwCvFYPWpYvwg5V1vmgLZyeA6uryEhK7UHlus/pAeMSd87JR
	 Nrzf0KfYZSJPnA2IQff34fs11JUUfsPHJdj6zxm0vCui7CZJmRZF1gXQpnseQ/2x2etaH
	 UbQWbkQdX6GsdcBAIIpN7dany1uCaVtl7sc/n/+j7LXXJyEMSBFw1wFbWszdeDhJykoG8
	 HgNim2W+TkjcHuAvN8X4BvEOtkqp3trNACq4BPaSTn8iwUs6kQqHV0f+jwqBSc4OTKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/TbhEo6";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEB7606A333
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CEB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/TbhEo6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14775315e9.2
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 01:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016969; x=1798621769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W415vJ54yYDmsctJ3jiptqxq22THRZMhUB+INzQ0JAc=;
        b=G/TbhEo6hAi4lZc6OrXMGDIn+GwZZFU/jqOzyGBmo5eM3FeYd2N7jXe1dDneZNfOD8
         wNmizVtVvWIIWLrm6iw5MqaUctQC3OC5Xd7BuxqgtqaCXBU23czEEgJnuEesNdtWxZ2P
         /GMidXcguwCIwNGQDlAShWhBM+jBd2mp1pwJedseIQ3//4JqOvtjDMrFLcNc4qRYSpt/
         3GcMN3bG4wFmSFkookOT4hU70+5W6fD5gvT/BzIxLg0envOchs8NkvNzrb5DC73Naww5
         qTdXfkFtgH12/gtsO87xH9mrtd/VMt6ErLqEpCyYg7PMZs5k+oB7zlZR/0Yixi/D+KwA
         IZCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016969; x=1798621769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W415vJ54yYDmsctJ3jiptqxq22THRZMhUB+INzQ0JAc=;
        b=KuUut2Sf7WI+9dTEmTRGccW5tN3eUDuYHO/Th8C/0MLnuz/3CZhAZmZthtq8FDr4DD
         Joog1YwlCVAWoOCrYr9Q4IRPaYitc8Y9gIPHgdd1U1WG2ZhGl3yCX1tf24/J86laAnTt
         LHPdPc5pIbHYZTZxwXMq7JzG9+T76/xbMtKwCmje32JqjVVmX8b2fIfsRdowRR+a6jcA
         6QJlpNKxKOZvUjjVsp72W8OXtGKDXkvwEm1a1QAZLquKOm3tID2Is8OWTNZW0XlJGH3+
         RHPuWGxGxYlwqfFc1pRE/gbsJQM4BjF1s/03cqURs75I0I8jwF4lGwwvfwvqMZggrRn9
         h3tg==
X-Gm-Message-State: AB4q+uGwCuSTssxxJ4ZEoKaeUzLcwdIBBvX87QsMevWkNtt+JrV0pIOi
	tbKLeGQSr04Bmm0Dd9qB6QpB2Lue3v5VZOxJxiJiuiqY2K08Dt1qulVD
X-Gm-Gg: AZFdTZf0qB41NbUo4QxhXmxVJoxsLB54vtDKAxnGbeK76yXAQ06oHJocJR0DVV89wNi
	yCfTuI/YD30DdRb47k9P4HSalnIYDAoskkVQJ109Gpw6G3NnWo89VbdhAAvS+JzlV2RCtBDeyKA
	BZRWB1i2iDOufy+/KFhQw6tchTEHVUQkTg8OTGSqiRWlzTaxMuRJ5eL7+6Kxuf5U84A0GC9woPY
	RqYSR91spPfjEqYA9F3qL5x0ndyTZVmr+x+8t+pF2rj/yRuyOapqhvOgSG45WX++fKIoS7s/ZfJ
	CWV5Nz/IDsN5+NNG3z6idJsRf81X9rxL+ndZPXKSQVfSRPWXCAr4J0wUjxjieVwIL7FDkGiMzjq
	UX38NBwCjGQ+aJHDHqi7DT6QtDx7NMqMhUZQp9LvhXymWrIpxzjOn1tEMTSRnlGJX/JiLBQ9jFL
	Cl7t1wMpTqyG8Cc63f4kYWFWsakdZRkcdE68x5sDSzxkOLUVyQd98OQKaq/xXinuKYAb/xN+0IU
	qjZmEcTw17IiJFdNWvFWFO1siaverFk0TCmcCn2DJndqRMrlqWv9mJNi9PT0Xbi9YvobdV3pcE6
	Ln+x2+AtHWYmXjIevGBzVZsP7zPwZ6CIAyS7qYVWzZPtbszGUjxen/T80LxS8Av3jocveBjI0vO
	l7Mfm6wxK1uFUjbgTySYptxDjiOUoxVFXJFK3mydPGw==
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr90737445e9.26.1798016968950;
        Wed, 23 Dec 2026 01:09:28 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm249824805e9.0.2026.12.23.01.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:09:28 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test replacing two missing devices of a RAID6
Date: Wed, 23 Dec 2026 10:09:27 +0100
Message-ID: <20261223090000.365001-1-caberliner@gmail.com>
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

Remove two devices of a RAID6 with NODATASUM data, replace them one after
the other and verify the data.

On an unfixed kernel the first replace also writes the content of the other
missing device to the target. This is fixed by the following kernel patch:

  btrfs: scrub: do not mix up missing devices during replace

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/365     | 92 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/365.out |  2 +
 2 files changed, 94 insertions(+)
 create mode 100755 tests/btrfs/365
 create mode 100644 tests/btrfs/365.out

diff --git a/tests/btrfs/365 b/tests/btrfs/365
new file mode 100755
index 00000000..201edb45
--- /dev/null
+++ b/tests/btrfs/365
@@ -0,0 +1,92 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 365
+#
+# Test replacing two missing devices of a RAID6 one after the other. Make sure
+# that the content of one missing device is not written to the replacement of
+# the other one. Use NODATASUM data, as data with checksums would be repaired
+# when it is read.
+#
+# With CONFIG_BTRFS_ASSERT a kernel without the fix crashes.
+#
+. ./common/preamble
+_begin_fstest auto quick replace raid volume
+
+. ./common/filter
+
+_require_scratch_nocheck	# checked after each order
+_require_scratch_dev_pool 6
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid6
+_require_fs_sysfs_feature_attr raid1c34
+_require_btrfs_command inspect-internal dump-tree
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: do not mix up missing devices during replace"
+
+devs=( $SCRATCH_DEV_POOL )
+_scratch_dev_pool_get 4
+
+# The two devices can only be mixed up in a chunk that has the same physical
+# offset on both of them. Check the chunk that contains the logical address $1.
+check_data_chunk()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
+		tee -a $seqres.full | $AWK_PROG -v logical=$1 '
+		/CHUNK_ITEM/	{
+			start = $0
+			sub(/.*CHUNK_ITEM /, "", start)
+			use = (start + 0 <= logical + 0)
+			if (use)
+				split("", off)
+		}
+		use && $1 == "stripe" && $3 == "devid" { off[$4] = $6 }
+		END		{ exit !(off[2] != "" && off[2] == off[3]) }'
+}
+
+# $1, $2: devids of the missing devices, in the order they are replaced
+workload()
+{
+	local logical
+
+	echo "=== Replace devid $1, then devid $2 ===" >> $seqres.full
+	_scratch_pool_mkfs -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount -o nodatasum
+	$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 64M" \
+		$SCRATCH_MNT/data >> $seqres.full
+	sync
+	md5sum $SCRATCH_MNT/data > $tmp.md5
+	logical=$(_btrfs_get_first_logical $SCRATCH_MNT/data)
+	_scratch_unmount
+
+	check_data_chunk $logical || \
+		_notrun "no data chunk with the same offset on both devices"
+
+	$WIPEFS_PROG -a ${devs[1]} ${devs[2]} >> $seqres.full 2>&1 || \
+		_fail "wipefs failed"
+	_scratch_mount -o degraded,nodatasum
+
+	$BTRFS_UTIL_PROG replace start -B -f $1 ${devs[4]} $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace of devid $1 failed"
+	$BTRFS_UTIL_PROG replace start -B -f $2 ${devs[5]} $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace of devid $2 failed"
+
+	echo 3 > /proc/sys/vm/drop_caches
+	md5sum -c --quiet $tmp.md5 || _fail "wrong data after replacing devid $1 and $2"
+	_scratch_unmount
+	_check_scratch_fs
+}
+
+# Only one of these orders hits the problem, it depends on the order of the
+# stripes in the chunk.
+workload 2 3
+workload 3 2
+
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
new file mode 100644
index 00000000..70cc2c64
--- /dev/null
+++ b/tests/btrfs/365.out
@@ -0,0 +1,2 @@
+QA output created by 365
+Silence is golden
-- 
2.98.0

