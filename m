Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836804;
	b=PV+gAeg/J9EoGCdzT3ea7rV/3LAe3PYXRxffEQS9H5jScK30246DGi5kYlRMZ/hS4OWb
	 Wgup4G3fsB96xGA3QzeSFzTJWCVj1dv2yvpW9fF8Wg/KTzd+ixgFNksMOYUxJ6yrOxOg/
	 x2iwLIK5nG+5f2VX9dmTYnDcqsc9bCKtTyUrB95bC6BYf6emnBU/1QKcRbcfQjc5TQRbc
	 mAPjK7/zcvHwoRS25IC+3u1fUXuLUbUYgRTM/IJDZn9S1/xos1sXEBgbexhWzEKrYxIAy
	 agOkmlgfpGeW550RgfMgLHBbI3YnEPXKWCmxvsPDfZlg3rKxNSfMsrhmqBbGerrasRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836804;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4kOjhXmLBTfcmhjf8CU0t8bQF9zeY0FxfUpgtYZBkfk=;
	b=rArqoIuUZmjuAB1E8LW2EO+fDncmoNbyBW00cYzAiTe+O3vAsc6+S9028OF3iiKW3kuI
	 /Nw3clp9xioK8VfYVsBsPH/4Vng+FqELizK1l1SNoK1Wlzgp5Ktw/FEbBGSs0lvdNLKn8
	 8hTt1ynYBHIBOd/zkTo75Yzn4yhxCQqoxwFimzBfjWrevnwQ5Td7frThe2mk4v4tdqOc4
	 n3HD32bPYNYTrdlMwLnB6SxqVq3sXwEOT80Si3rIf2Cz8W+SyPezOd8/ulOH9HgwsOVYP
	 3XHqYQZzw8I9jXxLBBdrNloi14CvlWW0+KkIBKb55WsJE4uWaYdvl/+DwrnWcJQwQvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+p22lsw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA8E606A338;
	Mon, 21 Dec 2026 07:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+p22lsw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836803;
	b=2m54y4Ebj5WJxKiKt1mlocuQvzk1FbzFIflAqyAQ1SsUfrD/6pCpC51ZpCjO8aKY2fSv
	 P3HhvawbixMsjUkGYFcSzTFJRZy/+X6+qFEU11QcXV1jv4ggEmXuyBVKawjPeXRc5jYwP
	 XPsH9hZDezmuK+gKxXUgpGysh9V8F9/rlN/fK0R0i86VDA38LaABHnLxtqzc3zasBNWJO
	 9zJ1bRty+rkjWrwycRyabx6LVcRnxEVC1DunSa0FYGla2M06Ad88R/hnymvoj01Zf3dCY
	 pA4A19EiiG7eCoVouDplY6SNaIeLMsiCH3LfDXogeEffwo4hLToVp47HGEdZqhDJ5LA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836803;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4kOjhXmLBTfcmhjf8CU0t8bQF9zeY0FxfUpgtYZBkfk=;
	b=q1OdxHQ6iQfHWYRSIBd2NfG+emSG55qqlZVPGrpxu/kcUmJpXobf3vPLZ9UoFMBbqVVH
	 BmNYQ346kGCETFjbjEnfgrIKag0VZ+2Y0eflnAM13GgswGRPWFthpFkz/Ay5/b62yNvzG
	 elKUT/QuQ1u/18ClU7S+v6DQumzBncQw6jn+csEiq2sFQCCp9U1TnhLFzsAPyHyswEFOK
	 zKJrSX/9olPlOvddnYw3hrziHGM9YsLQb10XgEzU+vR/ecpl+8T8o38xd8HDwZmcd+hmo
	 lvJPYOkZyKCOM7q3T11NBGh2vu0/gZDEnXAabs3O8CMN52/j8sl6/i89u903QpwUPYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C9371F000DD;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836803;
	bh=4kOjhXmLBTfcmhjf8CU0t8bQF9zeY0FxfUpgtYZBkfk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=I+p22lsw89gpzI96m4Ra43ylhVqhA2fJApB/MiypwBQJL5H/UTxDxgkShIjVK9LIk
	 X9WBAdRMkd1lywH7diwYhOMA89wkFeYgZh5RxbCXHLTpwdOqShOxea67oRHlvbjy2B
	 YzO5rn8tJQbiA0sQ5tJtBc57Z7tYbmDWn+McLcKyshf7q7n46pqYiLiX4BNXKYIWZN
	 aEZfoWjG7qY4DkSm1dPVJV4cnRKyUVseQcau5XRu95IFI1N6X/OKigy5o3TNuFiQUI
	 I0wuQMOyfhJtkvsk2zwBZjYLfJNbdh3uRr6TSHWIhpSyr8tJLqbTrvnvgLi00ZKF5x
	 Bg+MIivZEckLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1DC255FA6;
	Mon, 21 Dec 2026 07:06:40 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v5 0/4] fstests: tests for btrfs truncate, nbytes and COW
 direct write fixes
Date: Mon, 21 Dec 2026 08:06:39 +0100
Message-Id: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOTU7DMBAF4KtUXjPgvyQuK+6BWDj2uDESdjU2a
 VGVuxOXTQSKWL7Rm0/vxgpSxMKeDzdGOMcSc1pD93BgbrLphBD9mpnksheSaxgrhQI+ZnD5AoQ
 XihUhGGX4EY0YFLL190wY4vXuvr795PI5vqOrDWuN0RaEkWxyUztliqeYnkImSHitrTHFUjN93
 afNokn/rZgFCBiV81z1HoMwL2fKNafHD2RtxSy3Sr+nSODAXdD9gJ01uvutqK1i9hS1KtIrO/g
 ghVV/tuiNIro9Ra9K0FZ2VmknMWyVZVm+ASsBEjLAAQAA
X-Change-ID: 20261204-btrfs-dio-cow-rewrite-f83809e8173e
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3382;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=7GHXlx+K/4hNi/QB7UMdHPoSD42C7tXB3wOnlgBeFLY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/+9Nj1b8ctnNv8y3+7I+zm3r8taxcxasWrR9w2zN
 3T9t1nD31HKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJ6DMwMtx5c/FMsMMcB6m5
 YuFHslr2/bym9PLFpKsy37QsjZcfEZzL8Fcmt7NOsJLJ44L7DbfPBfxiM77/uPDkjtlKixmThS/
 OfMcMAA==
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
               the qgroup limit keeps the old size and data [3]; the test
               fails only when the patch that btrfs/368 tests is
               applied without this fix

Tested in QEMU with 16K and 64K nodes. On btrfs for-next 2375ccb8d8d8,
btrfs/366, generic/819 and btrfs/368 fail without their patch and pass
with it. generic/819 also passes on XFS. This version of btrfs/369 fails
with truncate v5 and passes with truncate v6 on for-next fbedd949320.
The _fixed_by_kernel_commit hashes will be filled in once the patches
are merged. btrfs/365 is taken by two patches on the list, so renumber
as needed.

[1] https://patch.msgid.link/20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me
[2] https://patch.msgid.link/20261208-btrfs-replace-extents-nbytes-v4-1-97d44bb7ceb1@proton.me
[3] https://patch.msgid.link/20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me

---
Changes in v5:
- btrfs/369: also check that the file reads back its data right after
  the truncate, not zeroes left in the page cache. The kernel patch
  in truncate v5 failed that, v6 passes [3].
- btrfs/366: fail when the random writes did not fragment the file,
  or when an extent item is missing, instead of passing.
- The other tests are unchanged.
- Link to v4: https://patch.msgid.link/20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me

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

 tests/btrfs/366       | 119 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out   |   9 ++++
 tests/btrfs/368       |  70 +++++++++++++++++++++++++++++
 tests/btrfs/368.out   |   2 +
 tests/btrfs/369       | 110 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out   |   2 +
 tests/generic/819     |  62 ++++++++++++++++++++++++++
 tests/generic/819.out |   3 ++
 8 files changed, 377 insertions(+)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261204-btrfs-dio-cow-rewrite-f83809e8173e

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


