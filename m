Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897418;
	b=Pf1pIPGKUL3eF47nsC/QeD8z3k3uR2dlWabam9pj23gFLV2KYL7uywsUeqRPsEJg92+p
	 zMY3jTZrSWIRNdmgd1YUJShFlha4YFabWaDYPz9dOIkpOOD2y/ONdYHhzBHDcIqe52Ksb
	 xoNE9A1oGJHepvXJDKbtzvayxYehxozdKJDtuH4BIoy1jxGVurA7GArb4QlJHjRKNYZI7
	 QhFpF4G/fuhwholbl+em4T7kJXAZ2FksBsYK/4OvE8Ommm0HREEr0aJESAqUTh5YXuvUP
	 OltTwBSB8MqjLKzEjOPlapqr3EdFtXf319edTfgqBingZNlyooMRhAhEtlZTUxCvhUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxpaZvmLR7GvuOSSxi0Hey9kanb426omwgVfjsCvp74=;
	b=Bk3A3vwH0YaIb4H1q7cTEFae65AJqsqLRyq57AyEBGsk5KoNIDW6QILzNHMHW9/GTAPh
	 dMhEVCtVAEB6bT6gXziui0qAK6fXO8ATKf3mCtcHAj269tLPw0Rdy5o7N3eyxwTSdxCRy
	 Y8GAPpIw1f/+ToIpIa61oEGxSDWkMhQBgl7+jADtG4Euy69dvScV6NRHs08DkvizpTetP
	 BDkUBRtbeE8v883oR/VatlGZpx53GwZaxZNE9+dDRV+ra6BiwrSwdr39QLICcSN8tpn7j
	 UNCxKVXPcwKBzerGC3HrKrLEXlDt64blL9q+l6tTUp5vmZDm3CIag7f2I9qNBDQSoWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4qP70kD;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9B8606A338
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9B8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4qP70kD
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-85a5455bd3cso137781a34.3
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 15:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897417; x=1798502217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxpaZvmLR7GvuOSSxi0Hey9kanb426omwgVfjsCvp74=;
        b=i4qP70kDRpWyE3tLfFyRf9eyEWAPiADcuxJrU5pe0/bR2Zt6ML9etn1ycTw6YzxCpm
         Bp9ExYqtACf87q7vJEBbeqx8/2Pa9YMBsi2kVKy5xIr2lXC4dFJZv11oGd2mQ0/I5iYh
         IL6miQ/9hhEUznnM9ptv9hsKPC9NX4P/ZPaYvmBWD5qlRiSzfD+H+T99UDicJzBd66+J
         mOKKUyDdRBwpywjFirRn3VrhihzHCRqQUOmGQR/9LjbUc2TvgsnlL2/ECDygPoV0t0Zs
         dcEvsi7xrYR8P25w03qZZqOMBSr+vwUy3qa/Y5NomrGt9V0NVVDPraZNsELz/6xkJxVz
         x8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897417; x=1798502217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxpaZvmLR7GvuOSSxi0Hey9kanb426omwgVfjsCvp74=;
        b=Yomzr90romxMeVki81N3UrZknI5dYI0rixSUE3DBUOYR3gL6xunfpPS6bsXHCtPFMl
         MThdAvW5J5z2cfOgu81bGWcE6IfjE4R5w1DBjUGsLD7NvhDMN2B3I55DEisAIInilFjT
         C+2QpyXYvCmGZ0Cx6hoLE7TCdkYF7ZKVi1tO1KrF6ZtGhAqzJE4k9Go4pFUXQ99HJu/L
         ELVWZGaqw+pWowmCD2hV5s5ktC1TFd87C81v9wjzbA9l2Ax4ASOPE1UVCW0GHWgLFIuL
         C22m3GNAwfoDKc2RHq42LZa9+SEi2idMKXxr+mMwAMW8hTYwCNmpUmqhZx2DAPVIBD+V
         WIow==
X-Forwarded-Encrypted: i=1; AL+hErEsD1jXEyjm07ueipATrJqV1dqbLCZCu89tL0tJ1+yGKMan8wp1CSTjclf0upLjDWIEHEBiU2CNu5RYyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+/3uNvMjcqp/jnz1iqoUU7kXPwCGZR/grxVPEm1X+Q1IQDdDp
	KB9JrAgaGI6K2UlbE3LJCfIR4xwYsLN6ePmTi5XvdO3qpazJ2B3BGIey
X-Gm-Gg: AZFdTZeO3MXa9zFmk6aDzBoEGHGkTue0RwtE3X/W0teh7jBfbfqC/ymFyBGDgVd51pu
	dVVBSXPfoYm/H+c1hr7j3xgrlbUAlPWuO29Fj0Ge4Q+y0mBaP4AOdvT9Vm1aZwU34RV3AvbdhPv
	cCVxTmwXL/TrEDOHFAc7Tu9fvZ1dJWccpIfbbCasHXndBhbdRH/in03at0uI45YmPJ2gF3LbhsM
	hJkdjtI0MX2mVgptsoiuOMRfTXmszUwjTw6sP1N/qs1ntupzhDDWWqHmfdKIBnBWTid3DsXGijN
	LN3WFizrEB+YEFABNitQf5PupI97MoLoISDyKqtCqa4j4aDrbnXkwVaKv45PHhwDkqbX+C2iYvV
	bgi3oiRmALOJ/A0kgvbQAhSZ8X8MviJeLNOUCm93zdHiQTo5v8FiiP91KSjlmzCBmS7i5nm6muz
	vrMsNFgpA1t0SwjCSK50h/zOxhC73dmmwCqPPNtFyN1EreMzlKXB+wQM9WY/RPfH33+o33yTnQ9
	vvULuY+xS4xzD0vRadwkaTrBBV8ClS4xdr+5Cr0IXNNudarbeKvkhbdtW9oW0Kp6qdArEiPyiZL
	K8CLKD6kDstFUlSt+uNE+RLtDsrBt0g1gbZNaOWpz7xrXycrziHOloOzjrEMjfmZc+4GqiY3zDE
	FojO+FJjszr1zzoLXbDP0zdrmRE34So0OUbl3SR8=
X-Received: by 2002:a05:6808:1a0a:b0:4d5:295c:a82f with SMTP id 5614622812f47-589a3976294mr288243b6e.60.1797897417569;
        Mon, 21 Dec 2026 15:56:57 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm5898489b6e.0.2026.12.21.15.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:57 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Boris Burkov <boris@bur.io>
Cc: Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] btrfs: tests: fix return value of merge_tests() when no ref head is found
Date: Mon, 21 Dec 2026 23:56:54 +0000
Message-ID: <20261221235654.1021226-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In the first three blocks of merge_tests() (add then drop, double add,
double drop), the check after btrfs_select_ref_head() prints an error
and jumps to out when the call fails or finds no delayed ref head, but
does not set ret. At that point ret still holds 0 from the preceding
btrfs_add_delayed_{tree,data}_ref() call, so merge_tests() returns 0
and the sanity tests report success although the test has just printed
a failure.

The later blocks of merge_tests() set ret = -EINVAL in the same branch,
and the other tests in this file return -EINVAL there. Do the same in
the three blocks that miss it.

This was found with an experimental script that looks for error
branches that jump to the exit label while the return variable still
holds the 0 of an earlier successful call. We wrote it for a research
project that turns review feedback on earlier kernel patches into
search rules. The hit was then checked by an AI code review agent, and
I confirmed it by reading the code.

I tested in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c with
CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y and a test module that puts a kprobe
on btrfs_select_ref_head() while btrfs.ko is being loaded and makes one
call from merge_tests() return NULL. I did that for each of the 12
calls of the first test round in turn (6 call sites, run for metadata
and for data refs). Without this patch, in 6 of the 12 loads the test
prints "failed to find delayed ref head" (delayed-refs-tests.c lines
408, 458 and 521) and the module loads anyway. With this patch all 12
loads fail with -EINVAL.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 2b34879d97e2 ("btrfs: selftests: add delayed ref self test cases")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 fs/btrfs/tests/delayed-refs-tests.c | 3 +++
 1 file changed, 3 insertions(+)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/fs/btrfs/tests/delayed-refs-tests.c b/fs/btrfs/tests/delayed-refs-tests.c
index ccab45d849bb..c3b9b8a8e40e 100644
--- a/fs/btrfs/tests/delayed-refs-tests.c
+++ b/fs/btrfs/tests/delayed-refs-tests.c
@@ -406,6 +406,7 @@ static int merge_tests(struct btrfs_trans_handle *trans,
 				 PTR_ERR(head));
 		else
 			test_err("failed to find delayed ref head");
+		ret = -EINVAL;
 		goto out;
 	}
 
@@ -456,6 +457,7 @@ static int merge_tests(struct btrfs_trans_handle *trans,
 				 PTR_ERR(head));
 		else
 			test_err("failed to find delayed ref head");
+		ret = -EINVAL;
 		goto out;
 	}
 
@@ -519,6 +521,7 @@ static int merge_tests(struct btrfs_trans_handle *trans,
 				 PTR_ERR(head));
 		else
 			test_err("failed to find delayed ref head");
+		ret = -EINVAL;
 		goto out;
 	}
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

