Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356056;
	b=CsfgjXrA+sNpbUgy1LNx6e3lz0UO2kFCP2xrWQLQMjyr0EaH/qCQJ4CMdPHDLBGTS6I4
	 958f603WZYzs5pdgBnPak3aNapELgzkPS6BWPuP+dc/lVp6EauAI7ljZkqRIBMSspG+tH
	 0l6ZzHxNtIFOMh3KnLONgwvZCqU2VMqE2OOOBox++XoizmyGbe/dR6aD3Qdf5oTwW/RXi
	 HZ9sqLmXRIqfGXTUjQY/14Z6pbgT7Me0uLr4njsxWRY82yxH8UQeTF1tjeef2Qp+3fVPK
	 9TA2ynMetCwZK+xdR+MP+8nhC2TbWMI7rvOc7kpeeCaSdh8Q9cZkulfaGA8YpSV7PbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f9e6PgT1+yqaj+fEjA4VnhiIwB7Ek72nAEdf8c1OJDA=;
	b=SabOPwucXoaoKlSp5DMLjJdM7r3Yc5ZpBrJMSuHg8abVS+Nyyxfh4Fdu8GFdjX8muhir
	 OmbfsQxHYJ2ysNcJ4nKrjY1PmGI68OS/tnzWlD4FMCYya1m6GhNybj8X0KEpb4rGD/W6N
	 HiNvcKGaFsAFe7hiGs1UlM1jlow4Q3QOdBFwC5RNB0akjyq+3ZgBdYS/M9oQYnPyhuPI+
	 BOD0tOX8wdz9C1jnz+lNVvhJZXMCMMmTZpSlVy631hm17U1jsVbwTknGjsEpag8MApBE7
	 cmGGQPRWRf7P6y92H3ia7kDN1qEo2RFUxBz12VuR77/e6S8N1L3aG/Iv8V/sAaQ7w1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fQa2tKV/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43301606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 07:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43301606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQa2tKV/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1501716f8f.1
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 23:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356054; x=1798960854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9e6PgT1+yqaj+fEjA4VnhiIwB7Ek72nAEdf8c1OJDA=;
        b=fQa2tKV/f6Gq/DZalBGQ4riqFrUXMUw+Czf5g3i2sauvdZFXPejpxP23n2+6PaMa4h
         obkVixC8JbA9Opb1H9coRSU5UPQri/xK8Xb9bTyh5dwSr7AkD+9Zx5K/WQtiLRDiEeZE
         oQiP7xj4sqF4KV8DCijDBlQzGadJqLcFiu68ZFMIOQiNtVfv2CxIxiOKr8qjpF/hu1QI
         6Q82lBOQq8JYPqJ4Wwcvc6CtdOoDd8Kipr0eTtIrgzims4O0p4ZwiZoZTixMQUhXE4e5
         MokhV2h3xPxM/7QAs0H3yHYTZsihXNZMIGAql/ypG33LMbBPcUVHpouCPil+IkXCwLGO
         cuRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356054; x=1798960854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9e6PgT1+yqaj+fEjA4VnhiIwB7Ek72nAEdf8c1OJDA=;
        b=hoNpft4PBAd7LiMYvPkbY8V6pEdM23wC1iokYC7aOiS0dmLLexZwjIBDVEEIggfWes
         3qNo0qCZsh1Y79Ve87PBJJv67uIRf+YodPltYi7MuB2zCa4bdChenpOvSE2lQ+am1HDB
         Vktri2PcVl7xKv+yAWnskClGPLgkYbFfNB04LH/nA/7cWCrpsnLD6ctip/TobafFgU1K
         QCJJ/+KAKgCT5ZE+Dft0ejqj1p2JE0B6OecwTy30rLf4eHNPIFMSP/yOB3fep86TlET4
         FtbAnmsdXG3TEaYHYhZgCNjny7eFOW+hlFzq82S6TWeVPcqjQRLW9SOkJLZzY3U/7L3N
         aVog==
X-Gm-Message-State: AB4q+uH9M1VgrUSvSICZOdI8VyqhiRBaEywGVh3mcZ1EWZQ1yf7B4nHm
	lPrXQZby55vLgZKQrtdSapfqzDNYn65alMVcaDZhEyjQ9Ocf2usy11WMUENIzA==
X-Gm-Gg: AZFdTZerj+DBwLI6kwQdatD2S6kXdJ9ragVbgSW1XXO4LE/RfMY8BSCeg+q/r7YmIZc
	FdnBESclGBvh0bhDrWsYpml2i8FbSf3db7t4mwNrNXrvCErwcULaIBnfrGVRMl/Ntboboe0yZO1
	HD98wvc0VZTExyG8es+/bc6rVysSuGUrqUGjAo918gyzPCjlPsOTajV7pthVNo1OkqzcbbOIW1x
	kofjyn6kuiwjeAoPUlPvruCw18AKKaMWJXBY9AJFYRLDIb3hVDVrBVR2ENYLjyKGB5ukeLKtzu8
	kNa5VQ7384GbID5elfuolXwTvEin578kqvvEOv+ojtHqcNpfRkUOUyhgq4Nf65IwBULntRMwluf
	x6uJbfKZD5pFXG05MAcnKa6iMDwum+WjS6kcThMXXrLXBwLN2F7C2stIL7Tvpqj2pvoWs0vWnDq
	XdZgS8CTiDlnG6n36pEWY6ZqUvyYhpQt1dP4pF7/TM/lijADgin9QRc2e4UOXhmZ+XujxBXrGHI
	NaAL9B1pJa69eMmhYfYTfA6tu6zEosq4Mq2+ajqOvNpY8nK3RJd1VdXjW5rMZXsaTVcgm8qZ9Ml
	fGBBHnBP5Qzxlb3QZ67kDfoqgWw7jIgem0ezQfF52Liy3HODDTTA1B6hEzt7G1adM+W7jZlRwG8
	ZBpXbfgiPI/GFgOdClwWP4PbENN1PRGRymJ0Y4WL2Mw==
X-Received: by 2002:a05:6000:3cf:b0:4f1:497b:82f7 with SMTP id ffacd0b85a97d-4f1497b87admr18585889f8f.33.1798356054436;
        Sat, 26 Dec 2026 23:20:54 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm55703224f8f.53.2026.12.26.23.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:20:53 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH v2 0/3] btrfs: scrub: do not write bad data or parity
Date: Sun, 27 Dec 2026 08:20:49 +0100
Message-ID: <20261227072052.170154-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Moin moin,

these are three small scrub fixes:

Patch 1: "btrfs replace start -r" can write a wrong P, because it rebuilds
         healthy data stripes from the device it should avoid.
Patch 2: with the raid stripe tree, -r always reads from the source device.
Patch 3: a read-only scrub writes P/Q.

The v1 cover letter said that the first -r patch only matters for sectors
without a checksum. That was wrong. Data with a checksum can be lost too, if
other data stripes of the same full stripe are partly free. The reproducer
now shows this case.

Based on for-next.

Changes in v2:
- Drop "btrfs: scrub: do not overwrite good sectors without a checksum"
  (suggested by Qu)
- Patch 1: only read dev_replace->srcdev once, when the scrub starts, and
  not without the lock for every stripe (found by Sashiko)
- Patch 1: use a reproducer with checksums, and mention free sectors
- Patch 2: new, reported by Umer, included as requested by Qu
- Patch 3: no change, as discussed with Qu

v1: https://lore.kernel.org/linux-btrfs/20261225170154.784839-1-caberliner@gmail.com/

Christoph Berliner (3):
  btrfs: scrub: do not rebuild healthy data stripes for replace -r
  btrfs: scrub: avoid the source device for replace -r with the stripe
    tree
  btrfs: scrub: do not write P/Q in a read-only scrub

 fs/btrfs/raid56.c | 11 +++++++++-
 fs/btrfs/raid56.h |  3 ++-
 fs/btrfs/scrub.c  | 53 +++++++++++++++++++++++++++++++----------------
 3 files changed, 47 insertions(+), 20 deletions(-)


base-commit: 754436863abe146dd852b2fa22f12df71b07a09a
-- 
2.98.0

