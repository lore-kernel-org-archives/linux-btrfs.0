Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162900;
	b=duKZQnuHjf/dSt5rZkw0S6ikkiWAYBcqiql3aRADGIwXWTarwFSGP3wO/JcUqI3aCn/q
	 n/DgB5SjY2h0ZGXK7oUCVjMYmRxQ7YZTgCsgYl6stT/urZMOMVw8OyB2cKxeIjUs6imfW
	 nKt1tOt6s4oBm9t5fr7ocRr2qTN6BGYhDaK68NrDaipB0/4Xqm6B1GbIVMV9MSRvrsTSU
	 GGtB01f6FaHA2m5Zn+dTlzUGgCvpLNwBHhyGphNkUaZHRVj2oNoJw7fVKf9j+6oIYnXud
	 sxukLWbzxsMtcK1UZLhfFu/0tOXX+PfqPil6gNP8vWlID7aZTwkArwiZuQ9NVczDECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162900;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5BPRrP/rcIpSWDGH6+R9JK6+St9/NRKKVdZn23FY9uM=;
	b=2hodCJ0Gs1cRVZpS9GHwScJfEUy4pENy3gjFJ+GVIRNk/6d65RXyeN73bvudTB7aMHkl
	 XrIuSdASSJMVXU56CSshCQ3ACr3XapdV+lnXzKTytadygV+ubr5YOr7fRMqPYFQxEtwBe
	 r49+I1DlMeqGAYtD2XNjD37y/pq+JHMhh8bOVcFhhkGuDT6sUIsV1lXMrolCkXhzzDyKw
	 rsDUjzLd+l6noB18fmBkghPFyBgKKvXKCYGpmga+a4AQiD5Mjo1pj/ytK33NyMlOBpk4W
	 7PYpVmMUEmqCF8FAkspVhMklkfc9MiTjJNp+5DLl9PTipoottGxWX6Ji/fbJEnWg/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=JrZZGSk7;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A571F606A321
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A571F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=JrZZGSk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798162898;
	bh=CjXZAi8RN1KzjhKRFznhkAzZZZfJ1o9ZqFmgfU3lcXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JrZZGSk7ACqaqX7EmiVAGRDurd58OfxcUzgWZKVqTPS5k8FCMpVtHMsc971eh+lYZ
	 Pvz6pjiFufJM6ZfPSRk0uROhEJAHloq9akJmFdzI4vVUlD0jVdnTdeS5f1ZU0xr+J2
	 v7hrruSpDKevfQ1w03+2Xf9RbBabx2iLUNKWs7yEyWmeQ2I3IWH92o5p8JPMjjp63m
	 +elrmA/VsqySitvpiBajsLJuVZeJPtebEWhf8gSNK33SezbhWDVJL/e6btH9aFuxYw
	 7a6vibLfii1MizMrqvBTXsKz5VFnvdfZw+YWeDtp4BJb4WVktWwJtz6IXBLr7hzt0s
	 X+0Asn6KQvDdg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id 958AB2AB;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id 5AA10C02330;
	Fri, 25 Dec 2026 10:41:38 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v3 2/3] fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:41:36 +0900
Message-ID: <20261225014137.437401-3-mizo@atmark-techno.com>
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

A symlink loop can exhaust the stack because btrfs_lookup_path() passes
the same symlink limit to each recursive call. The limit therefore never
reaches zero.

Decrement the limit on each recursive call so that the existing check
prevents recursion beyond the depth specified by the caller.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v3:
- No changes.

Changes in v2:
- Add Reviewed-by from Qu Wenruo. No code changes.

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

