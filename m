Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693270;
	b=ur/xU+NbbrPtqra1Af8+OGqlbcSM/gRe/3MpopbkR+dBH1UrhARRBObfvheUZ9ljTYSe
	 6yHLyJTk96nu46WYI9F5aClNj28amwhbXe55r5gue9Fs15yg1ZqHzT2VWgYE6W52jFoX5
	 X2Gku1EW5lAql8DNQzFLY4PbX7k6VZbGmXG377CfcQqU6+Y7rEK2My6+PCKJdAcncBqgZ
	 RRrMuVGvPJcdih/BbBVGF6W1qtRiMa8WjPsMn5FtQ0oLz2irlquP98KLh8YgmmnT4pYkx
	 zh1aLc3mGXshwxHmr2t+4icYhhztn8843t4j67DoOBhIu0uiuUJzaWfOjiGPfkK2nBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693270;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bbgG39+P8DosRdB0bc+Q09Wb/qc5AjHv9SWhX0hLYPY=;
	b=EyoS4b+Q+cyVwmQV2t+0kmF14K8ST/29RPZ973fF9cFpFiE/oYzaXfzgHXyp/Mkd0T5w
	 xmdXc97+/P5AYb5YAWR+bmLN3Nyvlh5VJhKt1Qi3jkWRd6ja60O0gz2Un4hCB/jH3zij1
	 nOtaV8XQyqURz6AdhkAtuY8LF9Ts7r/yysNJ7dvQLpsixaITtBiQAy048Khxthysr+E4V
	 WsJp5NmH430o4gRItbOrRnfkE/3eL3oYvKBlMPI0JUB6e9HizIttrVB63xpnAbRJ45tfR
	 X60XVQSvENnpx8EopjzppCOkIgUVtNngzGASgn1gcO1ToMgC6UAgqT3aaHsGBxBztIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgCqU7qc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1461606A330;
	Tue,  8 Dec 2026 01:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgCqU7qc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693270;
	b=EXSDK6ZVDib7wUj3C7sA42LgmZYc5oEGuflJMWiOFudWfFRI9qMKXWXTGvMsNnsoaoMe
	 VCsNHxXIHDEDguT9kGtPeFkRZ0kwLhuvbwTt4/Lf1Su5wmc/38F3X1oRxo+tXqejLh0i6
	 qQMbeXHh1E3iNHe3HdqTtiLbcRRpKlw7JlIQER9Ov7E0DbA268vc2IAltYc6jIEXipNyR
	 VZ+TmU8Utlwar3lsX+ZqV5D2QChqqNQj6jVbvWhTn+gdFtK1wbkJcQody95SU7bW7Obeq
	 xUDzvtycQBU5uBPgytuW55c/vvILxlnzT4FuhxFS52ZSWEoyqWkka+K0/5fP+U3fmtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693270;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bbgG39+P8DosRdB0bc+Q09Wb/qc5AjHv9SWhX0hLYPY=;
	b=VX3Fx0OGXeziZXRNa4CGkza5XWxjwHBxFaLPn1FkP7uu8U+1SkeEV23WN49Z8zaYR/dk
	 YXm1vKE61l/idSLYZrwdkz82iq7xev+aGXA1YxGPN6wuGjsWROYiftIhpIm6r6HJHqMzh
	 A0qM/IHKqEnZ8D0oM/QD1uYWyjNI7YsnPOycHmfbrJ8ysqxj2RWka7PnBVmEHCCRerkEM
	 yWE9SbWPLmnLvmuV2Y5BoClNBbAMOhVc+BBsQAg/HYpv9K6mqqSfMZ4D/y5C+FgHwyMad
	 GHjEG1UJgfUR41dBAg9tL9xuJWqf/tgeBJl9aSIUzIkb8pNImEsnbalbLnAC1z/ZwVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0AE5E1F00A04;
	Tue,  8 Dec 2026 01:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693270;
	bh=bbgG39+P8DosRdB0bc+Q09Wb/qc5AjHv9SWhX0hLYPY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DgCqU7qcBfdzQGKL9mblbQlBqrd7hi83eZRNEElhIDFKuwsk6dY8osbvdKFkff5Zv
	 WqWVepvhITGgTdoVtSn8l2fYglv4oIMGYPPLNjpTDN5cmqoTXUHZkws3IRY4xuifm2
	 DPwZRn5rKdpIG8zyrIiAa1Lg4z14yFHLs+IsGN8VKv1hGyBNDUJdynv9F/Ie8XhRmU
	 WXGmch7XKo6ODfNwlo/ZxI4iB3i8RbdlfS3Oi7qZ6N8FA7Y+yr3K9/kGRuMBirG9cA
	 DiIklpLkWkk5jlRB9cKkUqWTVLC28+r4GkDyDzs2T7Wdeyt24YDmVnz8bMcRPflXr3
	 xw+FeTznxCA9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DC7B5103D;
	Tue,  8 Dec 2026 01:27:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:27:48 +0100
Subject: [PATCH v4 1/3] btrfs: keep the size when truncating a compressed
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
Message-Id: <20261208-btrfs-truncate-qgroup-v4-1-e9d91abe72b8@proton.me>
References: <20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me>
In-Reply-To: <20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2488;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=11M74Q5Q0OX9OUqmOvbMCKy5znf4I/YiBYnBboGqwQ0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzxWJE7LovSWd5Orz0uXvdiCne58bP8C7vnvTt3p4pFm
 69ZxaGuo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABO5XcXI8GmF9cvcutP3Iw57
 T91XIfmsUPRJz/Ndc9KsM/KFemcfEGH4Z8/X/0Xz4JSoh5LNcm94Uwsvty/fYl7uf3oBR4NVmZk
 vHwA=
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
the inline extent holds the old data up to its end. If
btrfs_truncate_block() then fails, for example with -EDQUOT or -ENOSPC
when it reserves space for the block, btrfs_setsize() restores i_size
from that disk_i_size: the truncate returns the error, but the file has
the new size. The next inode update writes that size to the inode item,
and the inline extent still holds the old bytes past it, which a read
through mmap of the last page returns.

Set control->last_size to the end of the inline extent when bailing out,
so that a failed truncate leaves the file size unchanged. In a subvolume
16 KiB below its qgroup limit, with the truncate transactions allowed to
use the global reserve, a 3000-byte file in a compressed inline extent
truncated to 1000 bytes failed with -EDQUOT but kept a size of 1000.
After a touch and drop_caches, the 2000 old bytes were readable past
EOF. With this change the file keeps its size of 3000.

Fixes: ddfae63cc8e0 ("btrfs: move btrfs_truncate_block out of trans handle")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode-item.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/inode-item.c b/fs/btrfs/inode-item.c
index a864f8c9972..ea92ea166f5 100644
--- a/fs/btrfs/inode-item.c
+++ b/fs/btrfs/inode-item.c
@@ -601,9 +601,16 @@ int btrfs_truncate_inode_items(struct btrfs_trans_handle *trans,
 				btrfs_truncate_item(trans, path, size, 1);
 			} else if (!del_item) {
 				/*
-				 * We have to bail so the last_size is set to
-				 * just before this extent.
+				 * We have to bail so the caller can truncate
+				 * the block outside the transaction. The
+				 * extent keeps all its data until then. If
+				 * that fails, btrfs_setsize() sets i_size to
+				 * the disk_i_size btrfs_truncate() set from
+				 * last_size, so last_size must not end inside
+				 * the extent.
 				 */
+				control->last_size = max(control->last_size,
+							 item_end + 1);
 				ret = BTRFS_NEED_TRUNCATE_BLOCK;
 				break;
 			} else {

-- 
2.56.1


