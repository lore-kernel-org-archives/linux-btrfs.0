Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.189.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959802;
	b=fKTer3IpnDFo9bsox0hSBpZo7+vwX7IMpfqG1hjy3juyPySlULGoyieeH9yNENePg3zI
	 Vp1VWr759NiJ/JCA3qs3fBNnX/z/6RuuFmUmzrqdntsagHVSqKDfyEj+J+Zi2JXjzLWUo
	 jb+qkBZcd06oaXDIjQUrVblaWgr1JCH0MwFYykhNXnSqtKgSHJqeNdLgUdx86dd7citk2
	 ECmyhk7v6uxs8BYV4wW21jkIAQp2p+pa+9DuJcAlwf8yuPGAf9jJ2NIkw3TfmsSTvdrV3
	 +oYY/yy4P9V7WpHZLBeZwBdaCVoVhbUL10pxIXeWUDtjCxbZSwkqok/rzXZms0dBepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959802;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M7ggJSm0UbvIIrnQhP2IoeFwwb9ojndaoqaM/Snpc2o=;
	b=AWjcJ3w+dygE0NTzwsR5DPpXYBLYrmPbkpRq1aqLXTiT6xmLSoPalAUKHhKI3mNFF5gN
	 SQp8+d8pkIFbvo3rLV1uajBA051y0kphEFktt7lb126CnuMI7wctVwr7/YORIKJzkb0TD
	 FlWyptXPNk+cVAGHi5DYbeKaX8inw2tXyb6BB/oRf2Bb6yI7PR9++0sIjZHYXVTbjj/7F
	 vRyxguAIUpv+UYrWwIhwr4b8gcYVfjC3uFP7EO6notfUTA94raqPYQe85lHuloDGTIre0
	 UXfycHm5A5FRTREp5yE8T9ZOQrfS9puJPtfWE8yugMGYivtoZd3nWXAnrIfPvqFfwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iodev.co.uk;
	spf=pass smtp.mailfrom=iodev.co.uk;
	arc=none smtp.remote-ip=46.30.189.100
Received: from iodev.co.uk (iodev.co.uk [46.30.189.100])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C174C606A323;
	Sun, 29 Nov 2026 13:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C174C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iodev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iodev.co.uk
Received: from localhost (unknown [79.116.217.174])
	by iodev.co.uk (Postfix) with ESMTPSA id 789155F0BBA;
	Sun, 29 Nov 2026 14:43:18 +0100 (CET)
From: Ismael Luceno <ismael@iodev.co.uk>
To: fstests@vger.kernel.org
Cc: Ismael Luceno <ismael@iodev.co.uk>,
	linux-btrfs@vger.kernel.org,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH 0/3] btrfs: test that balance frees dead bytes of data extents
Date: Sun, 29 Nov 2026 14:43:03 +0100
Message-ID: <20261129134315.11987-1-ismael@iodev.co.uk>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

These three tests check that a data balance frees the bytes of a data
extent that no file references. Each test runs on a fresh filesystem and
passes only if no data remains allocated beyond the file size after the
balance, and the file content is unchanged.

  btrfs/361: one 64 MiB extent with 16 dead 1 MiB holes. The test first
             checks that at least 15 MiB of the holes are dead space.
  btrfs/362: a 256 MiB file with 600 random 4 KiB overwrites at fixed
             offsets.
  btrfs/363: a chunked 64 MiB file, balanced, then the first 80% rewritten
             and balanced again. The second balance must free the space the
             first balance kept.

The tests describe the behaviour of the kernel series "btrfs: trim unused
space when relocating data extents" (6 patches). Without that series, the
dead bytes stay allocated and the tests fail. Measured on the pre-series
kernel (base f2805cb) and the series, in a QEMU/KVM guest with a 20 GiB
test disk and a 20 GiB scratch disk:

  btrfs/361: base leaves 16 MiB beyond the file size; series leaves 0.
  btrfs/362: base leaves 2.33 MiB beyond the file size; series leaves 0.
  btrfs/363: base leaves 8 MiB after the second balance; series leaves 0.

The check is exact: the balance must leave zero bytes beyond the file size.

Each test is self-contained.

Full btrfs group (tests/btrfs, 363 tests, QEMU/KVM guest, 4 vCPUs, 20 GiB
test and scratch disks), pre-series f2805cb against the earlier nine-patch
series b34fa21:

Ismael Luceno (3):
  btrfs/361: balance frees dead bytes of a partly overwritten extent
  btrfs/362: balance frees dead bytes after random overwrites
  btrfs/363: second balance frees space pinned by a balance

 tests/btrfs/361     | 93 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/361.out | 2 +
 tests/btrfs/362     | 89 +++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/362.out | 2 +
 tests/btrfs/363     | 85 +++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/363.out | 2 +
 6 files changed, 273 insertions(+)
 create mode 100755 tests/btrfs/361
 create mode 100644 tests/btrfs/361.out
 create mode 100755 tests/btrfs/362
 create mode 100644 tests/btrfs/362.out
 create mode 100755 tests/btrfs/363
 create mode 100644 tests/btrfs/363.out

-- 
2.56.0

