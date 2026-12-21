Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836803;
	b=1VZacRMe05YFtOQ7WjIDx/fOx0HI4rbzLqeVUpf6ErkBh+WenrBe46D7Z2TrHnKiu8YS
	 SOEBlWnHEO8XZmu26N5Z4GCJ9KGDutd9r73HUdF+sMyzjukUr6OxTIWLspUBIQfOBSvaM
	 c5m4ljQLbdgP1ROzsNAswkInujTB3K22qbGI7L/YclOX9B6t4y7GiFk80f67Po/8IUgHM
	 yYl59QiZYh4uJbyHu0Fx6nS4OUaMkqVuaUBn04jF7RCorg8ppsoFD5P6dzUjY8axYrRmQ
	 hR8yqS4ztw1WQGfIR8WWG/gLWi7q5wh0BQaXyklfqdWNFyH2vLOGwdRPWGv5A0j4ZWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836803;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx8//Sn7oTHiLwfH30x2wuFChYKdo0DgE05kFb4lOF0=;
	b=WttyzdHF0LCnmQ003r8VgxOH8iEhv75oMxi7RwXCExJbIrDLGdE5+51BjFB1lnfFehtw
	 hAebedx7eiLyuv9QL751tVBREzirxJ4YLYwpRjdFiyx6VWv3qe5OLT30TAsKFyT+YRQ6E
	 yHyT761fLRrmnmM6LmWg7zZpExrFOvlyGSeUygWrU5OVQjv7qEn3QhogBce/U3VRfpuK+
	 PDsXGUfJdSvMrjfu3fPM1NWuFRW5fejOQ95BXp9TQHB0ihRIcoNsKctuxmhN60kZMhQC/
	 5x4NlIO5O1q/OtLVtWK0z9nDO/PgTgMW9SOsTZQ2djJ51ALSnMwoF08ClxOtifbdT/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1tQpHLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82529606A681;
	Mon, 21 Dec 2026 07:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1tQpHLK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836803;
	b=GY0JItKS7Ip6Jp10q4tVOU1dpAqJzUrIJX+8M9O5uObHia5AV0Cjtb4I1d9cD95VVOWV
	 MOwNLvzmZiR9GYkpiJewDJR8XJJ8y/q2JYBWatqsR7tDwBleyqxQmcvlwyuxWa2lTxAh9
	 /lC260awufrBmpOaVfhA6hDOwvRuHwrNf/QdBWMeC1amQcl3U1ScmEkqtCT7+snYbMc7a
	 zjR6vnRDKaIWpcL61AAaUFAmXYsEVveQ88fSJNo1rdxQs9uyeP4O+nxhqIbJ6Mn9o37mB
	 tcU4G/i4elkStDEmM88BXiDrVMf/cTEP7j3qDQt271GX1fcg85rA8OJn5Q+TopcmC2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx8//Sn7oTHiLwfH30x2wuFChYKdo0DgE05kFb4lOF0=;
	b=HF8KBcnADmY06uZb04ckKJExT/Xlt8KrGyEEqisatxgguJ0+m+i4GSCh/6Darqi+yXJT
	 HVzNc3aI9Zp0SAk/dxdyvbc0BWD+tRo3pNsWVuclT5M1uN+f6/OuE1Nlh+tXNFKEJvuTW
	 ++LKmoMZm+CodOH4fFIdyaPcvi5Qb82ThdUM9twk/hHEmSMzvz85qwSMLZpq/BuYOfQUQ
	 m++4P/qTWW8i2FwtQO3m0BgMgMSioznzUB1Gq1LXHFFJvBXwN2z/g2FFt/i7g/PKdYGgT
	 +RD9ga35WhnCjxI4xHnU+YRlL/4Zh5s5g+tPqQi1CTkAZer5cSRYonHWWcczD5uE60g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1D951F000D9;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836803;
	bh=bx8//Sn7oTHiLwfH30x2wuFChYKdo0DgE05kFb4lOF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W1tQpHLKJkpNNPiylyAl5Tqusas+EDsLvaB1JX7O0VhvgInjWaVXWWklMnUrM/hJI
	 WJSsy2lPA6q4VjyLF35HF0Px9jxdokF/FzWHLet7/Tg+VW/g8+Ub4RuCzhBZN2j2U9
	 IqSbMsaeY+OvtNNS9EXDMNkwKW7FgniRgfDt01DAnbSueCXMU/cCdnGdMPDr/XvOUm
	 uP0t0o5+ebp1k2uZs+Zdop1sKuhH4UXabczwgnfYAVMNls4cgtTYUmEnXFPXWT3Z5/
	 xarw7bwrRVqH7rzBVQDN4OQwFg+PqHWMzsi0nMXdd7NinghGugpMC2llIeypLjhuX0
	 fVduUSGRwo+/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 717EB55FEB;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:06:42 +0100
Subject: [PATCH v5 3/4] btrfs: test a shrinking truncate close to the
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
Message-Id: <20261221-btrfs-dio-cow-rewrite-v5-3-241007f7ff21@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4144;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=C+7oz8+VQPjZdlZEagXQHBPngaC3Edg/cCzNLiweDbA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/9n//k4h58hctqc9ZbGAf8tHgv8PLN/44VPLMEHT
 0bMtSvW7ihlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEhFIYGZbtWLXr/GXOH//s
 C+Nm7GG/mDvnh4h3cO82XRvhiCij7dcZ/td73rNV4ZTjlz7SdfHqzm8MYVWt2wUd1xRF2toW8f/
 6xQgA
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
 tests/btrfs/368     | 70 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/368.out |  2 ++
 2 files changed, 72 insertions(+)

diff --git a/tests/btrfs/368 b/tests/btrfs/368
new file mode 100755
index 00000000..d4e0aa8b
--- /dev/null
+++ b/tests/btrfs/368
@@ -0,0 +1,70 @@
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
+# A nodatacow write reuses the leftover extents, so the count stays right.
+_require_btrfs_no_nodatacow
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


