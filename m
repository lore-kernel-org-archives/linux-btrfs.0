Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836803;
	b=e5hLjlWpQUa3rlsbqEDlXs2hMYrf+CWdiq2SC/gb8hnBby1rUG2PgCadE98Xsh98F5ky
	 ZiYh3xY+3//8ICumPupE+zshb8TNW+Lru9vQKLnjOROqMYngih44rjwme+DuYmuxRH2qR
	 /moIXm4hVvqRjAyZ4c7rbDehKVZ+R97B/WgKYP2reNHIydEbu/NYFig7Ce6ew+FEOrk+4
	 hiiyZMIJ1KFA40XpQSj/8rgxX+op0G/QC817RduoKpBKBivWr+ag3Q2RScgajMc5ukpVJ
	 4vxcuhekGh2/3vjB4ngxtXgmrNhVLdoEXWJQKB0IEtc9mpu4q4i94xtW4HLU9kf36lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836803;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	b=4hdB/VuWVe+XSt6240fcGRZ3UVtDBeNEHkTU5Kh/EuWEMLIvfgMEWEBR3QYCiHQKn43s
	 mqTO8FQWqVng8eq4KPz7X+yB6+a6YisbWEXRzyisWu8Hg37bfvmQl+W7FMOSoWJOCjBst
	 WzJrEpjKVZO0+ey82I6Er0I7QducmlQJfS6vqAfQT+H0NeQQU0G3P4GMNsXUgYomQcuf6
	 g0YMaIuhnUboxF1A+7EecwzeYYRDnBwjVeoMtP9pCpjeF/Dx9qGqxZ2VIyIhVRhSFEhLA
	 fRa262FaJDONWlZl7zn6izAOGML/GI+ZrP++hVYf/e3Nop+ebDvqG6Qap85JxxY6PNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gf//Zic1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D819606A333;
	Mon, 21 Dec 2026 07:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf//Zic1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836803;
	b=aqMCKRoSg7fFAksnumoLiQH5TOIMsaytBvddHA+seHBp2LJc/H2xBTQk07n/doRadPeK
	 Hdy6hpJgwVCHNmRSrAU1AduosGZ/xJSux3oEbEOM4QecCSA66OcL1IAAQlV7UC4SW1enP
	 MZGFRt1jhsHkIkp6wi1BqFfxDCeAWd3Kb3hjUg38XuDe8nBlyOf2VWRMjNVi/PbP/enlA
	 IGJuFKo3fHVTOtMj3cm38sVU1k/0dBLFLKNIn8vUd4aWBox4sb+P10GMF+1q28KD1Jfaa
	 1UcphHXBc0dBYU85Zc51nlSHUSZnMQaHxRICcpBh/KHX1ZeU6jEsv0FTa22W0/VtB4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	b=Bw1J1MARPdwKL/CzAGnk5IsKc/AKsRog709x6bWA8Vml37CD1l9D9WDG8wRWO6ttWRO6
	 LujicU/HfPR69OYDHBdYppIEz9UpQq0/P1O+jJBm5EvmzP6ciKTqzj2MchdwpuI380CRs
	 xIHZwT3wK1D3sCD2W0Zs72xoUuorfzVkkq3RH4fXBtwzhx/I0WSeGJQ0eEsWzUxsf8xP2
	 KMkPskWnous8CLM7TjROHGZ+PrMN8Q2yTOBT+ZVPG+f3T7fuYCUaB2nemsZgRyG2gM8t6
	 Wn5h1VyuLAWW/0JAc54lRQM3nMtuds1kgdZ7SX49voVaJ+QxEKIfTXc0AfU3XKcQWAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8D0D1F000E7;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836802;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gf//Zic1es2GyHKsP+/V+QvloewbDrLwajN+XpZg7R1vaWWSrILXI5ZdIdpLBOMWS
	 8iQYYGtx9klBaxm5w3Ewz9T9xiAqRaGBD2YfJZUWvfsH0Eje5mUDpgec1DUZZqaIsr
	 p6Rd2UEb5M8rpInHuX2onZMw5hUPd3wEk4WkA5/mB8HNZiky6AkQP+S1OlqGgjajku
	 2F6i/PcnpYEqO5Y5pStEHoHDz8iWQEWdeq6j7kIb/XBDzfimq7yg47vaW4RCisH+vr
	 AX7mEfbRWPw+1QbfK5+QVaJA5lpnzaDyKswW0VSzJtYBMwKr/QlPETO4jmR5i4/GbA
	 RdNLoxC9APBGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A0B255FE3;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:06:41 +0100
Subject: [PATCH v5 2/4] generic: test that a reflink starting with a hole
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
Message-Id: <20261221-btrfs-dio-cow-rewrite-v5-2-241007f7ff21@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4210;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=go9H2IK+5YH7P8/PoTDn3AwJIapQIIojpwYKhOGmIgw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/9/2me1z3sUVCF3RneK8N9qf4eLS6uXz/GaU1OyV
 GTOjTNrOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjARg25Ghtk1Pfv8O2ZaKXBp
 F0w+ycRzc+KcHcGfffKEZH7Lat3StmZkWH5pR5/Y3bLSI0/OS013ntc0OVx0ojTfkueRq/ODZj/
 4zwIA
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


