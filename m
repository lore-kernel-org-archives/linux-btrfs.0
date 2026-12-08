Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693332;
	b=O63JIUFOr5USa8asp0l0YQ29P7VtuIrGp2X3rjB/nv/yRVPxLJ2gepPNWne5BD6VZYst
	 erUedQZzPV+o4603f37e/8R2UZL0pusfgF24dbqMVfstMzs+wMX1oJm8kZ3sF41qcvQGr
	 L8UJKvO3r76OrFULuNQlobSz6DwYpDn6rfLofFIlv9ZQSj6nihh6L1tp8KEizeyOsqtm1
	 /F19LRkpA6aZmizyNUPmLU50ecfUfIUPtLD1Cftv5+EPU0kq/5Fgik1QSwMUaBRlhGy2g
	 hfbSwb71/eqlAYFz09RMqRk2NWQFGgmjL6Z/QTDOlMwkv5Q1gVmSvFTKB5iKxf7I+0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693332;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o831Hix9fjWCJM8FMZEpzK4QvLbyiBz9OwjECQieA6Y=;
	b=3oF2YT3ibyfG4xr4iPJYFCMpOQ0QGtFKEtpCbkpUux0u4N/zguL8AGfkIvHUooDcXABC
	 0Wcl9I0DgaQScVnzECLqijMjw0KesQy367lMzvA4U0yDrK1CXrkDCRG2Gk5HPr5iCo+5M
	 QfGGw2e1lqTyFli69xXm5tgy4TK1swncW436NBuKPxSs5M581LHk5Li0rdEoTdqELjnCT
	 4BAMP+JPS9jyV6xgBI8PkDA/hnG3d1uNP7zkucagQ9OmJ9t3Fmo+5ZxiWi3hSepDZx/UT
	 F04dQRbKtHymtFoYG/Nj6HnaEX5Lcim0PorI5oWjA8jZefs+9xxie0E8PIA1LC4qRGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+efGWE8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692F3606A689;
	Tue,  8 Dec 2026 01:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+efGWE8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693332;
	b=VOC2vjTeqzcuhjPEDwvhZEPs6jwTHkZjMurosGve0ueEsHGQcJAD+oqhH3p0HXxp4Uxi
	 e0NHeetlFVBYhSeH2jTvtp+XwAXfC3eN0H9vuHobSEDa5ESJikGx4+RJ0tJVmolHoq64+
	 qMWqzNqW33JpJNnxdc497XVk/t9BvJ4Rh6eJGZy7LtDPMX+/wrTgbdn5Lm6N6QH0VtQ8j
	 xLkyX0IlCKUiO5elAzRzbdkTCUTioQl+vndXn/a72PtBTyAtIkrt9TIueCjt2pOmq0/IQ
	 ubk3DcvgODl+4noYsLwWiz5K+ZKukKKLUNeAYAgAI344X623vO6k24aszCqhYtUG6YQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693332;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o831Hix9fjWCJM8FMZEpzK4QvLbyiBz9OwjECQieA6Y=;
	b=oK4wCIGPELJReztlJSbv+gDfKQe8Uqd+/f31jucUOpQenmglWgCxq2vHaPpM7VvGWc0h
	 kYoiIU5t4Wt56Jxg5rdNWOE5uGttAQ2vYVmrzSvrQc6lSVIW7W4kSSXE2pY83wp9lZKpl
	 HyzxkdbKUxTOHasTT6z5+iCHClGx7hlIfkbU06vNYIWMxZaY7hp+OP/TJFdYq4A88HFre
	 v+MJGtX5loWfEkalh2wf60rs0iUzDzO0CDQhlgMy58kRRxonLH+Npthh/s8trzSGw0M/9
	 gghLvDjmyE0Joie00R37n6ZuPDeivKkNfNYLIwsdXtUY8kE9HJjHYT0nsl7/ZbIFstg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFAF21F00A11;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693332;
	bh=o831Hix9fjWCJM8FMZEpzK4QvLbyiBz9OwjECQieA6Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N+efGWE8bpheRnes1/F6div+RPKjpJiewaenqxQhPgS6YT0NAdcxkl5rr2OPgD/iF
	 9wqvpEjWwOG1pT3SjLVVWwXk9YLo9VnksONeUzHNmPENgnKZkyxn8Xb1v8uSAbMEae
	 NQMuS4UwWbzXJaywuqjNWggmdCp1pAqTc9ikXEIZJYZqxx3lsGK1KqgL9yUtuDtwgS
	 EhojK8T5yuus+Bh5fjq1yuP2PISVBZjF2VhHfMF051zFBdrAW1xsV/+ffxMTrBITij
	 O273hD0/Orwf0wS3RJo1Z51oQU0JEDO1MuD0lcJ4VLvUCu7DBvWoWH3UbeQdbjNIcy
	 h6XQQIyJemQ5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 72E8E5105E;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:28:51 +0100
Subject: [PATCH v3 3/4] btrfs: test a shrinking truncate close to the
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
Message-Id: <20261208-btrfs-dio-cow-rewrite-v3-3-2d3a7df21a38@proton.me>
References: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
In-Reply-To: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4037;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=bH1/Nw6hVk4jMy/QKllxNYqqJAFgbKv9LVmReP9xjnA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx2MB077L8iayhYoLxy8q/fLos2RzpM29FTOvpX3Wlv
 fJdX+U6SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJGvcxgZlgrKyfKWXG4wsevv
 zIu+/HLB2+j8Y63fTZR5HbRcTgWEMPxT8ny1vki8cUNKxV/VP/vuf7Y8k6/MZhhW1z3nsf7Huxq
 cAA==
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
block of qgroup headroom, from 0 to 192 KiB, writes past the new EOF,
and lets the fsck at the end check the byte counts.

This exercises a bug fixed by the following kernel patch:

  btrfs: do not enforce qgroup limits on truncate transactions

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/368     | 68 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/368.out |  2 ++
 2 files changed, 70 insertions(+)

diff --git a/tests/btrfs/368 b/tests/btrfs/368
new file mode 100755
index 00000000..2ef2812a
--- /dev/null
+++ b/tests/btrfs/368
@@ -0,0 +1,68 @@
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
+max_headroom=196608
+# Every file keeps its old blocks plus the 1M written past its new EOF.
+nr_files=$((max_headroom / blksz + 1))
+_require_fs_space "$SCRATCH_MNT" \
+	$((nr_files * (old_size + blksz + 1048576) / 1024 + 65536))
+
+# The truncate fails only when the qgroup headroom fits the write of the
+# block at the new EOF but not the truncate's transaction, a window that
+# depends on the node size: try every headroom up to 192 KiB in steps of a
+# block, each on its own file.
+for ((headroom = 0; headroom <= max_headroom; headroom += blksz)); do
+	f=$SCRATCH_MNT/file.$headroom
+	$XFS_IO_PROG -f -c "pwrite -S 0xcd 0 $old_size" "$f" >> "$seqres.full"
+	# Qgroup numbers are only updated when the transaction commits.
+	_scratch_sync
+	# shellcheck disable=SC2016 # $1 and $2 are awk fields
+	rfer=$($BTRFS_UTIL_PROG qgroup show --raw "$SCRATCH_MNT" |
+		$AWK_PROG '$1 == "0/5" { print $2 }')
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
+		"$f" >> "$seqres.full"
+done
+
+# The fsck at the end of the test checks the files' byte counts.
+echo "Silence is golden"
+_exit 0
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


