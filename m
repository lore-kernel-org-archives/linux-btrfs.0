Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414005;
	b=uZY7UCZq7SUGPXUashflEzvOCGPJU1ymjkJA0swzkjRp9223HQKhLZNgehtQoSLL4yae
	 qssY0rsvjb17rSE47CPYEvT+H8vcjyAUymgtQtqRUm5hirBWGqcwXbhbrG280WU37NmKf
	 cC+E7YRH6QwcOaxX7c3IuoJ41s81nLOI/YsLwI2pG4Hfo3yLUdgzbatd0KLFJLinIXLkl
	 N8mL9ZQ/PdYkDnSMx2eOOlceaJr5Ek4qD14AXWWGcDTUgndP9wALfCN+76X3L1SlFcy0p
	 /vcyiolt8ZtBZVltBJppDFTrqzNSXU5jU9jPLelvq7hDFc99OAzneBfN40LiaC/N85A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PyA2OxU5aQIe4eyyBsGhko5lLjf4sZBIS8wAMxsWDbw=;
	b=DTFr9l7sEqrcC4M4N7HI94d3xz4mZnBDLja+GMiB5CKTsC9B3yv0t8U+dxeGHbS+kiUc
	 kAXnT7nL94DVyqJh1KmIwCmg6tFp6harP2vciJnwnt2qpHns0YndIZNliuz60zovEN36B
	 1z3BmLMRnFK3WoVRix9/JIDzvgRVME5TR+74Iwog5uNVkVu851ywgWmlzvTZ8H3w2n0Wk
	 t4cGx/s4hTg1tpAKZcrXvWwEe3+dyzoxJkYvLzKWlmVJ4cssfcWjVBE8DzFfw2WyI4OsZ
	 B7/29HnvEHhPvcEXBZdYaiAW6xkUBPNGYIzsOb3xSfUn0f+dDIIZ1fC1kKknvTl8DOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K7JhMkRX;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691F6606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 09:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K7JhMkRX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17538395e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 01:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797414003; x=1798018803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyA2OxU5aQIe4eyyBsGhko5lLjf4sZBIS8wAMxsWDbw=;
        b=K7JhMkRXnhyRJzjR5g3khYw+6AO9vNP3Dr/UQwT3hUR3vBseJrDSdHM0R1bTqFg3sc
         0OHb8BkOiVDoeU8HTZnlVdgjV27OtEg0ShivDzn+TTfo5qZ8qSZ9QSE2PfIEF7XsNsEM
         YKLsiABomLLEwgY4FbjP+2jLLJDby5riS5MNHNl67iXOtO+sIna8vLTWnS3GEvRTXlNh
         CtSOnglvYbWZ5R6MbNNWEVUr4j7pWHBhaJgfTAyaFhwgrC5XoBubnOe/Ga8oyGOzE5wC
         m2XLbpCroeMuIg5HtEjSqKcWPJIoI6NKlYbu/0aDg/V/Mkdb055XgqfplJWO2g8Qhy/t
         0Zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414003; x=1798018803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyA2OxU5aQIe4eyyBsGhko5lLjf4sZBIS8wAMxsWDbw=;
        b=TyIa9Fbe36bCggSDQYIAmearJynU8NHC7+MkvlEDTUuppyhro9lRsITlNR8mXSSTnA
         q3+ZpDgjLz/NQAPZOWbSEZT1KQqFXGU/k4x//aHaPIZVAFNG1noZ9KrRWz2zPlJAIz1p
         IpSiQeapBzhg53FxctHed5RVQUjVKupMk6u9AM1Rx+8qO3lys+fAN3v4OdUroPhzSIfv
         uZQj4l/ALqu9lOQ8R1/koz8ADR5QwU/UIy6DBCZFsvn2Dd1zeIBk/7uzDVf6/poiZtMg
         x5z3gQ7WYIhmq0H9UXco69WmGNKHNmBvovM/mJnvRXDO+MJrM3A4vVV1oWux4dKTFgNT
         KZNg==
X-Forwarded-Encrypted: i=1; AL+hErHf16fUW+gtjM0amyjt6GpZWdRdkbXXJTA6wI0m8pDfqJJIFHX3kZ/F28z0woltPaThYvkZQMj5hvuVsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBLYsY1viCvWGGgOV1R9ZMrG6ERBWQ3rMvyHQewkxmOB1LVZ7v
	/Q9shzW/BhoKyqGeOPQDw5qa1W24cgu7f7Rnm1w0dOwJkNhO8cMLC693q0l97XpcFOM=
X-Gm-Gg: AZFdTZcyhvq0rK7VZmdkM2RiZOyU/BwgwcXAVJPR1OuAa+ZAxutd2zMi9M2Q8o0onKV
	qGL+ZIpC4dK1AHO0LstbsObBHDLO8B3WxeCITH1d35ygjFJLyU21Osr8mZqadwCzjq0crxm38CA
	vtJbN1mGbjnJfmsDfXmdpeJQHsgZbpYr1kDRK1BH3gfmLk9AZvFKu2U2LLEIpRmziUsZCpx0HH2
	tdrXL9vAWujtcDXxl8g9y5xZgGt/8zxzUykavqrL8eRhpYtOt5Hw3NbLBuylkwGCt5xxPguTtVb
	zFPVZkBPYX4VwO1GYof44olXk7XaySdWsYJU7iQfZpSxT+k8oIygyAg4HpnTBaTYkBmBwtFFCEu
	rY5/TMmhwcPlmhWNT2RZCVA2pGjRLK9mToQiFMgmt2M5aky5f6Spa1p+FLMqeenzVo/P2IRAsYS
	7JdGXbsBqlcQyztX0S20wedFov7CDquBDB9B9t94pfyw6tQFfKETya2rlrm7lVTj3s/Owybt81S
	umimM8YYEtRH+EAAnxbYHcIkGFyG8AC1xRh/eTnxXkHKl27srJJY1BwQDyEoskL9s5zqi+4qink
	k80iyEQ7a9M8bEgZ3E1/X/wqa7yrQEldZnyxY9XnGw==
X-Received: by 2002:a05:600c:a316:b0:4bd:8d60:42ea with SMTP id 5b1f17b1804b1-4bd9369db29mr28338055e9.7.1797414002690;
        Wed, 16 Dec 2026 01:40:02 -0800 (PST)
Received: from mbp.lan ([64.186.255.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm12569361eec.8.2026.12.16.01.40.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 01:40:01 -0800 (PST)
From: Su Yue <glass.su@suse.com>
To: fstests@vger.kernel.org
Cc: l@damenly.org,
	linux-btrfs@vger.kernel.org,
	Su Yue <glass.su@suse.com>
Subject: [PATCH] btrfs: call _btrfs_get_fsid instead of findmnt
Date: Wed, 16 Dec 2026 17:39:55 +0800
Message-ID: <20261216093955.79961-1-glass.su@suse.com>
X-Mailer: git-send-email 2.54.0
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

btrfs/285 fails like this, after
btrfs/284 left its last filesystem on the scratch device:

  cat: /sys/fs/btrfs/<uuid of 284's fs>/allocation/data/size_classes:
  No such file or directory

Some btrfs tests call `findmnt -n -o UUID` to get fsid but
findmnt reads the UUID from the udev database not from the kernel.
Right after mkfs + mount, udev may not have processed the change
event for the new superblock yet, so findmnt returns the UUID of
the previous filesystem on the device and the sysfs path does not exist.

The race can be reproduced with:
======================================================
  for i in $(seq 100); do
	mkfs.btrfs -fq $dev; mount $dev $mnt
	f=$(findmnt -no UUID $mnt)
	r=$(btrfs fi show $mnt | awk '/uuid:/ {print $NF}')
	[ "$f" != "$r" ] && echo "stale: $f, real: $r"
	umount $mnt
  done
======================================================

So use _btrfs_get_fsid, which calls "btrfs filesystem show" and gets the
fsid from sysfs in btrfs/10,215,282,296.
For btrfs/285, call _get_fs_sysfs_dev_attr.

Signed-off-by: Su Yue <glass.su@suse.com>
---
 tests/btrfs/010 | 2 +-
 tests/btrfs/215 | 2 +-
 tests/btrfs/282 | 2 +-
 tests/btrfs/285 | 3 +--
 tests/btrfs/296 | 2 +-
 5 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/tests/btrfs/010 b/tests/btrfs/010
index f6114c59619b..ed3851227b87 100755
--- a/tests/btrfs/010
+++ b/tests/btrfs/010
@@ -42,7 +42,7 @@ done
 sync
 
 # Make sure that we didn't leak any metadata space.
-uuid="$(findmnt -n -o UUID "$TEST_DIR")"
+uuid="$(_btrfs_get_fsid "$TEST_DIR")"
 cd "/sys/fs/btrfs/$uuid/allocation"
 echo "$(($(cat metadata/bytes_may_use) - $(cat global_rsv_reserved))) bytes leaked" | grep -v '^0 '
 
diff --git a/tests/btrfs/215 b/tests/btrfs/215
index bd82fb79bfb0..ce9d360f07ca 100755
--- a/tests/btrfs/215
+++ b/tests/btrfs/215
@@ -52,7 +52,7 @@ else
 	_notrun "this test doesn't support sectorsize $blocksize with page size $pagesize yet"
 fi
 
-uuid=$(findmnt -n -o UUID "$SCRATCH_MNT")
+uuid=$(_btrfs_get_fsid "$SCRATCH_MNT")
 
 if [ ! -e /sys/fs/btrfs/$uuid/bdi ]; then
 	_notrun "bdi link not found"
diff --git a/tests/btrfs/282 b/tests/btrfs/282
index e3bce0fe99f3..7ad9cecfed3f 100755
--- a/tests/btrfs/282
+++ b/tests/btrfs/282
@@ -39,7 +39,7 @@ fi
 _scratch_mkfs >> $seqres.full 2>&1
 _scratch_mount
 
-uuid=$(findmnt -n -o UUID $SCRATCH_MNT)
+uuid=$(_btrfs_get_fsid $SCRATCH_MNT)
 
 devinfo_dir="/sys/fs/btrfs/${uuid}/devinfo/1"
 
diff --git a/tests/btrfs/285 b/tests/btrfs/285
index fb4b4e1f4ac9..77e289cc77a7 100755
--- a/tests/btrfs/285
+++ b/tests/btrfs/285
@@ -10,8 +10,7 @@
 _begin_fstest auto quick
 
 sysfs_size_classes() {
-	local uuid="$(findmnt -n -o UUID "$SCRATCH_MNT")"
-	cat "/sys/fs/btrfs/$uuid/allocation/data/size_classes"
+	_get_fs_sysfs_dev_attr $SCRATCH_DEV allocation/data/size_classes
 }
 
 _require_scratch
diff --git a/tests/btrfs/296 b/tests/btrfs/296
index 19e3fdea7912..df2a50e33d5e 100755
--- a/tests/btrfs/296
+++ b/tests/btrfs/296
@@ -23,7 +23,7 @@ _scratch_dev_pool_get 3
 _scratch_pool_mkfs -m dup -d single >> $seqres.full 2>&1
 
 _scratch_mount
-uuid="$(findmnt -n -o UUID "$SCRATCH_MNT")"
+uuid="$(_btrfs_get_fsid "$SCRATCH_MNT")"
 per_fs_features="/sys/fs/btrfs/${uuid}/features"
 
 # First we need per-fs features directory
-- 
2.54.0

