Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186552;
	b=Xdz+3hsCOiXrMDBWBZLoKQLVzgEujSYyOQ40PujiuEHN3FI5Q6HGl9tUqz/iB/GRsq30
	 p77ACBeIvEqf1cbRvO3dGzasnE7kFl04J7cobHNm6Sr4Vy8Qw9TqUAoTqvg6ExwPr3uBc
	 U2k+vuGnxe3uNzzhJ9xisdOmQYEZilfIPOXF+GteG/PcMdjqqBx+W7awQ+ZVt5GEfbw6F
	 o7r4HdTXDxmZ+2oRP3o2rVsxeutGvZZrdOwn3KzYJBP8hp1SuLZcVu2ZNuuR6X+4tGbPK
	 aZUilgx/EE5Zc+2NqSKscZbYLUlr208sYCt20GE7oXZISPZFJ3PLH84u8nCkWdJcB5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hLLl8SciicSfN9HV9vhwRfEuSrrMB4ia4kkCPbNoRSk=;
	b=MCR3XKu05MGirMT7c+Q82uqeBHd2SP2xEHGqI2EnsH2AUA1/v/3wkVHlq3fUvHdZWK3y
	 2eBH4MSe0f6/K8jpwoU3PI7K9mI5EM6k/BRhN2eejQl4vbAZXRXrozo8vvUgc4ayxSqie
	 bVIO/nuMXL8zyWFW6ehgO7ZsRXfEEkwrJvZAVTwhKwvVGZv5BQHqmJGD/C3WXNjkGmBad
	 kmE9RgwROkgc3ibcEaVA+ijHzmdWU4htqVPV6W4xJkqpkF3GYt+8YHObcBGO89Wb+w1Ku
	 jgCc9ciGgC96Oj95mpFCidff9zrlTeSYeZ00elmZXhkeN24VYZZxGxh96zXDb8OisaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nrfnZiI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54CB606A326
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 08:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54CB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nrfnZiI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso24226315e9.1
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186550; x=1798791350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLLl8SciicSfN9HV9vhwRfEuSrrMB4ia4kkCPbNoRSk=;
        b=0nrfnZiI3WSav2TYAJa6XjoDXLZ2qrve7pnhivl7E8QI+yhvHxtPoUnTs8VV5a73Tf
         kwCcrZs9NUZz2d61MlxS3hcKVVl0W54wZo2Ai0pFPx6BwAaQjSvJ2PQMoxOYs4/B1LgB
         VItDxd2U01px0aDpVIjIZbXn2QMJVAhFE6MHvN8xqbFDTSdc/vXQcphqYv4Z167uobJl
         UFZ2y/QEsu0vSYxN+KmcQJcwKOYI/U0EP6Kbf389ntEABO2IGZF+NXduebxlJIMdC4rk
         FwyqSaANxIkZq5VdLxhqdnJaV7p+zagZwKZNyQIR7ZdgJXL5ggeAkdc/GlCtNRFarcVa
         p10w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186550; x=1798791350;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLLl8SciicSfN9HV9vhwRfEuSrrMB4ia4kkCPbNoRSk=;
        b=ZtatALnz5rupTS7bQlsm2oJr38wBwwJAsQxMt/nrLbjXIYovhb4AplhNbKH7RENApm
         4KRb2xV3pnm1PkRqlpQK/Z2EeZsp0taWziot0v4Mqo4sqBNMYSy5qopv29fZDH73PXcs
         35OP71eooUtpuTcwZ8sCa1qL6fRt3CIEWeF93z5JXUEo6RkwgaxzBJaDRVA8sKPke+Ib
         DDjEn3YeCCabLJRZJwLzw/QZqNLBRqLlPe3lNj4FHJHRB9rxq6fb/AwAA73CyFUEP5oQ
         H8IU0srVOmQs6pMOv+kqFAjN1rUZBG94CTwLRrixWGIRY5yieIJz7fn+eJ8HcLBlbDMx
         Q3Cw==
X-Gm-Message-State: AB4q+uGJ7ZO7ssEk5O+NLbjaN+MBKLShj+0QVN45sAsuukFvgLYqKpzM
	drCtS7lTjknozN++Y6YlKiY/zxau3u3M9iA7766LqqyxJRAu91WsC8/W
X-Gm-Gg: AZFdTZcodAkNSBqLy+x3p28k4Kge5g7QqB8hkkpJqKCuH6m/aCJpmD/7ho5L7uLtt6E
	xBUDZ3pGcbGGQxP+KHqMjUDh3965Z3ULtiL5vdGUeZ8fbttpsiK9sXbqF3v7ARAV1qLgdCRjVMY
	FDoX6VFOCh6wA9mGNokhnKCFxPNNabcy7lg59qunmQuunTauUL+OmOMXQlGS7gqkYv9Yi646AQr
	B9Fpe3lcseTMq+mpMlE/f5l9s6yRf0yRpgnQSydb/zZdqY440A0mragqwRUl6IC0lkuo+EugzQB
	cYleTFhA7qjfxAyTbZCzT5P7D6wCiYSY/arENAr5stuMsa+qwXY3IGeqwwlhgIySIXo+5vSPXpE
	T7i3aBBHuwWZ8B7vdH88t+ilQmJpWOplXsg9z2LA/OPTFdMZrPZemVhUTUYDHagMRPnzcqSboj7
	czWZQoNKkSYuOMcdcUAiYQ3AVRGR+P7nueMVIEaVAZ4qEqWDf+pP1Lwn1h5uOzEG8sI6yzczskM
	fHexGGjisRibxD/HvdYe7OP4yIqUwy4fxx3zESEjK/7gXhJBVnQ6NxJMFYXydQPPn5B0yMuQjRF
	wXwznpQJBmNzsRhu1tM4b9f9xc6CRVbxB6EaeyiBmJMN/zxmk5VXmr0rWUNUTGF7rjnEL+YwhWS
	7ZsvJCD8vEFwrNJd3voztPfVyU5Wu75m+MzwSYYN93w==
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr193048265e9.20.1798186550290;
        Fri, 25 Dec 2026 00:15:50 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm43941527f8f.20.2026.12.25.00.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:15:49 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test mount with clear_cache and a slow free space tree rebuild
Date: Fri, 25 Dec 2026 09:15:48 +0100
Message-ID: <20261225081548.329879-1-caberliner@gmail.com>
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

Mount a filesystem with many extents in several block groups with
clear_cache and commit=1. Use dm-delay to make each read slow, so that there
is a transaction commit in the middle of the free space tree rebuild. Then
check the filesystem.

On an unfixed kernel this commit does not run the delayed refs. The mount
fails with a transaction abort, and btrfs check finds errors in the extent
tree.

This is a regression since kernel commit 882af9f13e83 ("btrfs: handle free
space tree rebuild in multiple transactions"), found by Zygo Blaxell.

It is fixed by a revert of that commit, which is sent separately.

Link: https://lore.kernel.org/linux-btrfs/axPTpBvTjVRtBXoP@hungrycats.org/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/381     | 60 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/381.out |  2 ++
 2 files changed, 62 insertions(+)
 create mode 100755 tests/btrfs/381
 create mode 100644 tests/btrfs/381.out

diff --git a/tests/btrfs/381 b/tests/btrfs/381
new file mode 100755
index 00000000..6f3c5246
--- /dev/null
+++ b/tests/btrfs/381
@@ -0,0 +1,60 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 381
+#
+# Mount with clear_cache when the rebuild of the free space tree takes longer
+# than the commit interval. A transaction commit in the middle of the rebuild
+# must not lose any updates of the extent tree.
+#
+. ./common/preamble
+_begin_fstest auto mount
+
+. ./common/filter
+. ./common/dmdelay
+
+_cleanup()
+{
+	cd /
+	_cleanup_delay
+	rm -r -f $tmp.*
+}
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	'Revert "btrfs: handle free space tree rebuild in multiple transactions"'
+
+_require_scratch
+_require_dm_target delay
+_require_xfs_io_command "falloc"
+_require_btrfs_free_space_tree
+_require_btrfs_support_sectorsize 4096
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_scratch_size $((2 * 1024 * 1024))
+
+# Use a small size to get small chunks, and fill several of them with a lot of
+# extents. The extent items of each block group are then in different leaves.
+# The time of the rebuild depends on the number of leaves, so fix the nodesize.
+_scratch_mkfs -b 2G -s 4k -n 16k >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount -o space_cache=v2
+for ((i = 0; i < 5000; i++)); do
+	echo "falloc $((i * 128))k 128k"
+done > $tmp.cmds
+$XFS_IO_PROG -f $SCRATCH_MNT/foobar < $tmp.cmds >> $seqres.full 2>&1 || \
+	_fail "falloc failed"
+_scratch_unmount
+
+# Delay each read by 300ms, so that the rebuild takes several seconds.
+_init_delay
+DELAY_TABLE_RDELAY=${DELAY_TABLE/% 0/ 300 $SCRATCH_DEV 0 0}
+_load_delay_table $DELAY_READ
+_mount -t $FSTYP $(_common_dev_mount_options -o clear_cache,space_cache=v2,commit=1) \
+	$DELAY_DEV $SCRATCH_MNT \
+	>> $seqres.full 2>&1 || echo "mount failed"
+_load_delay_table $DELAY_NONE
+_cleanup_delay
+
+_check_scratch_fs
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/381.out b/tests/btrfs/381.out
new file mode 100644
index 00000000..117bd97a
--- /dev/null
+++ b/tests/btrfs/381.out
@@ -0,0 +1,2 @@
+QA output created by 381
+Silence is golden
-- 
2.98.0

