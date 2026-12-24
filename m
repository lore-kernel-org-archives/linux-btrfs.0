Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106859;
	b=m1E3Ljg5SULLtFJtjaDqI1M9UfurWh7f8CxxvE0L19eNFewC4u9tGzXWAbOEZhaQ6/T7
	 mSfxR+9e0wNsRDol5U3mBpQqSrBdpLtSMfk9wXBgkJQffMMwpDV/hr2Ogx40Pw+IQ6zRH
	 GFeIZIjY0Rl6BY2F8wqkTrZ+aypFKg8f/nhI4g+EasH2x5osSbI0vf5qv/gpJe33fh+Tt
	 8YAjLaiJK6uMDKPJPquSneX71FFXhrIb5SkrE2naqymsCvDyQ7+tpJGt17g0dQZGp3JkM
	 ubdFwikogvKEL1nAorl5zocBRTtVMxsrzwzGS7BFXlH1hJnSPJkjPsE1ze8ipCDg1Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=khlxQikxQ/sxP5Rj418bw5fmA7ZwDJIeYSS/7MjTlPA=;
	b=gJIxiYSFD0FDbKTOJ1PSRzXHGOOYTvls0xDYrOAOPyFhrMcxOg40lmXS2hMI5rz9LeuJ
	 dlJVF1FqAkh4VbW1+p0iLLkBvKz2LUWYuqdxjiYLVWpZZUAxzEHmzh+JBflajKVGWUlLo
	 LzyUO0fTsVIk6WaZzKi0H9CLhAR4UDIJlHRQ5ST53gJAD+WKnsJPMB6GcvCuCpkFVIh9z
	 gAzC2Ev/zhJg1V1PyW26TKMxk2dC7GwGF7iFKcLp8s3jdeHA58xLys0pZAU+jNG4K+JPm
	 00VPBqU5w0CjfT8tFLHtlyW7FJHsq/4FilmJsDOjj470ZrI2TB8WyKEOzdxeAeyA7LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzpppVpj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD91606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzpppVpj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so25928035e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106857; x=1798711657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=khlxQikxQ/sxP5Rj418bw5fmA7ZwDJIeYSS/7MjTlPA=;
        b=vzpppVpjufjz1ltg5YZQjBfmR2IMKsT656xLRX73gYgtnCAFdPwoc+ts4mJ5rv+qv9
         AI8SUBc2qc2sJNZy2D8hyqlhaCPnN2YRtF39L0NmVFxbwLGumXOiVtt925r8hVZVkG1y
         ffMDLcuc6S0lGx4w9PjdXzmY+ITSKIh3CDdS27CH9wdW/uLy+chq87/qz6Sjbd83QNKC
         r4mfKR3Ojs273/rpcbnfO+zM4LlCSKUi7bgT7edR6hjNtQZt9lcmh6iPtYso4B20w9+d
         rhs0t+VNswLqkqHXHj+qVCLf13ye2PnsUk7fG9RdAj+ahJBf+3FO/eZKswqJypImBiug
         kQmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106857; x=1798711657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khlxQikxQ/sxP5Rj418bw5fmA7ZwDJIeYSS/7MjTlPA=;
        b=PAeSaFdgpQwFf7NnEpWErwI1niC/nLFwF4fR/86L6xclhYBVlgdCziKpIlO7/gZWsk
         uqwFJyqYgRPfYWWNRLVx/HNwG/cSA24//MjuCQUzQHh0iqKPDVQgW8hEpQK6h4w/fYiz
         SpbvpilR6CE1rjjBtgnn6Qr9rAVZ13DLqbvQ00Um/hrKpw5K60+JWa435kY/fAO/e4Kp
         ToirZjS1EvB/q6Fz2yzO8q6Jt6X46VLn+fqQzrAfvYeGdt78x7xf1T2UjkYwdFK0XkoQ
         vyf0IfSXPttHThsR1JLlVrk/41h0Kq/n9fYRI4zijwBQqUuzSMiWXczfDfFkLRqPVZz5
         WDDw==
X-Gm-Message-State: AB4q+uG39/XfYviP0mppQp2ArMt2GG+98dQG7LVC5X+vQukuRpbhYvSh
	ubYohvRypIg4ywJ83rLYvMQ81sUHCci25jDYLUPomgfsVOqKKW/f9ZopFbUZSLKA
X-Gm-Gg: AZFdTZdeyeI+o9J7KlXho8Su5aOnoic8byMEKVlvhe8yax4fNU7AHgypGOtMAhISVDV
	mS3oS3/jduDUSz7jDmfgG/NfsuT1J/vjfTyReFVDzxGs5OYOjfw+1yJblgALY+DxHSeYWhJV+Cw
	VnO2HUrjVBWVZrxNr4W7R3bTn6MYOJGCg6DZw/dCviPSCzl+gek6qRUJz04L4eoyUz1ugEp5ufC
	Mjznglsn8sEB8NpzWZPdkz+Fxy+uZNNE+gz61IIS9VqMP3f54PKhrSmGMCiNvI6bJRXR3oTfjWB
	3jToSLjRGODaEuxgVbrw7LfzCbXBCh/aCGj6zscx+68A28BBORjZp72300yeStWKMX3pnvWAM8W
	vJ0Odc8lD6giiMWS8O6W9ySYit16OIQ7xw9KZx1O9vfKdazaM1poDdnnkOhZbddlrhu+aX7bz+n
	eu8upPS66QdfOntRaXW+rATJ/3+MnR68nLjPvQmP10xfcveQxb0OsEB/keeMxTAHU99W+7MTuOv
	R7SyCFJBOXKAqqy/u+n/OG4HIjIKOMln8JMZ7YGjTvkwQKmefEC+E6pmbH0oZancbHcQ9NZXFzw
	2OQIdfn0TOTJGbfs0zFyB9JYNufs9uVPnMDmcTD2CafIhZkp/G8i5KQCLQjgxIiCLdNqbyWxkx1
	lGsvkQqz4fjy9tXzVQf0pdR34zeyuWanQ4Zih+7IL/w==
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr133665675e9.14.1798106857266;
        Thu, 24 Dec 2026 02:07:37 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm459496055e9.3.2026.12.24.02.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:36 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v3 0/4] btrfs: raid56: read less for rebuilds
Date: Thu, 24 Dec 2026 11:07:31 +0100
Message-ID: <20261224100735.564359-1-caberliner@gmail.com>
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
Patch 3 lets the read repair also retry the mirror that failed first.
Patch 4 rebuilds reads from a missing device in one go. After patch 2 this
does not save any data, but a lot of read requests.

Reading 512M in 4 large files and 52M in 2000 small files, 3 old hard disks
(ATA, 4G to 153G) passed through to a VM, data raid5, metadata raid1c3,
first device missing, median of 3 or 4 runs:

                         base   patch 1+2   patch 1-4
  large files, read     5802M        683M        683M
               I/Os     90060       90206        7450
               time      677s        408s         59s
  small files, read      581M         69M         69M
               I/Os     10222       10342        3284
               time       78s         14s         11s

With the third device missing the large files take 344s, 260s and 27s.
With all devices present they take 29s with all three kernels. The last
column was measured with v2, the path without read errors is the same.

For raid6 with 4 devices and one missing, reading 400M in large files
(virtual disks, so without times):

                         base   patch 1+2   patch 1-4
  read                  5100M        600M        600M
  I/Os                  78600       79300        6300

Unreadable 4K blocks when reading a 24M file (buffered, 6144 blocks), 0 to 2
unreadable sectors per full stripe (dm-dust), mean of 3 runs and of each
device missing:

                                 base   patch 1+2   patch 1-4
  raid5, all devices present      229         149           0
  raid5, one missing             1271         248         248
  raid6, one missing              449         203           0

With a missing raid5 device, a second bad block in the same vertical stripe
is lost, 171 blocks on average. Direct 4K reads fail for exactly these
blocks. Buffered reads also fail for some blocks next to them.

With raid1 and raid10 and a different unreadable block on each copy, 383 of
384 direct 64K reads fail without patch 3 and none with it.

No new failures in the fstests groups raid, replace, scrub and read_repair
(77 tests, one run each). btrfs/282 fails with and without this series.
New tests for patch 2 and 3 are sent separately.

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

Changes since v2:
- patch 1, 2: add Reviewed-by, no other changes
- patch 3: new
- patch 4 (was 3): report the real mirror number
- patch 4: skip the reads of copy_remapped_data_io()
- patch 4: update the commit message, it saves read requests

Changes since v1:
- new patches 1 and 2
- patch 4: only for data block groups, not for reads redirected by the
  remap tree
- patch 4: also check BTRFS_DEV_STATE_MISSING

v2: https://lore.kernel.org/linux-btrfs/20261223201201.1496716-1-caberliner@gmail.com/
v1: https://lore.kernel.org/linux-btrfs/20261222102239.289467-1-caberliner@gmail.com/

Christoph Berliner (4):
  btrfs: raid56: do not repair data reads in rmw_workers
  btrfs: raid56: only rebuild the vertical stripes covered by the read
  btrfs: retry the failed mirror for each block in the read repair
  btrfs: raid56: rebuild reads from a missing device in one go

 fs/btrfs/bio.c     | 36 +++++++++++++++++++++++++++++-------
 fs/btrfs/raid56.c  | 25 +++++++++++++++----------
 fs/btrfs/volumes.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/volumes.h |  2 ++
 4 files changed, 88 insertions(+), 17 deletions(-)


base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
-- 
2.98.0

