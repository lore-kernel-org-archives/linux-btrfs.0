Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243826;
	b=oqmY7JLd4czl501/JF1LN8WRlL4zYrFIdiDgA/G/toppubzf8zopvanfdqvcCP0kj/Jy
	 VXy3j4Vjic+D2CqWN8oiDLPxMi1+5cOHdnnwrjsIr8WyzMeRLVYHzJQQGv2mMGFswqMaX
	 9RylCCVsDYEVr6A1lagKC2qXHIe+4F2aR002/pDGUn5x6cNFUv3BsJ9QF5n8mnLTnsPuq
	 sbjMXx/1vXNbOOhnXtfLCaFYTNih6xyMdGs0XXQN6mU78WrYxlxqFga1bfAPxeu+vEE1b
	 Wm0LxiZ3BKrR9PVUFX8HEhGzzb5ddOKMbbBNRwmvl/CE2MmW172veI8i6jKBBxq5H/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
	b=rTb3U1R4L6HJdKj0S5ydo2H2diB5Izgmg9Qr/+7hm6Lq0PvzOkUneSLNLxbwEKvrSXN0
	 UgIavxS0QSRT44FZi0e2c3XkzHtj9IZZuWijo1TcuH5KOCHUHBqwf6s45k5BOQTeyssnG
	 3PlEXKpMq84krRwwiXG1a/gyG5hUcT7DLOOlkD20PlYn+gN1y6xFfcdeEnbjl/61pLgNE
	 GDVRbA8NQFCrP3qoZvTwz79BL5CI79Z1HAJ8bEYNb9k1V1uv60600akVsKnALKcjVDfUN
	 sDoQBfedTHTrDeVsHMwZPyfAV8wnwi4+EZJZ5g0+cFIS1o1OiV6CxHyTE+g6/dNqgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/2X+AHe";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889C2606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 20:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/2X+AHe
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so10988245eaf.2
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 12:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243825; x=1796848625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
        b=g/2X+AHeE19utqwZKhTGUUQumDZkekk8Hp6jiB+0knhCbk9Ph8l3Ugen8nThQd79xI
         D+hfoOZyMTAneHp11XxavtdJkLl8chpe+xYEQxEUZVGI0qqYm1md6gisbBxNmSGYBsnS
         l2nzaZq6BwoA3xQCnIjBNIVBESvSTBrM6XjitGBzmAZlbHEx7jJL1/yRiskAcMfyJegI
         fyUP9ZGUhwKM+bBvSg85vRABZn9d7ONpzLFaUe6DfK3kSJc2gijRGiO6t/w3UzWSLKta
         rzj7sWPC3HAzXV0V3vVlp2PpTzt+sJMBaVkB5AmJpTkq+D/AReZ2+MZgNYDMhw+cTAFm
         xzpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243825; x=1796848625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
        b=pqCL/ecEgzxPK0SCUO9+yJhaZ1a8C0ZCSyAjQC7kMCWJC2Md1Rhe/62ZqvAnea4ltF
         +X2Oa/yG6gJEIs69oMugpSLY9AxlKRcuHlOvxCj5XH455NLdrvCvHA1QtH4p04i+06Te
         kujFw58LlvPjqJx0etCQCAwTyQ7CuFKf6Ia8+0XkIA7qQKqtyAf/n4fE4qAIGG2fui10
         CYO/gIVAaT2XdzFV96K1FnJHqwtC28UvtH+e+wxNbobd5k2PkRflT7mRunCKxp1x4VMN
         L1WJfujYNca1LSyCmereZHQOQd75PxNHJLeVApShCfyAWOHkTYeqSSW+bmGIeHvDd5Dt
         NVLg==
X-Forwarded-Encrypted: i=1; AL+hErGvgHSwF1DXbCf7qsrGLBrcJYBJDV2Ra7Ml5aoLnfPblj/P7iGO1rYYiEcHTUAbvN+9Yt6D6LYbH4DKPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UjLJFDSufVO+nkLloXQNWir4Px0ShSaM31nbB0lGl8s/yXBN5
	aIzA8SBqtWOrgwVphZIwZtsL7lSExssoqXF+WI35CyU8SqMfa9lQKs2D
X-Gm-Gg: AZFdTZe7dKHUYjMhl1qWIXJfCK6fenMUS0WBCwSj8FH7fc+L5b2n4LvoPK5k9iqpKyt
	gwQOsBP2PEzWGRGvyLx2ib9GMjbVwEYhwD+zOEItmI5BlH1drfxMIUTGzgWhc+Z6eGmoI7Y8Leb
	GL5oHdc1v+HJB4sMeX3aA5V+RXOV5kP66KR7nXEjDvE8i9KFKU/QcniEe2O2lf/Nfa0CcXqVwLo
	893hLAwB/PGhIB9YpKz6z5/ueTD3URFnYA/AexbemBD6vGBvzC1RUzynST45rwE+t23HFNa3EG/
	4NixJM0JZ0CQ10rXagtSK6nFYe/eNIXqzK+9WAKAtowHfqi5ZBhZRCGdru1lY4MFDkvZ8u02mui
	SNYozI0BRbtDVs191edbkEJIcIQeAUR4lKRvBZ6PdZqXcva/A/M9bsRZnhyOw8dx5FM0gdLDx+z
	B9N0m2Cb3xz/RLe9q4s8cc0+CLi9W24ATG1DDAI8uAPzKlpLpboIheC8vGhgH4bG0ArOTvQBjGB
	AljiSuxw8l0aSzzWSMqhn1mlUyhJnI8f/d74e+76OB/ORd4u/TpL2GoWJwfTcJzauYiLvC+SfG2
	ykxfI3DS06r6dtiJswsYdDY=
X-Received: by 2002:a05:6820:1507:b0:71b:c1a8:d01a with SMTP id 006d021491bc7-71bc1a92909mr10174433eaf.31.1796243825564;
        Wed, 02 Dec 2026 12:37:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380bdff9sm29752516eaf.11.2026.12.02.12.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:37:04 -0800 (PST)
From: Vlad Poenaru <vlad.wing@gmail.com>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	osandov@osandov.com,
	josef@toxicpanda.com,
	fdmanana@suse.com,
	boris@bur.io,
	wqu@suse.com,
	quwenruo.btrfs@gmx.com,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: fix bytes_may_use underflow after a failed tree block allocation
Date: Wed,  2 Dec 2026 12:36:56 -0800
Message-ID: <20261202203656.3429321-1-vlad.wing@gmail.com>
In-Reply-To: <20261118170332.992625-1-vlad.wing@gmail.com>
References: <20261118170332.992625-1-vlad.wing@gmail.com>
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

Hi David,

Gentle ping on this one. It has Reviewed-by tags from Boris and Qu.
Is anything else needed before it can go in?

Thanks,
Vlad
