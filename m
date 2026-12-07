Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646404;
	b=l3hbvvlb3wbS6jIDqF6Dc5vAwenmm4lULJZUadRunf/88SvetHQjnsCsZuFp+0vgCkQ4
	 lv5tDF8Bon3zSYTAnvjFYLSETRZjVgxhRAbOCzECdAiodMwqvIk8A+tFPgqGrRY/YRfw/
	 isb/El7YZ/6sEuFORVEdOgDIdR8TgyE20AdQ/PlvRFEqtJiIMjj3jySoAo/UlAItoHzQN
	 2tw81dH3ORN2LoDyWAVFPvzVmlrnth3MTwseVcEsnByPK772B/HLJi/gYTorhdCKWxSlp
	 HNgyjeYNcCELjqeeCZMF10S6H8pC5mAVLl//u2oaSZ/s0HTjyvJysKaFkAdNP8iP92Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646404;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=mxWCa0xyopbE0wLyZKmdLGbC04PDaAAHRpZumwyrdzo=;
	b=XSF9A5xkwBugI9VY7cMIJ21Q2mG1QMjY70PDDncaDqysWjK+tdaTrFleYakaPARIW+lo
	 5f/fGO8PIwcZPjD+5Tb+5jwXF3hRKPNsO/ZHEemY1btauuP+pyHAoMfyyRiO/8jP0t4KG
	 26v54oJLvRxabg6N109nbOP+UpVgOww9S2kr1/PtZg2zXbzK7gG1/XG+Vk/68bBzu5P3B
	 UHLLLjg5owFIEXbQWWKV5/DgT8MUEuS8oO3Opy1dNi0tK5wR4oqcI8zVjDk+GLM9bdbzw
	 wj665zjgKUc8O4fXuDT53Z7JO+nLn/5VXTCRHVBasgf4qizNDqIOuRu0xmqbMwi6coQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=W2aJMa4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76469606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76469606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=W2aJMa4n
ARC-Seal: i=1; a=rsa-sha256; t=1796646402; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=gAYMMPBnLaytjgIptzswF4uTjXKBcwU1Gj5pbfKu8tyUUJCRSWpcgCx8XgL1lKj1NPWMHfHJlLf0/rmuVnJ9sdj8RJoWVQ79X93Wkb6ARfimgdwlyMa17uDZeS03FJLM/aJk6IixHbTuvBpFYtfK2eID0eHjMVo/tu45cVA1lRM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796646402; h=Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=mxWCa0xyopbE0wLyZKmdLGbC04PDaAAHRpZumwyrdzo=; 
	b=El/oXFZnzf73eX+D6xvcWe/62OnuRUbQPWzZY18v+4KaRTS4qJxiGTUQbiKgJ0GVFO4g0o5z726pZNsx7bsj8sOWsrezBbkerNEOJo2tkNlWgEEuGJJGuC35zxGuBblzTEhUPiu2RWB9QagbSJE6Pkdx2gDFoX4tAlANzJNCHms=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=W2aJMa4neHCW5aaQZ9mnzIE3hQsD4s3KxPCPLVNh0hJoYa486L4mAd2stt7luxSdSYReGHS5geFDjuxzdo6L23L7aMQfDksXjmgQ+1wYjIbvqznEh1+aVj7u1JtR82gJkijfLXn2nRKaKLvM/9USFcUJYYoT40EFgYvVUSjECks=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=mxWCa0xyopbE0wLyZKmdLGbC04PDaAAHRpZumwyrdzo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796646398495725.8057037626006;
	Mon, 7 Dec 2026 04:26:38 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 3/3] btrfs-progs: raid56: use the block group profile for read tolerance
Date: Mon,  7 Dec 2026 20:26:30 +0800
Message-ID: <8ed9315f21f6f1f869a83f04adbc86f0c10b6361.1796645586.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1796645586.git.me@linux.beauty>
References: <cover.1796645586.git.me@linux.beauty>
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
X-ZohoMailClient: External

read_raid56() tests multi->type, a set of block group flags, with the
RAID table index BTRFS_RAID_RAID6. For a RAID6 data block group this
selects a tolerance of one. A reconstruction of a data stripe using Q
marks both the data stripe and P for recovery, so the read fails with
EIO even when every device is readable.

Look up the tolerated failures in the existing profile table. This
gives RAID5 a limit of one stripe and RAID6 a limit of two.

Fixes: 2aa4085bf778 ("btrfs-progs: properly handle degraded raid56 reads")
Signed-off-by: Li Chen <me@linux.beauty>
---
 kernel-shared/extent_io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel-shared/extent_io.c b/kernel-shared/extent_io.c
index 2c090bad..a8d865ca 100644
--- a/kernel-shared/extent_io.c
+++ b/kernel-shared/extent_io.c
@@ -321,7 +321,7 @@ static int read_raid56(struct btrfs_fs_info *fs_info, void *buf, u64 logical,
 		       u64 len, int mirror, struct btrfs_multi_bio *multi,
 		       u64 *raid_map)
 {
-	const int tolerance = (multi->type & BTRFS_RAID_RAID6 ? 2 : 1);
+	const int tolerance = btrfs_bg_type_to_tolerated_failures(multi->type);
 	const int num_stripes = multi->num_stripes;
 	const u64 full_stripe_start = raid_map[0];
 	const u64 stripe_start = full_stripe_start +
