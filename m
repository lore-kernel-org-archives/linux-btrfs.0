Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798753769;
	b=dMO1Km5kKQkUBC5DS9ieFxHLtszON2utehD05Pp1kkgHCqEWKP0JM8KR4Wm+udAD0xBs
	 Emuz6oWyqqEBS18VIZB9c33B4z7Rmro3TVIC1OiWy14eaorQU+4NtdG0DtavLOpH2pebd
	 QHssHDN+MlIzNHLCkGOqQsBA8Kn7WsaURbLT7L7T3klRVoAfT2AKGaXBWS4Qptv4N1Lsq
	 SQSJoltHh1RqaDSeLuyaTwuLOih3JF+oTT+jbqYMKacRkyty2YR1JPwd/2abiYLEENaxp
	 zU7PI9cqy50rAUmnLGQkx94ukCYTg5mGyqMCSGhW7RpCWCLoW0nIFvx2GBIGavX5Zmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BOyX8/hl3l1e6zCw+UNq9FOLCW2OaKUTgZX6U3s4ETs=;
	b=K3nfrALViZ3U6UQs/7qUa93NLtFYVYsNhMJELHm7mhJ4Wzv6GkUxUuK4rAqGgKxBH5+R
	 VUpFXjtR/TuKw3xxfxe0gWK7zZCiaGo4kiLOMdMrw1+IgS1sJiM58uXn9C0TCVMNra0u+
	 DQGS5bNMVevbHeZPTF4KGAtKo/P1ScBXZR6+ThsMWjfzyTrns02lPQFiYWoeeQ1c3tP5N
	 nB+yho7hokOskkeEa9iR5gayWvPqRUojXuxgd6ztGBy/d/zUe54taD0THZZTJunWJ6H+T
	 vjyMg0yX06w5h3mJZ/0Mf2nHUsNDp4Bb5lTLjXUo0c0MTtwCjQ2lzgVezDVq5y7Mkog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZipWOmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4D8606A686;
	Thu, 31 Dec 2026 21:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZipWOmY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798753769;
	b=pBG15iCrL2+3sHUW+EKDj+hfzpeDEpYYfyatYF64/BZJXD2xalBg+gAiQeF09Pji6/oL
	 krmUKK5RXju91eKqtoEBy3wsNK5ism9swq7ZVhnAnPP3/bhiUiNcL8AqeJJWitDXfPgO1
	 tEk3VufvspGA9vAfCQXCjZbKk8JfNu8X/x94sN7+skCdbf6gF4uiOtfNCoUeUg8fBpk31
	 mUS44JCcuGu4UvsaRECTqcz+Z+eiaeuba9GcDz2T3hRzxL7tW64StMRsVwwzZu76BCImn
	 feU3OLkBvxC6Cv4um6kQQ80qStRM0W+fB4joRgufI7mKjvaANFNNQfpBPK5FayTJl9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798753769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BOyX8/hl3l1e6zCw+UNq9FOLCW2OaKUTgZX6U3s4ETs=;
	b=ou5PAbXaPxNSPbZYaa7G4QJ4DvqdJiXvUocWdVpnBfOyKJMMhNm8BVpARbFv6hDga1Ay
	 F2LX4IF99e4ejjf0JZSyGKs2p3IQCEl8+GsyrQbzKaBkl+3QadjVxMS0fvc2ha2K0bUkY
	 pi6abJCniWaJlHEh6Gmlp5V+Jc5XQ611dsddL8ZHz3d0kjwPQ7nN2uI4M5koqrIy+zDCf
	 4qqv1bUDmeOwXJnNjcHItdeu2wvFMwgaeY2LJvfvh0CJTEQ8vYDBOHr37el2NIcFp8AA1
	 CkYSZbbSFan80xhf/TkPZ1bkQHd5TSbIl00pKDQMr10VcK8aE5NR5Apfxfd3S1+zZvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B2B91F000D3;
	Thu, 31 Dec 2026 21:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798753769;
	bh=BOyX8/hl3l1e6zCw+UNq9FOLCW2OaKUTgZX6U3s4ETs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hZipWOmYGboSX3ap7XmiIIR6OkAcX7++n0+mbx98hgZ90AVVZ30iTCuZ39Ibgx+IH
	 WoSZfVZk0wyPaXzntpoi4eklYyUv3JSXHyImCRLilFk1k5wx1dI+4g6C5xXXz4UdjG
	 WzCt7lv9m6NW+hfwTNGfZp8nby2kpyH5fApd6DmZ8tQAwRiqhpmHMRXclqotA7cg3Z
	 X1q5kZvYfjnBngdos3oKJ/UffTX219OvJ/F8oIElDPlrStIjZNsqmO+ScJJ5zzHb3J
	 38dNNhhoWQhqxt0xi9zqsfRBCuhyGWgNfSbpL0N8oanxwCD9X2EfyONtiBW5Wsv3wF
	 rVatANecKEkkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDCC454F01;
	Thu, 31 Dec 2026 21:49:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 22:49:27 +0100
Subject: [PATCH v9 4/5] btrfs: lock the inode exclusively before a direct
 write expands it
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
Message-Id: <20261231-btrfs-truncate-qgroup-v9-4-24654387af75@proton.me>
References: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
In-Reply-To: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1670;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=LXxphGxS1dzA+PCFTciM8z+uSOSUqGwXlEgt2ugTE8M=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyzs08Mnvw+J7dN/6v3sVe/jiU7ir7/6Dv/8hp+3y3MJ
 wqPzd7J0FHKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJuNUyMlxcIJEp7WJ8ftrF
 67pL1JZ4qW503KRZcPipCs+hroM9sxcyMqz8IbFJ97sWi7BPE5OM0dmLrJ4X+p+cL8s6cFBXuWT
 zJHYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A direct write that ends within i_size takes the inode lock shared.
If a truncate shrinks the file before the write gets the lock, the write
can start past the new EOF. btrfs_write_check() then calls
btrfs_cont_expand(), which zeroes the end of the last block and inserts
file extent items for the hole. It needs the exclusive lock for that,
but btrfs_direct_write() checks i_size again and takes the exclusive
lock only after btrfs_write_check().

Do that check first. Found by reading the code.

Fixes: e9adabb9712e ("btrfs: use shared lock for direct writes within EOF")
Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/direct-io.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index e714decb708..2a7199af64e 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -1100,12 +1100,6 @@ ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 		return ret;
 	}
 
-	ret = btrfs_write_check(iocb, ret);
-	if (ret < 0) {
-		btrfs_inode_unlock(BTRFS_I(inode), ilock_flags);
-		goto out;
-	}
-
 	pos = iocb->ki_pos;
 	/*
 	 * Re-check since file size may have changed just before taking the
@@ -1118,6 +1112,12 @@ ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 		goto relock;
 	}
 
+	ret = btrfs_write_check(iocb, ret);
+	if (ret < 0) {
+		btrfs_inode_unlock(BTRFS_I(inode), ilock_flags);
+		goto out;
+	}
+
 	if (check_direct_IO(fs_info, from, pos)) {
 		btrfs_inode_unlock(BTRFS_I(inode), ilock_flags);
 		goto buffered;

-- 
2.98.0


