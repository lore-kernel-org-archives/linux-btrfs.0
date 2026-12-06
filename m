Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580929;
	b=HTrKRv4KOxW9inrz2lARzt9312rst+KXZ8BFJSC6apLUGZ4rufJvY8/99Xel3r7ISAgp
	 5Uve6Kgc+3bbOpFtw73ntNYavJFjzmGPlkNON1q1Qtk6BBuqnadTyt7ko6Z+hBBCZLx2g
	 dKL6KiWeI405vGqVL6MKi6rN7IplW5fg7fe9CoNJndCDpBy/lyqnsmd5J9S9fde213loW
	 7LDns3dpveiPZ7gOqiA+BJX9tc/OUt3OztbiaX5U7wD8F2x6TkGylk9Ghb5ltyanYlTg5
	 E89yT8JPx8cj/2kyjV8UcanM/QMK2GB9ZGdPE6N5mW8dDukzvSvGTfT6CEvYNkvpYJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580929;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=grKxDetUsOnLD4nP8PyS/DntKwJfpgJdn9ul5xslpCs=;
	b=jJGztmSnuatd+WMwbs7hnNrrOE8Hrl+xdTuzKq1to6wxk7aI6sX5UTb3oGoH3OTBNEes
	 umClAEqcZmKdavHYwJs/39TC5mfNuFDM6ZMeUltJmH/qED261japjeOlXE2xJeDNlNtfb
	 hKFT4nFTxrlcRFz/PYCN8E9eB0vb2llWkUkZebcka6y+u8j0qHPhSCpUGTXcfs7n+53ET
	 olqMRLkfRfigELxaj0eNe6bxUAZStB7ozJp8iyXLLJpDtMe45jV1jlWTt/jDFrCyxHIYc
	 eeTrONUjvXDmBcQPDiDYFs+XodktaW+7ZXAIkuIby4GQcp2nBA0sNXu1KZUi47JsKNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnhBLq3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDF7606A31F;
	Sun,  6 Dec 2026 18:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnhBLq3A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580929;
	b=ngm7P6b2e2YCxU2sAFbBz3JamYm2Pc9itNldWMQbgRFCTEu/rCEn7U/73MKGhYSrKJwK
	 joFzIrWEu4OazjrynX8Fk6bXwmUp2q1HSyPwbJ0UwisNUafRGbNl0qQa/Eq/l0np3zjDH
	 +p//Js3GX9tpAcfkHktWzjasxVTvz5FIyggqOQq0QhuIBmoS+ybZQemcNDh5Vg3qXpykt
	 up3J1TsMhXvE0Lw2d+JYSUSc5Y4d7junrpwaXIKxj3Nq+7ORh9oSY6kx4TJPwyp+2SiFm
	 DCHZgQvLCgFcGy+jkf+/wFN1XkxxUqMS+/5vLExVDDVxwqR7ohbrdHb1wAFhU/53N3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580929;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=grKxDetUsOnLD4nP8PyS/DntKwJfpgJdn9ul5xslpCs=;
	b=bQksR45LdZFwINf+oKDZoae9rbTtx4i3sVPiJ1ehx0kLB5I2adYKXKpWHIAkN3d5O7Uc
	 VUKhDkcrA7/W8HgayI3U9YX9qdtK68+nxepVS9wBeGE1zf/ha6vRxgJw2X6PVuS2dX2p/
	 wUENQvD7qK6PE37K/qFe8Re/y1/lLsqd885yzRTj0iVD9LyNnC28X8JrZG9b3cPnqGU8i
	 FNgHQkFUtIl4WYtIz3CeGSY5jq37Vagrja0UqbCnLJ+hubfQkr1wmAlQj7Llxmk2Q01kb
	 CjYBVNk0zvDVyz45LWaHLph9D4bLSB1st6fPys+knX0+7Ypii9IRAQtgh4ISBhI9Raw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C07551F0092B;
	Sun,  6 Dec 2026 18:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580929;
	bh=grKxDetUsOnLD4nP8PyS/DntKwJfpgJdn9ul5xslpCs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XnhBLq3AY4lsXl9gEeY/oAbVZB9JUgmI6UIUJ/8yE1pmSk2gtO4Ws3ENM5Sd+Wp9j
	 ZkTUfthQlGZ8VPRyu8Ap+Zaw5+hVkTpSfhAM/CF6DlJhQijrFm34UeuiOS4puPG2wN
	 oQPKHiwUiyW54rVMRViL4fPr2hOEggsRC/40FMf72JXm4aBj4UG+J7oEWyop1eUwGc
	 xNrjaxheCSfUxdsuVE+CMq0yddJdMNz7bGFrvQ2EdV9y24TSi+rJUFyDwFhGo6o8O0
	 PSck19Yt7LrAdVgbVnVzgC8A5LZiZT7wMf49CHByAQI8aFqxjUj002+M7kcgo4aR3I
	 SKaldS56iWjMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F94850840;
	Sun,  6 Dec 2026 18:15:28 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v2 0/3] btrfs: tests for nbytes and COW direct write
 fragmentation fixes
Date: Sun, 06 Dec 2026 19:15:27 +0100
Message-Id: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBBFr0K6dpQWg+jKexgWtExhTGzJtAKGc
 HcpHsDl+/n/5S8iIBMGccsWwThSIO82UIdMmL5xHQK1GwuVq1Kq/Aw6sg3QkgfjJ2CcmCKCrYo
 qv2IlLwWKbTswWpp376P+cXjrJ5qYZKmhm4CguXGmT5Fn6sidrGdwOMfU6ClEz5/92iiT6d+LU
 YIEXZg2L8oWrazuA/vo3fGFol7X9QtHvaqc7gAAAA==
X-Change-ID: 20261204-btrfs-dio-cow-rewrite-f83809e8173e
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2177;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=KivFoQIpmobTJwC3aDrgVVFDx51EypHZKy1Cjq1KOTY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRZfY2tntCuaf8jhBc1LDq9JEShoPNm/a8fPP/fGvGn
 m9NjZMXd5SyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiiraMDEu7vZPD1BJdF/ja
 TXFVOhZwq15cU/i4Y+OSOJdKE5FPqxj+56gZO024zbYzT+n6GR/7jM9nzF0+rThYaV2sf6jpnLk
 FBwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Tests for the kernel series v3 on linux-btrfs@ ("btrfs: fix two nbytes
over-counts, do not split COW direct writes"):
https://lore.kernel.org/all/20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me/

btrfs/366 (v2, kernel patch 3): a direct IO rewrite of a fragmented
file leaves 8 file extent items instead of 2058.

btrfs/367 (new, kernel patch 1): a reflink starting with a hole over
8000 small extents keeps the right block count.

btrfs/368 (new, kernel patch 2): a shrinking truncate near the qgroup
limit, followed by a write past EOF, keeps the right block count.

Tested on btrfs for-next 14c2fa7e3d with KASAN and lockdep, 3 runs per
test and kernel: all three fail without the kernel series and pass
with it. The _fixed_by_kernel_commit hashes get filled in once the
patches are merged.

btrfs/365 is taken by two patches on the list, so these are 366 to
368; renumber as needed.

---
Changes in v2:
- New btrfs/367 and btrfs/368 for the two nbytes fixes in kernel v3.
- btrfs/366: unmount before each dump-tree, so that it does not read
  stale blocks from the page cache of the block device.
- btrfs/366: write each block with its own pwrite (-b $blksz).
- btrfs/366: skip zoned devices (no preallocation, and the zone append
  size can be smaller than 1M).
- Link to v1: https://patch.msgid.link/20261204-btrfs-dio-cow-rewrite-v1-1-b3cd036def18@proton.me

---
Ernest Borowski (3):
      btrfs: test that a direct IO rewrite does not keep old extent boundaries
      btrfs: test that a reflink starting with a hole keeps nbytes right
      btrfs: test a shrinking truncate close to the qgroup limit

 tests/btrfs/366     | 113 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out |   7 ++++
 tests/btrfs/367     |  58 +++++++++++++++++++++++++++
 tests/btrfs/367.out |   3 ++
 tests/btrfs/368     |  65 ++++++++++++++++++++++++++++++
 tests/btrfs/368.out |   2 +
 6 files changed, 248 insertions(+)
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261204-btrfs-dio-cow-rewrite-f83809e8173e

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


