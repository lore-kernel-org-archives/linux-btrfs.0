Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.74.137.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160520;
	b=nKn2rU7tG3NdV8hj4ZwN07U61LbeLUnI/81d7zwEftH1D0GA4tAbKsk6UplIsSCK8g8l
	 sUj0O0d0J5ZAoB2pIbHsdX/BhGt2oJ26YwIaH7OLtUY4wNK4N5Cv2hWRvyECDNXT0zGmd
	 h6yEdHuPvu40v51IY1b2uEmkxbNeAZjTR2fgT/APtFUhIF3rOlP8cj06IbtKm2fmywG4m
	 LQonX6cf7zNM5Tb8lWL4XP4YsyMWbNuaryQdLIhRcgrg9BtFIqbqTdKP9x6TllEUywX5K
	 pJmY069sSLmyAAORB0Ot27uoeHKMUfJdKU5VcAfqt9qygyn8FIJeE9UDjgoeF0Knd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160520;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aojxNeEfD0hFnQDfAmFfqfesiP4xJTDRrHtXHuNJj+Q=;
	b=JMtpOT1hQgM8MueP5a7O/t8vKvdONFhZv0R9lofS8MQOPl6I/9y+2ZPgeg8VYrRsv5Tr
	 11DSrS19xlny9yX2vVcmCUlJZ9L1wvIwZd9fdU0HjRqoQs8mfGyg40ayEU5+8yXFQcFfl
	 1/bMMU4zo4/2UrY0n9voLn3TJFUzeU8MwKcVh06K7Uxmpe8I0JEz1IFLlX1TcTWamgQjZ
	 MXmpXXtfQPMYZH4mrKZn2rktbAU3LXAElqKG6OKyAlqYCh/ONYqWaLWy7rP3eMTH1qSgK
	 ADCAaQk8lBj7AQhJv8f/BaextyzOPp/TZ1YR8CanpfRL8daRvyOYIucj1um97S6H10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atmark-techno.com;
	spf=pass smtp.mailfrom=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=xB6ixRbk;
	arc=none smtp.remote-ip=35.74.137.57
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED463606A334
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED463606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atmark-techno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=xB6ixRbk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1798160517;
	bh=CfJp86WoaytwC4QskP6mwKYKUh9ii9TLp7kqVwb7Ol0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=xB6ixRbkcpqMw+e2oXjvF8XRfP7JGwu8sA6TcESqXNHbUbVLEtvUlC5dhYmgMJYc2
	 0IK2rCziEmOiRYx7Pf9X7pAXkHEl9/mGJfs7+BG6xqVjJFc7hrZAB9ih59gcy2ifTl
	 qiC1VkTnAqVSGahxRGuEF/AzYQ0Tn9rWplwl2wbQ0LDPEyu5AQFfcAmdxwkQutjDJM
	 O5XTonpITBR04NJTqwillW5tbFrjj18nRvyeQW5do52IrGiEDvcX209fJ6yEzxQRc0
	 fS5wobh2sppkWkZryiC+bfKTzn3O9TiJezoP1SghDuGcWubF4EJ3ri8P4MOm/RpNoC
	 18JgCSZi8eNLQ==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp [203.139.65.40])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id E5CEB2AB;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
	by sv-prius.atmark-techno.com (Postfix) with ESMTP id AC5B0C02331;
	Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org,
	wqu@suse.com,
	trini@konsulko.com,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/3] fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:01:56 +0900
Message-ID: <20261225010157.404767-3-mizo@atmark-techno.com>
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

A symlink loop can exhaust the stack because btrfs_lookup_path() passes
the same symlink limit to each recursive call. The limit therefore never
reaches zero.

Decrement the limit on each recursive call so that the existing check
prevents recursion beyond the depth specified by the caller.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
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

