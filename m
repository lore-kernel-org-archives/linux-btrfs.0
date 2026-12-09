Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837144;
	b=veAUvxRVhXixQQMrSfSbNk1ijNkHaUM9x6amFLCMLKs8ipc0qw3krbLzhaiRbEqRlv6I
	 ZPv7g7sg3aAPmRJGBRDHPi6mlUm0ABcOnqCKiNSumcy1jIK2cEw6GGGEsPVpI3AoGVLCW
	 N43uMErZhak+4Dfk3Qgy0YFJDCH3OqMDnIal0r/EyPbo1EcMVtV/s3drupRH8MgJagIxe
	 zQxhDMs7rrg1VhXaBLBx2MjPhE1U+RTKVotuEjVrZc57bRaqscNioZGHKVywXXFwGCkAm
	 eYiZkPYHVBxfevlz/qm3rL93+Cz/JiUvjr7omtRngPPMULFJFrtrTAro5thshDBmgyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837144;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U2+QAGI+ROpVAutLdEpONdvjwTghWUSjQcSdhXt1EzE=;
	b=MXwZeP1b8CBIy3SvaYh5VnhrxXqAj+meriN6QpboerAV2HA90ptFn+IBXiTyM4ye3viA
	 XOZNiM0MjTUbZFnyj3Yz8wzoX7XRT48lwFg30mK9mSocGemOzu2u4/wA3F3JtzJWLh/5s
	 oC4njsq33/BYY1TbDNIW8yP9eFjCtIKWnB83iP7XQ/rcmzgkDjFxcTGdt3Xv+09n+Zd3B
	 m6fPN7d/feoDcf1WsqFmMIig2hISSrK6O66Uo/hD+PeDlziA+ns6Bc/PkMru294CInmLw
	 cZ2kGdM/tEpA+qHU4M6CUbrJeOw8syh/Cwn13ByW3tF3kWeNysPpMTTGtlx3OKBiKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxyg76j6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E78606A68A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 17:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxyg76j6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7969C1F00A11
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 17:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837144;
	bh=U2+QAGI+ROpVAutLdEpONdvjwTghWUSjQcSdhXt1EzE=;
	h=From:To:Subject:Date;
	b=jxyg76j6mDXQ+eT0vqBHhgm0XXCqkkEX4/XqmUjoudKQp9YLGTRwShVh1bGgyJfkR
	 1I/+kmzrRzJYEqbZT6kYkF7diefF/DpoxJ2v2KPrIWXT6h/nn4M/qghD4nJrvrxO3d
	 msoPtHmGYJvs9SmGsaqVpW8Q5vtm7m0pBlYhdnMtzYkRTYxeimsrzmcfUDXeoUa9vw
	 P9dnDwfj+VONe8fehMwaB9iPN0W/fFQybBwFZCZowhM/FP6xkJiuPUClS2vcsxJGCx
	 hVSOG0CB5k1+/NdIC4UhNZp2Jl3IOZXluE6suLNRfg7rvm2VtVEd0v43E6bfCxw3zM
	 GN+KT5bj2yL9g==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix folio preparation for nowait buffered writes
Date: Wed,  9 Dec 2026 17:25:41 +0000
Message-ID: <a6b6a0fdc1cc952003a08434cc5b4f2d7254a08f.1796837128.git.fdmanana@suse.com>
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

If we have a nowait buffered write, in copy_one_range(), we are always
passing false as the nowait argument to prepare_one_folio(), instead of
passing the value of the nowait argument that copy_one_range() receives.

Link: https://sashiko.dev/#/bug/linux-ed9e46c8-86f8-4f57-8145-cc36b681d858
Fixes: 304e45acdb8f ("btrfs: plumb NOWAIT through the write path")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 7dd2a7c9a471..b01287248919 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1242,7 +1242,7 @@ static int copy_one_range(struct btrfs_inode *inode, struct iov_iter *iter,
 		return ret;
 	}
 
-	ret = prepare_one_folio(&inode->vfs_inode, &folio, start, write_bytes, false);
+	ret = prepare_one_folio(&inode->vfs_inode, &folio, start, write_bytes, nowait);
 	if (ret) {
 		btrfs_delalloc_release_extents(inode, reserved_len);
 		release_space(inode, *data_reserved, reserved_start, reserved_len,
-- 
2.53.0

