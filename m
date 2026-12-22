Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899150;
	b=muCntZc9kDPEvoKoZkZtVWVkYT7+g0rRQP3CHNq/scpZuL3GbLoyqb9qYTT5cwcc/IKP
	 jLHkiNPWGL5vFl/4RPjC5yFRf5lghJUXFWfyMM1i+CSBZ0R2aaH3r/9EkIlrqYp7+NwBW
	 U5t0PS7XPgfw7cwojc94DvBc+kXsVoGNYQNQxZtmnwjc8CXuB5vCu3iaApdNFYbROoL18
	 hk2xajl0OFGrkTnsQIiOFyM6GyguTbB6p22NoVhpPTRNmpDlwUyiVVqKup9v5QHB1D5UL
	 Vso8crsKb5UQgS/4RNBtja0r09oQJGAJDJ4GAibr5DROa7qNAFkcF+NNzBeHiHVXRPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=95xLk63PYPb0XHZdFxEEexLkVom++tiywF07y0MQLwg=;
	b=eBAlfUI5uZfsuTplaoXZShEURBhtz7SAHHy1Z5WtjlibRSkEpmb0hYBRJDTqjCUP+K+n
	 4NKa9b2gvrvIFpLL5IWDqlc3Y/GYbllteOxPsoa4Nc3gi0Z65f1PXrS0bx4Y/no3DzvWe
	 S27/RAupiSoWjuGBGUTrjDRCf3HADhLAt3DsH2xUHQ8mr9R7yBKj5a4pj28NbgLY7MuJl
	 jD0PRNMhkPJUNiifw6ma0f1TWPeUjuzi6ZWZGfN32xG/4qRIuRyrEoFRnhuFHUIOJrtog
	 P3QZOBHifJJ3DFK1m0sFNUKykO3gxbZ/Tq9hFa9c99VVztPQht+nIdPmxgRkOgMs1ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HC2TiQnB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4026C606A682;
	Tue, 22 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HC2TiQnB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899150;
	b=T6Cf/AGmDpIwerShHUwbY+Ck94dU3T45zn+UxSbYC3mDKX+Jf/05hO64U+1ShtpGuFeu
	 g7xRGejo5zDFTb+0Lixueg4cPssGDaPn8mKjGZvKBM3pi17eoe/wlECyPTpK+0mmeegGX
	 Xzx4/ulX+3h8MCHueif/CJBSlOHTFwEGiyBFv7OctkkRv7/TZvXIIhvNM/GDjEEYTNXaH
	 E//L5CAg4j5rKGDY10JNMmgG6s6MwcTMS68W4glUwwctiWYzh6jAeDuPzNZ5PDqzeeBij
	 0IqHHxXebPInMqNWtzphnNEZzwOx4CiwpnaPE7tkMnR8q5wdyuAILv7b0wa741zx1Jw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=95xLk63PYPb0XHZdFxEEexLkVom++tiywF07y0MQLwg=;
	b=X1OxF4L4GJtplPrHWrxFrnQOPJuptjiIdeqSFC44rYf69e1twOyJbnfvJJ+s9sQg5R5k
	 EKTO1/ptBvEAwJVmjN4Pku3PMWoTHzwNvzS8I4AHfq0amddcgHU+Gz07Mv0vHhJ74riHA
	 rFfFpHqx79z2gzMsmn8nEqmAnSWcifQXOQi9TFU9IPzeBDqgn2PkYnaHxggfHzCi0/gKm
	 tAXiLokRR0zG/tuDqV85c3gRRjPOtLYJUz2qO7ZcwOyTzh+kKVb389885mPPpKEgWnXx9
	 D8h2uECJK0BsOrt+wsUso1+xi5rq7OZBCy0s2Bn1+FJqtWkshLvBxRc6pwJW5GW210A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 531B11F000DA;
	Tue, 22 Dec 2026 00:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899150;
	bh=95xLk63PYPb0XHZdFxEEexLkVom++tiywF07y0MQLwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HC2TiQnBdx9E9WdHI5nCxb+julBavRs8x1BfEzUkPkNb2tevub+qVDv9dkUPeKh0m
	 E6yoFUvVK+33vrD5zunWHGNPfW9wrKDQ1s/dvRxFO82dL4111JwRlAySenHIxRibmZ
	 bxzIP8lEYMaK2ie9p+IItRGzYH/a50xu4rXfXrB6W4rDyNXbXIb16w/GQHtDx6WhlK
	 /4217QnEvoindXfPGTD8uOfOY6Z9ihtjjfnLGUNowyw3XBUIPpuw/Dq1mK8jCvAyF7
	 RPkR8EIgPXGZFthE+cLGq7OpuvmrRa764xlFi+KGxagR6VXDhKUqjK4Vvdi6nnx7pp
	 iG9FJGSeNuP4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5F8756558;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:51 +0100
Subject: [PATCH v8 6/6] btrfs: update the inode before truncating a
 compressed inline extent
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
Message-Id: <20261222-btrfs-truncate-qgroup-v8-6-a7a07963701b@proton.me>
References: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
In-Reply-To: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1517;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=lRZfzDEtlvaHu+x9uhIU8ekUruHjtoBByFuiBoegWZw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw10rDAXPXtj7vuF21p97pomrpDpuJJpsfbNHNWZy7
 raZ1YYfO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRiG+MDGv4uNX2MMs3vNUI
 7H6v/ShArsll85Zyf+dZxudcdNbMKGD4Hz75AZeUI1tO4pqVPgqXzog++WVnpcn5UO3uagnT6cn
 xHAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A shrinking truncate deletes the extents past the new size from the end
of the file on. When it gets to a compressed inline extent,
btrfs_truncate() ends the transaction and calls btrfs_truncate_block().
The extents deleted before, preallocated past EOF, are gone then,
but the inode item still counts their bytes: it is only updated after
btrfs_truncate_block(), and not at all if that fails. After a failure
or a crash "btrfs check" reports "nbytes wrong".

Update the inode item in the transaction that deleted the extents.

Fixes: ddfae63cc8e0 ("btrfs: move btrfs_truncate_block out of trans handle")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 988e37bd327..e4643a324c5 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -8122,7 +8122,15 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size,
 	 * do btrfs_truncate_block and then update the disk_i_size.
 	 */
 	if (ret == BTRFS_NEED_TRUNCATE_BLOCK) {
-		btrfs_end_transaction(trans);
+		int ret2;
+
+		/* Extents preallocated past EOF may be gone already. */
+		ret = btrfs_update_inode(trans, inode);
+		ret2 = btrfs_end_transaction(trans);
+		if (!ret)
+			ret = ret2;
+		if (ret)
+			goto out;
 		btrfs_btree_balance_dirty(fs_info);
 
 		ret = btrfs_truncate_block(inode, inode->vfs_inode.i_size,

-- 
2.56.1


