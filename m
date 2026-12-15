Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297266;
	b=soYYzEoAAPEv+nkNm19wn0DuxpmK7JWXflQZXo38UVnEqpPYprVjL9KszXsJzbStStk6
	 oBcRlNJhWhALMoIo6oidCIzYANGmgVMAnwz+zOsS/SGwl4EM3Odn51//ST39TZ8TgGB3T
	 uA7+ot3VPLZe2Mmf9lhA7EY64G5NDG3Zxy8b3uQn3gd2iMOeGu4mRYEZJ8aQGABd23o/t
	 gjth9bUPXabHNdQ2w494Uvh98kzRrhKBDFlLt2XQLxXQivnzY5w4PlowHZdl5jqx/V4x5
	 dRtSYrrEOj+UHaZcSIz9vzbzL4ZDo/lOe084zAmXE8dUlp1dnCPDyonKtVbmKv77ZEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297266;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	b=NzeVHScnnNfiZyamceOa2hrf3M/bSNMW9wbdcj0mctQjQYddDlH52473qnMU5n4Y4d4E
	 vV2qLGDtaaIrCAuDBU0iuaJIQDbOljbIzr9g23fmuhhTEsc/W9l1NVxq5D+2Ob8CFiVwO
	 fjssjwcDr5hH887hZ4Vd75UUQB1KMzqTu/KUnneFwT33FZIRh9C2e4pFNYVHk8HmpoY9D
	 Wm7N7aFDl7+tm0d+bqWGSzhXfIKFnXR9bUcXVKInq4HaJq6IKsOIPzB6xWmZqUUewmZw5
	 uxXXscXJ2iBC9b/r2c/ebkGse03RMXURR/0UE4h/5yRwMqpoxkWC1W2YjjhDyq26ENA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qw/niqvl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC59606A68A;
	Tue, 15 Dec 2026 01:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw/niqvl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297266;
	b=uAb0ETMHoDUl7OKAncNBD0P0QujACumeTGvu3vdzjt4x1CohLmgSm902eErKSji6na67
	 +u+zogheRpU4DfGvxbO2L4YkBSWbx5MsONKnXbpMYE5mRzfN3hNTsMJyixbUooo+Gk6SV
	 rq+4IRpYxFcAQnUrtYW/4TXQnriBQdLVPPhsavVhwaJQSxPW+UhSirUDnMSNsvj1vUkRY
	 M+dstiZlBjyz3yWH0De9bEnTSaV+SZhxISnvQRQiUzE8HPJXbMZN1vV4yG1TA51ycXpKR
	 00iuqgEMMqFTAZfts1Eka7IufRRhznFBgs8uTduw35lEu5zr5XDV9BmhPBcyIikW7eg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	b=N9T6f1CM14XlrOriEv0L8uSmp6ZCTPPCp7L9gGfJvg916N7WeNb7Rkv/Ub0Qy8Xla4m+
	 T5gWPuiFKvaOY2GBiMtxmSQQXU+bI4DzMKkWkNGKPP2bPGN7bAEnMlclbYc7cXghya+zc
	 gnc7Y/xCDr2hMNG2kEcjZL1hslddbeFxHGTssXUpdnj5NFNi9CFUo7OqO+0+Llqy0W8Nm
	 ZGDURQnE/lsvJ4N2fMBU3sHEnBj32Ce5Mgg+0EBmfkd0SGeN8fUmB/5mStFSxIhjEh4Qu
	 fcko0kd0omXHqe3lv5L9QPDrBXK70DxRMZ/tTy32KZkWs2SL1YLIlcRd7vkMlz5i3ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E24BF1F01566;
	Tue, 15 Dec 2026 01:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297266;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qw/niqvlFxxWWOGpWoOXy/Lyo46httk/oEriZqjWX4CtURCxP4k2HbV9elhgFYEDm
	 a9SktG6pv/HrZDdnVwSWAQP4jW8JQnaOgiJVUnMPfr0qr2yGY5ehkIBiphbXi1a3Lh
	 yMlFW+tNibKUcjmexQGzH8atx8QOlrCNwWUJcZbcK+ClJ9yGcLYOV4ODX7qb8jTv70
	 LycNMZEgRY3vbsGDuGCNpw6J/T1YP5+ll28J5AKNtummEw79y6mMHsVhoppXtr46I1
	 Gj1KYyPl+lCyb+9iUjUu1MCwReUEubHRU3mkBuHbLuv+lfiF65Y/ikXWWjQ0ffcMRL
	 0pJ+WUCc0QM+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7251F53ED6;
	Tue, 15 Dec 2026 01:14:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:14:25 +0100
Subject: [PATCH v4 2/4] generic: test that a reflink starting with a hole
 keeps the block count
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
Message-Id: <20261215-btrfs-dio-cow-rewrite-v4-2-f4a25a34c2ef@proton.me>
References: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
In-Reply-To: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4210;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=go9H2IK+5YH7P8/PoTDn3AwJIapQIIojpwYKhOGmIgw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKfm8uh+nCXne8FTK3XrklY/6Vra1Ngy85efieE1WT
 VZ7cvhQRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACby3Y+RYUYpM8fGq95LeBwC
 Nh78/XynsWDvi+UTvjZ6FTcfi187XYnhf/BC5RefKla3HzBdYSO9Y/o59UuS4l8DCmWLXDiunhD
 Zzg4A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A reflink whose source range starts with a hole drops the destination's
extents under that hole. Btrfs drops them in several transactions when
there are many, and the bytes dropped in a transaction that inserted no
extent stayed in the destination's byte count, so stat() reported too
many blocks and btrfs check reported "nbytes wrong".

The test punches out every other block of a preallocated range, which
leaves 32768 extents, enough to fill about 40 leaves on btrfs even with
64K nodes. It then reflinks a source that is a hole except for its last
block over it, and checks the block count before and after a mount
cycle; the fsck at the end checks it too. Nothing in it is specific to
btrfs. On btrfs the bug needs the no-holes feature, which mkfs.btrfs
enables by default since btrfs-progs 5.15.

This exercises a bug fixed by the following kernel patch:

  btrfs: update nbytes for every round of btrfs_replace_file_extents()

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/generic/819     | 62 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/819.out |  3 +++
 2 files changed, 65 insertions(+)

diff --git a/tests/generic/819 b/tests/generic/819
new file mode 100755
index 00000000..15eeb77a
--- /dev/null
+++ b/tests/generic/819
@@ -0,0 +1,62 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test 819
+#
+# Test that a reflink whose source range starts with a hole keeps the number
+# of blocks used by the destination file right when it drops many extents of
+# the destination. Btrfs drops the extents under the hole in several
+# transactions when the block reserve of one runs out, and the bytes dropped
+# in a transaction that inserted no extent used to stay counted, so stat()
+# reported too many blocks and "btrfs check" reported "nbytes wrong".
+#
+. ./common/preamble
+_begin_fstest auto quick clone punch prealloc
+
+. ./common/reflink
+
+_require_scratch_reflink
+_require_xfs_io_command "falloc"
+_require_xfs_io_command "fpunch"
+_require_test_program "punch-alternating"
+
+_fixed_by_fs_commit btrfs xxxxxxxxxxxx \
+	"btrfs: update nbytes for every round of btrfs_replace_file_extents()"
+
+# Enough file extent items to fill several dozen leaves even with 64K nodes
+# on btrfs, so that dropping them takes more than one transaction. Btrfs
+# only hits this with the no-holes feature, the mkfs default since
+# btrfs-progs 5.15: without it the hole at the start of the source is an
+# extent item that every transaction inserts.
+nr_extents=32768
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+_scratch_mount
+blksz=$(_get_file_block_size "$SCRATCH_MNT")
+len=$((nr_extents * 2 * blksz))
+_require_fs_space "$SCRATCH_MNT" $((len / 1024 + 65536))
+
+{
+	# The destination has nr_extents separate extents: every other block
+	# of a preallocated range is punched out.
+	$XFS_IO_PROG -f -c "falloc 0 $len" "$SCRATCH_MNT/dst"
+	"$here/src/punch-alternating" "$SCRATCH_MNT/dst"
+	# The source is a hole over the destination's extents, then one block.
+	$XFS_IO_PROG -f -c "pwrite -S 0xab -b $blksz $len $blksz" \
+		"$SCRATCH_MNT/src"
+} >> "$seqres.full"
+# Commit the extents, so that the reflink has to drop them from the tree
+# rather than from a transaction that is still open.
+_scratch_sync
+_reflink_range "$SCRATCH_MNT/src" 0 "$SCRATCH_MNT/dst" 0 $((len + blksz)) \
+	>> "$seqres.full"
+
+# The destination now has only the cloned block.
+echo "blocks after reflink: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / blksz))"
+# shellcheck disable=SC2119 # the mount options argument is optional
+_scratch_cycle_mount
+echo "blocks after mount cycle: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / blksz))"
+
+# The fsck at the end of the test checks the inode's byte count too.
+_exit 0
diff --git a/tests/generic/819.out b/tests/generic/819.out
new file mode 100644
index 00000000..f93fae74
--- /dev/null
+++ b/tests/generic/819.out
@@ -0,0 +1,3 @@
+QA output created by 819
+blocks after reflink: 1
+blocks after mount cycle: 1

-- 
2.56.1


