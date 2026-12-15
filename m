Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297254;
	b=zVaW0BhZS2ERFDlP10xbNXouINOHFcpUoLmVPGNEqLhtZE9Lf1Z0bKyslYdpWC/lcXra
	 9xCCiDMUIqferOp2P+nkAfjeu/TCf1ubu5jiKuYGiT/BoSW/0k+7li8cmnQ/8F+4i3RAm
	 /u4nVRXcT1wE8MRAEfNZ1e91E+rDbzErcNooN0A5xYiQ/QNE48maA6FMg4N/jzwEs+Jel
	 Gj3i1rwJlAAkVnOPYjfUF+rRE0jtDVl1RBYZmul7Vn+pKkR4Tr3aDB1ZGAHERqr/lMUUK
	 8iLTMORFWswCZrXYFmXP+1K2QE5+IvIpvSbxUAgkBfSlxRF8mDfzMtzaeLCDcMofh0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297254;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HdX15RhWLsDeGiIVvNOZzd8yRjE1ei3ZtjHCn1ru7pE=;
	b=FCoPed64cQWlA7vCfnz/u53Oc3ER8EIDPRfVQsyd586WLKWKbH/EDme7RUzu/XKU8AIR
	 ZpdaUY/1x9tAN3JmbvWcvf3NV+HIi5R3iJXUtrwdPDy4jZFup7Ajk/bsk32B0tpPu35Go
	 z/lK3/YirmBdt144tjPTAhY3A50gQMtuxAQvDZhlTWDokRqsV1J9kACWJcy5a71frugjT
	 eHUwJ2I/VIbnfk9/Rc1FJlmYDLHBwcGxraMG1DF9esW7yU1nhdkWnzYYc5rnlq447lK8j
	 zQ8gBlVYbVcXcVUhNnasPfAAfeUHFBh2hkA277dH2DBpYtb3IQy9UQDecCOtZzdXjcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RH3azFCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DE5606A336;
	Tue, 15 Dec 2026 01:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RH3azFCT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297254;
	b=hlaaEJPPQjXR2p7DwAwJ3ZCvJwLSKInajNoII6Joqq7Akr3OYSKY9oL3vP3oNaq/0K51
	 EMdRcU3MJ+NXesu/8OdkwIA0qR4q1jILcyyvM6UPIF60m5HBbI8tsm32gcoAA1cun11tm
	 ePk1ss8NIIU8A8zk16o+WmcStAdNq3bpWgjWQG2Vr3alWVtDQkGu+COYhrnmQob9RsNBe
	 1oDpXcOxSggVib0tjP2oK7aDnNNdXOY836JU1D1LhW0Gxw22M/m88nywMKN2ZXR+uFTjQ
	 4h8Qaec4udPo4vPaF8ZLbxGPzjhUpdbv1fI3cNs/C//870N0FbwUJZzTyg9vayQXQEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297254;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HdX15RhWLsDeGiIVvNOZzd8yRjE1ei3ZtjHCn1ru7pE=;
	b=vlvJSGfImNlpjtKDckUq28ol3aEy3pEjwPWNQDYjOvjDtaDLbjt793aiENsmQRkI1A4J
	 kX73YLzCE8J5GhNbR35RFQ9yIAVqQ+UjpcZjiQc6vNJV/qLt5VMjka0hDJvYbf1/Ks7wX
	 C3x3X+zy8RAYWB+n6N10CrJDYFKF3RsyWPVreqkxr0+7jh0TrnLmytwSNSMje7CdVnbci
	 1+Hv7iQqyGcolWEGf4kFA7lGv1gp1QxoybGJJ1+9C/1GyomyU61aRZ8Y54W3dvPYpWsD+
	 oaPMjuivcMEJaWmYNsybngYM3XcDyRjvdqG1eSdVWeettFISOauLNMFPy3MPOYR5b0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED5E51F01564;
	Tue, 15 Dec 2026 01:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297254;
	bh=HdX15RhWLsDeGiIVvNOZzd8yRjE1ei3ZtjHCn1ru7pE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RH3azFCTO60v223ZGPvrO8tVWAFFmCPm8U11A7u8C8Fk6I9WmlOuclFYLns2/6BTR
	 n1Qwm/mg8fy8XqncKT9Qi9LNzmq9XGj0uZJwCQVxDabHV2QzycEyYQCt0dC+deJP3w
	 1ZtxDkEwR6PNTAD6XFL1UhWKP8gZ4cvQ1BgwlJMXN4VBoXpuivsoWE7CCX8avyLNZu
	 kHvWa0IEm8pe+woQ8Dj2WlYVaw+iAs9X9Aa5oYEerM6xZLxEWkPGsMLEkBfldjMkVg
	 hRwLtRDNStNLo9uTwF6zHAx078lmC9KrwQqA4QplRSWRAOEWTNObiKit1qqk9MkRtn
	 LhI+DaudWHjpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C32353EAC;
	Tue, 15 Dec 2026 01:14:12 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:14:11 +0100
Subject: [PATCH v5 1/3] btrfs: keep the size when truncating a compressed
 inline extent fails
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
Message-Id: <20261215-btrfs-truncate-qgroup-v5-1-902ae52bca92@proton.me>
References: <20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me>
In-Reply-To: <20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3293;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=K3fLAfknvGEzba1t49dOmUIK/ZC9e4kLpIoLFA0Fv0A=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKcntcxeUbfmudHv+Z32TAul5SSu/nuKfdO524gyZN
 tG3P7Y2dJSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiMcGMDMe3Rx+vjnhf5Ld5
 t8se65+LDryct8g4/V2mX/SOpPBPt8UY/qkt3L8ir/Wk73OlIpYYTu/0Yv1/Dyolvp9zUW/6wHQ
 znhcA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A shrinking truncate cannot shrink a compressed inline extent in place,
so btrfs_truncate_inode_items() returns BTRFS_NEED_TRUNCATE_BLOCK and
btrfs_truncate() sets disk_i_size to control.last_size before it calls
btrfs_truncate_block() outside the transaction. Nothing was deleted
before bailing out, so control.last_size still holds the new size, while
the inline extent holds the old data up to its end.
If btrfs_truncate_block() then fails, for example with -EDQUOT
or -ENOSPC when it reserves space for the block, btrfs_setsize()
restores i_size from that disk_i_size: the truncate returns the error,
but the file has the new size. The next inode update writes that size
to the inode item, and the inline extent still holds the old bytes past
it, which a read through mmap of the last page returns.

Set control->last_size to the old disk_i_size when bailing out, so that
a failed truncate leaves the file size unchanged. The end of the inline
extent would be wrong there. After an earlier truncate, the extent holds
more bytes than the file until the zeroed block is written back, and
if the system crashes in between, the next truncate that fails would
make the file larger and bring back the bytes that were cut off. Limit
the size to one block, which an inline extent never exceeds, in case
extents after it were already dropped. In a subvolume 16 KiB below
its qgroup limit, with the truncate transactions allowed to use
the global reserve, a 3000-byte file in a compressed inline extent
truncated to 1000 bytes failed with -EDQUOT but kept a size of 1000.
After a touch and drop_caches, the 2000 old bytes were readable past
EOF. With this change the file keeps its size of 3000.

Fixes: ddfae63cc8e0 ("btrfs: move btrfs_truncate_block out of trans handle")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode-item.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/inode-item.c b/fs/btrfs/inode-item.c
index a864f8c9972..cab94ca6163 100644
--- a/fs/btrfs/inode-item.c
+++ b/fs/btrfs/inode-item.c
@@ -600,10 +600,24 @@ int btrfs_truncate_inode_items(struct btrfs_trans_handle *trans,
 				size = btrfs_file_extent_calc_inline_size(size);
 				btrfs_truncate_item(trans, path, size, 1);
 			} else if (!del_item) {
+				u64 end = found_key.offset + fs_info->sectorsize;
+
 				/*
-				 * We have to bail so the last_size is set to
-				 * just before this extent.
+				 * We have to bail so the caller can truncate
+				 * the block outside the transaction. The
+				 * extent keeps all its data until then. If
+				 * that fails, btrfs_setsize() sets i_size to
+				 * the disk_i_size btrfs_truncate() set from
+				 * last_size, so keep the old size there. That
+				 * can differ from ram_bytes when an earlier
+				 * size change has not rewritten the extent
+				 * yet. An inline extent is never larger than
+				 * a block. Log trees have no inode here and do
+				 * not use last_size.
 				 */
+				if (control->inode)
+					end = min(end, control->inode->disk_i_size);
+				control->last_size = max(control->last_size, end);
 				ret = BTRFS_NEED_TRUNCATE_BLOCK;
 				break;
 			} else {

-- 
2.56.1


