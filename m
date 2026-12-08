Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693331;
	b=qFcMJE12iH1lYvt74Gxzzp8VVdeUWY6rP0+pMei88lmdlwneyPjs0U40VON2j4kWujV7
	 cu8HTF3Ae4gta0E6D/tbUJDTBbm5M+oNJPue0bF3uhibQHcEvvPdvwE34J85m0E8AGX1T
	 BrHWqPAYRbO3zVw0pCDbO2z+x4N3hY+7yR00kafrOTBJ+Es+qIqJmMJ8cgwzTHkv2dJ76
	 UHVbdrvGqM53/kP1wZQ0p6pZBleULvzPtK43cQj8CGz9zA8+9OKUk6zcmPNOLgTwv/LNi
	 WlfYeWYE/3+WjwNwdLs7AHe+8Q2FzBtv+u/TCKX37HiK6J+T+5Ch36ShQkzNHrywiFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693331;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=B8h9Eu9BxMnX7sXcChbtIBNfg0RIqLPxHFBl9IB2LGU=;
	b=1SXeiQ0cTb4Fy0ntQS5Fx/lDcp++1EOsznAzqy20b4GxRtSIsZh5QNq61PHFQkEwAqeF
	 RqaSmuntK3SCcCUxkLyt9armtfnuokdB3aP0SvAL5RHk52+NXbuHEJvRhEQpQDIj6vAS+
	 pxgm8rMJAlvm6XL/tv6dU9r48vX4XJR/kkrnN2imnVII/7PzXQA7T4oefULoY6syl5+wI
	 6pd0hiZadycyFueOql0R0ZtDf7dlRkSHt/qxkwviX/fcQ28OaByeo0FaMtGT1p0ltHmKo
	 jSMu5yeF8IfMygregiRwQxSfLR245itHWJ0DhVQ7Mp/w1OHC65ZYtrDkCJPCOqi0jPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YALj0nYv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31196606A31D;
	Tue,  8 Dec 2026 01:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YALj0nYv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693331;
	b=Sju1H5Gb92wNpdkiNheV4g2TBl0DXUAdNgmaEshq1FktXRjI0D+7IApoyLArrHLWkoqz
	 k36eQi7zyLbKe0K1dhADisngREKa+BalHjYTdt5zUIjQYYLrw4AhkX2sV9dC6ewJpG/XI
	 k7SgkatjBrKhgiirGjme1aXpmhoY5EhZ09DLJcxLz88K+qyRF8xu67rUu+k8xX3ISapyr
	 bq+uzqUcuoDQXpBvgqI7PyDDARhjXejTQzUOIGIxWki07C/Mm5/KjY2Pgx6kE1vrFv9Hm
	 4map6crKkPQStuRNRVUBxDwXVxHu8jk2QPnbC7NWVPc3DZ8IzhFwvmP59rv2Soyg9GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693331;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=B8h9Eu9BxMnX7sXcChbtIBNfg0RIqLPxHFBl9IB2LGU=;
	b=Z+6+44CupZfjvpAJ5g+JygLtbQkYdzXHjhFKagvw/ybZO7eJtWFRPRO48CxX3NO/Zb/c
	 bmZ6FxT06VJylYb4e915B80leXiKJYwT+AiQwKtmuc3P6a3maZfXiNIjteC3/ARwD15Tt
	 CobHRKpR/6iDIhwokLZxqtfUdafSVugMZKOd/9L0wCrCtunM/jOAixlVsljwsY9ZuAiDn
	 duVA/KrILJVYkuZTL+aKcHdmhh/9v0aaapn+N2bVFf1uV+ASydGbjcSjuIxD9z5ejeUCg
	 8PJDMY0uYoDdSrCNe2i2zH5AXWimaqM1yEbQm+EK9DYo1oz6S09c5dxQ/wFGhMQYb6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67B191F00A06;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693331;
	bh=B8h9Eu9BxMnX7sXcChbtIBNfg0RIqLPxHFBl9IB2LGU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YALj0nYvccX2YaFLRr1Ml3oF3lf52oHeEU9TxG2BWe6GpCxzXSJ3KvvjP5yduvPGw
	 zpZV4jC52lTv8kt675FCAu7cLIEp5Ps/EhnspDQla+78SJqan4wzfOzYxyGA+3Ro/D
	 iDCU/r5SuPygMdn3shbCfLN9sQ98tQSU1yKLiQXP2wC9bzsQmgGnfwTqog2CJ58cLC
	 XDE56hHWlOswEI0z+4BL5pOL8kjQLcjmC7MUh55HWKHaWVivTpiZiqj+Tkajfepqz8
	 aho72JtjKDS29Ff026w+A8y+znRJq7GrcwlWSlJAiaOnhB2uh1NAoO4ggePaHuhH7e
	 sYEXne1Z5I5eQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF45951034;
	Tue,  8 Dec 2026 01:28:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v3 0/4] fstests: tests for btrfs truncate, nbytes and COW
 direct write fixes
Date: Tue, 08 Dec 2026 02:28:48 +0100
Message-Id: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOzY7CMAwGXwXljCE/pQRO+x6rPTSpQ41EgpxsA
 aG+Ow1cuCCOY30ezV1kZMIs9ou7YBwpU4ozmOVC+KGLBwTqZxZa6lZp2YArHDL0lMCnCzBemAp
 CsMbKHVq1NSjm3zNjoOvT+/v34vzvjuhLldWF6zKC4y76oZ4S04HiOiSGiNdSFwPlkvj2TBtVN
 X2rGBUocMb30rQ9BmV/zpxKiqsTilox6ndL+8miQYL0oWm3uOlss3m3TNP0AB1fCSs0AQAA
X-Change-ID: 20261204-btrfs-dio-cow-rewrite-f83809e8173e
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4169;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zP38DJw8MbS5yBBtS9c+WS7jjE/eIaxUhD7InuqdEYg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx2ACdCcsk0y5I3XwY6vudhWHq2bAN0RZxCVv71Kqts
 lYpPNjRUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgInwOzD8ZpG9FqoyM/eh6NLg
 0z0uS8yu/dCf/mHNn80PtELlAqvmuzIybLrunx6+o2PzrReq1px3FONF36qH1M3JYP1oasrJ8m4
 LOwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Tests for four btrfs kernel patches, sent to linux-btrfs@ as three
separate v4 submissions:

btrfs/366: "btrfs: do not split COW direct writes at old extent
boundaries" [1]. A direct IO rewrite of a fragmented 8 MiB file leaves 8
file extent items instead of 2048, one per 4 KiB block.

generic/819 (was btrfs/367): "btrfs: update nbytes for every round of
btrfs_replace_file_extents()" [2]. Reflinking a range that starts with a
hole onto a file with 32768 extents keeps the right block count.
Nothing in it is specific to btrfs, so it was moved to generic.

btrfs/368: "btrfs: do not enforce qgroup limits on truncate
transactions" [3]. A shrinking truncate near the qgroup limit, followed
by a write past EOF, keeps the right block count.

btrfs/369: "btrfs: keep the size when truncating a compressed inline
extent fails" [3]. A truncate of a compressed inline extent that fails
at the qgroup limit keeps the old size, and no old bytes are readable
past EOF.  The test fails only when the truncate patch above is applied
without this fix.

Tested on btrfs for-next 2375ccb8d8d8 in QEMU, with 16K and 64K nodes
(btrfs-progs 6.17.1): 366, 819 and 368 each fail without their patch and
pass with it, and 369 behaves as described above. Without its patch,
generic/819 reports 29531 blocks instead of 1 with 16K nodes and 25135
with 64K nodes. It passes on XFS. The _fixed_by_kernel_commit hashes get
filled in once the patches are merged.

btrfs/365 is taken by two patches on the list and btrfs/367 became
generic/819, so these are 366, 368 and 369; renumber as needed.

[1] https://patch.msgid.link/20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58f78dd@proton.me
[2] https://patch.msgid.link/20261208-btrfs-replace-extents-nbytes-v4-1-97d44bb7ceb1@proton.me
[3] https://patch.msgid.link/20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me

---
Changes in v3:
- New btrfs/369 for the compressed inline extent truncate fix.
- generic/819: moved from btrfs/367 (Filipe).  32768 extents made with
  fallocate and punch-alternating, enough to need several transactions
  with 64K nodes; sync before the reflink; _scratch_cycle_mount.
- btrfs/366: _require_odirect, _scratch_cycle_mount and _hexdump
  (Filipe).  Count only leaf items: the count also matched the keys of
  internal nodes, so v2 said 2058 where there are 2048.  An 8M file at
  every block size, _require_fs_space, and dump-tree outside the
  command substitution.
- btrfs/368: $AWK_PROG (Filipe); sync only the scratch filesystem, no
  fsyncs; headroom in steps of one block; _require_fs_space; no
  common/filter.
- Link to v2: https://patch.msgid.link/20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me

Changes in v2:
- New btrfs/367 and btrfs/368 for the two nbytes fixes in kernel v3.
- btrfs/366: unmount before each dump-tree, so that it does not read
  stale blocks from the page cache of the block device.
- btrfs/366: write each block with its own pwrite (-b $blksz).
- btrfs/366: skip zoned devices (no preallocation, and the zone append
  size can be smaller than 1M).
- Link to v1: https://patch.msgid.link/20261204-btrfs-dio-cow-rewrite-v1-1-b3cd036def18@proton.me

---
Ernest Borowski (4):
      btrfs: test that a direct IO rewrite does not keep old extent boundaries
      generic: test that a reflink starting with a hole keeps the block count
      btrfs: test a shrinking truncate close to the qgroup limit
      btrfs: test a failed truncate of a compressed inline extent

 tests/btrfs/366       | 116 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out   |   9 ++++
 tests/btrfs/368       |  68 +++++++++++++++++++++++++++++
 tests/btrfs/368.out   |   2 +
 tests/btrfs/369       |  99 ++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out   |   2 +
 tests/generic/819     |  62 +++++++++++++++++++++++++++
 tests/generic/819.out |   3 ++
 8 files changed, 361 insertions(+)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261204-btrfs-dio-cow-rewrite-f83809e8173e

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


