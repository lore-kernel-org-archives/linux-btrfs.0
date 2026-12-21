Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842825;
	b=G+SnrzTptYwaw5m/apfUdCeU1svlNXLO1JiLhx8g8fhaKIGfPzGi1ayuSs2qqyBdbq/N
	 MB0xsqBnAA31Y3dQgGFARkz39LOkPJmtdg7D3X8CQhDqhLZ2WcwmN/ALPnY44ujMOcDFO
	 eraQUO+HCjvPqDg/zfrWVJ1DDO0b9JpUPgBlfLii8zra/tlnNzhrggcPNLPKXZ5oeVYs2
	 SL79e4WYI+m0+NSCmkUrpAvldmmvD17ox2S4yxwrUtYJ5pPDfphpAdmVXgsOm4WzY4Cbu
	 n4IhNZIK75vyVhvDP33Yro2ftxeYzDrxBtTcGlI6CLlBvyu+78OzoS9HXnoqjiUPSGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842825;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ewtxVslAWVWsBSb1/HwStBwFDwyGZzsdjBSe0ccOHL8=;
	b=xKAsUnxltW8wPkcznRpTLYe7hiv9Bh+Bg8wjgXpPXgpNUwZI6CMqt6NQ/JqR+rO1V7g6
	 A2nxIM9uPV0tb9k2MZntBNnJMmeEormEKhGx7qBHCrg/2cTNaBhYJqCPHZcVKikDO848l
	 CTwjjr3e6RdB9tb83Hac8GXZPfqMu9/2ebMIT+RfNfFmjJ5eUYd11Hq14ecvWhAAIEnMh
	 AsM33RiUeSN3jYSHUDZGRJesvUzYwzpqGLhBc4cdcHmJyKRUYO7QVuNDgHxNsqUhvc530
	 E40SngHe7BjD5Usvu7eet/jcVYCyIjbQzHXq/dTlM1pO5P0z25JKUzph26acDU/rmkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/J/oWSt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D993606A686;
	Mon, 21 Dec 2026 08:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/J/oWSt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842825;
	b=c8zXkT3YvaXZubMPeq+s7FSba+0UljS7pOHUim/hU8G2DiJiLIhOWb77sAVbGFi6ughb
	 TwtRSiRuVvCEGqzIyYCZxJmJQ/GLxDK+rSoo2BQwih0v4wmSloVW6np+irY2a+M6XtAnk
	 Ol3Ew6W9hlqJCSjLsYo3xVtiFNqLzPSIa0k1IsboFmXPaVQeU5u7udGLG2Lmp9Mxfy58i
	 7/XZdqH9QX+uMYXIS/VII0eqxMaI8Cw4n1vZcDPGYtCeJPhZSX7M25Fxa35Rve12/Mp1o
	 Bn6rmMJh2F8XRFg+5zmg/unZWcN92TjB4mCxbdJrbm+vesC4RQh+pUr/AyRNO8giEeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842825;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ewtxVslAWVWsBSb1/HwStBwFDwyGZzsdjBSe0ccOHL8=;
	b=F+w9B4E2/rexWcwzsEOEW2IZbOCzAB2CJLTURzL1RbJADyIwMhzESLmAKyiGhM1xpJ8q
	 FXaYMDo7MJV1E82kctZZ8rrY3Pz4lSmZptHsVNougFfxFkBpJF/7/bJlHon/MI45no6Cn
	 BFtZsRNgJtBLmwRxaqAMl8u60oXQotZjf7rKFG1aighDsFE7OFJX0TYk13NEgmtQh1NpA
	 jPo3oXssH9l4+m1Qs5RLIBp9nbwIz8EV/UpoZvkeRlQCw6sa3pyTuKseCUVElHO5IFUa9
	 JFtWPYyhHHehJrDC0doVWsxyiiM4xgWFzENMmw0EbVMNXF70Wts1LGT8Pr2j+Cbg/Lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97F701F000DA;
	Mon, 21 Dec 2026 08:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842825;
	bh=ewtxVslAWVWsBSb1/HwStBwFDwyGZzsdjBSe0ccOHL8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z/J/oWStGoPhd1KEpfnJsUqq1qt6ZviUKmYYfUtEhwbQ7faIfBTkBb0+YVVY532th
	 Sc2sgjxWdY894lL4QnWcBMGPqixEt3aZqGAjKz3No7ijdhgJRh84oELbfb/Dh4vnSc
	 NIYn/RMttYTiQ62wT2D9yWevQU2ld+TxQDe9Skfn2Aum4mPzpZBartJoK77/a3C3OJ
	 9PI9QheT58kyVPMbu0JzPaACZSO3A6w3uzShAyXdiJC2eG/X1LCuEm5DmNYMkhR8AX
	 i3kjzJuJOtX1Gk2KwkNWJfbIbPTMnapw2+UB757zmNDxIf+pPTyEWuNtUEeC1hArxi
	 qErhxi393mRrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF1D35610D;
	Mon, 21 Dec 2026 08:47:03 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v7 0/4] btrfs: fix truncates that fail at the qgroup limit
Date: Mon, 21 Dec 2026 09:47:02 +0100
Message-Id: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTWrDMBAF4KsEraNgKfKPuuo9ShYaeRyrEMkdy
 SYl+O6VEgKm4M3AG2Y+3oNFJIeRfRwejHBx0QWfQ3s8MDsaf0Xu+pyZrGQjZNVySDREnmj21iT
 kP1cK88S7sxCYh+qVZfl3Ihzc/el+XV45zvCNNhWsXICJyIGMt2NZvdghEPd4T+VgdDEF+n02W
 1SB3iW6nRKL4hVH3WthAFsJ3edEIQV/uiErJZZ6o4h6T6mzoitpsJZgjZb/lWajSLGnNFlRoHu
 lpBAD4FZZ1/UPb101WHkBAAA=
X-Change-ID: 20261207-btrfs-truncate-qgroup-8311e8314d4c
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1954;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=o/1KrbuXd0exj6ACEnggL2CmEhtsotNoQm/FYFnjZng=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN523NmdOOZNz6vj/gzH7F9YJTNzzYw3Cn+PXXKqfJ2
 xgXfp+u0VHKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJaK9jZPj8Tmv6eWHX2o7P
 8xN6nhufnL297jW7dU/fXmv+k60LeXwYGdb9qp/Mvne2pU70wyUiPwXjLwdczhA3tW71O8p9Ij7
 iHiMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

A shrinking truncate that fails with -EDQUOT can leave file extent items
past the new size. A later write past EOF then over-counts nbytes, and
"btrfs check" reports "nbytes wrong". btrfs/232 failed 11 of 360 runs
because of it.

Patch 3 lets the truncate transactions use the global reserve, as unlink
does. Patches 1 and 2 fix two other steps that can still fail,
the truncate of a compressed inline extent and the inode update
in btrfs_setattr(). Patch 4 drops the extents that a failed truncate
left past EOF when the file grows again.

In the fstests series, btrfs/368 tests patch 3 and btrfs/369 tests
patch 1. The other reproducers are in linux-ntfs [1],
tests/btrfs_truncate.sh.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v7:
- New patch 4, for a bug that is older than this series.
- Patch 1: when the truncate fails, drop the page cache to the end
  of the file, not only the folio at the new size.
- Patch 1: set the new disk_i_size only after the last transaction has
  started.
- Patches 2 and 3: no changes, apart from the context in patch 3.
- Link to v6: https://patch.msgid.link/20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me

---
Ernest Borowski (4):
      btrfs: keep the size when truncating a compressed inline extent fails
      btrfs: do not fail setattr at the qgroup limit after a size change
      btrfs: do not enforce qgroup limits on truncate transactions
      btrfs: drop extents left past EOF when a NO_HOLES file grows

 fs/btrfs/free-space-cache.c |   2 +-
 fs/btrfs/inode-item.c       |   2 +-
 fs/btrfs/inode-item.h       |   5 ++-
 fs/btrfs/inode.c            | 107 +++++++++++++++++++++++++++++++++++---------
 4 files changed, 93 insertions(+), 23 deletions(-)
---
base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
change-id: 20261207-btrfs-truncate-qgroup-8311e8314d4c

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


