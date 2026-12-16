Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402327;
	b=my0fcpsQecGktjyGzM+cb4moLv6hLaW+NmZ7w2l73hcZb/S5zhL7DDWpVUUlP8aEvKxu
	 hRZ4tCYrgIkcSDSMKvWqEB5OMloWMLGV0w1K9SDXOobaPxsOLCGsXRBbLyII0EFZf7CDH
	 8m718gwX4wanh6unKGUfdQw5nZprJtME42P+ERRQaDQwAiK321PWvRZOUEnLgI7henR4z
	 YtBLXdmA/o6bUHxYD6s+QKGDlWsEvq+OLDweV0FrVYVb6cdHCeiKZsiOZvbAawgsJe62R
	 k/+PBlgQntLCCJ9QAKRIdCsx/oEq6PxMwEYdeV6AbkUWkJk+xF4W3Dd4jxUzpy6G/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DHrw07JPjSVJ+Bms58gS3JXcB1j66dJol6nzbiyS65U=;
	b=GR1F4o3J4Zqvay65A7ARQsa++pvRd5Pm/mprKgE1ERyiAWPeZOiP+4S8wVRKrRziZxOJ
	 Nz/jgNbbpF50CG5ecuuD9RxZNiMdKL3dmACGSvbGeCT3BRpY2zBlrak+bfpVPGyOvfFmm
	 D47GVGYjjLHX2OU2WZBWWUFalLsPRGDF3r+UwyimNb4izGybHNkRWu0MxQD8qHmi2rxfB
	 oOOrVKV9fRu8WCWdvXuOFF9YKjaAaKHVuJ575BYkMPsDl8FGrLmmhpCzYTFOD+aE2gTR+
	 SQAtvzmm1FiD/OiqKA1ayPUiO23FfMBEK3Mog9BZdm/WKyUmBP8xpyr5CCUH6KcTrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjXuPRGD;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F11606A31D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 06:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjXuPRGD
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so818876a91.1
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 22:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402327; x=1798007127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DHrw07JPjSVJ+Bms58gS3JXcB1j66dJol6nzbiyS65U=;
        b=wjXuPRGDgaOoMupbGG4qL9msZ95SAdxK/3IIg0dLnpFxOt8QcUSsYJ8qvrVVeDrw1J
         1o7XnPJtvtSr/83iPPtNNnvI029PzCmJXRUH+5DKBIjz3kzG6Nc6orPjkxex3cHJhtdu
         8FeXwKOnZ1Uhlwd95MBcU18lAl07P3mrNixIMAWdyqpvSi1Xw6678/b/JCfyHO2JDOxb
         Y+RgVDaeZmILePE6So7OxVC72jcAyaOSgcUztOFXtFrDweknGE9y6b/31xMDLppvDR2e
         /NxF8FOBR5ZIRDaItRAgom0BE+93W5Whv0v63jwhhaFfFa/3MhxoW/kOUzWjwJR33D17
         uonw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402327; x=1798007127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHrw07JPjSVJ+Bms58gS3JXcB1j66dJol6nzbiyS65U=;
        b=V8xLT2xGPySdHuvL5MkNHO5kVT2FGJ8/cQKXl034XtDJU2S5tiRxwZM9aj+siLPTu4
         O4xGGVscAgPMqNiMwBoVvbpW5BIIFnhH9GsZ2MdX4ESxx5MClqcBv/TAM9Q66Vm6OjNF
         qIvT6pPzViYS2cUt0DyygG1THxaMusqliyDUg1aXLUIHrWjWn8zbnYz57sCAFZ9oWRTF
         A7RC6/uxIqAAydQWZyDF8U3lJLctamtLkWz62T3EKxqMj5bXM9VWQD1sy4PTh6HdAFTd
         VaSAf5GnOPtWMi+wDLbLn7gKT3C4sd5BsuhwNIcxoDlul3lDNN0GtcLBe/7RUMrTue9K
         sTUA==
X-Gm-Message-State: AB4q+uHUvp6Orw2jI+uWtVYjmZJ1p5haDbAd0I9K6q/l7gducHPF5+w0
	SUqwX/iuMfG7e45VA6o0KIkhszXqJstASO6A6XbOOOEyBTJfwafPYpfQoxgFjA==
X-Gm-Gg: AZFdTZdJsUOQQx+p1zEzNYdNfS+4pVmCjxdd6655S7+8l5bELDtnHdcFGnoXokqewrz
	TMDt2Mg+kBABwOfJJAZq7xE9BC1XI9LLOBvafuVuLCjhr5YPzC2V3t1hBk0nBa6b7x5Rwk15qVl
	EPuxGe4xt/rolqOrKKLOPlm5UAlPcVq39QnCodSLSnXGxwp1cVn5QmzFcOi6Qz2tIaopa7fTE6t
	taRXTtpL1v7VJCh6YI6NXOyT46oCpfhhABhdnSkSmWhFi/gYwibj3b0dB9Yicfyi/kM5xOZ/lTS
	iP3/bCirlNCHnQ8pZII3a3WEDc2UdIFEF48CdGdHYurfTO/jmWARSCDgupFShXvMlLOInEyAwi3
	C3CLalpldVADxHc66jmAAdPfogNEGy6KwUCQsNoY0CzUgGHb6EGtjlBilwKXx/5Nyzd4fC9S7dU
	jRFXhPi+ogUh1cDFgxUX4lhvBn6v9evJLkbY4k+c7rq8StzsDcfCgghGR3QpBDV/Os7bTCmwbkX
	M7cBQVsNLZVGPlmK9EeL0nejVhT+FZYNPr6Gq07F2TpY75TUw2+aX0+HscKmOPgujbuRHzxKodR
	GX7yhaz1oafsKOaYuKXThyJ00NyQCQJwj6ui5p9Soij+tKactJAjXC9oPV8=
X-Received: by 2002:a17:90b:2807:b0:3b9:3bff:434b with SMTP id 98e67ed59e1d1-3b94c908601mr916563a91.24.1797402326623;
        Tue, 15 Dec 2026 22:25:26 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9351d78dfsm7746460a91.5.2026.12.15.22.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:25:26 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] btrfs: set discard running before punting unused block groups
Date: Wed, 16 Dec 2026 11:25:20 +0500
Message-ID: <20261216062520.217861-1-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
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

btrfs_discard_resume() punts block groups from the unused_bgs list to the
async discard lists by calling btrfs_discard_punt_unused_bgs_list(). This
is done before BTRFS_FS_DISCARD_RUNNING is set, so
btrfs_discard_queue_work() sees the flag clear and the add_to_discard_*()
helpers return without adding the block groups or taking the discard-list
reference. The punt loop still drops the unused_bgs reference, leaving the
block groups on neither list, so they are never discarded or removed as
unused. This can happen on a remount that enables async discard or on a
rw remount following a ro remount.

Set BTRFS_FS_DISCARD_RUNNING before punting so the block groups are
actually queued for async discard.

Fixes: 6e80d4f8c422d ("btrfs: handle empty block_group removal for async discard")
Cc: stable@vger.kernel.org # 5.6+
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/discard.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/discard.c b/fs/btrfs/discard.c
index 1c304bf473e5..c2f798683887 100644
--- a/fs/btrfs/discard.c
+++ b/fs/btrfs/discard.c
@@ -786,9 +786,9 @@ void btrfs_discard_resume(struct btrfs_fs_info *fs_info)
 		return;
 	}
 
-	btrfs_discard_punt_unused_bgs_list(fs_info);
-
 	set_bit(BTRFS_FS_DISCARD_RUNNING, &fs_info->flags);
+
+	btrfs_discard_punt_unused_bgs_list(fs_info);
 }
 
 void btrfs_discard_stop(struct btrfs_fs_info *fs_info)
-- 
2.47.3

