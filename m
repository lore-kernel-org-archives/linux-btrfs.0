Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319969;
	b=1SslsldILTVN6GHa9N4cRB/l4wi2/QU1OxrAayyocJdMiXJGlmYXe0piko9obsaT0x88
	 GaDO46TYeXrqFgzS6RRrRmM87s/gg/v2o5rMCBc+OOqD5L4LZeCIiU0Fstylvb4ykSxyJ
	 qcPWezzeflAIlA+cwn7xuTS/uXkV+oAx2s6p8ZIDufSWWn/XZ54CTn3IBFMmgZUIxHPf6
	 1HTst6Lfms2DqMB2NiBAXwu3j3Ze1BftlmO3Q3dt4X9VsIVQlsBAi/d8pczXp1Mb8TRLF
	 FzSdNYLkE6K1l4EWSUZ1QYlzzJEd5o9wuyqlrd5ZlhBCKDtVkqKqlGrJdlIdPPk/9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319969;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kZpqPPN/1q6tkK9zkFYbsG/5OF7kEODuodJXaodrufU=;
	b=KUbY45A9iwOJ4A36YOm8T7YSNK8UlOts0EowJDW7tEhDsjmpx53zRBMecckoe7V+e+KZ
	 6MWRuw4+YJWqYvOvXa7oS7LawpWdDZGMzjbQgPMz5P49axwwDzeCSfUFat5+UkEDB/MX2
	 EQKy9tXorXWot4nnOfmuDIF02QQB9fEdCC/ggEast/yJVCaMyxsU8xmq4f4KL7P1ODCfz
	 J0Z/S8YTLelQPkyqiUl/p5gQNGQRqB7By21WY9oz0lhPuWyRc29tV+MdQIJ5LPGZ8J0L+
	 7WGrVEjQOn74YyQxaUCnFwUaDBrH23ED2S2LcJHV6CFE9qvdTWCUpWqQssiQBWs1+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDY1nTnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE259606A32F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDY1nTnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442EF1F00896
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319969;
	bh=kZpqPPN/1q6tkK9zkFYbsG/5OF7kEODuodJXaodrufU=;
	h=From:To:Subject:Date;
	b=QDY1nTnT2UfINa/x8pAI1vckiOlcnv7ozhNjnMHCiwAPFfH/Qo69BnKdCVArXMMxc
	 Q03tF7kIlqhuLGG9avIHB0/Ci6egMwdXqigipGG4/jx2Hzd8TsZ0oVioHGeTznHl8S
	 A9yDXsJb8hZCI+3d3pNbvC8A67kT4SNomr/g6QFe6kywli0hVQVcEGjp51EdNzZBfJ
	 0rUEymnDFHsbr4rxd1kKS0NPv9IPy1AjKOMZzuV5oYJaHIqGkx4RnM4jYboYUrLh96
	 tq1oEcBCJUx2qsZh+gS1gU6JgcWNeIe2GqI+kbLR9K/Xl2PUNvtAfKnTfMytZ6+yzo
	 /UwNYnWFpkNOQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: verity: skip next leaf search if we have no more key bytes to read
Date: Thu,  3 Dec 2026 17:46:07 +0000
Message-ID: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

From: Filipe Manana <fdmanana@suse.com>

In read_key_bytes(), once the remaining length gets down to 0, we are
still incrementing the leaf slot and visiting the next leaf, just to
break out of the loop after since "len" is now 0. Break out of the loop
when there are no more bytes to read and avoid visiting the next leaf.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/verity.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index 8bd9f141f2f6..36e74b71334e 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -404,6 +404,9 @@ static int read_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
 		len -= copy_bytes;
 		copied += copy_bytes;
 
+		if (len == 0)
+			break;
+
 		path->slots[0]++;
 		if (path->slots[0] >= btrfs_header_nritems(path->nodes[0])) {
 			/*
-- 
2.53.0

