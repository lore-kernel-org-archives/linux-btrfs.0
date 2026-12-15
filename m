Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297267;
	b=0xxUZkqbIyL60rvT6HeonAjYcdkRaeyT4tuPnD5HrogbtQFmHryyWYuoztR5WGOMSUKp
	 X4ye6dmTOSK5m+oUZgVrlL5TjLCMHU5j3CnvD/y4bdCplDunfPb8w/BkbInjZoUE3usty
	 L9Zwt+1LUroEEjhe05QbGP8+YGmQmJbKOxWbzlJZc36tXV2rVX6nXX7+nK0dW5hYb93ca
	 yL6aLz04sO/B1WDxIo9SwHVOJSwztTXC3B6jDS0k0BI7vFZ4kvWhJvSMpkRiuc7+lP9LX
	 sy+IQGatolvan84ZwO5Sj7SUSVIXGKCgJvW/eKR5WjOchyXg7RncsvekvOWqIx0CFog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297267;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx8//Sn7oTHiLwfH30x2wuFChYKdo0DgE05kFb4lOF0=;
	b=j/yyOdauFlwI9CIchu2IYt7lxdRqmbFtPHCEoZiSO3ZOyh2TAa6rkFy3/59O/r+VJmJa
	 WIGmT87887ElooONHjsUaV/yczDt/5B1ytU+1yslONgryXIHfhWh5TGFLi4crT7uVkdzN
	 qo+zevHqnulDlNZcaW2dzU1PbS6dlf4YCEnmcr9DwDl8dIhkp5QeTxAsRwcZUnr3sF0XR
	 92YwSejt5/IJq1DJN8GV5w+Wxc+sNaTs7dXGxW8bSruhpdWVaYSgiWTdyWzk9mFkROKur
	 Hc9U7k1amPHyPAk1Px6qhizmlqdeWfSddDvxizl0pTyLDdVWNJronvQo1flEMcG8csA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdbyyNXs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301F3606A6A6;
	Tue, 15 Dec 2026 01:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdbyyNXs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297267;
	b=Q0iy436x3Ok+LiMP/20szuFQN+YXAIXyQ3xMxwrSR0aG7btv8RU+bZGhhmglJ3TWS8CU
	 leEgS3EJSF/93BS+/3812fNzXenesmUfIoJQyVt/ixBCs1/G1g7BCcLDCrtO5UOGk5BRQ
	 SaqseZuikd8hOcOv6/+nYUZ9zda4FMRenT/Hsmwxckuboqel93ZQ7Kbyj0llVj7VCM7ym
	 JLC3wZWPv0B0hR0fhD4nvIsiPj0P2v3QwwR+MyVIc86Bv3vKGycx72IUZMtpX+ldfMFRu
	 XhFrjTK/vGgU9GX7w14SwBOPmry/OtEM2y/9WDFrkeJXj+LGP0OqNzJmmKc3jNUZcdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx8//Sn7oTHiLwfH30x2wuFChYKdo0DgE05kFb4lOF0=;
	b=li+bvnzVW1Hg7EcmvKgIyyUMgz1iKJ/c+5rT96Yz9fEdx/Q3vZHaZruFc6QslJpiy4KX
	 t6/fwe8b1ZqOLpyU0QQ/MntOb1W6m4z+EieTHYpiThVsx4sjK/BUgTpjokM96WvNRoFe6
	 BIlpFBEUTz7PuGceMAqo6iZR5lSDWBGjyEly6pLyoYVGDhpy6N/HFwIBEtJsItGs9ISyO
	 6TbMNiFsay3mZhKJYmkmkbPtxE9YxqLvvtgn0AJDuc6lshXV7phC2tcpW5OzwfKj6gYY9
	 mNyF5FuS5X/86S8+/FEj0up6VRfx6M0HqDou49BVhuAMAYjgUiUC2CoUu+ljAdhD3IQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 207381F01568;
	Tue, 15 Dec 2026 01:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297267;
	bh=bx8//Sn7oTHiLwfH30x2wuFChYKdo0DgE05kFb4lOF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LdbyyNXsx3RM4f29n36USyN3X2CK5EQUlbXkZ5/5CPgzjTFuISXtgOdsTMfUO+Bkm
	 Ob6PO/Pp4zZaNOgSovTe4yNmN5QbATUH65GpKODKoUe+gYzt/fWKjlel8suBkp/Gzz
	 NXK5S4svRRYTOmH/hNDW8zWb85s5orxiY3TKP1ZtCoagVXyK+a/eD2tsSGtihgTYj4
	 bkK7AniR8qbbitg7QiXNZo16sVwkTBocQJduruLSPyyvyI86omaHC2D4CFMO7y72Bc
	 rLiunZW8YIY2b8Cud+KRiWOkONBMapqKLLJ1aH3NYU0PMiBVHk1voFxnhGY62vqKUw
	 D9cATnTthJ9Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4AD553EDE;
	Tue, 15 Dec 2026 01:14:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:14:26 +0100
Subject: [PATCH v4 3/4] btrfs: test a shrinking truncate close to the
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
Message-Id: <20261215-btrfs-dio-cow-rewrite-v4-3-f4a25a34c2ef@proton.me>
References: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
In-Reply-To: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4144;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=C+7oz8+VQPjZdlZEagXQHBPngaC3Edg/cCzNLiweDbA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKQVl80tmyDZqfXm+fMNGrwD7i8tyuNIEeV4azu9sV
 P/b91Gvo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOZ8YCRoV3bdfXdpOnTyjXC
 JiVnCeiJvrlzz2NLl2XkvN82pedD/jL8r3CI6D1Sqrqyt9ngYYnEAovFZ2Y/LX2lETBfz1w1JX0
 qHwA=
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


