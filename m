Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360478;
	b=aNzaCtVWxwoaH4IDq8pcSuE/FLYNSb4IEq2469XV+I4GdQyhqrXJGz94k3/9G5ACaWDP
	 dgwDin2pJ6wYBuWl+DmfoMCH6K5KjZnn1TrflFPzNYaX7EcqMOxMW3BvvEHSBnF3GboMS
	 O50nGdxboDihyo4zLnGWJplEBacukcNCj5Wti9wAO8BsNiZxRIvk6fdihA7h41NIOvxOS
	 ff9GctLiKEemwGjJw+ZBsfWYZKlKXU5xZQuImzy5CiMmYVZQsGSMhDt9Fl4hQsj2Lt0p0
	 hr3VYHiLnGgqilYtUmZ4DTcUfho3TpnEbBae5gLRELqotGRjhlrjYx+bYGKI5XnYiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360478;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0td5/hFnWz3aWvJa0GVcUKiwlQRSCQfDOmu2cFcVGr4=;
	b=UJ+AxtYMfa4yI7Y72ZpdWFQVlZp+4EDcYIijHsEL9wOBgXCcmCzSU1KW92y/w9Ogcmk5
	 dytkHximffOzixBPJw93VtvMZoKWX0DSKlYby8u9jY2YOZ503FFPf2nTfDrt9KBy3TZFl
	 dliJJ+oD2n6OkpoieZmQK3z7Tolb3MrynE69O4RV3o0lTrM4tVp+9/vSft4lWwoweOO9Q
	 9Z6GRbtH56TyyJcTvVNBOj7ahbBMIrlB5n1vkOkLaPKAfH2Wnv5eG639Zn9vDq364CqOy
	 H5dFYNl4kl0eAn3yjfbZ42tZtL2LLrrn1frd5GQSWnuP+1FOPp4QoC6aUmFudF3yvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=TnaojTA4;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=PLjg7Sf5;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6E0606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 05:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=TnaojTA4;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=PLjg7Sf5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360476;
	bh=5xeaHSCFEwv88vvPGbluISHe4RqNxXpf8+WpdADxHJU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TnaojTA4tt4tQheY4qXZYL7J9Ep4ZLjbRR760n9gfdi8gaN+SsM2FTkq0lGyqOi6T
	 4WmN5a+R/5dFUez01jW6WOrnR6t2qeYK2jTQxaxKOems8OVqJfpi84brd5Oknmpxjm
	 bCrrHDBcN6G5QQFVlhvsL/dYcIUyGxsTKFJ418/MdKXKMQrM7mrTJiJX0Z9x1B8559
	 jbaYWURKoHDg7PcCqT3zaG0i0/KCJ2zT20BZorp7fX/vQfE77/44Pu4NAu8BQ+Ac14
	 tgFopxAiS9Zy/E1aJfQ8/g8gKzbYiKEmi+JWbr4lICoIVgP4W5/DyqahUzH5srKaS0
	 yrZAodh1MLjQw==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id f3T1kjNLS7ePmE0quFnwPA
  for <linux-btrfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:01:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360476; bh=5xeaHSCFEwv88vvPGbluISHe4RqNxXpf8+WpdADxHJU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PLjg7Sf5xXfdWJ3F99FY1JHsrw9aPgCZdL33xukJ3tkkF9T9wzcISWN1fY6dxuiFc
	 /2yhJaPY6YsYqC4Y1KbKAHtHDfPbvXM4z7GHL3B/19hr577CEgaWGH5M1Mo6tZPgou
	 tEvC8KuCAtgMQSrpT+K6CDB3rpMzDJpSUf+4rTfTd08a7Yww+5dRLCSqB2BOQolWio
	 d9eg+i0yS8zgs3whsX1SOS50wONdkEPf7SlfJnsR4s6RSHfAMobqOB+3cBaYB1KVAJ
	 kKsG/wd9n1ZgPJzfq0sZpEvQDNg0VW6owOUIX+N4nWG0rM+kDJA7OXbNVCN6k0eVRQ
	 dpRQAQ3SzSnsw==
X-Session-ID: skxG+r+rSDWFgy3VOlpVYw
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdKZKqMlFqJZ+Hm9Fqg/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id skxG+r+rSDWFgy3VOlpVYw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:01:15 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Josef Bacik <jbacik@fusionio.com>,
	linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH v2] btrfs: release path when directory item lookup misses
Date: Fri,  4 Dec 2026 14:01:15 +0900
Message-ID: <179633801253.494204.6186309960874553365@skku.edu>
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

btrfs_lookup_dir_item() translates -ENOENT to NULL but leaves the search
path populated. None of its callers needs the path after a lookup miss,
and reusing it for another search can attempt to lock an extent buffer
that the path already holds.

Release the path for both a missing key and a hash bucket without a
matching name. This fixes may_destroy_subvol() reusing the
default-subvolume lookup path for its root-reference search.

Fixes: 175a2b871f46 ("Btrfs: don't allow a subvol to be deleted if it is the default subovl")
Suggested-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Move the path release into btrfs_lookup_dir_item(), as suggested by
  Qu Wenruo.
- Release the path for both a missing key and a hash bucket without a
  matching name.
- Rebase onto the Btrfs for-next tree.

v1: https://lore.kernel.org/all/179621325129.2602895.11924465461211600620@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer triggers the recursive-lock warning on the unpatched tree
and completes cleanly with this patch. A reproducer is available on
request.

 fs/btrfs/dir-item.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/dir-item.c b/fs/btrfs/dir-item.c
index d39f85035b43..9819f0e25ff6 100644
--- a/fs/btrfs/dir-item.c
+++ b/fs/btrfs/dir-item.c
@@ -234,7 +234,9 @@ struct btrfs_dir_item *btrfs_lookup_dir_item(struct btrfs_trans_handle *trans,
 	di = btrfs_lookup_match_dir(trans, root, path, &key, name->name,
 				    name->len, mod);
 	if (IS_ERR(di) && PTR_ERR(di) == -ENOENT)
-		return NULL;
+		di = NULL;
+	if (!di)
+		btrfs_release_path(path);
 
 	return di;
 }
-- 
2.43.0

