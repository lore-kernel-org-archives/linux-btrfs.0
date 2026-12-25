Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160519;
	b=rah8y1VX4MYDpzplOhI4/hlvwIugeuVFMKOBBSFEpw1hPbCLuzhJi+b1aenMtKgLlycl
	 /+zApu3L2ScMfgbXxMCPYboOff7tMcG9qF9zsitcZXFIiIeyn/OcwoJV7ZM4cCMena7VR
	 +M3P0uFbdmklRYo2wOWhyg4gmPSCmrAV8GyusN/lXyuHsyAZschv3duP5NkwxoCD86CEV
	 ES9CEVo2IuouGDnNa7Vi81Et+f2jSoAz7u2aKwmviiZGM4o40CGuzxtTBhuCQCwefTKnf
	 wIqyA5ZQa+X2UYFKnPR2Anzs9By2ZuAi+8dplQ3q1QQoh7UsssBO1ibhctA2IuSW85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160519;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZ4ESH6pfCPRlpirfRrsd2CjKCJjYgwbQjm7BOYT8Ok=;
	b=NHIXG5LvFSd0/dYL5zwRFmMUOyV3VoTWgtnIiW+9kuBXaMdOwq3xwx8Eg0Qr8ySUNiwn
	 M8hwD963f6J2BAdmuo0WQB4b37/R/U030aUG+zi0nLWpX3OBJKL2MfLsL+OLbjGdEnRZm
	 GjRofjBweMLMa6nl0mwlpoPUx7W6t3XoUp7r6vnnItVdAavwxS6UrVd8CMu1hZUQCCapZ
	 6iRvnsD/koZI6UD6QLy8+OZvcf255uHzFs2AEMqHwDR5RupIoNAXvohZU1z6rE5hNkxvy
	 8ZYPzFGIYUnbxAWZsR1setzzX3rlEqXZaNYYMc8jbRoEVFfth1f/Gkz826DqR4ZfOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=AuCYLY3b;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3E0606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=AuCYLY3b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798160517;
	bh=OY7MvUvD87dNylegw8Wy8JiJlqIJR3ExAPBb1HSE3/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AuCYLY3bcCYpvLEH8yQJC1me0MghvKQURC+4T/12uh27LJ6NjB9QoiZQ/tKL+NOGH
	 YVb+51I3GnwxtYmzfpDYhf0amIjqlw2egqBTsyZyDR1GofUPc87q+wyREDZjlsy85O
	 R1YAfwOzsq8NpQUpm/n97GNhaEhiyPXt8ncnRyhFNmjyW2aD35t8+b2W1dnb3mukvG
	 rDO+BQpAiECprddcELGvRgdqDZ1KbdLqqbPSaJ0iVsSyUP0I5R9odNVbDvduQLyvm3
	 1r8E+GQbQ3VSi6YNnR9MHEVQYt5a2jBbK4LxOYvjyLLMC2btVqk5jZ3s8Eejf3yuU9
	 CUM9iKAJeZ2xA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id DCB1020F;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id A0086C02330;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/3] fs: btrfs: fix memory leak in btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:01:55 +0900
Message-ID: <20261225010157.404767-2-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225010157.404767-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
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

Repeatedly loading a file through a symlink can exhaust the heap and
cause subsequent reads to fail. btrfs_lookup_path() allocates a sector
for the symlink target but only frees it if btrfs_readlink() fails.

Free the target buffer as soon as the recursive lookup returns, whether
it succeeds or fails.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v2:
- Add Reviewed-by from Qu Wenruo. No code changes.

 fs/btrfs/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 53f1059e1ef..ff766e5c9a5 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -322,6 +322,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
 						symlink_limit);
+			free(target);
 			if (ret < 0)
 				return ret;
 			root = next_root;
-- 
2.47.3

