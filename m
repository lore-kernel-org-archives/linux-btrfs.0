Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056725;
	b=1hajN+R4cjWuCZ6LauUg3zcC2HVkJMz1HoC8K097KOIhYZgoqOVurarYq8ej57JXGiDA
	 Tp3Ctwln567E0+1VGyQ5BnhvG5YpvS1loPfLTN107DtASg/T8PjgVw++GpilV955J2vrX
	 A9TBjBKkSg/6HdnECt70bkqj9xFLQiOaw9oyPIW1aVqgdsm5UUt85WkJKbhAQsvS3qgXC
	 JSd9BPksCsbWKg/Y+3+p63RJCepKOLN7NnjV3EoYQnE6ct7X3HY8mnAJX6PpljvN3V5os
	 zUDjp9Zx9rTl9U+XNUrrrtsOLl5RtWrNu60NVFHAx3gCca7tHZ9kbJ6wZC91xw5m8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QylEsp54YLEZTRLmhaSDw1TzA5XQee6S+fiQ78S/oTw=;
	b=w1pFlCS/5NgWXSVMQIlRRvmt5Dy58P+O0+yNxh6Q1ndLDuQz2k93jmAqsMH4pvefCOUx
	 G19Up7V8F3Hl/0Zry+NfZJxKmmVPV02zSMx1pAdVOYUPNM+JhMqS02fwF44l/QJzh3RbT
	 On6Oe/9VgCO6Esxu9oJxBU0HeJET33DCOOYTYA7f0NAdc7tshPjTkLJ13ABtHsu1i9gRn
	 Tc/+BuK1AjaAFdhLF45GhvnpVvYI2YShx4vrqvQ04ep6l5BBLkIZDvKbgQxMrwDijGPk5
	 oriq2ApLwEOqxxq3o7FRZNsrL6KXyu6pJ0rK9Y++kyksUCBmQSXvNX0iAqGK7X4HM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4yXnL+V;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31DE606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4yXnL+V
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so16556425e9.2
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056723; x=1798661523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QylEsp54YLEZTRLmhaSDw1TzA5XQee6S+fiQ78S/oTw=;
        b=w4yXnL+VZSykTtQoR2HRjQR5m1JuJSAirMaKQWpMBjvMuPeJGBMs7zZrwJ+uuRGqeG
         7rKQrKsYNXZlXHBwltgEd/o2yiX8cxl6QKgQoBf6nddPD2PyAAHbeyoRunplRa9Pr10S
         y5Y9LmM1e3A+oE01aAk3l0qY8mBFbxm+ySX5xXrIBDMFXfE/S+9r4LzjnpbiArvCl3Vo
         EjiN4lAgCf1jioUEC6XiAdmYKPdD5jOMNnjIEuQ+mBpWz9l2kh69ngjyDLrCCYa4MQgF
         a/he6nHVmAJYTBQpml/G0GIRwO/cieW7oKdLIw6YH9V8J8USmsZVCRAsvJNpA9C41Ig8
         XDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056723; x=1798661523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QylEsp54YLEZTRLmhaSDw1TzA5XQee6S+fiQ78S/oTw=;
        b=uajdJa4x3TekjcsKvcSbaf8Lpx4OcqEtEo4Nti5nXpthw7WlrzWbR2caxlAaHWLbhc
         ZSu2xpFxVOA6XPBa3ZSu23C0JTbA5iHceBw1qSkF5oYV57F8duUQfsgWYO6X9qA8pOVU
         6Fkx1pviDOk7HmcKrw4SfkXjO2whoM572XaXUARkeYqABatlN1p1RA39E2VApKCSCrKm
         VERprrZ9p2ANOSrDzhvFBQmwaiOmE6tPQIumCE5J/Q1sodrdgb3MSWKOvD/aXVaqCXbU
         99/5BYUxq7QaRcKYHjXwfsIsA+gvef4SsZTbiNzOm6ySyp+TfJVI+HIPBff1noEXH0hF
         4H1g==
X-Gm-Message-State: AB4q+uEufyqnbxI1U16C9I4prZ5Hd7urdUuhTmvCw0dseKdeMiCxO+oh
	YwqmvAxxHDSl+vh9IhCbDc0ClVUrwBua3JpNNDdFZp3waziTFyOHk/2R50brU4XR
X-Gm-Gg: AZFdTZd960L43bPj9RL8Ml0eKpUmcVRIqS1mKVD/GLQImwDNwbPAsIrq6AwBvv26LG8
	ZiOq1xnwzHS9BQmhvVQoS3ftUpwE+Xu1UZm07WqcLvRmEyPavfy4SCD/lziy5GDs50lzV4sHMxl
	tHSCiGpcifkWfuNiiWaaiRJZFvpj2rr2iGGff9xszjils2hhL+3d7GlqbiSnNaRwi2jXSdzM5zU
	WtlQyFqCTtHdbYnhgZ1gykE6DqBlCqfcZx7cblAmMLA0n/AwNfQF4ZssjimjVh7hM8YZ3PC1QMS
	KfPpOw8ak5QJqyVdl4E/fKJIlfNrJR8tNt0OxGf3SWaDPN0wxmV7qAPTS+byS33EPzHobsCy1oK
	7vr5vCfHBtMYjffii0ZHKdDex8xIzc2CQ+DLIiAOSMtCwA3QdUZDz0ME62eKikkUirgl6HpH9Re
	n5IV6PalKWfJTW4cVsFwARz+FKXzkapDrbUDgIBSfZNUox4L2bEgSOHj1ndv+vVSAEUuyojookr
	z2lHiuNbVvXBegm9djNu60ApdGiYtQPR6miEo3egaHVpayk5Ad41Scu+JHUZlj/dapUi2Uqi+V+
	xQKhWLT54WWJ0ufgM4FZmS9YIwqRw0Sn2uB/FOosC0sFkpbjvT2JhI3+Q7rbrnY70p+VQYoKqnr
	ZKybeYTRIKIpLVWYG+OayQNFyTlRSn3TGOgfDTwH6kbg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdcf8923ddmr112001595e9.6.1798056723094;
        Wed, 23 Dec 2026 12:12:03 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm14926520f8f.33.2026.12.23.12.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:12:02 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v2 0/3] btrfs: raid56: read less for rebuilds
Date: Wed, 23 Dec 2026 21:11:58 +0100
Message-ID: <20261223201201.1496716-1-caberliner@gmail.com>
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

If a raid5/6 data read fails, the repair code asks for each block on its
own, and each of these single block requests reads the whole full stripe
from the remaining devices.

Patch 1 fixes a hang of data reads if a csum tree block needs a rebuild too.
Patch 2 only reads the vertical stripes that are needed, as suggested by Qu.
Patch 3 (the patch sent as v1) rebuilds reads from a missing device in one
go. After patch 2 this does not save any data, but a lot of small reads.

Reading 512M in 4 large files and 52M in 2000 small files, 3 old hard disks
(ATA, 4G to 153G) passed through to a VM, data raid5, metadata raid1c3,
first device missing, median of 3 or 4 runs:

                         base   patch 1+2   patch 1-3
  large files, read     5802M        683M        683M
               I/Os     90060       90206        7450
               time      677s        408s         59s
  small files, read      581M         69M         69M
               I/Os     10222       10342        3284
               time       78s         14s         11s

With the third device missing the large files take 344s, 260s and 27s.
With all devices present they take 29s with all three kernels.

For raid6 with 4 devices and one missing, reading 400M in large files
(virtual disks, so without times):

                         base   patch 1+2   patch 1-3
  read                  5100M        600M        600M
  I/Os                  78600       79300        6300

No new failures in fstests (all btrfs tests and the generic auto group), one
run each. btrfs/282, generic/563 and generic/747 fail with and without this
series.

The amount of data can be checked with this script. It shows 4533 MiB for
the base and 533 MiB with patch 2:

#!/bin/bash
# Read a 400M file from a raid5 with one missing device and show how much is
# read from the remaining devices. Needs root and about 1G of free space in
# $TMPDIR (default /tmp). Only uses its own loop devices.
set -e
dir=$(mktemp -d)
mkdir $dir/mnt
cleanup() {
	umount $dir/mnt 2>/dev/null || true
	for d in $dev1 $dev2 $dev3; do losetup -d $d 2>/dev/null || true; done
	rm -rf --one-file-system $dir
}
trap cleanup EXIT

truncate -s 1G $dir/1 $dir/2 $dir/3
dev1=$(losetup -f --show $dir/1)
dev2=$(losetup -f --show $dir/2)
dev3=$(losetup -f --show $dir/3)
mkfs.btrfs -q -f -d raid5 -m raid1c3 $dev1 $dev2 $dev3
mount $dev1 $dir/mnt
dd if=/dev/urandom of=$dir/mnt/file bs=1M count=400 status=none
umount $dir/mnt

# Remove the first device
losetup -d $dev1
dev1=
btrfs device scan --forget
btrfs device scan $dev2 $dev3 >/dev/null
mount -o degraded,ro $dev2 $dir/mnt

sectors_read() {
	awk -v a=${dev2#/dev/} -v b=${dev3#/dev/} \
		'$3 == a || $3 == b { s += $6 } END { print s }' /proc/diskstats
}
before=$(sectors_read)
cat $dir/mnt/file >/dev/null
after=$(sectors_read)
echo "file: 400 MiB, read from devices: $(((after - before) / 2048)) MiB"

Changes since v1:
- new patches 1 and 2
- patch 3: only for data block groups that are not remapped
- patch 3: also check BTRFS_DEV_STATE_MISSING
- patch 3: report the rebuild as mirror 1
- patch 3: rewrite the commit message

v1: https://lore.kernel.org/linux-btrfs/20261222102239.289467-1-caberliner@gmail.com/

Christoph Berliner (3):
  btrfs: raid56: do not repair data reads in rmw_workers
  btrfs: raid56: only rebuild the vertical stripes covered by the read
  btrfs: raid56: rebuild reads from a missing device in one go

 fs/btrfs/bio.c     | 21 +++++++++++++++------
 fs/btrfs/raid56.c  | 25 ++++++++++++++----------
 fs/btrfs/volumes.c | 47 +++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 76 insertions(+), 17 deletions(-)


base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
-- 
2.98.0

