Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790334;
	b=ju37UYPtMU8NaRyFteIPJGHnj03+8M9q/kxk1XLAp0unkOihLpl+oGfntQfW4dvx0cHa
	 r8XBvNncFhB9ZjDbnBDIBtcg1SZfAcKytXSWyQItFcUh/Tr3qxLalRvAIbdHFWm+G2fS4
	 6Bi6kET+CD7QosLRfXtIAproE1kG7LDdAgVfp+9ccG0aK+SSA54vWqMF+GWP9cAZ3cyjF
	 at6VvyVP+XYr7U7yInSyCu/mqJrUDRsAF5+U1+uEXgTtB51e7ead3r5PXRqxUicCzYvEO
	 NDsFx5SGlOJ3NFm1gRB90RaRRLzLCjS1aM9csgR/dw50wu9apF+otCq3hYb6qgDaJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x6UPrPIYQ3No4wllkSQdWifqD2f7RNdi+IXgoHp/ysU=;
	b=s91Te1yo5Gpbh8m19o7gkAvHrZkLvWIA4cF3HN5kc1HLa/upmFKTUXyREXn9cnis5zMP
	 v3fywHmtvOXQW3le3vdF2gkfHELheNmAwGaIsmC3+wfZT9/xlTv7yiFn+LngveDPxvdnp
	 zbG35PpxkuQYJaJ1IhaLB+xOavCsoZrd+onmf85j5sUsOo4MYY8UmPyxJVrHds1CTVH/d
	 YODNtBAlebO5Gy1Wi9lmtUCnd4oQdGIxxDERjDcUE3kwDPcI36OD87FFMdGxvlEO8SIQd
	 89fpVwn9eHtL8WjJ3UBzC3okMVcSFLmmDqlYi+n1KWlMmysFCG7dcFh1GkReU1bQrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW7AzPy3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C480606A339
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 18:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C480606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW7AzPy3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec860521d9so2963465f8f.3
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 10:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790333; x=1798395133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6UPrPIYQ3No4wllkSQdWifqD2f7RNdi+IXgoHp/ysU=;
        b=aW7AzPy3rBpHAdfEmJdOuAbaDatzp6FadEj6FwMbPZtlUbGOQpcwUCtZNZtaS/dL+V
         9QBH7FoqY/8C0NvcTiGBM9jDOqT4aAxuRiN/Ekkt2NB5TwTwbKNs1hCQgjw0qqQZTaWb
         UwPSYRInze1upabhFOJvTN6GB0QIiFmmRwTue2+fhlA92mGRS/jzaka0gk2ElqPloqr6
         r2woViEaAuQ0cNX565HsvuEwLcJMIm9p70629NPiCJdhd1UTm0vcTpb0IoObwGCis/+x
         /ocUz+n9N9P4qtZEx4Yb+EMP8O9XJr9I6sUKmTKLVMo62XI2UfoVB8cclb8n0c8vfPGj
         4yjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790333; x=1798395133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x6UPrPIYQ3No4wllkSQdWifqD2f7RNdi+IXgoHp/ysU=;
        b=ygfhsON1M5gXvzolUL1GmgTZa4MOqMzQWflJW8HOrbXtNt0hhz4qLw9m5lD2JB/R/Y
         4Ql2IkoVSd2HcqXJHzAj1RYNhy4tuJBeejpcZSqfYeE/SSJv5uJsNg9Wl4qRIGweQ+Cf
         IrMzHRocZ3hGoTAoMoj4OImkaq5cVKl8vJ89KAwSUvDvDDhqBtN/EhmLSs+79AqVSYmw
         9snIg5lRmivMkYCIKGOBS8tsIRFsmqUkEehnt8Y8cWk11f0Of3sAdsfXdpRjjXYbfASi
         bmCdvmguh7U+axUqJMi1onFRRaRTB4zEUNq9z1lY7f2mQcy69ywkE+xlzqcrRTv2bYDV
         q3tA==
X-Gm-Message-State: AB4q+uFygFLrSpETCLV+LYK2ISyxh2fKJMK55GM0S5peQnIy1SKKekc6
	FSzAvjkHdJnBYyiGyQrHzJLvairxVRECJW7wU7S/sMzW8GgZnEQKdSH+y9lCOg==
X-Gm-Gg: AZFdTZfA/2vp9P2F2ohZSNK//xyjf0HnFqgbv3q3sRgZuh5xxxfHi6JBMkcDDPeWnaR
	VBI+0o1w+BfSc+1Y6PNBV6wAZbjIACCDQ1Mw6CcYuNkaA2hkJmxml1yiXE9jcPHtV82VmNLlZMN
	MxqNnnwnvVvEMADFM4FFTZ48k1ui2anYTOMZt+ZRlJt46sYkFrQ/tc+68NCCIDuSuRJF3vTQkVf
	MXpm8MzIH8Mme9QQT5IaNnvzmOKOmhVD01rku8KLbZMsWQCBiZPYOZGOSFCbjyXgjlCApwCYBHp
	KQKSN07h0wqynVULvTexSQ6i6wP5bUWXGyDK9flP9VR2MJma8zpq/bUhN6fjmHZCv8X2WeMG30Q
	+WtRKFGdpK69DJMKtmJcoft3DmlC5QmaKitozAEzYuUs6JkEGrc1aOEihp5uTHiUvEHGSuV+Ast
	msv1SBIzNCcWrYcwQbWY6koBJxkOKPYxCShjwo4PDhLwJxlssP6dQ0VbIVdwJYT1juGhQOpWNkY
	SKUBSUfaeTTAZ0ugYUw2M6SsLl6yxsYYyXzpNm4LmKCCTQf2ZIXRJFfe817akG54lxtdAGMh7V7
	oix2Jb3xJIOWByrQ2P/Mu2PHG9U6vOuI5QsjXHKJ7Vf/4jpmnObEDd6OtB6FJOBlg80COu0nUcV
	2AQzkZfsRwNPCRM4FRJvVs3odI71Q/4JUj34Afdee/A==
X-Received: by 2002:a05:6000:4283:b0:4ec:5562:2023 with SMTP id ffacd0b85a97d-4eede7b7b25mr7913513f8f.2.1797790332617;
        Sun, 20 Dec 2026 10:12:12 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db20:1100:ea35:878b:3ab4:9833])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm12624841f8f.47.2026.12.20.10.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:12:12 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH] btrfs: scrub: do not mix up missing devices during replace
Date: Sun, 20 Dec 2026 19:12:11 +0100
Message-ID: <20261220181211.1017080-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============8777018441100518028=="
Content-Transfer-Encoding: 8bit

--===============8777018441100518028==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

[BUG]
With two missing devices, replacing one of them can write the content
of the other missing device to the target.

Example: data raid6, metadata raid1c3, 4 devices, devid 2 and 3
missing. Replace devid 2, then devid 3. Both replaces finish with 0
errors, but 100 of 200 nodatasum files are corrupted, and a scrub
afterwards reports no errors. Files with checksums stay readable, but
the bad blocks on the target have to be repaired from the other
devices.

With CONFIG_BTRFS_ASSERT the first replace already crashes in the
raid1c3 system chunk:

  assertion failed: smap.dev == fs_info->dev_replace.srcdev, in fs/btrfs/bio.c:909

[CAUSE]
scrub_chunk() finds the stripe of the scrubbed device by comparing the
bdev and the physical offset. All missing devices have a NULL bdev, so
the stripe of another missing device also matches if it has the same
physical offset. Its data is then rebuilt and written to the target at
the offset of the same full stripe. If that stripe comes later in the
chunk map, it overwrites the correct data.

Before commit a36cf8b8933e the btrfs_device pointers were compared. The
difference only matters for profiles that tolerate two missing devices
(raid6, raid1c3, raid1c4), which were added later. For raid1c3 and
raid1c4 the extra write has the same content.

[FIX]
Compare the btrfs_device pointers again.

Fixes: a36cf8b8933e ("Btrfs: remove the block device pointer from the scrub context struct")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Tested in a VM on for-next fbedd949320b with the attached
replace-two-missing.sh, in all 12 orders of two missing devices out
of 4:

                              before   after
  crash (with ASSERT)           6        0
  corrupted (without ASSERT)    3        0

In 3 orders (devid 1 first) the second replace fails with ENOSPC, both
with and without the patch. I have not investigated that.

Found, analysed and tested with the help of an AI assistant (Claude).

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

--===============8777018441100518028==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="replace-two-missing.sh"
MIME-Version: 1.0

#!/bin/bash
# btrfs raid6 data, raid1c3 metadata, two devices missing: replace them one
# after the other, then verify.
# Usage: replace-two-missing.sh [devid] [devid] [mount option]
#   default: devids 2 and 3 are missing, replaced in that order, nodatasum
# Needs root. Only touches loop devices it creates, but run it in a VM:
# with CONFIG_BTRFS_ASSERT the unfixed kernel crashes, without it files are
# corrupted if both devices have the data chunk at the same physical offset.
[ $UID = 0 ] || { echo "must be root"; exit 1; }
die() { echo "ERROR: $*"; exit 1; }
A=${1:-2}; B=${2:-3}; OPT=${3:-nodatasum}; case $A$B in [1-4][1-4]) ;; *) echo "devids 1 to 4"; exit 1;; esac; [ $A != $B ] || { echo "need two devids"; exit 1; }; N=4; D=$(mktemp -d) && [ -n "$D" ] || die mktemp; M=$D/mnt; mkdir "$M" || die mkdir
loops=()
attach() { last=$(losetup "$@" --show -f) || die losetup; loops+=("$last"); }
detach() {
	local l
	if grep -q " $M " /proc/mounts; then umount "$M" || die umount; fi
	for l in "${loops[@]}"; do btrfs device scan --forget "$l" >/dev/null 2>&1; losetup -d "$l" || die "detach $l"; done
	loops=()
}
trap 'detach; rm -rf --one-file-system "$D"' EXIT
check() { sync; echo 3 > /proc/sys/vm/drop_caches; local bad=0 f; for f in $(seq 200); do [ "$(md5sum < "$M/f$f" 2>/dev/null)" = "$(sed -n ${f}p "$D/sums")" ] || bad=$((bad + 1)); done; echo "   $1: $bad of 200 files bad"; total=$bad; }
for i in $(seq $N); do truncate -s 2G "$D/d$i"; attach "$D/d$i"; done
mkfs.btrfs -q -f -d raid6 -m raid1c3 "${loops[@]}" >/dev/null 2>&1 || die mkfs
btrfs device scan "${loops[@]}" >/dev/null; mount -o $OPT "${loops[0]}" "$M" || die mount
for f in $(seq 200); do head -c 262144 /dev/urandom > "$M/f$f"; done; sync
for f in $(seq 200); do md5sum < "$M/f$f"; done > "$D/sums"
detach
for i in $(seq $N); do [ $i = $A ] || [ $i = $B ] || { attach "$D/d$i"; btrfs device scan "$last" >/dev/null; }; done
truncate -s 2G "$D/n1" "$D/n2"; mount -o degraded,$OPT "$last" "$M" || die "degraded mount"
attach "$D/n1"; n1=$last; attach "$D/n2"; n2=$last
echo "missing $A and $B"; check "before replace"
rep() { # $1 = devid, $2 = new device
	local out; out=$(btrfs replace start -B -f $1 $2 "$M" 2>&1) || die "replace of $1 failed: $out"
	btrfs replace status -1 "$M"; check "after replacing $1"
}
rep $A $n1; rep $B $n2
btrfs device stats "$M" | grep -v ' 0$'
btrfs scrub start -B "$M" 2>&1 | grep -E 'Error summary|Corrected|Uncorr'; check "after scrub"
[ $total = 0 ] && echo "RESULT: ok" || { echo "RESULT: $total of 200 files corrupted"; exit 1; }

--===============8777018441100518028==--
