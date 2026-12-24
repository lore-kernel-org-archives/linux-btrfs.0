Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106874;
	b=KvHPVNl0B+eZa7RaSleAUl3etO0xm7+hNIu56cqxDlXXUPY8PobsHUphyX2NkLG5re++
	 ZNpp9Kn3ej3EtzZDzs3e9LQVrv/7yhXtoSCnSTxm6kTvq02BoJ28kXnxrPfWw5Rr2Kv6Y
	 7hp6net4g5UEihW0f2ul8a7JbwjcYBe6CbNmWRFfuWkd5yyZd/B7C5fUVViKSOIE4eaEh
	 HdDvEs/QJl2WWeYAnpOqGaUrcJCVOJ8b0qgVZfEC1y81BkNB+Py/Mq9TPHbRLLcUlPDET
	 WhPDDhmhNh2iiO71XuJDWGZJ//a1iHDvj9tDMmjmBmBE/l+Il4tjAHFU1sxNTlEYyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
	b=04p3t3+woIqCydERjL2c1Dqu5OqiY8mP9p39gpLlJITHwj/wqBlM3iLAh4TQKfqM0Bzv
	 swrbalHj8XvuZeNdSWq+Fry9dFp7rFSEV1GENSbwgQZ+IbBRmnn8RJri5/Vhp7oNJEEKB
	 EnFn4Ehl5AAsD78aDsHjlWWCfvHHQDLDGhkhv21fwTjMFeSF8epTzf12vIstvEe3+NTkk
	 K1lIDJyxBwqq3EsVH9oP6RNxsOfZ6Ziyz5PI2xRpm/R4SSREP5X2kb9T+BpgPm/OlT6nC
	 qNziYYM7iyS8IaRIEl0d5e/+xERX6QfILIRmIEmcRyVGoecNJwWw05PyGGfotgcX2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3l0qxeg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77507606A338
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77507606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3l0qxeg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so21210635e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106873; x=1798711673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
        b=U3l0qxegFXryXDXAG9YPu6vLLagxtxSzR8T924V6yeE3W+e6D52MncO8/6UANkBf97
         Sea3QOTLFhUD9V3vDve4nZVu5HQk9cMWbh7TI3XH/QbENKv8/6CTJQxaW5gtdbCMix/Q
         j6vglBknnCuCWUhmyYrp+JgZ8HxeBukPw3m0G7aYFqAq/jW2wRVlENAr6QrasNoPnmxq
         IH8jSimZNmZjot5+ZqRj3fSmn5U6cPvjHORKr2zYdLd4QJMj2vfoOUOHlGaY/Yi2h3gL
         AKsqRLuKKUjGbFUSiyR9oHOTJtQnaBcUKUWM7g0O1r+wefMuUdjtRdBNJVc+sh29GjiY
         9q5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106873; x=1798711673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
        b=DUwcgn0WFmit0oSqCE9tyfdANNJdrmZ7DY2xTG3i69EGl3YrZ08x8Ra1+Ex1dWw5eP
         Utad2Jr20ZOq+3WiUuz+Qj/iqdz1i5ZXrYKPhM5VEkXJ4+y1ExYW/CNqe+ngACpJVUCi
         ZUS1EPYYcOdvM+eLgNucR/thrWVJEby/ld+Qtj4/2O50XcAtGFIOQsOWJM5RWQ1l1/7O
         tMRK1yZ9+YNXmU3Fz46jULhXxcusnI6cIxDjzpTjnvmbdGiFj0GvMGn+2UGG1fmjaqk9
         taVFr4p7mFiU7CxrJXJx6nMHLYIrZXGTZce2V0SEbwlW+E1fhQvnRKz9cfNYTQwGJfKW
         H/6Q==
X-Gm-Message-State: AB4q+uG8EZRCAWV58Ey7/5Xd9rqS+XsSSBPsfVc61fA50Bnz7PwlYEl+
	IiMTo7LrvXhNbGHxAxVEKv+b0gYV1Rz49nHZUsiGH+7fsJwYWBH+Adp4
X-Gm-Gg: AZFdTZe89fHhJFvB085lxvbmNRApp7SS/bsxwGgOQJ6Y4E03AdpFYiRj/ELt4GO3+Y9
	5f5y4c3okkXHdhisuM6Y1ECR4IK1KNXu+tOQsnJ/oJFj8LBQpA/1AbDH9AdqmC9RFQrwQTfxIzx
	p9QudJi2rW0hCL0gceIfhb51syXd0wuW5WeZ941B7xQXXxyd9+Gdg/vKnF651Po0ANIHQB+cmAg
	Lgysqj2sUTeZoKQCuOwGVc/GAFSpQc2EpE+7kUOWmCiqcNKfnJdG/eF2TA9059n6/vY0w4NEPz6
	j2u8pSRoZ8KjfrqeFzkDNatGr0gdJkGJ0R+eApk8rk4hEtpbwQrSrceW+Zekj1ziLMkZtHY0evy
	/mlH1Nks/A96Cv+plfCiiztEqlJWwHf7ctl+z8fBMmV+MxxBODn0INl1uCOEdBH+rqrYybbJzSM
	2wxyvGTMPoHo+J8k+N4DtcNkDschqkPsMnzKytZqWCIzjvHTw2BwyK8YPen14ebh3O09+4fknMl
	y4pCzCp4LZHXHJIP/cl70SeaLHKBcFIZVHw6REOA2wN5B+hhupXHZpgZOfkDRDXceq5fIHqCw8Z
	6qhQSJSAUQ61qJSXNtc/LqKUrSuEYcRXu7wipEcBMQal/wN9eQOGO/3Uf4KTNcAl07EzBuPbOZr
	9mbIQKu+RIjXQds6pHL6/r4HHwU+ZgJM3TWPrgWVfdA==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr154880535e9.29.1798106872788;
        Thu, 24 Dec 2026 02:07:52 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm374226815e9.1.2026.12.24.02.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:52 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests 2/2] btrfs: test degraded RAID5 read with a bad block on another device
Date: Thu, 24 Dec 2026 11:07:50 +0100
Message-ID: <20261224100750.564578-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224100750.564578-1-caberliner@gmail.com>
References: <20261224100750.564578-1-caberliner@gmail.com>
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

Remove the device with the first 64K of a file, and make one block of the
parity unreadable. Then read these 64K block by block with direct IO.

Only the block that needs the unreadable one can not be rebuilt. But on an
unfixed kernel all blocks of the data stripe fail with -EIO, as the rebuild
always reads the full stripe, and one bad sector fails the whole 64K read
from that device. This is fixed by the following kernel patch:

  btrfs: raid56: only rebuild the vertical stripes covered by the read

Link: https://lore.kernel.org/linux-btrfs/20261224100735.564359-3-caberliner@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/370     | 83 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |  2 ++
 2 files changed, 85 insertions(+)
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

diff --git a/tests/btrfs/370 b/tests/btrfs/370
new file mode 100755
index 00000000..06a634a4
--- /dev/null
+++ b/tests/btrfs/370
@@ -0,0 +1,83 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 370
+#
+# Read from a RAID5 with a missing device, and with one unreadable block on
+# another device. Only the block that needs the unreadable one for the rebuild
+# can fail, all others in the same data stripe have to be readable.
+#
+. ./common/preamble
+_begin_fstest auto quick raid read_repair
+
+_cleanup()
+{
+	cd /
+	_cleanup_dust
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+. ./common/dmdust
+
+_require_scratch_dev_pool 3
+_require_btrfs_raid_type raid5
+_require_dm_target dust
+_require_odirect
+# The test needs the blocks next to each other on disk.
+_require_no_compress
+_require_command "$BTRFS_MAP_LOGICAL_PROG" btrfs-map-logical
+_require_btrfs_forget_or_module_loadable
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: only rebuild the vertical stripes covered by the read"
+
+_scratch_dev_pool_get 3
+_scratch_pool_mkfs -d raid5 -m raid1 >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount $(_btrfs_no_v1_cache_opt)
+
+blksz=$(_get_block_size $SCRATCH_MNT)
+stripe_len=65536
+[ $blksz -lt $stripe_len ] || _notrun "needs more than one block per stripe"
+
+# Write one full stripe with different data in each block. Only the first data
+# stripe is read later.
+seq 1 30000 | head -c 128k > $tmp.data
+$XFS_IO_PROG -f -d -c "pwrite -i $tmp.data -b 128k 0 128k" \
+	$SCRATCH_MNT/foobar >> $seqres.full
+sync
+logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foobar)
+
+# Mirror 1 is the data, mirror 2 is the parity.
+data_dev=$(_btrfs_get_device_path $logical 1)
+parity_dev=$(_btrfs_get_device_path $logical 2)
+physical=$(_btrfs_get_physical $logical 2)
+_scratch_unmount
+
+# Remove the data, and make the second block of the parity unreadable.
+$WIPEFS_PROG -a $data_dev >> $seqres.full 2>&1
+SCRATCH_DEV=$parity_dev _init_dust
+$DMSETUP_PROG message $DUST_NAME 0 addbadblock $(((physical + blksz) / 512))
+$DMSETUP_PROG message $DUST_NAME 0 enable
+_btrfs_forget_or_module_reload
+_btrfs_rescan_devices
+_mount_dust -o degraded,ro || _fail "mount failed"
+
+# Direct IO, to read each block on its own.
+for ((off = 0; off < stripe_len; off += blksz)); do
+	$XFS_IO_PROG -c "pread -q -v $off $blksz" $tmp.data > $tmp.expected
+	$XFS_IO_PROG -r -d -c "pread -q -v -b $blksz $off $blksz" \
+		$SCRATCH_MNT/foobar > $tmp.read 2>> $seqres.full
+	if [ ! -s $tmp.read ]; then
+		echo "cannot read block $((off / blksz))"
+	elif ! cmp -s $tmp.expected $tmp.read; then
+		echo "wrong data in block $((off / blksz))"
+	fi
+done
+
+_unmount_dust
+_scratch_dev_pool_put
+
+_exit 0
diff --git a/tests/btrfs/370.out b/tests/btrfs/370.out
new file mode 100644
index 00000000..a7a1593e
--- /dev/null
+++ b/tests/btrfs/370.out
@@ -0,0 +1,2 @@
+QA output created by 370
+cannot read block 1
-- 
2.98.0

