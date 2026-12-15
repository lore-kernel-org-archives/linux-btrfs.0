Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368950;
	b=a8jLHIPZz9VxCxOXANHf3c9wfMhbl5dnHvK50cmAfRI3IGLgh9Z2w/5/q6XxoV3EBQNO
	 f9nUyCqCyCDBFE/b2mS3DXfvqtecHQUikCRvqef2qeDQ30YURTKzqWfU6ZTbv6ag4zGW8
	 feKt+bgICctkzx9NlapTNoqxMLOpwlG3GEkL31Uq7Srqd9HIyBJpOkvjIBa0NlroSufsS
	 DM0p5y01T/zQmjLDdvi8Y/6e6nzE2li5jq/sdaGYAGnTwbewa+QmX9nLnzXmUhfck2M3U
	 frJHy3SAlt6+c/FN8F3t4ONO6UJGfDEKlu4komrMzimG3oBofvRr5ngMd6d47Svth7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
	b=FPJIgUfmC5QNk7xcAS1GiIhvUr/CSJAbfgVD6QOUZ4adKI0BCKH4q7kjRLPMBBlJ9Juj
	 K78/iGKNr39jAmcRlGM6i8wtkp4pU/cK2XP9OaEGmdEKt1/LZgy+TFQCwebaUiW9lkZ8W
	 lEU4d/tWT3epiBVvHqWVljYZGdxWv44NjGgFvrjbOU6kqJsbW2fIggeN9y27wFYLN3oGb
	 LNQpuvPVkkl2fJE3R7TyQ2cb4toFBy7ACwzDgJygnuDyNvrGwKSwgtagf7OO8Vq3+n/pP
	 PmRPg1xW2M6vnYlpMfjwrmkNupYDDdCGhNu1MgxqYaash98tlNlKhS+TjiGdu0PlPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=konsulko.com;
	spf=pass smtp.mailfrom=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lFvkiVqM;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83D2606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=konsulko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lFvkiVqM
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71bf012f440so855042eaf.0
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 13:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797368949; x=1797973749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
        b=lFvkiVqMwPPeEieTXPybNPqLReeib2DAXJod5/kkBtzq3wL27P0VDZomCJRPTcFNxX
         uA6XShkKUq5UtrZd81iXA14UNdjMq2s547wJFUI9pDY/7Tqh9OBnIiAEqN1p8I5bfYO8
         XCHig7WIu+QNeWPR8RSWqlqqwjIEt6lcXCS6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368949; x=1797973749;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
        b=XkI0q9TSiUvFhun95aH+LQ/K+01yX61Vd+G5t0doj0W8f44/rtZ/Ox71yobOLScgbL
         SINhadJ09qtsQQkeO2yyWZmLPAq8LcaPcHIttHBre6ipl3xyrFiqVcLVFAj38MTsCgC9
         b1io27bnRRvZadS7iuUsRK6K9TOIm79LFMPIEuEMZig1sd9+dgsN4VnJCXXhfWbSfvi6
         cbpNy+QYxE0dYaD/zrblHg18JfPwDkEEPUOXDrbu/DXomXTjtSkD+NBXbosJNu2NG/zx
         01SFncVBgVIGgab4JvMPXEFhPenuG98VNaw1yDrqrMqI4Km6COt1mM52z1oIssUm0Ij6
         0Q2g==
X-Forwarded-Encrypted: i=1; AL+hErGiBbGx2KGrEWjkQaTEieFSbVGKEApW3a2vR5DZknrv+W1KS5mFc1kV8ilOVst7bmKLb8EoRFEOVNzJfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwL6kBNhD4eEusTwH4LEOTuAo9M57QpESizU2d5VYQpf/5IwPz
	5JB5bbTyn7l0WGp68xsgoqnQQ9Rg6kMtXVOWzO0wwwbfP7GfqMQzf/8rRbUb9kd5o1I=
X-Gm-Gg: AZFdTZfTpJVAUtRcb8MiIXU10kkD+Wg9GDb9ZXfBU1AeuWsh0+sNPvwBIUMaONOMWf6
	Isek64p4hulQpU8GRtbNieDVPLHXbWLrcO/8aVrM1joVm9JRTXtf4mEuD7xAMciF+aHfTHGu3tj
	RPbRl42Hdy16/IzYNZwo5tnGHNz5hcUk7c8iI6hktqaZ2HqlnQrjWIooXVTnl0NkynpN6TVKX+K
	W3UNdLUsDvmHMfNcDqadRd1kkmgSyqiQ7wubUEzNKyA00E5jH35UzJjLBDRnOAuUlrHkaspbZL7
	TLfLwcFIxR5GcNDoO9wOZdoxZlY/L9HIuM5TgYHD5j8TieCeNbX1a0lB2NBAtfjBF7QKKLW2tDn
	I1ZR4OGkFqG4A5Do7QhoKKHBKs5iXNLAZareqItjuzggJiktbTDumlYZqQccR/MbrlO5srm2nR2
	RPRwoLP+9X3hrCMys5TACh+Hsz5X/vKpLKUJY+EUM07XX5XBh4OI8vdoI8IEikaDm/IdGQJsPSG
	QX8XlVdtH8rEZloHTEmFg/AqhOrIY3WToluguEEHx8Dj4u/7ETXkhiCX9d4ZgEie03xu+yB5Zb9
	/0zrwSdWqkycwpsJZo+m4qj1qNXDMBVsF+fCbyceYVifjYtS2NFRYVlzkAtvMj3Dww5EPN/qqvI
	cY0ZFrfECm/jELp/0zVP+6L1fzYf/jhrvaE1Kjv52kj9EJxeVMKz8Cyci6ArQh5GSlMUl4WkCnC
	lewYZHOEru44v9OukrIGruJF24bDjwSA==
X-Received: by 2002:a05:6820:c2d1:20b0:71d:f9da:c1fc with SMTP id 006d021491bc7-71f69c4db13mr290139eaf.70.1797368948786;
        Tue, 15 Dec 2026 13:09:08 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:09:08 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 Joao Marcos Costa <joaomarcos.costa@bootlin.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, linux-btrfs@vger.kernel.org
In-Reply-To: <20261125124259.95636-1-pepe.schlehofer@gmail.com>
References: <20261125124259.95636-1-pepe.schlehofer@gmail.com>
Subject: Re: [PATCH 0/6] Avoid 64-bit divisions that need __udivdi3() or
 __umoddi3()
Message-Id: <179736894760.528351.1274559488164218322.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:07 -0600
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
X-Mailer: b4 0.14.0

On Wed, 25 Nov 2026 13:42:53 +0100, Josef Schlehofer wrote:

> U-Boot's private libgcc does not provide __udivdi3() and __umoddi3().
> v3 of the mpc85xx LTO series links mpc85xx LTO builds with it and added
> both routines [1]. Christophe Leroy asked why the callers do not avoid
> '/' and '%' on 64-bit operands instead, and Tom Rini asked to update
> the common code [2].
> 
> Patches 1-4 avoid the divisions that make the mpc85xx LTO builds call
> __udivdi3() or __umoddi3(), in btrfs, squashfs, mmc_berase() and
> get_win_cnt() of the mpc8xxx PAMU code. They do not depend on each
> other. Patch 5 removes fs/btrfs/dev.c, which nothing uses and which
> holds another 64-bit modulo. Patch 6 converts the remaining divisions
> in btrfs. U-Boot never runs them, but builds without LTO still link the
> ones in the RAID5/6 code. My reply in that thread announced these
> conversions for v4 of the LTO series. They are sent on their own
> instead.
> 
> [...]

Applied to u-boot/next, thanks!

[1/6] fs: btrfs: Avoid a 64-bit modulo in __btrfs_devread()
      commit: 685558ae3d865767e31b3184f1e3c53485f7a256
[2/6] fs/squashfs: Avoid 64-bit divisions
      commit: 1a17283d8cba0accfa570a37e1cdbff1ca538d2b
[3/6] mmc: Use div_u64() in mmc_berase()
      commit: f0c659f93b9b5dfa126cf54546ef00d24d41f706
[4/6] powerpc: mpc8xxx: Avoid a 64-bit division in get_win_cnt()
      commit: 424425943d5a4c97052b5fa6d97c0b85e35c9f90
[5/6] fs: btrfs: Remove the unused dev.c
      commit: f895b3376aaefa6098e87bb9f313d608430dc5c3
[6/6] fs: btrfs: Avoid the remaining 64-bit divisions
      commit: a34893a9956bec27e1166e7129047ccf93d291f2
-- 
Tom


