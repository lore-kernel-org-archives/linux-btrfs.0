Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029873;
	b=LxT2XovE7ZEBiIs6fp2fp30UxVP7L3KkOWgwVvKVdaGKEWuvkDQHCKpMi8RFW4qdXsoD
	 PIKMZGDUruuz3Mf1Y6OI4+V/3QZMJsRKHedgoWzBWqVuNbX1h/zo9e1SsQi3FKyxb3Ugn
	 Ax6yaP2UcZsBol6WCveqNyplFvjeKH3JP2T4/r+Sz5CnjODxY9sPzWXWqd2VdYaEXmSkK
	 WpZzubIBxRW40S6SOuS12rTWGxKS7iO1LQClCv69dqezqDixYrLh2M649S/jWCtMQEgPB
	 j5RZzDZwwXzsjbEKbiNULVWtlBqOqZXHQl/WDVLxZ/X7mq9pn2XyI9WtPFulOKUw+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vKfMsHOS6tMoDsx8+f75nT6pAuCGAvz5JLPcrC4q8Tc=;
	b=CxJC6Shr5ZkOx2kW3Xz9g1mfdS/hcxh+XXKIzyKakLDx0ERb4MXLex5WoR2VASGsv2ye
	 3ZHCSM08eCBHy3B0CXsuPHm1OIawVYpFFYUmmeqRX0Ax69QzajWOeg2or9JRsxvO63vLD
	 LDDEWDX2r6aVKQOLxwIWnpixYUTCZJstoF9QABqvOcR2l8MBYqWzaSTLujegKFp5GgaFJ
	 1kuCUvDJrbfvy52Fbm+Tt7hoU8fwnFAWcGqW0ta6R/OHRu/MPp8T0aQ3gUbFAhvGxT6C+
	 55Ah+g2LHBf03oWAH7e1EGqF9lstRX/PA37EufTk/ik3vodyWmuUOGlAAkRCsn9hDWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaPoDveU;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE8A606A33A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE8A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaPoDveU
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2344632a12.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 04:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029871; x=1798634671; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vKfMsHOS6tMoDsx8+f75nT6pAuCGAvz5JLPcrC4q8Tc=;
        b=EaPoDveUtiCx/oPekK5i7Svlup0HDRk4WWeKBDtUWshYDpAKNu9r9qCBXpRoYhHutz
         oet/VDiIYyVT5LNFAkzsRrvCeB4eTLKE+shWubpu9M7upHkuhqLwJ22+1wMteLjJy572
         jGnIN1ZL7ujb7a9EWOVgx2+odUiprYBUS5rn/N9Biffth+JdoZK0laVio8UBESXb6f2W
         v/1cOn3c3gaGcWwxAR1qY4Wcg2XC4kU2cCfCSHOZX30tkwnWVvWIvtIhRxS4OiGEAJTh
         phWQJZ4Tpxc4vVCW5iebzv2uPTqy2CqlmcEPcm/arBjgNC6OPqUWERXNusRGMtmpxcYg
         isQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029871; x=1798634671;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKfMsHOS6tMoDsx8+f75nT6pAuCGAvz5JLPcrC4q8Tc=;
        b=MOOxZ6zjDSU6CHsdTYIJh739yakFdLcxdqtwvF7Bns+N+GBMVHQw9ZTJDYGYZjwwWy
         V94DshxnVurNQNhcD9d7CEUKXbJEZ2CdKgnqTxiaaGb4DrWHtdEYlweO/8xx1qXnWqqA
         39Gi7SnBfVhKkRw3zHAbt4a4pRiwNqibDZzvofi15y1WOtR0doOUt2OiS5xkp/hUjVQB
         KBSrv9Jok6h4q0+0NCjWdlisowrRA8SZbiYLv3qXpcQNguPD/J07L2YuWK7zn3TPC8Fl
         8p3FwNfD3WFOuUguUf7VZXK+SPekoor+ooNuG/feJN2K7vzsxvhs9FvgEDmaUVHvzi00
         SMiA==
X-Forwarded-Encrypted: i=1; AL+hErGphYBe1R59HWQNAs6oL7oDRaccSBWJIe8UL2+LCw8C9Wivz6EIxgDdM1uo4C1FtP9IVPUrbGEg+b/Z+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgtch8N5LdlFN3KwjLbPE/YtyNvT5qth6dX5NM84roF8JLJN/a
	8jJSa6/aoeFaA6iqMPnH3MKRd4Ufp9DA1s3mB4f1gxZ4QWyo/IGjm7gVlC0UI/xb
X-Gm-Gg: AZFdTZflEl177ZfVnUV+pMbycOTVL3Ahpj1YY9G00Myst8uAO9Yj0nEZvRKgnKG2Ttj
	oM2BLVF+fFyQWA7ML8PzsHetAm1dS8QyMSm72T1klSel2n9SALs73V3wzAez0Clz3K9PvCuS+xd
	ZppuAhtd8Jq7N6xkqo+iTjcZ+ss3rvKXdxiRJBHB7Y6OyMXM3E/Owi8QymndVUP9KQ8Ahp4cc5w
	QQJlOOiSXAVwChjIGL367eu6q0xbrxjTLMDj8nDx+fkufOhk/0edeEe3nVTJYsDCagMBr1wohGe
	daUhOuF/wYSPGosXqNY90h/VtCX/jmiBSgGFZmmuKS6nkqbIWnLmPRILwrww9uX9/qpc/jEpdiu
	y+r5+dda2VYG90cadHakoSWnL6/YymiHqY6SOOsAwuZhUYlnSlLbmt7E8c05TnlBH1PQ9djSWPS
	+0qZVDnTtvTuhzwmCnFREC+l6cmwHiM0vlN8IEAasaV5DKsfFYS+EqQFWUjQVJfX0AU+1SYcHel
	etSvpE3gRaI/69eNXJUr6Lxy5UnrGfikhG6/1GqHIbXBjQ28VRxjIFbeUMhUt+ldSxiEmHMjLod
	GgC/jqCwQg9Lyc6EG16F4Mf9wq4Pc2Z6cvjOTAYJ69rkDavqf8Mb7em7vw==
X-Received: by 2002:a05:6402:254d:b0:6d4:6572:4ef with SMTP id 4fb4d7f45d1cf-6d465814fe7mr1386100a12.42.1798029871266;
        Wed, 23 Dec 2026 04:44:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:808:8e5a:c793:918f])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44824a0csm3570750a12.20.2026.12.23.04.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:44:30 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Wed, 23 Dec 2026 13:44:20 +0100
Subject: [PATCH v2 1/4] btrfs: raid56: write all data sectors to the
 dev-replace target
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-btrfs-raid56-replace-parity-v2-1-d994f401eff9@gmail.com>
References: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
In-Reply-To: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798029868; l=1687;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=oPO20RvCJqqgNKyB6DbAFTDvSPHN2fek9YpxlBglzNM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDEzRUCjaYGYFj+Cm1GSLRr1hIc1GIP69Tm4MyVXBEfUX3a7Y9aQdU7P+MkV2zzJmhjy1xfMByK
 Cjyw8MgPlywc=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

[PROBLEM]
Files written during a RAID56 dev-replace can be lost if another device
fails later.

[CAUSE]
A sub-stripe write calculates P/Q from all data sectors of the vertical
stripe, but sends only the new sectors to the target device:

  replace: skip a full stripe without extents
  write:   P = new data ^ old content of the source
  target:  never gets that old content, so P does not match

[FIX]
Send all data sectors that P/Q cover to the target. The RMW already has
them in memory.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
[ Torstein: split from one patch, one lookup for data and P/Q, new commit message ]
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/raid56.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 60f270c3a339..2d8874a5e879 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -1448,13 +1448,11 @@ static int rmw_assemble_write_bios(struct btrfs_raid_bio *rbio,
 		if (!test_bit(sectornr, &rbio->dbitmap))
 			continue;
 
-		if (stripe < rbio->nr_data) {
-			paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 1);
-			if (paddrs == NULL)
-				continue;
-		} else {
-			paddrs = rbio_stripe_paddrs(rbio, stripe, sectornr);
-		}
+		/*
+		 * P/Q cover all data sectors of the vertical stripe, so the
+		 * target needs this one even if we got no bio for it.
+		 */
+		paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 0);
 
 		ret = rbio_add_io_paddrs(rbio, bio_list, paddrs,
 					 rbio->real_stripes,

-- 
2.53.0

