Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434957;
	b=b5yFBwifk8gqz6KcT4UYe5/Z0AQUTncW9jVW4iwuz0qFdJy4frNGz/dja4DsdDRef+sO
	 oVvdizf0gfPw5HtbN+wkqNmRMCeOSuiwKgeILnJIdme0L86ltEQhKXRjo7kxjhXxggGcm
	 7wdJ//GkZaEcVe5vZc/r7F99O8O/pQ1bfNx4Z3vTYuqhCDdhyAB5h799mOp3gkBbn7sVg
	 RWr82PWsCwyCXYBLd4SeE/tFsUPSyBRa3k4Kr9vfQoX9ZVRJyepzqN2iJ9k3OERAkB97C
	 iD3omaHPDuTVp/3c5TkDLYByEe1QBVVbV85YdmGBBUNU0PT03OPvjOY4tMrCLRS0z6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 Subject:To:Cc:In-Reply-To:References:MIME-Version:Content-Type;
	bh=+mz/y18GtR4DkotqsHXZ36bzuFnbrUecIHXEfhmDCuU=;
	b=ftMTchstbpcZuzxAzeB/C0E9Sv8D0S6B2ZX6Xqu+xk38ECVdyF+nT/dJJpwk2vY/jQtF
	 8UrZgRF62KnkOpn16z5vxsNto+Ht8YI4bJ3aCJXIYY66DDd0EPwRq1W9T4nTK1bWQS8dR
	 JK7nhPghg9szNxnV89RkkTWUUnuOsF6T8L4JcvPrKhXHpyJwlUnck9s1vQpEErQh2fXL/
	 2gw1yKCQGVC5lMgLsEfAmVrDyRgI2WkKgWVVzgXeeYdeOScLXZnR+ElQCCWkQ/IP4fA48
	 QvKHGyAHHm+Hh/ll92QK05jTPn384DdW1Xdcdf8qnzePSgwVgOfSy6Yd6SwV4DTZ3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9LElnJx;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4163B606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 05:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4163B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9LElnJx
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2012936b3a.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 21:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798434956; x=1799039756; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mz/y18GtR4DkotqsHXZ36bzuFnbrUecIHXEfhmDCuU=;
        b=q9LElnJxFuFvdTNpCuykBvDN+iLitxo+hYYqAyq3rtgRsLuK4cHrX/sEAX3IdBGo3r
         LixTNMhKydjQjsVEOYiAFHZt6MaJL4QD6sjobBb8+GBZSf+bsZw+ly5fQKSP8mb7QCep
         NdIH2HM9dHWj7rzqK2cVdlPTuwM4najRR6z9uB3HBDhinBSg9DPp/TS7o3R9Oaral3zx
         5ZFusE7Cvpba3VQLd+CdryIRI8qIrfygT6+EY1HJctDozVGH+DZIFsuyEkY5Dvg9pawb
         wPCHC2aVgi/eD7OhDEcDRbM/+QLHknEWCZHZrk+iiU1SszSbzGu9Vhrq0RI2nTPLnw2H
         EFXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798434956; x=1799039756;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mz/y18GtR4DkotqsHXZ36bzuFnbrUecIHXEfhmDCuU=;
        b=bnFQz5nPYt2dswcpFbcQs0KpTSQCKUhBQJPcLhNXE841i29BWxCjZZPsKTdIdBMv8U
         6z+5RKgHbDzXmgb3Fhsi5g0Bd09FkcDbezYWOp0Cu3cTSEr+wvC5FXhCiwKkBJxiWh5P
         F7H4SDWIIg+POORzB0vbaJZfzemLmq/6qEcEkXKRdZJxGZnjCqJmGMMGqoALmsNnoyda
         FiqNgZ6CBONaWZe1TLlhYyja3tZokDa3Y0mn5tbF7lMdeS1HurRqsJ0o0bv86+STit0M
         qbeAHcRJTImQ0hV/VNcbKcnShFRjZL9Yym4Xs4OepKIsOy++HJYs3pWTXzogVFusU1Ut
         Yalg==
X-Gm-Message-State: AB4q+uFyNesQBKy0Pdo45z4MsTx58FHLEtelKgHcCd6WG8/4NgkWOhdZ
	YMqaCzHMmigOXeMCyZaQr63B5CmmlOl/25v78hNonJcQQ/+XdhivjI5Z5gZsoiDR
X-Gm-Gg: AZFdTZclkNxtcoGVdqI/tuTSHt2BI9OPOcgabvexzi1NdPTFpShA+eLmeEBhXdSd3jK
	WxFopCmr0tcusqaNDRtqmlBiP+4Emv+kvreyMtw7XHbMER/xuHTobGtvP9ditbfPIaHhX02/8yY
	5Bz6bpP3YYZp4484JjkSSo1gbpmcQhHeJUdrHK9d+HFhQ/0Tn4dmjT2gn7yeDI3RU8ZCk3U4HkL
	zxwFMK0w9fn92to4jf2CSJGzI5GQ5nRlM0EAYyoAkdVitzY/Ij2+ZA1LZ1n12tr8YzdFXkKkxxb
	sUHuYRImY9OBXFLSy2zRJ0Bz8ehQo+IbkSKcchq3sMTgwqVpZJr0+tWi9OKQrFUYCzHF54BIB1n
	g1TIyE7CdcQnnj47JX65zF0KJDDBfhADdKLYOG3yRlgD7xjDHBwBADkoQXZQP8Ya9OLu964gDnZ
	eBmholAGXZPkajoG3rnabWloj0NTBbU2ByNF9fQYQOwLtttdFE8WFpcAT4anRvG1zyUVb84M+PO
	0IR12wNIOX/f3jheKbCTGX1P1TaZFhMDAzEX55/V6MrAlTIVUTbjlTyfPogm/eBP6NE+/t0jttW
	Cw/OAHRLXW6jNFqaoR7HzyplGLH6rgmDf6ZAbLm6qYg42jYRmfGFodZ1jA==
X-Received: by 2002:a17:90a:c88c:b0:3bb:8c11:c7d0 with SMTP id 98e67ed59e1d1-3bbbaed31ccmr14639124a91.3.1798434956372;
        Sun, 27 Dec 2026 21:15:56 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bc7d6f20afsm5614556a91.6.2026.12.27.21.15.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:15:55 -0800 (PST)
Date: Mon, 28 Dec 2026 10:15:49 +0500
Message-ID: <bb7ae7f5356ba02077114203c441abc7@gmail.com>
From: Umer Saleem <umer.saleem.lke@gmail.com>
Subject: Re: [PATCH v2] btrfs: fix qgroup reserved space underflow race
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Yifan Deng <cucdylandeng@gmail.com>
In-Reply-To: <20261227161843.23146-1-umer.saleem.lke@gmail.com>
References: <20261227161843.23146-1-umer.saleem.lke@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi,

Please drop this patch; I am withdrawing it. Sashiko found a critical
issue in the new missing-bytes scan (a softlockup on huge fallocate
ranges) and other regressions. v1 is obsolete as well. I will send a
corrected version if I revisit this.

Review: https://sashiko.dev/#/patchset/20261227161843.23146-1-umer.saleem.lke%40gmail.com

Thanks,
Umer
