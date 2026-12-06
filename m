Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580930;
	b=GSkdaZGf7SLux9mS7IEirMFrMeZOh1WFIPulxnd2rCenbnSD+LhdYSGNFr9NU3Bow2qh
	 6EHuivPxgCSirN6gqYTBYfNMW/EzX7T8ExofHJlgWgtqfPDMJQECFz7H1FHLtoaZdNXV/
	 UcrizPud2CgMY2wDmbAT6Pzi4Qmh/GHweaZXieLKt7fWsLmHGyehS2n03rR7v1+0ShkdD
	 bNy8RBGqbF5W74YmitFssUHK/ZF8BCPhg6tRFGJUOvSGWK1iFQ7w705fRjYbkZCjF8MGV
	 K/In8Vll1KkijSMunG0OAttTLkftqBtdtkTdZcHV0WO8VIBmH4jgONBxaeH+W1WgeOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580930;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xo7aJnLsXclOct3VQYTf6ujWboXc5c18meBb58CAgx0=;
	b=1F615FFGB/a1/S1FxM9/pVMjVmSdU/5xT6Nf35OanfpB4MBrOJ0O/Y8IyqTF7GJb03kN
	 rVOPtiBkI/xH7lA88WTSYgmAZccIg4/VHovuAOdNaKobVOeF9e8hzJ7go8LCnVjjj2gkr
	 5lkcwLx6OIYuex6Ikq8ng38FZ112/nNG11qnIdFpeEtwfiQbnp1PlmGSw955zPtGMlc0i
	 QIytTDetL4GkZvAoF/OEJGSM6bLmsnWdZIY5jX9XrF/5o0UCSVyoAsAjZwOLU2ItoNmkd
	 ACBSEow1UQ07WppApuWc1Axk52NIQbL+gOmz39hgL2HUCm2f+KIA2m4q1/QR3T15DPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElyB7mHb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A82606A334;
	Sun,  6 Dec 2026 18:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElyB7mHb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580930;
	b=s4IIsB7i3aMF3EMLeMP0OHuAX8VCI2FlN3sgwHkh7wuYOUabFez+FGm9bAY1bMw4ECN7
	 5FzI4GK7Ij0msMh3/YkEuG1QA3QR5saPn6Im004fbcr6hQUdOKA58RFOKV6yoiTP5vKxD
	 aOvHIKn5O3ofexCtHhzskyv8BDquMzYk1+uARgkfaVg/QIAyJuvPuA5nzQeZY1KlwEWBm
	 yXv1+sIAsCn7ktoalMSD6g+uhwOutomtlbgphDr6zht7fZ1gmlGcK+lhM25B/OGt0y+IE
	 dlUudP8E8GVl+JiLFkp4I2nYnKz3BDqm6XVqSBkfSbETZDGSxqSQb39Jk8/KrfUakmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580930;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xo7aJnLsXclOct3VQYTf6ujWboXc5c18meBb58CAgx0=;
	b=xks8m4EWzURnjacldNGqSLFoeVgDzzFmM9UArrQxVzorg0W7d3h44Xkcz/BbxJt8mG8U
	 FpNYiWVy2xEKjh84EdD/f+1l6ajCpW/Hx7MTM0KUFZWsX6lJwMm2t/OW12NLvy0O1eumj
	 kl0HAxnDY62oXhzK0KLspfQcPJyMj3i6SMFOUEqFNawQvfC3rZGslLK7Y3Cw1omTsYqZf
	 78sgPFTG0mj+mFTb5yfLubGtRJDRIwJ3JE/VL+5CyLakn91rdxlABCclFaKhjeaWsp0Zn
	 Mb9OMoQ31qLqUBYL7/6P4Qrj8iFAZcIfBU/MiSfraXXvE3bKqgc7v2SODK8dAPOLbOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4672A1F00A10;
	Sun,  6 Dec 2026 18:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580929;
	bh=xo7aJnLsXclOct3VQYTf6ujWboXc5c18meBb58CAgx0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ElyB7mHbyfZIb/nMDRBkz0ZDlij90KvRngx6B87puYoVtKGWmrIaeamS/DkBKG1wM
	 uA0bdDK26q5nTRZTwIob9etfFlt6rOgpTKYm4f7o+5YpMuD5wzABjBadX4UWE8+JWk
	 MpUa177jRQVJyJJ2+vvOMqJ2pMt1E8OEBM62WCxK3TnEpPXFKycXDuOXBU6vrbsWTv
	 Vy+xNLga8z28TqM2djHVyJaO63kV0ZvBzlUGOFMB1efn4Rc47FjB2KesNOIRn1FsSh
	 ks/GLg5yXhvysHdAFawBPw2uz3aff+KXeZ756Z8KfRvc8aZorZpja1uRVmJGcMg9Wz
	 HwX5Vkjq8/W/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA8D550855;
	Sun,  6 Dec 2026 18:15:28 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 19:15:30 +0100
Subject: [PATCH v2 3/3] btrfs: test a shrinking truncate close to the
 qgroup limit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-btrfs-dio-cow-rewrite-v2-3-0cf467e5a845@proton.me>
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
In-Reply-To: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3551;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=6WQ5G9zBqcA1698a8fT3Y3sNumZnV0jeS28Af2oCuZ0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRZfYsPA+WXHwro/fvsf+XS4v/SH38/YO3IaO0/Kmfz
 cqLIsG5HaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjIyuMM/6OZ95dPvqLVqfN8
 uebC3duvRlYGLhB83P3yYOD6LxMDrZcz/I/YmqNl9EvcVq7iIG+ew7M3k6fsC3V08HNP3+j+Rfb
 wKwYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

If a shrinking truncate fails with EDQUOT after the ordered extent of
the dirty block at the new EOF has lowered disk_i_size, file extent
items past the new EOF stay in place. A later write past EOF then makes
btrfs check report "nbytes wrong". The test truncates one file per
qgroup headroom from 0 to 192 KiB, writes past the new EOF, and lets
the fsck at the end check the byte counts.

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/368     | 65 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/368.out |  2 ++
 2 files changed, 67 insertions(+)

diff --git a/tests/btrfs/368 b/tests/btrfs/368
new file mode 100755
index 00000000..2356d4f4
--- /dev/null
+++ b/tests/btrfs/368
@@ -0,0 +1,65 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test 368
+#
+# Test that a shrinking truncate close to the qgroup limit keeps the number
+# of bytes used by the file right. The truncate used to fail with EDQUOT
+# after the ordered extent of the dirty block at the new EOF had lowered
+# disk_i_size to the new size, which left the file extent items past the
+# new EOF in place. A later write past EOF then added its length to the
+# inode's byte count without subtracting the extents it replaced, and
+# "btrfs check" reported "nbytes wrong".
+#
+. ./common/preamble
+_begin_fstest auto quick qgroup limit
+
+. ./common/filter
+
+_require_scratch
+_require_qgroup_rescan
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: do not enforce qgroup limits on truncate transactions"
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+_scratch_mount
+blksz=$(_get_block_size "$SCRATCH_MNT")
+$BTRFS_UTIL_PROG quota enable "$SCRATCH_MNT" >> "$seqres.full"
+_qgroup_rescan "$SCRATCH_MNT" >> "$seqres.full"
+
+old_size=$((64 * blksz))
+# Inside a block, so that the truncate writes that block back first.
+new_size=$((24 * blksz + 2160))
+
+# The truncate fails only when the qgroup headroom fits the write of the
+# block at the new EOF but not the truncate's transaction, a window that
+# depends on the node size: try every headroom up to 192 KiB, each on its
+# own file.
+for ((headroom = 0; headroom <= 196608; headroom += 4096)); do
+	f=$SCRATCH_MNT/file.$headroom
+	$XFS_IO_PROG -f -c "pwrite -S 0xcd 0 $old_size" -c fsync "$f" \
+		>> "$seqres.full"
+	sync
+	rfer=$($BTRFS_UTIL_PROG qgroup show --raw "$SCRATCH_MNT" |
+		awk '$1 == "0/5" { print $2 }')
+	$BTRFS_UTIL_PROG qgroup limit $((rfer + headroom)) 0/5 "$SCRATCH_MNT"
+	# Errors are expected here: either step can hit the limit.
+	{
+		$XFS_IO_PROG -c "pwrite -S 0xef $((new_size / blksz * blksz)) $blksz" "$f"
+		$XFS_IO_PROG -c "truncate $new_size" "$f"
+	} >> "$seqres.full" 2>&1
+	echo "headroom $headroom: size $(stat -c %s "$f")" >> "$seqres.full"
+	$BTRFS_UTIL_PROG qgroup limit none 0/5 "$SCRATCH_MNT"
+	# A write past the new EOF, over the old extents if they are still
+	# there.
+	size=$(stat -c %s "$f")
+	$XFS_IO_PROG -c "pwrite -S 0x11 $(((size + blksz - 1) / blksz * blksz)) 1M" \
+		-c fsync "$f" >> "$seqres.full"
+done
+
+# The fsck at the end of the test checks the files' byte counts.
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/btrfs/368.out b/tests/btrfs/368.out
new file mode 100644
index 00000000..57f74658
--- /dev/null
+++ b/tests/btrfs/368.out
@@ -0,0 +1,2 @@
+QA output created by 368
+Silence is golden

-- 
2.56.1


