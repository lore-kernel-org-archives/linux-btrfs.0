Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576822;
	b=RacP55x40nu1UpswIIgu2QyGcNXOjnJWbn3E/UfV31ADXB53F14YVTbFGbC2STPkk7Pf
	 M0+9eCRqyk9bNtPcitSJHjygR/5K7rs0ykRysSMsJsJmXjh0lZ9nCZuzOIJ7kNH3kZIZi
	 NhlVqS1VASMKR67C8QrrXi5CHD17fjGi/PaTo7m7sMXvviIIUALwUfC8y/ZfyxKy63ah1
	 cVVZCjhJA9Zk7jKESVUXP4e7S5LhCSmtRmnj8hOFL9ZDLBXUIVZEqBKA77vyFDsIvAw6r
	 vdeTzDBaNzQDaMzCuF7GSJ0uyzAn3Z3I6gpfXtfMzLFkxghtW8LV8IUf7K+qNb8/cmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7AEuoDPXsZr2OEnU/w1WloKj2UbDHtkXFcH5u9Lubug=;
	b=b4IwV+ZD2woqJHXVqJk+ZtO2dVIOS6rCJo4MmqreBFYGLb0bG59WBR4SmbzwGuYLR+CI
	 HwLW+zigD8wWbUclxI00oh17mKgbWt3/zahPDRsDFEEhLdbvtnpwFRp+8ysEzdVkvAMdr
	 FtGlDlo9/+VMwJKP//h0s2AgzzzcTyHYHfxWBS87iwLRgh6YtJQZSC/Iuuc0UOF2Wr9O7
	 qnFTzJhRDlv86TJkyaN59TH/INmgMqzUPSlf93mwVssT0Z1NmzevO743m5HYueXwSqLX4
	 C2fNo0n2SI8u1CHQBemrYwXu2p+Y7CIngYR0/COjcq/i2Q1Q3RW1xqORFKa6hO0oMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7+p+QCI;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A95606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 06:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7+p+QCI
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f045b921caso9085435ad.3
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576822; x=1798181622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AEuoDPXsZr2OEnU/w1WloKj2UbDHtkXFcH5u9Lubug=;
        b=q7+p+QCI2kvD6EBcTqFJu7ergVLQ2EG1IcmeKlX+U9s8lXEhYWYS8lyyaoy9kcGbHo
         OfHGgZsLf56UQ/XEzx6XYQtz+JQzfbNRa8DhlzZih1qf6uUt0ut6KqP4Hv8UN9s8JGm+
         wNJ8aNs9xSeqYIy+rja0WTIdwFVpMMG4kOpLw/A1Pt63VWjq04nw27cLYHZ8+vMjvOAB
         q8BmSKbH72yiLrMGknjA4BWrFJAQVgnZ+QLd7g7a6jShM6DmxmvxAfRo8oWV36ZhVnvY
         zabRvO38NpcMSI0439myG0QLHFXCWsyiNjIBkFOI8K2a4802Y1aCODMVvxMdAn8rNLcU
         MKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576822; x=1798181622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AEuoDPXsZr2OEnU/w1WloKj2UbDHtkXFcH5u9Lubug=;
        b=G2FO4P7uqM9iTdF8W9LkqGN7UMB2bi/hUNT46zmG/lMRplsAtH7fGX0upL6yEOR8/j
         ArLEfBjSOTYvmwl6uVC3iARhwivRNiMvbZyAQSl+UWdhkHce3Wtf/SsCntvsvD9bUuN1
         HVHew3ZVgrQskSumTU6PIwD4jTxaYqi5bvuy5i9t/u1x8MKhufdG8KqISsgAr5wj2DPf
         DMp9TONhVBG2YuCYmnU4cB06srge0d718aozs3qEydrDzFZ2arim6XPHEQdKRmIApbEJ
         8Mvj2pphdTfCHgs9c+P1Q8KuumV1VOrjnR55q5zjhMTVx2lm6+7bjWg1Tlb8OQtiaoWv
         VCQQ==
X-Gm-Message-State: AB4q+uF+sFATGn1OvGQKjc3DpNZr1rFkrjtL2XwUXbKXPYbnwtHOhTiV
	YdsvPdix1cuzZkj7tWqXq+2Vf9QmOrsQwOGeE6Nc5asqLE7azMRxCOAfbV4+BKGJ
X-Gm-Gg: AZFdTZdVBGKf69Cq3yRpgxsjv0fL3QKqQMJQMD3Bwx74mO6en5L4bfFTMAsN1P+2Nv5
	fc/hAEfnAuiSaIYkVhQp+R7WepslQfQuF+GWsRg1sETRtshkADJHbSi7cDBUj/bu/35q1xsHP59
	cezLbRXhn88xSkfqBNEdcCTdoPHf9Gz2rmAPQQdyELZb7k48CTFiz/3JxJDstYoFs+qiKqbdYD+
	LTi8j2j+jqw3zZS0gHkNPvOptJhgjpOwo7XVYWH6n96qx7Lng94f4qPnbpaXK6BytM+SX376T0I
	adeXdOPmbm4MV+z6hM4utyKcHX4bxAw91/kkSOxQYGYLnRmcYFtRcrimunOkXN/O00SxxWRhAlz
	BQXwILs8YTM3XpEuJxiXqke4R2DC/YpFXJvgi8e+GLuui0hfolEQsTWWJSFM7fpwdaPijDGHPRF
	GxXakAFx2hAKUSSNdW60GUtIRjKWMaIPibICRBiTJvDmhZi16MTaRS80/T9ygWw8mhnc0ir0fZd
	TBH3nNXfB/O8Sc2yDiBMMPDJqhtUr95V7IOlbX9nKGfmVfvp1V4zrfdxxob8RlEbzN+aEbyovkD
	vtg9Kldp35koa+evG9aqCV7X1MnuRstP9s4vIqEtkHWVjeWyJ4x+a4OCjA==
X-Received: by 2002:a17:902:e84a:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f548fefa38mr39976895ad.24.1797576821378;
        Thu, 17 Dec 2026 22:53:41 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509a28e5bsm89996725ad.15.2026.12.17.22.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:53:40 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 4/5] btrfs: keep empty block groups when discard pass queueing fails
Date: Fri, 18 Dec 2026 11:53:05 +0500
Message-ID: <20261218065306.947057-5-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
References: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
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

btrfs_finish_discard_pass() removes the block group from the discard
lists first. For an empty untrimmed group it then calls
add_to_discard_unused_list(), but if discard has stopped in the
meantime that call fails without taking a reference or adding the
group back. The worker already passed its btrfs_run_discard_work()
check, so this can happen when btrfs_discard_cleanup() stops discard
on a read-only remount or on a forced read-only error. The group ends
up on neither unused_bgs nor a discard list, and cleanup's later purge
does not see it.

Check the return value and fall back to btrfs_mark_bg_unused() so the
empty group stays on unused_bgs. The non-empty path is unchanged: an
index wrap already lets the group fall off the discard lists, and
btrfs_discard_purge_list() likewise drops non-empty entries when
discard stops.

Fixes: 6e80d4f8c422d ("btrfs: handle empty block_group removal for async discard")
Cc: stable@vger.kernel.org # 7.4+
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/discard.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/discard.c b/fs/btrfs/discard.c
index 167573ca4f71..c60e3b867a8f 100644
--- a/fs/btrfs/discard.c
+++ b/fs/btrfs/discard.c
@@ -510,10 +510,14 @@ static void btrfs_finish_discard_pass(struct btrfs_discard_ctl *discard_ctl,
 	remove_from_discard_list(discard_ctl, block_group);
 
 	if (block_group_is_empty(block_group)) {
-		if (btrfs_is_free_space_trimmed(block_group))
-			btrfs_mark_bg_unused(block_group);
-		else
-			add_to_discard_unused_list(discard_ctl, block_group);
+		/*
+		 * Keep the group on unused_bgs if discard stopped during the pass
+		 * and it could not be queued on the unused discard list.
+		 */
+		if (!btrfs_is_free_space_trimmed(block_group) &&
+		    add_to_discard_unused_list(discard_ctl, block_group))
+			return;
+		btrfs_mark_bg_unused(block_group);
 	} else {
 		btrfs_update_discard_index(discard_ctl, block_group);
 	}
-- 
2.47.3

