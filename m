Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021199;
	b=X65LxCWsuIqMpjKIySPjop3hV+BnTqpP3NDmyOn7bRO21vP7BUJ75IOJ1ZK1elOzxteD
	 ap1krK7J+6TfjnpOhKzSWApTr5x9hrL6uC4R35fv/OzbJGYF24jrL2XSrIHPfBo8SaWlb
	 RztSmrP2L0zYiJ+VrC1Jif1NFfQMt8HZU8BnfMxSojGeafTBOOCUqzi3lTApZzKo++ukj
	 gkzlbZ+9FUNEa65Ls6Z++4kuuG1WUQlF84iyPgkp6YeYXnFt4M8KMiRTpPqDL47hr+c17
	 0lpuQv6WrKPFBLjjBIPisadRoDNZRlmX/SHUixM0q8V4InNQMo+FQOuPMvOyGI4Gmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m4IiHZudwJOhoWu9Pzq7NF3wq3yKjiXxlC546bWaFH0=;
	b=JqVs9Qn2aew7vla054FxAR/JjlIOu9e6mYLq6yRI1IELRZAexRiZUJR/UlOJiJ7WW3nd
	 77SWdcnV1NxPA9gI966/eoZKjayGaRfuwUUwV/MRq1INyAuPbpxDzG7o8z8WWC/6wd1Lp
	 xaBlF5XLXpfcBK2ccbHk5w5AlOuGwgWew2VqketSwhVGr16hIIvXu/l3v1uGJd2wM0WXu
	 JoFuuCO5p4uf+82ObwpLTFHvfQ6C1F6rTV+ikGSOKbXnCJx+AaUd/gM833ONXudCZuPDk
	 x7QqJuLfGdofUPtJPEfVhiC2UT8Gy6xZAHbQlnuuTXcymPF2ZAiFvNd4RxcXdQu+Nbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VutEAEDB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95489606A333
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 10:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95489606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VutEAEDB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so13731215e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 02:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021197; x=1798625997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m4IiHZudwJOhoWu9Pzq7NF3wq3yKjiXxlC546bWaFH0=;
        b=VutEAEDBS0mZxDR00/ja9CHlE8njAfQpQFTmJ6nIna0wBD/bnmG5aOFh3MPPiBlL4Q
         33/bxMkJ8RQTfwVbSKc/mnCy5jysuOm2hr/AXvOSLD6liMsvfygoafyt3txW9wWD6jyZ
         d0FI8MRNDIJ98NdvmeUivYjZDvw9tt2dZ5qzcTc6LH+NrR1/a7xf9+QTVFEaQypqfO41
         7ws+f4tQpiueFvRXjsAGg/ihmi8+uAsKnXrTegXzbbFPWyh5k/fJBUJcSHm5DIVN0nbo
         QINbd9O8HBChS3u8cX6pxLmckHkPQ9mv6lGI5AS56kYtOuLLrv3k/I5JE23PIuWZrXaS
         XRiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021197; x=1798625997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4IiHZudwJOhoWu9Pzq7NF3wq3yKjiXxlC546bWaFH0=;
        b=QULi/jqzTIzf6CDMSSO1AW3wb7/hkwBUTlS1zHJX3JVdZsJI2K6MnHZsP02rm103C2
         i/sdDiaZr6Ho79kKBLB6FAeRPWbfGOUd9p6/hrIfqrhSdX9tOLXNireYcrd9OUhQzg05
         XPAjRt5i8AiE9Q4l5V75ZBWYmZxfQudE4q33MCC4EO0Z10lzXljMF60W89+ndQAS5CCj
         R7Ln5xPUCKEz+tUnneHUTk3qzoK08dPH0wx5rorcRfZCA/cERVJxgsBaRqs7W3VKDd4Z
         fLBHRuVcSf18e46zcA1Bv/GXYz6oJeyf1YVrPPM26nEdYsHHnnG0tUvxDsgEhO7NOouZ
         pi7w==
X-Gm-Message-State: AB4q+uGfPnEG+ioPwig3ev3szaQN9Afo6EX6pNFuPmTuFTfBYVDm7LNl
	tvHj/0RSXZ+mipk8qyfzfFjFEsxF56tnnj6M9qM1mv2iyubmvwZJxCoQ
X-Gm-Gg: AZFdTZdPieUyzJd5BVjC+E8QmA0YIu3ZW8Z6VLiKBzvhnCu6FHMWk699n1GBpLcQs6Y
	tDjCthl82k7Nd9IzY+K9rRRe1Vn30mhNe+vV0kU4aVIddzwnYW86LlAFCIbEKf4kBKg+RBaquha
	tyzOQsBaow56mSEP0BccL9sdIVE9CVgpVBORw67zrT5H7QMABb3QQwh7/gu+We+R6bE48fpfOYx
	8a+9rKCYI+KFlHK/+rYivZ8dnn3oQGPxce6pLa8UwmbmUJSEtFukchlMmTPB7YIkofeU3CU3nt7
	pBqzbWRNUYIDzO8RThNb/+11JBkd/TmovyPM6IHzXoVAlWFY0YHq54nk7n03LiAtwqRVSQbqteh
	+l9vFNnP+/inIBR9rKj6+lgc7k4KbEYbRRMFuk6lzRM35e8R4CyNQcA5/nE9eP58LA8Fg7OZyJD
	RL228Fn9aSSBxEOPopBRiVelzFWSwmt7rMMcEnnI175Pm9Zx4FvxoC/dCGTOnIq6cds7skqaBKq
	+7UMoDamI1XK1uWkAohfWJlhA9DSll28pKB1qpsa+LLsCD8MuIDHV+pdMDCQWZG0sxzyKKuF1/J
	pg6ZDL11RCV+tCXk5QmuQhp5iVGvI0Wp+sdldst+PBmXqeZ0FLoJKPuYaOFBIiVp+mSsqHgC7Ff
	7/IDmsTIUgh/c4irPQCsj2axmgvMcyyzx0ec1JqCktA==
X-Received: by 2002:a05:600c:4998:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bdccf5603amr87236215e9.8.1798021196730;
        Wed, 23 Dec 2026 02:19:56 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm31063289f8f.56.2026.12.23.02.19.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:19:56 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2] btrfs: test replacing two missing devices of a RAID6
Date: Wed, 23 Dec 2026 11:19:55 +0100
Message-ID: <20261223110000.365003-1-caberliner@gmail.com>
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
Changelog:
v2:
- Replace the awk script by a simple grep like in btrfs/237, and compare all
  data chunks

v1: https://lore.kernel.org/fstests/20261223090000.365001-1-caberliner@gmail.com/

 tests/btrfs/365     | 86 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/365.out |  2 ++
 2 files changed, 88 insertions(+)
 create mode 100755 tests/btrfs/365
 create mode 100644 tests/btrfs/365.out

diff --git a/tests/btrfs/365 b/tests/btrfs/365
new file mode 100755
index 00000000..c5912891
--- /dev/null
+++ b/tests/btrfs/365
@@ -0,0 +1,86 @@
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
+# Print the physical offsets of all data chunks on devid $1.
+get_data_physical()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
+		grep -A 10 "type DATA|RAID6" | \
+		grep -Eo "devid $1 offset [[:digit:]]+" | cut -d ' ' -f 4
+}
+
+# $1, $2: devids of the missing devices, in the order they are replaced
+workload()
+{
+	local physical
+
+	echo "=== Replace devid $1, then devid $2 ===" >> $seqres.full
+	_scratch_pool_mkfs -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount -o nodatasum
+	$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 64M" \
+		$SCRATCH_MNT/data >> $seqres.full
+	sync
+	md5sum $SCRATCH_MNT/data > $tmp.md5
+	_scratch_unmount
+
+	# The two devices can only be mixed up if the data chunk has the same
+	# physical offset on both of them.
+	physical=$(get_data_physical 2)
+	[ -n "$physical" ] || _fail "no data chunk found"
+	[ "$physical" == "$(get_data_physical 3)" ] || \
+		_notrun "data chunk has different offsets on devid 2 and 3"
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

