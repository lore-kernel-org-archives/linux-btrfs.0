Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162900;
	b=Sq/d5PJjIyhV6fHYYSdM5kEuYomuf7q8xxnC5cjfPFGEW40KElR4HrKRgN8UyPikl4Ju
	 G/o19qrtc5mW4DLdvxGcznOtPX7tqzFpVUslgNGV79VQmyXNnQrHlWBbvb86k/x6BD8+S
	 7LuTlAlFg68OPnH8i2JGPVAGawLANa+NsgBSkQMp4xPrMR4BiexWvWoSEfvQO6mJD7KIh
	 q+WRVZ2F0QeHkkx1kD4yVzdKbdMqdN0aLTJ/JnpRIzfpo0QWmgfXq/9TozOv3X+4TKGiS
	 1INxuSayM22yi65eBzF6mUclvKubCu+oKtJ0kAV9qtayV4kmP3bWboWGcUjSxGh2Lkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162900;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a1Ss3ben2VqzP7eQ4c0cTEyvq9kHkWau+Le2oFHPWT0=;
	b=znDz3wJ+l3VYF6iXRkrGYDvBIoq6iElmQdHZz6jiZcA0cvSg21/+k4O1w36cKf55rEke
	 56nwH1dn2QWgx1DLJjT24fi58UD1vxIDsBQOyzwhovHXlp6qKBe2diic+jZKviboPj2hM
	 huBxCPk2RO+xBZ31QFC5SY4pLaBqhZJhx+f6eEmHOmcJWwsmX5TbQjbJtJ4r0ZxuuoZFs
	 Ov+srORni5830ypkB2Q12AXhEFx/tGYIcdzNoY5MRXR/RE0/jRRpjDxXd0DjVLM61+3PK
	 ew38xPGkTfIxvIApZmFrKJ7XfU0mXRoaFsgaVvZ8i8tXyIs35XJwCtHOTOY3qFmm5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=oREF3e5I;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A566B606A320
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A566B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=oREF3e5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798162898;
	bh=g+R/pANb31RbhyGG3UzSlY+o5/rG3pLkro3O5NW7UF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oREF3e5IVHJS7iv7RBLl1ww9nVkRDn4OuDlVSJAu5yFrM4kqBK7rrh5rGO6dRipo3
	 SJXgGeMFH9FeXyOyv5iTw5F5PuDkJe+wa5z8HMMsxWZQ8oQUsZ1sYa7wx7XdaeFw5w
	 87tVrSpgKG1xshMi6cNfXM5MNjBHCFywrYVKGFOlg8zilZyvwCCMrvJKAmrXPRdBdJ
	 cEwnqykm7lhpZGr2CunbYoZ4HZ6Rxe487JmpneebsaIn9aRGcyziQ4S5tv9L485Hyl
	 ZN0cQ+oMDF9XBWANB47bW/u5Ezywx2WK+aHmFrYvbcRs+qRipJswzaj1S8ITjEsFwz
	 nGIbrqayHmEBQ==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id 8823920F;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id 4D0C0C0232E;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v3 1/3] fs: btrfs: fix memory leak in btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:41:35 +0900
Message-ID: <20261225014137.437401-2-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225014137.437401-1-mizo@atmark-techno.com>
References: <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225014137.437401-1-mizo@atmark-techno.com>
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
Changes in v3:
- No changes.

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

