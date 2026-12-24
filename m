Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113284;
	b=T0oSbK6wm2daTG0jqx9MiP4BDrWC/G2QDwJcUt7QJh+3LpdfTXoO96nbK/Z5o9/11ww4
	 PBmmCbcCWZA1NBXKYklKNKs6LQn4P68R17TAyErhQY8qJHaH2hMlGPHPc9mgzQ4YaOX5V
	 wgI/5FQj03+9ebMlSWjqJwcld/AAaLJKMmWE2pqA4+I2W+1ISMdqzjGBYJGqXs2VEFkC8
	 AS7GCknIBFgtHwuugNBLVhBPNbgutg7YroQ4oeULPE6gYmbkuixCpaGPcGZmZZJymapkU
	 QNpOMr8UXb/EiKbNkQtgRl2uYLTRS4jfExO9ACDyqqO8LCmqX0q53kv1COWw8/0fiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pPn8K/Fa+pZSWPdwtL6plJ4uw3rwX0lc6JxggVKTGDs=;
	b=p6yfemVc28T87lUXnYGFPJRjqazjC7wVqVciSkIMbIpINTyM6Q5ieFBPAI157DmzG3hs
	 Btl62fmST03EB4vePncyukwDuxSR7iZed3VqOheLtr1+UbAAkpU94fCJl5EcG6t8vCRaL
	 1yoCnbJKKJ/vk0vm4egc660Z7pQ/wuhuqfrEojqZMCy9P8g83My024MCYyROQiBJU7NSL
	 pKi4Wm5MgFotznPPEeXtMHHyjbDt8wdOutzpNtERgQy22mVEMA0UZgrkLoqYiRu5u8MO9
	 xHYrlL3tfxM4Ns/Aw2aWSxCeDOjRyzP1+Q28R9XPBUCSFEeWkP8FetsXl8zuv3T1QoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjmQJjiD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805E6606A337
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 11:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805E6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjmQJjiD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1701473f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 03:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113282; x=1798718082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPn8K/Fa+pZSWPdwtL6plJ4uw3rwX0lc6JxggVKTGDs=;
        b=vjmQJjiDwERx3hPk7QFrIjuktdsRLOcyubcOJLIPUs7B9rWdkuLzIBJJ0ncrVcreX9
         RFkMccSmUWOtiYLZWCtEca8glIwHqvBAH9Ee4pW7O1yI1GddacFs5SqPoMpKMRg9gXmE
         4ek8GvSbDp2AJoOFEoRDceR5xVEPIpAthcZrt6jeh8KFlwrWcOvDLi98wYPpcGqg+ovj
         1cBBQSTIWotU3cu7y5H0rDyJMlPnUaA3Q3yB0zBbwR4tO8eYfSaSULOZQDIma1DIjKtW
         v5WnRsk6EvvxdGM2KUBrO0l+ODZDqKXrQZj5J1lBPYvE4Cbd2UiHsoFZtIQms5Cm6YK8
         6eFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113282; x=1798718082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPn8K/Fa+pZSWPdwtL6plJ4uw3rwX0lc6JxggVKTGDs=;
        b=ixRaLdtsQTGtcFXv+Zpd3XGN7jJr36G4nDWfkcetkNENZ7rHKMHufF6z9Gz3JRmH0t
         uzyE+qoejbP9iKQb4eBVyhvT05Uuowbg4ErpAz1p9STVz0rYh2ByFIgLY8xdeysCEbhg
         goVzwYYEy0XhZM4rULqRuE8FCeVhPj3NPjO+iNhYMcbuUjKIo2LT7jN1nuF8F1WJtcsu
         ECruAWJdNZzvY/h8CPdykvrKVX8si8eCEV/pUUCj1Wl8SQ6Dybo++yywz3CXsG55hwgG
         EeCAThCuyJZW+/I6SYpl29NAYTnAT8jQZKAU6Esez+EKuvYNRfswlVFS7gVIGdoGLe9s
         HHHg==
X-Gm-Message-State: AB4q+uH2MtwoK/ZzcwbjEoT4Z58nbd0FBQfYP/hOSKbXjKUUGdiKWlrw
	mhlXlsDkmXJf1o9gJT0x+aiHZYvJtheOAz3P3pKE3rDiLsTree4RIp4R
X-Gm-Gg: AZFdTZfYWiYwPrs0qah+JZqHqRFM3llQTPs2ocBCHIaykw0LETPWNU0Q+Pe1Pzz/+Jk
	ZhqpJmPjbRIfatn9p3+o1uw+d85N99UQ4kgt7ywH5LmxBMwyX1KRoZtCE2aEpMqxcS/07O/lvn3
	Z8z7wKngfLC2WKAW3hBOy0MCetMYhbS+11jXKIRQiWzmxHhrPlPKFeYThXP+rjaEl9PyvowGKm9
	BTw8Apn5qV6YRkFi8rhoxUSrqkUTaouV9bP3UrTXDJbBxQ9DF0VcJzLMunLGhJg2JJpyt7NqrzN
	BtgKbgc7MqoIO/iY4YPn+Pghpf/dk3jKUXATP0Z3T0heuKzyMQ3PIfKkq25ct1py+SCxGCfYT2w
	vMjXlqJ5pwOY+od8e3WV0iiHAE/fdb+xKRAkgzW3wc/VLecs0HjqWUqq9H45Hu59joX/3qFrXPF
	uePZXjiWaJb+lJenlf0Br5qmecgwlnMWmXSBXx05PxFI4n0lZkdZ8tc77YzYB1LTjqTyrTIWwvG
	m2/Cy7e9rF1KLiPbnvGeDQlPM23FlbmxYuOuBSoovrQRyVZUontPwW8zdGfcXLHNyn0tt9rBHZI
	NGzyYv/y65UbHvH2IUDzlrBG3e8WFD0gvZ1jkBUYAX1Nzkj4dPRxLU+42XxkcfGa+s9lB8USvcF
	dKrj83CldCCrCZoM10PvS8I/wGwYrCIJUwtriMdfCPCBiQVh4xtVl8mmXtWRgpTA=
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr17408752f8f.3.1798113281835;
        Thu, 24 Dec 2026 03:54:41 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm34255250f8f.21.2026.12.24.03.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:41 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH fstests 2/2] btrfs: test small writes to a RAID5 during a replace
Date: Thu, 24 Dec 2026 12:54:38 +0100
Message-ID: <20261224115438.876450-3-caberliner@gmail.com>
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

Replace a device of a RAID5 with a speed limit, and write small files in the
meantime. Then read all files with each device missing once.

The files go to a chunk that was already copied, next to free space that
still has old content on the replaced device. The parity covers this old
content, but an unfixed kernel only writes the new data to the new device. So
the parity does not match it, and files are lost when another device is
missing.

This is fixed by the following kernel patch:

  btrfs: raid56: write all data sectors to the dev-replace target

Link: https://lore.kernel.org/linux-btrfs/20261223-btrfs-raid56-replace-parity-v2-1-d994f401eff9@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/372     | 117 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/372.out |   2 +
 2 files changed, 119 insertions(+)
 create mode 100755 tests/btrfs/372
 create mode 100644 tests/btrfs/372.out

diff --git a/tests/btrfs/372 b/tests/btrfs/372
new file mode 100755
index 00000000..96c699a6
--- /dev/null
+++ b/tests/btrfs/372
@@ -0,0 +1,117 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 372
+#
+# Write small files to a RAID5 while a device is replaced. The parity of a
+# partly written stripe also covers the old content of the free space next to
+# it, so the new device needs that content too. If it is missing there, files
+# are lost when another device is missing later.
+#
+. ./common/preamble
+_begin_fstest auto raid replace
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT > /dev/null 2>&1
+		wait
+	fi
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_scratch_size $((2 * 1024 * 1024))
+_require_btrfs_raid_type raid5
+_require_btrfs_forget_or_module_loadable
+_require_command "$FILEFRAG_PROG" filefrag
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: write all data sectors to the dev-replace target"
+
+_scratch_dev_pool_get 3
+_spare_dev_get
+
+# Use a small size to get small chunks. The one that is copied is read-only, so
+# the files go to one that was already copied.
+_scratch_pool_mkfs -b 2G -d raid5 -m raid1 >> $seqres.full 2>&1 || \
+	_fail "mkfs failed"
+_scratch_mount
+
+speed_max=/sys/fs/btrfs/$(_btrfs_get_fsid $SCRATCH_MNT)/devinfo/2/scrub_speed_max
+[ -f $speed_max ] || _notrun "No sysfs interface for scrub speed throttle"
+
+# Fill the first data chunk of about 400M and most of the second one. Then free
+# all of the first one. With a big file left there, btrfs would not use it for
+# small ones.
+for ((i = 0; i < 50; i++)); do
+	head -c 20M /dev/urandom > $SCRATCH_MNT/big$i
+	sync
+done
+rm $SCRATCH_MNT/big? $SCRATCH_MNT/big1?
+sync
+
+# Slow down the replace, and wait until the first data chunk is done. The second
+# one starts at about 23% of the device.
+echo 10M > $speed_max
+$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT \
+	>> $seqres.full 2>&1 &
+replace_pid=$!
+while kill -0 $replace_pid 2>/dev/null &&
+      ! $BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "^[2-9][0-9]\."
+do
+	sleep 0.5
+done
+
+# One full stripe and one block for each file.
+for ((i = 0; i < 100; i++)); do
+	head -c 132k /dev/urandom > $SCRATCH_MNT/file$i
+	[ $((i % 10)) -eq 9 ] && sync && sleep 0.1
+done
+
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT > $tmp.status
+cat $tmp.status >> $seqres.full
+if ! grep -q "% done" $tmp.status; then
+	wait $replace_pid || _fail "replace failed"
+	_notrun "replace finished before the writes"
+fi
+
+# In a new chunk the free space has no old content, and there is nothing to test.
+file_logical=$(_btrfs_get_first_logical $SCRATCH_MNT/file99 | head -n 1)
+big_logical=$(_btrfs_get_first_logical $SCRATCH_MNT/big20 | head -n 1)
+[ $file_logical -lt $big_logical ] || \
+	_notrun "the files are not in the first data chunk"
+
+echo 0 > $speed_max
+wait $replace_pid || _fail "replace failed"
+unset replace_pid
+
+(cd $SCRATCH_MNT; md5sum file*) > $tmp.md5
+_scratch_unmount
+# Or udev can scan the devices again after the forget below.
+$UDEV_SETTLE_PROG >/dev/null 2>&1
+
+# Read all files with each device missing once.
+devs=(${SCRATCH_DEV_POOL})
+devs[1]=$SPARE_DEV
+for i in 0 1 2; do
+	_btrfs_forget_or_module_reload
+	_mount -o ro,degraded,device=${devs[(i + 1) % 3]} \
+		${devs[(i + 2) % 3]} $SCRATCH_MNT || _fail "mount failed"
+	echo "devid $((i + 1)) missing:" >> $seqres.full
+	(cd $SCRATCH_MNT; md5sum -c --quiet $tmp.md5) >> $seqres.full 2>&1 || \
+		echo "files lost with devid $((i + 1)) missing"
+	_scratch_unmount
+done
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/372.out b/tests/btrfs/372.out
new file mode 100644
index 00000000..0d2e1483
--- /dev/null
+++ b/tests/btrfs/372.out
@@ -0,0 +1,2 @@
+QA output created by 372
+Silence is golden
-- 
2.98.0

