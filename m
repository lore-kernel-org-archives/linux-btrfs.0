Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348073;
	b=vYu8WHRq2HyDyhV8u87H3d8wFulZJj7lOPAqhSID18CqJpaoXTsTdkdVoTV2v76iMS1k
	 HKA1m4zlfv8K+7RZj1EHRHv7jsyN/jaCH1W7eTwLPrcsoh247ZmWB7ZBE6v8t8TjR3R+A
	 CvA4QCe54Qzlb/saUPJ9iMh/3Ll0Vv5uGIMeF7ArlGRTbftY0ezvdsB5hE6AS0182xhb7
	 GfllGBsantT1zVTGKH8rJu2D/sCMfSGclLR7gtf9zCUK6Rne+WmG4q/wcYZxQBbUSNAnQ
	 +DPaKUhdDV/cbKhZyT4vz0U0FvMQv/HIyvCj4u8g4Tq4eepV/37a36iSkdZvcTzQ6+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lTeAfL7SlUb65uDdqpCr6cB/4yJRkC5+BtDqEVe/XwE=;
	b=f7OAZGyg4ElCVYNQcM0T83kwE0LOaObCF64LP8dpwXItjbaMRJpJ6GKv9Zk2nAmvCb1f
	 u1nr9luwkrFqSxFqoPk2y0LpcR1g6SDhWTvESbmuBPM6dnop/o+9WNUEtHieriaRskMAg
	 DhVcR7NT/cqyspo5PvRsyrKHqAqSy+GAQ9qgD2gdRxuccKDyxxUQv9JagYDZcvog0/YfF
	 m6qo0YE72jhxXB+vfunKqt/q4XnbqQ3S3sIZ/2vTr1jMxT2lTW1zuB+cwyOKFIFy9qPGl
	 zD+qWz2diNoBl3evzUBeci4jABMTrFHxgto4GZJ3k0WWJBbqfptKotQVuXWAVnfMi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="JCEn/6zE";
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BA0606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 15:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=JCEn/6zE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797348071; x=1828884071;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=lTeAfL7SlUb65uDdqpCr6cB/4yJRkC5+BtDqEVe/XwE=;
  b=JCEn/6zEl/lPfMWv/SFfc2YHv+CZi0N2ttlgDlSNNdEMkzkz5UJpl4rz
   WPvlJuEkTEUEnsE6dCTTHNvwj0RH+xNA/QdaVcocnzSdYm1MH0S7QaVq7
   iMyVcrTTUhzpQL2CDxfkrPlauIpuC9+X0ujPeKn9rWDVxXhYsy6e1dQ5W
   nZGiRR9wBLzobSclcqDkFqxY4x7WARa5jf1xruO8Ul9sKbdVXtJUHwYHo
   KvTfaHgc6TN3EPBRHsO5aEZKh/7AtGj6pnKW8XXvtd/S2G7V3y9PpJhOT
   hYFdJz2VHUaq+qrEpPsEuBFHgQ0OO+To/w9v+lpuaM5iYPoFBLo22nqWd
   A==;
X-CSE-ConnectionGUID: qQvlrw7wQfuKjD2s6qj1gg==
X-CSE-MsgGUID: 4Y8HhophQvyqCBWXe1Tpdg==
X-IronPort-AV: E=Sophos;i="6.29,103,1794873600"; 
   d="scan'208";a="36993623"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:21:09 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:27749]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.61.172:2525] with esmtp (Farcaster)
 id 99fba8f0-8263-4c6d-b4c0-7c10559f0147; Tue, 15 Dec 2026 15:21:08 +0000 (UTC)
X-Farcaster-Flow-ID: 99fba8f0-8263-4c6d-b4c0-7c10559f0147
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 15:21:08 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 15:21:07 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, David Sterba <dsterba@suse.com>,
	"Chris Mason" <mason@kernel.org>
Subject: [PATCH] btrfs: load properties of inodes whose back references start a leaf
Date: Tue, 15 Dec 2026 15:19:43 +0000
Message-ID: <20261215152031.3774421-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

btrfs_read_locked_inode() starts looking for properties at the first
xattr found right after the inode item, or at the end of what it scanned
when it found none: the end of the leaf, or after 8 back references.
iterate_object_props() stops at the first item that isn't an xattr. So
when the inode item is the last item of its leaf, the next leaf starts
with the inode's INODE_REF and the properties are never loaded; the same
happens for an inode with more than 8 back references before its xattrs.

The property is still on disk and `btrfs property get` shows it, but
after the inode is evicted the kernel ignores it: a file with
compression=zstd on a filesystem mounted without compression is written
uncompressed. In a test with 300 files with 0-14 xattrs each, 3 of 150
files with the property lost it on a cold read with 16 KiB nodes, and 14
of 150 with 4 KiB nodes, on the stock module.

Skip the inode's back references instead of stopping at them.

Fixes: 63541927c8d1 ("Btrfs: add support for inode properties")
Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
---
 fs/btrfs/props.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index 271f169aa5b06..445a7aa894226 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -191,6 +191,13 @@ static int iterate_object_props(struct btrfs_root *root,
 		btrfs_item_key_to_cpu(leaf, &key, slot);
 		if (key.objectid != objectid)
 			break;
+		/*
+		 * The iteration starts after the inode item. If that item ended
+		 * its leaf, the next leaf starts with the inode's back references,
+		 * and the xattrs come after them.
+		 */
+		if (key.type < BTRFS_XATTR_ITEM_KEY)
+			goto next_slot;
 		if (key.type != BTRFS_XATTR_ITEM_KEY)
 			break;
 

base-commit: d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7
-- 
2.50.1

