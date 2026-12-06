Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580850;
	b=IdVu5Q1HArjjl9bpKOIWeDx/Y1hJZyHRO0r8z+793BWDy3QqODizf27dgPIouWwlRtNZ
	 kp476iV4OFFc8QEAScrkCYJtPaiAIF1CfuC81fvVtfREQX17ioqyMbE+liLClVnf1SSeZ
	 0E8fT4mKJhFQfKmGwPKHLTHnzzGzad0B8OyBYgE76zh+Etp3Blsl4N+KDEycjtnlN/IYF
	 1EufPoife7ggMsKyPbCYBiXnU+g2sPYCRlhUHP8BsBY2Hp1uc385J5qgILdieiZEaLBDA
	 1GtXzxcr0FZryEftwAJ8V2KvHMir6h5iT9FV9OnN/4faagk6e3QrIXy0Ch0DsU2FhgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oSanczT0tUCAC+yN1byxV247icknvDOh/MA0GEbjxxQ=;
	b=g2sXD+eJEcsgITUGWKCk14E+aWKHUpALIgXrQnCEDLyma7fUl4qNIWFWAOYPWTFxJT2r
	 FhWk+pERlbGJ+Fcl6Nj63Sm9992mreSTesNfN0uTGXkPMXgCn8KoMCVbHkolMiynf0iic
	 0lxkiATTjwkK86yzIRYkphOZ5yq3g2JpouGi38RnnWtp3PRYyq9Uq+j07tUJsl9XjdoGF
	 4Jl1xan+N0hJSZyKEqGiXfgc+n1kC/oNaJxNWTn9UO4c6j6DkRBHd09zUNBi0B79N48x2
	 /OhrHg3K67spahevVww6y6sv526OgD/skRECseFP/cW6kzpSA9taQqjaWG8w2rwnHag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkAy5a6v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C4B606A330;
	Sun,  6 Dec 2026 18:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkAy5a6v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580849;
	b=NllRS+bSJXi3FneMYpeewbe6yTaayUC/nCr7komck97pvTF5tDY/sCcsDRK6mKAdvZdm
	 JEgjxsolaFJyuQIWtqbkGIFIYENYcsnSkavifyfOCdHp49Rw4q3PnwD7av33fEVxIN38i
	 7krrTS2Ktqlpm2x/j4XmW9X0miTRDo8Wx4qwyNt6ZemHGkAoF9E+CaCOXarOeZfcCpAsA
	 /AFEzBHRRykuLvTe8HDUiXkrCftgsjxaYwSsN1BtyOVPnyJ6gKzEISz3LxFK0ZVaaf1H9
	 TylGmD6l9afeoXAGgUhlad6jU5bpwThELKntut2JdsThLnrVFHs7Xht286o8oghjWxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oSanczT0tUCAC+yN1byxV247icknvDOh/MA0GEbjxxQ=;
	b=WUoTQNjgXRDKBvxOJEXGqN02ZNorgmBdUXv/Kwiontp+shF7i+8vbsUMOf0BVnQHutjp
	 8McWl7fDVtny5gP07mhAlRT/zids58gUyTCmlbClTJBA4lSAL4TcUu7EYzqmNMrUWVLIR
	 77CbLT5PPF/VKcV/Zwh5t6uNtIs3kDgjZs6A7E5VR3SuhE6ZFcQdebJxCC8CRTSA/LAkk
	 bCx9XD2G0FMrvwvS+HPYBgosEcKEZQyFrqakpEP4GGKgCBZWF3oKa7IafYZHJ7qcIuY6+
	 PMndpt3xpkOzb+cONS/sW03gh37thi3A0YqDR8zPHXZMZPurJezZhFrerIEg+dJXzuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34FD61F0093B;
	Sun,  6 Dec 2026 18:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580849;
	bh=oSanczT0tUCAC+yN1byxV247icknvDOh/MA0GEbjxxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jkAy5a6vp067fOtR/UBR3D3iETE1IYu73c3WDe5yZFbe+tXlITzH10e1dGFfxM3IX
	 CXidJ58U/WSrVUJpIDvVAzC0vhOQK/1WBjNH3Qnn+TA4Qure8K3X7ZyaD1nryPfqjF
	 tKmquMpaFe+ApBSXhjD+wH7tdcjYS8urqIlN12IdQD5FqUW7Txap4p6siAJzX+iWHN
	 DLihBlojsxtDE2WE/GrIXBZnr6rseI41F3YLLrwqCD0805X/RToHzAMijyqgZro9LH
	 ztgaisBQBmUMm179k5etpNOGeoiI9kXyzp86ekdApsbbBwbVvgW20HW70aV3sqjTO/
	 TUT3yw045wong==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B993F5083C;
	Sun,  6 Dec 2026 18:14:08 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 19:14:07 +0100
Subject: [PATCH v3 1/3] btrfs: update nbytes for every round of
 btrfs_replace_file_extents()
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
Message-Id: <20261206-btrfs-cow-dio-extent-split-v3-1-cb9e447989c9@proton.me>
References: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
In-Reply-To: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2304;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ztVsk/R6DRWYGVyjPZtmKNIDsY5S5KjhfIneWd+3EBI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRpe+/8v2wdrbRr+icKczg5d6/6WX7TItQ7/KYnh2Cf
 w3sDnJ3lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCKrohkZvi0UV/q2o4Flw/Gq
 uZaViTUeD27G8Ffs3HhwlbSkd4PLFEaGub9cLm4WXbzwr1Zupl/PHYPu/f/N5B8eiSw406RnXju
 RCwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Since commit 2766ff61762c ("btrfs: update the number of bytes used by
an inode atomically"), btrfs_drop_extents() returns the dropped bytes
in drop_args.bytes_found instead of updating the inode's nbytes itself.

When btrfs_drop_extents() hits -ENOSPC on its block reserve,
btrfs_replace_file_extents() splits the work across several
transactions (rounds), but only decrements nbytes when punching a hole
or inserting an extent. If a reflink or dedupe source starts with a
hole over many destination extents, rounds that end inside the hole
insert nothing and never subtract their dropped bytes. stat() then
reports too many blocks and "btrfs check" reports "nbytes wrong".
Reflinking a source that is a hole except for its last 4 KiB over 3000
separate 4 KiB extents leaves nbytes 2801 blocks too high.

Decrement nbytes also for rounds that drop extents without inserting
one, and clear the round's count once it is accounted for, so the
insertion after the loop only subtracts what its own round dropped.

Fixes: 2766ff61762c ("btrfs: update the number of bytes used by an inode atomically")
Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 7dd2a7c9a47..fe57b9d0e40 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2550,7 +2550,21 @@ int btrfs_replace_file_extents(struct btrfs_inode *inode,
 			extent_info->data_len -= replace_len;
 			extent_info->data_offset += replace_len;
 			extent_info->file_offset += replace_len;
+		} else if (extent_info) {
+			/*
+			 * We only dropped extents before the start of the new
+			 * extent (a clone whose source range starts with a hole)
+			 * and inserted nothing, so decrement the inode's byte
+			 * count here, as it would not be done for this round.
+			 */
+			btrfs_update_inode_bytes(inode, 0, drop_args.bytes_found);
 		}
+		/*
+		 * The bytes dropped in this round are accounted for, so the
+		 * insertion after the loop must not decrement them again if
+		 * this was the last round.
+		 */
+		drop_args.bytes_found = 0;
 
 		/*
 		 * We are releasing our handle on the transaction, balance the

-- 
2.56.1


