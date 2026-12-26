Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301857;
	b=2whwtNvLheIR6VL9DM6UZGDq1LK3r40lelo983sV+M6lKx/2cy9ITIOyKFxqRSyi53Gq
	 EkWs5bl/N2hloc4OlYF79KcxiBkLWcIMD8035W0iJSVo3k+2BF7/8/P1+f3KPBS/P+KJH
	 MtESTysNfULcNLzuy2WhJroJwIyr4FSeoxpotn5juLZ2mEbd+k/ikh4hjK5BPEVOMEODi
	 J94OnFaCx3+h0IKKSPqoyiZYaSoEhSxTuK3E0YUPbEOzwjH/w+PbfeTt0LoBuyI8rFhdU
	 DpeI5UkRJ6aIO8Y0zbU9Jzcn7OOIqweOD0E8ewdY1RZAfFbI+I3R0Kvzt4pr/Ro/3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSKGaTBntBomBXxSCcSrKsdJ/YBRI++UfjpbVeHvz1g=;
	b=BMnME6NDSXMDgG5BRpJ1OwS7elZgB+yMbT3JnEMgalvdp7wgMqXvlhGiUwuGM/QC7Pze
	 bWtwLNHzKkhrWDstmh86uTnQVCmfmBIFiD6z51a4qIDTo5MksZSZ+jKJl2xZl09XtXtpW
	 67l0Ozi8fiCLd/z3uLaG1zoaJX/9AI0QbqTnjy9KLAv/TpNxfkW4LNAecRiw2dnC7VWbw
	 dt2lunfs5QwCRnAqedBlKFUfTr3py5jBjApNeFc6tAobhb1BpJk/d/y2IsaMjFt2fyDme
	 0onFJNQPCGjSDhbLSKOSIcclsQK2nGav+bvlFvoCEYXPV6IjyF1Ek7BJyJzGxO+2+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3Ucgfak;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B32606A321
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B32606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3Ucgfak
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so29784805e9.2
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 08:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301855; x=1798906655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSKGaTBntBomBXxSCcSrKsdJ/YBRI++UfjpbVeHvz1g=;
        b=C3UcgfakSw5ZnfZmoq3Kgx1ZD39FMVi6OJ5bDG72KHz//85qZ+3h57Bg6esJKAxpsH
         esrWarL5tIIxBWnWWTiLHGN8ohdcgpNQyGpio6aoF/VwZgTleLCXeiN9d8d7HqXmLK8V
         WiwLx96EWChEQACalYIAi7XgfK31+fBvXQj1aB7AlhXcwFZ9V/X+r/87sEkQfARiSKyl
         yYVoFw6nvcDt8UDPt3WYmKL4AchKcdPdl+T/KtphpAt8HBHKIzdYt6w7tGJm4ryk63dT
         Rkar6w5GqEd7er2gDq00LAx1eQXHCgSPhjjwtdNz3Sw2lo0ngXw1qAmpJTz0SyDOr/xZ
         GZIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301855; x=1798906655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSKGaTBntBomBXxSCcSrKsdJ/YBRI++UfjpbVeHvz1g=;
        b=GP5Eov71X8XpaYm30YInGdx539ZDDmfGsWUzPljaQqkV/EFWBaN2H8q8hPpCGiFqPE
         +vcVCfg1NGiVuEPuVhMkqMyBtydoBAzaLX2r9m+RFY3UBdBpzILOTmrdCsqvO/BBuvNK
         zGm7M/ZLyXYWXH7xonQli++hWiK96aB1qcdMDgQSrG0XXFX1Pi3pfBXhKlvUJgMetSZK
         VaVpz1jw+ov9cMdkglOJEhKwDalpM9kJxxtYN17WmSV4aaSSOmm0kN/Lz9vVZ1fFATWO
         5djzvbMtdpFyluzf1Wfo6rael8g3nAg0RC+c3MhfaTGMAwFoJgHHLKKBzFAYNrsj9x0O
         vhCg==
X-Gm-Message-State: AB4q+uFO5OwfiuEIsdmEuLSCnAJFAFybKiCaQvN+ETtIEjnxJS8rjNry
	ourLPPWvGfF3psOkSyVZCkNvjdqNOiXiKySmj2hITPznac5N2BJ7SSWxB07T0A==
X-Gm-Gg: AZFdTZe4qeUP+lc1zcDiT0+BYpLTQ/bzeAJRi531sj8792mLu3mUMi+3O/gpSRa/BFx
	TAF1YHk5KnGyZSKul7xiBYLDAYS32logRokFz+MUjfQkHhIPCSPOzH7hMFQy5E5X5g7JyD2GSbZ
	PtiacrqCZ7aRUC0IQRVOZ3OTMEHM/O1VAf2EhkMj1TpDJahKALolfFoPUYNVtZUQpSz0YShId8y
	m7/9Zu8ej94gY5MluQTZpNIDh86L9/VZtWh91iFBrc6O05lMghPDze5G9ML7dd1qeyS/lJK2PUQ
	aCsSZRhJSapP0NcDFIuGUAuxbA8BUKJ2vvDG/ZznLrdiOYon/RJEHRHpbvrRDRm0H1HhUDUxvIv
	V8cpMy0p0Ap23a6tgTxhZq2OShLn12hEFnRJPSRa+Goztj17mES1R2/0NFQu+ESOCBmtHXuLiLJ
	gUqgy1RU63S/Yfc6Ka3qnNfm6HO3yRLxvkTnu+P2P65/PRrnwZGuNO2WqU3t/sDfoV62GkJx7yY
	acUZCgbQ9QPanTJ5FWo9ui4YwLSxBwZflwgAFnP2iKZaEtE7738HUK88yEwGTwwe19IYgll3BQb
	TXU0+aSj/fZ0w87tTydXmAYLxvzxalCHCHl0yjntMmDF3q519MS4dKeYbq+t+lq2zxAb9B70Is0
	G88Z8C+cgSjIqoTFgWRn8/ClliCbW/h/tKfWGMpBptw==
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr185890095e9.17.1798301854976;
        Sat, 26 Dec 2026 08:17:34 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db35:e900:eab3:9fca:8314:a338])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm405258245e9.4.2026.12.26.08.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:17:34 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 1/2] btrfs: scrub: do not hide the scrub error after fixing super blocks
Date: Sat, 26 Dec 2026 17:17:31 +0100
Message-ID: <20261226161732.40677-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226161732.40677-1-caberliner@gmail.com>
References: <20261226161732.40677-1-caberliner@gmail.com>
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

If scrub finds a bad super block, it commits a transaction at the end to
write all super blocks again. The return value of this commit overwrites
the one of the scrub. So a scrub which was aborted, e.g. with -EIO, is
reported as finished to user space.

Use a second variable for the commit, and return its error only if the
scrub had none.

Fixes: f9eab5f0bba7 ("btrfs: scrub: try to fix super block errors")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index a7aa41cc6fd..54f2135b616 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -3282,18 +3282,22 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
 	 */
 	if (need_commit) {
 		struct btrfs_trans_handle *trans;
+		int ret2;
 
 		trans = btrfs_start_transaction(fs_info->tree_root, 0);
 		if (IS_ERR(trans)) {
-			ret = PTR_ERR(trans);
+			ret2 = PTR_ERR(trans);
 			btrfs_err(fs_info,
-	"scrub: failed to start transaction to fix super block errors: %d", ret);
-			return ret;
+	"scrub: failed to start transaction to fix super block errors: %d", ret2);
+			return ret ? ret : ret2;
 		}
-		ret = btrfs_commit_transaction(trans);
-		if (ret < 0)
+		ret2 = btrfs_commit_transaction(trans);
+		if (ret2 < 0)
 			btrfs_err(fs_info,
-	"scrub: failed to commit transaction to fix super block errors: %d", ret);
+	"scrub: failed to commit transaction to fix super block errors: %d", ret2);
+		/* Do not hide an error of the scrub itself. */
+		if (!ret)
+			ret = ret2;
 	}
 	return ret;
 out:
-- 
2.98.0

