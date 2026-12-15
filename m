Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297266;
	b=h5V/uClttkbn+HCPrarzeizLbJTKqt9qdKt7grEwa/DlVg4j4gFFToCUV+JpJ/9vNyCI
	 PuWQrV1y0WobVHyRlJaZ25g4P9cQEjGpT/Dy4sQDkk+ujs30RWDgmmyJgPOcqr1rXutu3
	 7iNqewxG+r93cmkh8XrtjQJ1/+Nrrx+tQlFn4fcIQaEALZSfWdnOZArb8FFL1nDAMnz5I
	 wbPOzhx0ouLIV5WWd2++TE4CREETu9LWYMVUl/u4B87i2nqGZI6SmCR29Z4e7QMfwg4QC
	 jVFPyYMzou3Ww0bmbOkQ5nROlBJ3SvnOxR9+OCb//Hlp/Q4gOBjLbYZcvxkA+b0iyZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297266;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9cUPkbMAzomiwDzZahBxeBhUF6XVPj5NaXKZE8m2Eoo=;
	b=P3+kt+SPro4rzp7H7HFWuYZchqUQxiyQ66Z8lAH4hDohCHVnNJeGOt6Ex+jl0V5JGDkr
	 9W3WQ5azxM4TbS8ALiDRn5rimjd6NXOrQGE4u/qJc2HE8Pkv9ohxJRRYpmHZ9bOjeGo43
	 Z+wcfQuZJPGJskRLyLx6v0sSTFTKQum4uX881hHG1wBIm+6u8nnvilk5AotUKBHHdSTTP
	 gwlBRgz5swGK2Bita9Ed4dmcbme9n0yxGdUMoJc/eZ8/KW1ko9+GrxRfIIBT14/GRP7KS
	 uyFn/lPvVVZlCh353qOVDvioSRQo+rUx7drfwRk9098XnybR/WuRJHDA15wA/IsP6Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WM+2PX/K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFD4606A31D;
	Tue, 15 Dec 2026 01:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WM+2PX/K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297266;
	b=EIOzZADkjn5xz2AC3aFwRqIEcyFkGTFp8T4cWKr6yYDdoGmrq0I1/O2oWT4xdv9Q7p1j
	 LwAfneiYP+S1aNJJnP8dT7HukVbgQen+3TDsquWq5W1MpMEaBK88YZjRfpw2zIbhYCaY3
	 rHjIkwwp0a3zouYu/f57nOKGTrAgjAqB6yIcND9yBnBdUKc0LfrosesPivR5NsPD3uWJ1
	 McWp5hdhEaC77gZLTzyvc8wYmNh9CUWnEHJYyJhoUSbnnh/8Ut7kGS2LwbEtElsEuVkGt
	 xrfxsdgD7h5qFKIRS1hWWqW8Odl48GmY1Q8KQdBiUe/7FgG5tFJha6vxolQbAna6ZwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297266;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9cUPkbMAzomiwDzZahBxeBhUF6XVPj5NaXKZE8m2Eoo=;
	b=Mq7mKp1TdiOkBHMrz52T7ze4EEd2glHATjmSFnx9kGpmb/PBPxo/k2xQizucBEN0mVsT
	 qlb1q4kcBHNhiaHrRbStwlF1juJBpfoTburfSyG81QKH2ixyc4dZESj3x056Al76ZXgTn
	 2SBDH5QP/hzbajlnsCIALZeCgS8SE5Vcuohjj2QF1qZ3X4L6x8reGD9UWobKHjg/H0P6c
	 ksPjpcxr07KdILWwJlsW7jY/hmFMLMx+KHJROYHHDhavrkjFjhgiO7iK0j/3JSuv6GJSq
	 RUnx0JI1lCRi1noO6QpFBjQgnVWEqO5lSFgDrR8NRGBSEdRLvLgAlkenZ0uRGbx/XcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73AF51F00936;
	Tue, 15 Dec 2026 01:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297266;
	bh=9cUPkbMAzomiwDzZahBxeBhUF6XVPj5NaXKZE8m2Eoo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WM+2PX/KbkeN53uh+dDaP+tf6S8Q7s7k/EvTyGTrxnZhxQTy9AsihzjesoOXwzJrW
	 KBEyR1WRvKFfxkp0q0OPFYQ1I7ZWRujlTuDOKiU8WXaMf9XfF2kXr3yAPL+oOqaVIj
	 uZV8XoXjjiaCaVlS30gOIo+X4m6JGK485OpBUSb/Dm+415OM0cQ88dPPdS+6XlJbVU
	 +dzwvsuo7sWuD5xFwf42DnsI7ykZcVVtvj2O3G2JF2BPI7mMZFxD8XJxG7YFzu567x
	 JF6p2ezIS1cc0xN6clzfBr8vKLtlrZxvwYJ6bbS7gDZhhceQsTcPycA+sl1/AIDrnR
	 XGGDu0sA5Z4xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0120453EAC;
	Tue, 15 Dec 2026 01:14:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v4 0/4] fstests: tests for btrfs truncate, nbytes and COW
 direct write fixes
Date: Tue, 15 Dec 2026 02:14:23 +0100
Message-Id: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOTU7DMBAF4KtUXjPUP2nisuIeiIVjj5uphF2NT
 VpU5e7EZVOQKpZv9ObTu4qCTFjEy+YqGGcqlNMauqeN8JNLBwQKaxZa6l5p2cFYORYIlMHnMzC
 emSpCtMbKPVo1GBTr74kx0uXmvr3/5PI5HtHXhrXG6ArCyC75qZ0y04HSNmaGhJfaGhOVmvnrN
 m1WTfpvxaxAwWh8kKYPGJV9PXGuOT1/oGgrZn2v9I8UDRKkj10/4M7ZbvdXMfeKfaSYVdHBuCF
 ErZz5tWVZlm/wm4cSegEAAA==
X-Change-ID: 20261204-btrfs-dio-cow-rewrite-f83809e8173e
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2847;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=AP9+nr2vIxl8VGb5gs/nJuVOhsFeqzq13Mtf8tVKGug=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKfk73Xq61C/VWVzzazkUOtfGf/JUt3uTHht9+qz0z
 sr3n/mljlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExEPoThr8yRz2KXbts/59U8
 OdXj0+UJxSsvBG84+bBi6ZnXC3bMfOfFyLA+b96pVZ+3sGwwP2vRzf2FW3ndHXG/XI9Ph9N/X5S
 4U8UNAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Tests for four btrfs patches sent to linux-btrfs as three submissions:

  btrfs/366    a direct IO rewrite of a fragmented file is not split at
               the old extent boundaries [1], now in btrfs for-next
  generic/819  reflinking a range that starts with a hole keeps the
               right block count [2] (was btrfs/367; nothing in it is
               btrfs-specific)
  btrfs/368    a truncate near the qgroup limit followed by a write past
               EOF keeps the right block count [3]
  btrfs/369    a truncate of a compressed inline extent that fails at
               the qgroup limit keeps the old size [3]; the test fails
               only when the patch that btrfs/368 tests is applied
               without this fix

Tested in QEMU on btrfs for-next 2375ccb8d8d8 with 16K and 64K nodes.
btrfs/366, generic/819 and btrfs/368 fail without their patch and pass
with it, and btrfs/369 behaves as described above. generic/819 also
passes on XFS. The _fixed_by_kernel_commit hashes will be filled in once
the patches are merged. btrfs/365 is taken by two patches on the list,
so renumber as needed.

[1] https://patch.msgid.link/20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me
[2] https://patch.msgid.link/20261208-btrfs-replace-extents-nbytes-v4-1-97d44bb7ceb1@proton.me
[3] https://patch.msgid.link/20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me

---
Changes in v4:
- generic/819: use _get_file_block_size (Christoph).
- btrfs/368: add _require_btrfs_no_nodatacow. A nodatacow write reuses
  the extents left past EOF, so the test passed without the fix.
- btrfs/369: say in the test that it needs the truncate transaction
  patch to show the bug.
- The patch that btrfs/366 tests is now in btrfs for-next.
- Link to v3: https://patch.msgid.link/20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me

---
Ernest Borowski (4):
      btrfs: test that a direct IO rewrite does not keep old extent boundaries
      generic: test that a reflink starting with a hole keeps the block count
      btrfs: test a shrinking truncate close to the qgroup limit
      btrfs: test a failed truncate of a compressed inline extent

 tests/btrfs/366       | 116 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out   |   9 ++++
 tests/btrfs/368       |  70 ++++++++++++++++++++++++++++++
 tests/btrfs/368.out   |   2 +
 tests/btrfs/369       | 103 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out   |   2 +
 tests/generic/819     |  62 +++++++++++++++++++++++++++
 tests/generic/819.out |   3 ++
 8 files changed, 367 insertions(+)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261204-btrfs-dio-cow-rewrite-f83809e8173e

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


