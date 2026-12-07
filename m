Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646401;
	b=wZFdFsuMlINXfaQTj5BAtAsUc69097G9oRtl6W6XtU+5fV8B3cX/OIGgnyTJWW9prJHi
	 p1+QvMHg/WcfX50TaTq/o4YA+RNaFmc1hBH6mm8r+MumS59uyBrHIW3+9eucWIsNpcASI
	 q8CBiUACLKEtozisCrY+wq/skOdPuQ98xoMId7UJypblhPPKJvxvjIxIpOiRsCPOapxkF
	 fS+acm3M1iAaf+QoBzyEUZCcyP462KoAAeUNHzWtRGGpV3OUIGOXAblpjEJ+gjiq1GeHh
	 RUQJjGgTKAnaj6voYvliUlkflg3FWhnDSumWnvYJnipBeQMtDdeVecGBiIibQd0AAaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646401;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=shrY43DDgiDTVrKBWVObsszmu8eGreJpkVCJ7KJLxPE=;
	b=EImM0piLDku3NNwhDykvlo05h9/kEkv9glq1n02oWKyLodckf7KMGmjSq0RAj9c7F714
	 J8Cy3IKWd8NlVF6OIWHGRmkjolvOqVLpcuXj4JYFRmfea61xzurNNeHpQb0cQKxPXsWng
	 s+VzyxZXRoLIinNAUnaTsf6H/234qu2qXCIaa4Nr4BwEtO0N5qCk1zutV8qdYHJT1jGr+
	 Gh8xvu5sPqkKAuTBnTwzbvogCVj3qkKrcJ/OPb/yok+cuyZcBG/xSm/xgYBa9yQLXROuJ
	 nlJ8zFyRJZmnXEiRv77FYLJyNScXK+41zNaI65f8JnmP5t3KqBt2yxtc+flWAvidEUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=ftqPbdpE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED30606A330
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED30606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=ftqPbdpE
ARC-Seal: i=1; a=rsa-sha256; t=1796646398; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nHYW3UEw4HEvq9uJGSbFNHzRSIZbib98OwWku2afd3V01HAHBC+G6ivO4j3XXcy8qd4wP1WH7EY5jL0uslRXrmrjS0exedDB/BZ6/o7CgdHRBmDSdrvlbFyrhE1AaJSk2tdvqjs75r+ECy3yYLHWWGriP0AjwqriEl21GAlCA5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796646398; h=Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=shrY43DDgiDTVrKBWVObsszmu8eGreJpkVCJ7KJLxPE=; 
	b=hDb2LWXOwS6ndiVGR0r4qSkzbRSupddzgdaBpmVQRMPwbAln/+fxwl5W7B2WlQtKp1dqsE6oUiAIOoHz4UBP8VC0y9H4CrKKubdNWWDUl2BHlo/9JdEL6zKAgBTe1IUBvkSQ2PRHcwnkU8tLbhacgdakRTH4gFPKL97XHjxy+kw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=ftqPbdpE20g7GYApEf5QGi3wv+ERf6EHPSySQiREP9ZYB6IA2iINIZ+GRXUIa5qgjjqTdCbYDs7hD0KMDLHv8MLwj0fiPC+iz1Q7KmY3GTgAltBdC8xg4FbbV8dMmHn4dkHqm1m2rFZ83ArAh3mElWkANwbUTr9NxMTkpwbnPDs=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=shrY43DDgiDTVrKBWVObsszmu8eGreJpkVCJ7KJLxPE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17966463969673.9037563349346556;
	Mon, 7 Dec 2026 04:26:36 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/3] btrfs-progs: bitmap: count set bits in the final partial word
Date: Mon,  7 Dec 2026 20:26:29 +0800
Message-ID: <ed93816c4847ba7a964654a2ff0128aefde184b6.1796645586.git.me@linux.beauty>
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

bitmap_weight() adds the numeric value of the masked final word to the
weight. A three-bit bitmap with only bit 2 set thus has a reported
weight of four. read_raid56() can reject a recoverable stripe because
this count exceeds the profile's failure tolerance.

Count the set bits in the masked word with hweight_long(), as for each
complete word.

Fixes: 2aa4085bf778 ("btrfs-progs: properly handle degraded raid56 reads")
Signed-off-by: Li Chen <me@linux.beauty>
---
 kernel-lib/bitmap.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel-lib/bitmap.h b/kernel-lib/bitmap.h
index d71474e7..0d190c5d 100644
--- a/kernel-lib/bitmap.h
+++ b/kernel-lib/bitmap.h
@@ -37,7 +37,7 @@ static inline unsigned int bitmap_weight(const unsigned long *bitmap, unsigned i
 
 	/* The remaining unaligned part. */
 	if (nbits % BITS_PER_LONG)
-		ret += bitmap[i] & BITMAP_LAST_WORD_MASK(nbits);
+		ret += hweight_long(bitmap[i] & BITMAP_LAST_WORD_MASK(nbits));
 
 	return ret;
 }
