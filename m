Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106861;
	b=4AfSPjwf84Epv0NJi9GylkJM8whHJ7F6PbM9e3Kry5AfX5qUe0Da5pHjObqxyijTL2og
	 CpNbEL2ekpBPBFlQBDeilD2WoplytOIw+KE70W6aeTlO4oAIRGybEPGLW3L/XYaF4VySH
	 hTUs1sV4atK843PHkb74uKrr0DtjGHN5U5VIZ/HvlqCGvb25Y37Y2I8QHDKm+uMdTeIAW
	 QN418/JKWo/TEHfXNS2acKk9nmhsR+bRNqwK3exfugly7o7+6UeXKuUWMYkZiQnjJXYn+
	 g3POr2ZXlsDfjp33Mykaemu7P4SRVPZ72ZT54luhsNVKtAsclZaNHZ+1EhmLQ0MNgcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n0son6K+QakvI3tG3mTbRjicRdUj+DCXLjQ+52+yC6A=;
	b=gYziUA6W+iW+krephWGSHb/3KGff6JihtMoUbovGKyxTQitoyL/4v2JS4W2LYLX8cuGi
	 Rjc3g9/BbYEgVr+Qp+yE5uCUQcwgYlHqR0cSk04stYvJxgcToO8GY4l1ZUlSflP8G6rRQ
	 TCaWTXEGW8OLImdTK9Yr+lK+92nSC1Oc2rp3I0TWoAjHb0w0Zv/NW3Pnsp4QpV04XPLYm
	 CRIqp3ttcllIlPzzr/jXTapxyLyW+IgD0wxLaV8ZUP5SVlwAen0313aRl4jyc1xxa27Ho
	 lw4jsAZjwb5YrjjZj/qxivLNClC9w6VazQa8Cyh4QyKjvJwIZeuoPOiE1y4epc1OXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiKIT21J;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD58F606A33A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD58F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiKIT21J
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so19897355e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106859; x=1798711659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0son6K+QakvI3tG3mTbRjicRdUj+DCXLjQ+52+yC6A=;
        b=tiKIT21JBetr39zaVCaUqjorFmXbqYvCEWESCSjmNfdbMeQUpvGlh75OJELrm+wPDY
         Gl0QJ3YJb2V2yG6/rVtGqqZ6LlAF1VefnrOxhpdRQgBk7xjKWOcQuLpmCyuIlG+3DOZa
         i/Ze5bAEZ9jNPw/CSyn023LxQVWHLu4q2qJYkupFzkyr5dCZ2SzQ53Ywwp6m0o0LxQru
         zoWPQXU3RvIBLQ+IhWu32Eeif6dgnURtexWXDt4pRJuejo1UADygEQp4PiRJ9onDY0Zg
         q83ujiH3O44Hi3iG4PSCPhRYfmZOalFPcTMwcPSGNxD5fqmyeKPQCDB4+HFzmjw2FFNm
         AIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106859; x=1798711659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0son6K+QakvI3tG3mTbRjicRdUj+DCXLjQ+52+yC6A=;
        b=2BT/MprPAMUcb44RgJDIQXpu1AkMb1UmCd07g2laSo5ofdxe0wNuMWQd76nNvISL05
         4xVlsoD0aBH4V6mORbaKk0A8KkVgqjyua25dovaK7yr6ktTXpJfhaK9kBRAF7LUh/IvV
         n2mDFOhZGHOMTvFgWO3Ps5NgxUniXcpcI5pFffJ218gXFNsElvDlDHHDEtSFOm/vmSZa
         bAUFkKqJknQtdpuAkrEYlpVyDNypVGOEQ7Kwkzs7xEVGkVxTmRrmImjgwE2pkZVT6bwL
         pUq46M/wD8yWZ+1s0xCE4I00W2P2QTEf1GROvzHRGcRhDJ4uflXNjjg5KS6aN4GNnseR
         AtNQ==
X-Gm-Message-State: AB4q+uHcyGuGNCQujr6qttROW96WvjcZcxhS4h63NXd2oQE5OK9adbTf
	FGkXFIfWnhe67dYiV0ELCM+nTTgN0kqx9u4Q+1ASHBvI7ln3MLjYjpK7BRjJPtsH
X-Gm-Gg: AZFdTZf9M6T0gA4Xnq4bEzToJuy5UrIAOCFSIwAs5iglCyE+JHqpDzBuwqJKLh6V/9m
	Hk6d558flrIENcTCquPV/Ah+FEe/1NFhxr5aw/pWQjDjjTiE6srElZ3WeNUfy+q+B3WTkBox4rs
	BmviuZFdRa2NAHxp2HZSl84wKCEB+jjcRn9/u923jLCNjaPj85AU7tyfyk3Qs9DnZ/5r4U/F2SU
	BdK01TfeudOhwm7pqEYZJ6OMzuqKqHibHkwmQjwHZvVjPU2BSGLH+ZWPX+3hIQ4Sjjkq/AdrTcN
	4tfdIM/GOaSc2KjhSPucyvQdewbs0fypTWMbIduc/+bhmkg1NDyJfMziMX0ntXFHpIYl9GP4bh+
	/VjyEJCkWCLjiO/tPOYODT2VzK5jVOUObjf2e6WUtHQUxhOKbUhtJeINheFw7JGDeqUBG/7dW+X
	cf4fi8Yv5KqQlqpjZlToo7JL4qAF0jhYcyTSdVpqjlvh0e6r153O1m2EWgqPqe+GnwYjNTinEss
	p+5wEa/pi1oy8IUgoQcDjbqWLNJCVJBz6IljF3TK4rqHwH1LGnsWOqwpCqp9CplMh90bXww+LXA
	AsN9bAmA/3SWPj+1g1SOrh5+Nakm/ADiB92Z+l6IN7SbnPv7IAs7N00bNjAsVhr/oZVdPB7b6U/
	SM7wd6CamE+hmhLW+ItjTTx713YnZsd/MpQndDlSrzA==
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr147117735e9.12.1798106859178;
        Thu, 24 Dec 2026 02:07:39 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm459496055e9.3.2026.12.24.02.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:38 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v3 3/4] btrfs: retry the failed mirror for each block in the read repair
Date: Thu, 24 Dec 2026 11:07:34 +0100
Message-ID: <20261224100735.564359-4-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224100735.564359-1-caberliner@gmail.com>
References: <20261224100735.564359-1-caberliner@gmail.com>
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

If a data read fails, btrfs_check_read_bio() calls repair_one_sector() for
each bad block, and btrfs_end_repair_bio() then tries all mirrors except
the one used for the original bio.

But a single unreadable sector fails the original bio as a whole, so that
mirror can still be good for all the other blocks. If one of them is bad
on the remaining mirrors, the read returns -EIO although a good copy
exists.

E.g. with raid1 and a 64K read, block 0 unreadable on the first device and
block 1 unreadable on the second one:

  mirror 1, 64K:      fails
  mirror 2, block 0:  good
  mirror 2, block 1:  fails, no mirror left

Fix it by trying the failed mirror last, so each mirror is tried once per
block. If the failed mirror turns out to be good for the block, nothing is
written back although the other mirrors are bad. They are repaired when
they are read first, or by scrub.

scrub_stripe_read_repair_worker() also includes the failed mirror when it
goes through all mirrors sector by sector.

The cost is one more read attempt for each block that is bad on all
mirrors, which can also count as one more error in the device statistics.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/bio.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 456ece68ef7..fc1887c2f97 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -198,17 +198,28 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 		bio_reset(&repair_bbio->bio, NULL, REQ_OP_READ);
 		repair_bbio->bio.bi_iter = repair_bbio->saved_iter;
 
-		mirror = next_repair_mirror(fbio, mirror);
+		/*
+		 * The mirror that failed for the original bio is tried last,
+		 * as it may still be good for this block.
+		 */
 		if (mirror == fbio->bbio->mirror_num) {
 			btrfs_debug(fs_info, "no mirror left");
 			fbio->bbio->bio.bi_status = BLK_STS_IOERR;
 			goto done;
 		}
+		mirror = next_repair_mirror(fbio, mirror);
 
 		btrfs_submit_bbio(repair_bbio, mirror);
 		return;
 	}
 
+	/*
+	 * The original mirror is good for this block. The other mirrors are
+	 * bad, but leave them to scrub.
+	 */
+	if (mirror == fbio->bbio->mirror_num)
+		goto done;
+
 	do {
 		mirror = prev_repair_mirror(fbio, mirror);
 		btrfs_repair_bbio_failure(repair_bbio, &repair_bbio->saved_iter,
-- 
2.98.0

