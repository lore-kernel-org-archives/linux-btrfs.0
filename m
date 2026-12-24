Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094538;
	b=wFRgMVLGANmu7HnSeFtMFvjDokkWEffVbetuth1MK5/Zxm7qMTMEdmSa9ytSnQkbR31l
	 4HoIOVAGftbq7zzOXYq044pAd6fYyc+pNFk4TBz/ozhi/YkZEPVGyRVTPQ1EIzptbt9Qu
	 5Rhp0wEFusOZ0N2mSgxzn15t5SHDELHc5XrMFQB3gtG6NrHFs8c0o6wFOWV3DYOKgTKmv
	 i38i72Ubj/Wl4zbMmRJooaSOzvoAUr02jSKfMJVGmt0eTQUYHKV3nnPe7q0ejVRI7N5NQ
	 MOKQcWAFdF5RJan6BK9iv+HRbFKsSypdL5vwqpKaECHzZ5MA0CISy4R6oXaq2d6YSHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094538;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ubnd3iKl47qPJZpHCotQg77WEeVGazElJF5cDmXJ3P8=;
	b=J7rFsjC6URyDp4mOVOYOyffyY3WgF6AQyk5HD6aCD5HnA1lh8TB9nlKsOaYRHrmY+A+y
	 UEMn12ppiKRUtW+u4lAlBKlVhUPNHqKKsoqjWk+5G8yTF6t2FVCb4VR5+s7XgYTt44DRm
	 c7+INu3xuvJTAXfkGloQTQEG7cUBhDIRqJZ3MUkjqdU++0J59aLmh5YUMom+kphoVm/VN
	 Om7VOhj2C9NYbfKNcolsdVMwXebP0WsG1C4zI0DrQpgO8Lwl5HwgQOZ/U6FcgvZflmtH5
	 uSnVn5pCxMWFSTv751DcVSUCs92gQ87bL/ybJKZgH4gnVf9EiFtHU9PF4yCKAQ6UDDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=A1Js57m5;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415AF606A333
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 06:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=A1Js57m5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798094530;
	bh=4E4kpKR0dbuIf72KC058o9jEdevvE18uh7D2SHO8nIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=A1Js57m5Reh8iOSifd9ikR9+4SA9j2u/krNfTa8g7JxjUxXlx0EB8y87qWv6AyzQf
	 xGc/Pv8yK1u09IYHRqbFubLPPeXpngEoMzDCmLrtt+U1+DOGezAj7Iu5SY06tuhw7s
	 WX3cLLMb0POpQ9sxLHeNOXQbGOU4c/BHBdZO5dGLftUBabEwoyoeCuEQ5wy/p+q2+/
	 p1hbpmD/hKXU1Lt680rIa6FIMqjVcP3+sJPA2Cb29bkR7HS4sZjIJjI2SSzTEtLo00
	 vd8dmTY14bTbcaEXjREv1LvOg55CklMgzLjQnByPGZjZXOgOqt/n3jixfPaCCEVkqm
	 wzF8rwD9krSHA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id F2F4A3D0;
	Thu, 24 Dec 2026 15:42:09 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id BAB27C02331;
	Thu, 24 Dec 2026 15:42:09 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 2/2] fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
Date: Thu, 24 Dec 2026 15:42:09 +0900
Message-ID: <20261224064209.321099-3-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224064209.321099-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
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

A symlink loop can exhaust the stack because btrfs_lookup_path() passes
the same symlink limit to each recursive call. The limit therefore never
reaches zero.

Decrement the limit on each recursive call so that the existing check
prevents recursion beyond the depth specified by the caller.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
 fs/btrfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index ff766e5c9a5..e08c51a534d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
-						symlink_limit);
+						symlink_limit - 1);
 			free(target);
 			if (ret < 0)
 				return ret;
-- 
2.47.3

