Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017032;
	b=jDXf5MRkirEefZbi2CM5HANiMqzXN/daeJQIqEo+UlF4/2ymPvdnBVe0c0ZgkPSDiMh+
	 Lshff4gTZ3IzUVU9Ha73UXn0+jZKA3nR/bQlkpLZVwomW3JNhAkcp+w976T7ZSf1S2TwR
	 XxGjW9rdI7wommOdU3oqCnY9uyYWIEPu0GxQgnMBMkB6RdIHzPVNTH/LVG/d7p+gv+RCI
	 t2Xo2SZJ25uIqMDo+RkMJ0lLjCcerqBosUg3sasyQuYmcisPTBcl5eUUoip8J3DTikAGC
	 9Oi2RE9obZtJpuVNsW4oEx/rKlPmsnicHM3sAtdcthkq+VknRzZJrknGJzoVScKPONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XfaExk6kjDATRLyYcj5TtdbLdm6GPl90RPDnWEEgFnE=;
	b=Chec3pATgSQIFN6qIj+IsqhAkRvgtwFddk+znIzPXiLFOLWaMyng83dOKeJhPMndr4Ds
	 hYmdWC4b8r9WpsxVovye+mtGF1vMF/dwtV6y9u5UtDwRVUcf1C9fFoHBzfQ79XxUgRrco
	 8Ck7JE0kZHOLnuiBbNB2+2+cTesMvXqBGT9LNgmtwZ+mcwM+Gc5Daw5Gad9XlLRQeHdmW
	 v7Gt/8vTejEpEJNf/wopynU7ElB1y66JS4F6BCY8i5XflQJmOWib0gHv8sBdRKTbxvU/y
	 J89WuVSVlGTO66iBW69nypArO9TsvAtxuNR/7XjT/x/CAeOy+DoE5RJT0+jEx5W92rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYAgFWNL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27F6606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYAgFWNL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so15155615e9.3
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 01:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017030; x=1798621830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfaExk6kjDATRLyYcj5TtdbLdm6GPl90RPDnWEEgFnE=;
        b=TYAgFWNLdtYDhFZ6Z9l1XuDi1XXEXdIh+c7hvu3Kp2lI6ft5MZTJMedevbCXkxzc5J
         1xTXVyvrW3CzlvYes2F5yrAGRgC41eGkSK3NqAISWANW2rIR9Husqukxu0MFPKW14Vcz
         p0kz5VMH8t782FZS0IO84rKltQhfLcxmpDq2hzXIfQwjDYGD5kNl7xXehYFen0MWhoYq
         xszSdkrL2ztP8ay6O5a7ze+rptIPjuFNQDDhQXtm+XWOaPku4DmKFOzvDmWmRpxKDCvv
         1fU1vQRL3X+6vDYt+ZFvNSuEAypJ2cXh+p+BkItbp3NvchJSnIiUdm+KCK0lFx+fjEGf
         0qeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017030; x=1798621830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfaExk6kjDATRLyYcj5TtdbLdm6GPl90RPDnWEEgFnE=;
        b=brWl1QEjTE52eoYjlvSNVidgN4UOkASgn8FaEX23FouzjGNN9jJ0aUpTsAOtWcAEfI
         ifRFV2X/wtld4mEtUlJ8vJRv8sovM6nImGM9otObSeE3wtKlXWkPit8nyTVvWaQYwWhH
         nZhD3cIvOWds0Xh7pNgpC7yKXSwxX36192zhScZUAykqMMnf1N7h+hYlUBrAORewF+4X
         8I7CzZjoYMLR58/0JcJKpg+qBi18bF9lSsysQzNgdmShmdJtEmRKTLVyfs17fFoMLliH
         6m7Qb6FZDYmmC3Q2bc826+FBdHh2GNToHzitrQtrYmRGqyb1+JvDpkTWNV297DQidpQo
         F8Kg==
X-Gm-Message-State: AB4q+uETqWGU1nOpObRpHCH68Kg0pvWplqSsyywhUEmOT5dP9X0IaQl2
	QJRsa525nJ3nck5qHL49Av2CQfCrXqxe55oKq3fWI927X2bhnp/7q2pW8wvKPHAY
X-Gm-Gg: AZFdTZf3UNCKbgsFwmOciv0jc6vsez/RTyXU2ArFug9dRNzj40wWxQo3InNrHoMV5kS
	4TxMh1hoNSPeOIYLMi8zUDrY9LvHSe6g3S3m9nQL8cgqJVewnwjlP3DfKal/oWD6l3ZbqWSqdUu
	fV6InAHz2GnpGuwNNebzkQvaFFdPR8iPVDhyoZVS0DIVNfbTmOFHnpt4ItaRRPYfW0TdwoB0x71
	/l1r6XJZKnDRk45vAt+dq25PHIu7RVtH4aKdKC7k/gXWIE22OHVSps4T81WfSJWY9zw/R8qrlTL
	tlfLqRXbKN4TpuDxLLGTVfUck4a9lS+1+9owRV9gN2i+MBQve7FzKr9xcO+rexMdIDp3fwDsNHW
	DMcbiStmbAvf9sszdwyZ8c/+uJrwOKMblGH2nePCO6lhLivp6lZI2kWAHgxJtIdNAxTcgf6t5oq
	lKZCofVK165VRXK6B7YuGKnSTaJ5EMgzJcC0lxA8TYYFa+IA1ZijaqpeUhloXDt4DE4T2kds+uy
	y5sr3AVnVXcf3Jih9r0HOG1sS75FZJHxFIsgWS5AuCSXmzfeUwXhyHNNiXUkbjeQUryMNQThl5E
	cMioXuF8XXg9RF9+fo6VQeAPX/nxq3BM5KWQfO9a9EFd8PT9BfNnaZj91wknQRZ+4jmtQuYE8Zh
	PypcXEh3MUn8NVoRArwDptYIKI5VDkl7gnhqM0+DS5w==
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id 5b1f17b1804b1-4bdd50c4597mr53960465e9.28.1798017030116;
        Wed, 23 Dec 2026 01:10:30 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm213422655e9.10.2026.12.23.01.10.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:10:29 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH v2] btrfs: scrub: do not mix up missing devices during replace
Date: Wed, 23 Dec 2026 10:10:29 +0100
Message-ID: <20261223090100.365002-1-caberliner@gmail.com>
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

scrub_chunk() looks for the stripes of the scrubbed device by comparing
the bdev and the physical offset. But the bdev of a missing device is
always NULL. So with two missing devices, the stripe of the other missing
device matches too if it has the same physical offset.

scrub_stripe() is then called for both stripes. For RAID6 this also
rebuilds the data stripes of the other missing device, and writes them to
the same physical offset of the replace target. If the wrong stripe comes
later in the chunk map, it overwrites the correct data.

With CONFIG_BTRFS_ASSERT the first replace already crashes in the RAID1C3
system chunk, at the ASSERT() on smap.dev in btrfs_submit_repair_write().
Without it, both replaces finish without any error, but NODATASUM data is
corrupted.

This can be reproduced with the following script, on a kernel without
CONFIG_BTRFS_ASSERT:

  #!/bin/bash
  # Needs root and about 1G of free space in the current directory.
  mnt=$(mktemp -d)
  for i in 1 2 3 4 5 6; do
        truncate -s 2G img$i
        dev[$i]=$(losetup -f --show img$i)
  done

  mkfs.btrfs -q -f -d raid6 -m raid1c3 ${dev[@]:1:4}
  mount -o nodatasum ${dev[1]} $mnt
  dd if=/dev/urandom of=$mnt/data bs=1M count=64 status=none
  md5sum $mnt/data > sum
  umount $mnt

  # Lose devid 2 and 3, then replace them one after the other.
  wipefs -q -a ${dev[2]} ${dev[3]}
  mount -o degraded,nodatasum ${dev[1]} $mnt
  md5sum -c sum
  btrfs replace start -B -f 2 ${dev[5]} $mnt
  btrfs replace start -B -f 3 ${dev[6]} $mnt
  echo 3 > /proc/sys/vm/drop_caches
  md5sum -c sum

  umount $mnt
  losetup -d ${dev[@]}
  rm img[1-6] sum
  rmdir $mnt

Without the fix, the second md5sum check fails.

Fix it by comparing the btrfs_device pointers instead.

Fixes: a36cf8b8933e ("Btrfs: remove the block device pointer from the scrub context struct")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
No code change since v1, only the commit message is cleaned up.

Changelog:
v2:
- Rework the commit message
- Shorter script to reproduce the problem

v1: https://lore.kernel.org/linux-btrfs/20261220181211.1017080-1-caberliner@gmail.com/
fstests: https://lore.kernel.org/fstests/20261223090000.365001-1-caberliner@gmail.com/

 fs/btrfs/scrub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 1a721623813..a7aa41cc6fd 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2673,7 +2673,7 @@ static noinline_for_stack int scrub_chunk(struct scrub_ctx *sctx,
 		update_scrub_stripe_len(fs_info, map, &sctx->stripes[i]);
 
 	for (i = 0; i < map->num_stripes; ++i) {
-		if (map->stripes[i].dev->bdev == scrub_dev->bdev &&
+		if (map->stripes[i].dev == scrub_dev &&
 		    map->stripes[i].physical == dev_offset) {
 			ret = scrub_stripe(sctx, bg, map, scrub_dev, i);
 			if (ret)

base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
-- 
2.98.0

