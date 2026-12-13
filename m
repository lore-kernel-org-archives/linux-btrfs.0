Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197166;
	b=natvDKQOpW07MHV4YfBXo/b0HeSK++hwNy2zmDPgUTm4h31YBLakIbgan3XiJhY1BBAN
	 aQytPgMAWluhvt4uKO4xcMs/pS6u5ByhgtkFR7cvriHtNYCze6U/pn8Mdzn4LaGruYFHu
	 ffKaY2kGm7JlsmlOHoUSUB9yUYB+xMmsg29rR5kVdhmc/pv/jbOXTIM7HUukGsdT0EbKF
	 OjT9En9jx1Frx+AxkM+CNozdARN7DggwZA1JeDEvurhFX3iO0ae1Ifgn21hqdN0kUMDRM
	 HIc1rEIQMRzJUt4n8K2BkKAgeGSn3V9P1e7pCF8lb/tXuhRXOKhoT04pErDo37zfzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
	b=rtimMNvE6+JyIWWsSgSPkKAsSQOAlotDx4MneDWd7IG3qH2h1uqwF1e8jFXngTBeNtzE
	 xC1ox3EzpvA1nlTYGufzqnXaQgq1BZ9ko9y4GzWUhzxpvMWOm0FKc3ttXA4jp97mkof0M
	 cytLO/qB9wDOH/JkKYLMzLdyU1CRmRWcUjEusw0gysNKqeABH3BSDJWvrsdDQGJk8TVtG
	 b78jfiSaKl6W2dvJTwK6LmC73kPtEqSihxBLuI2y7Gpm2AuohQ+Va5jQbMJb/DiNuS9ue
	 iwNvtrSVTi6Rl2UWI9GgOlKOMAiyMU4LbET5Phst/T2JssHyAvLCSMWG6PZBQhhicTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPPjKy8w;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89083606A31D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 21:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89083606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPPjKy8w
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b532103594so7757161fa.3
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 13:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197164; x=1797801964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
        b=TPPjKy8wIvWWPIdDMS/MY2fTEQrEewHZ0S0bVBKUeT6umi1EbjICY0XgoFCndGBJYK
         g25MaIM7Vbivm2X8iUAVazuXIBgaJ7ZPnmrYLG4zJGThY98bfiY27ZKp9gIyuJSXLPPA
         8q7cIIfew8uku89AczFFYdBrj+qJ7oHcqAW1Lo4zHXzIkix5RHiu/qHe/VOd+GHoXRZk
         t+nzUIz/t1bYGJgzW7Nf8Ea23oyQtcG21o1wxaxE+l7gN7cV/IM7c0mWM5agtX94SE3K
         CP+jnLM3Z8KRaNbTQin12jd46vNNuHfL9TqO2DttU6MHqwdC5chQJvTkdi/Z6kjIwu8L
         e6EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197164; x=1797801964;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
        b=QUaezy247wMWU6x6D+09/hVTfoLyywO/lO4cHSsPntG5E8TUcFuIVyaxM/lrWHg+F7
         /UUIzKMWAX2tSjJvKgPiEGemsBk0v5raP/FQcu6bUSlidNgMAHPKF4H6gfjJD2Hs54OU
         I7gCkgP25yUCfxP13NNnjIPxd6qacIPbcJJ0FNcv8Ea7xn2ZhBlOLdUSxC2ETV8OPDNn
         6/yrvcM43oj+IAGsfterK22al6DYQtALRdaN79cj5oQbLUIBo3HR8+SM1Cp/XtcXr+Uv
         QQbdqJ4eW48eueOIobJRDrQRepnAYXwp4Rvdr+ZcY4lCYx9n85L/TfhghShq0WqkxQWe
         biaA==
X-Forwarded-Encrypted: i=1; AL+hErGVdCp0V5TtdpvwtqZ6VU1VdpabRG/UqUnUiEad6/plNeYVu1egg2+bvv8ipYh49pGU4VhH66BBFwP9Ow==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoJ0fB0ibH8TMQshq60Dg/ZjKqMahJwCGG+CL1CAzuzRtoFPxx
	9LXV+xx3TULiIaCCjrkK8v4LJe7xyPz6vRKSVTXR0Lp1E7YHlpBFWjC0
X-Gm-Gg: AZFdTZfoWHsz4tBwn4W9fk5oCnDsKx0z/XQXTOElcrzqcRo3/XRlx2PixIyErgbkX/Z
	O2McZPchVPFJKDAFHp225KAnsYznDvnZ3dcHuZQRWxbcuHA7/Tsw7JdTxfcktJaaqahpoANr4yO
	o64NA45KvoCvO6j8aXGnG4qnk+w3MXZXNnr6eACyRPF7tDJBj7VvQQ2b6aq+WF/jlqE7Ofx0taM
	T9xsW653YqDfBh7kxhdtGPLKPYrJO7FaDDYz8IdlGeXKcEI4W5Qf5WrBZJ5DF7ivz0r8K4o4D1R
	4OXD6sOzuw6DKSxZv4J+PkS129JQXxFGGXad6rX16Iq+9rzf2H030FL0hZ3rBtCV6bMFknQjK1f
	G8Uj9mJThNPvF/c5Y3TosJ+XL3yRpWbvdnhhUvmDcRAS6CmpbkWgnU2WocPyhrcEr0hhCUr+Fa6
	wNOK4J2dIK97Je9zoS+VOhCkCQg+Y8vXTZYFpKgsQwUlm2C+qy/5xuSeG2xN2d0/667UBGUByKI
	dtKkkNXOxElvCD0iDnTB5O3Qf6IHm+CwejvIOsA/ju0dlMmSk9zcNgCtxm1/yJPmp3xkhNtwsLB
	OuHl2/aidWHsyyE7jECQqlxDlR3CD32zwwC08HXQAGNLKx7SIXDc13AA5/h8Mr1+j1SuBeQWCEO
	ovReBmetErtN4WD33zN9/vswG8H77yEPxeqPRcEfSKlM66KZmNSR62j0FJOpatXlwHA==
X-Received: by 2002:a05:6512:128b:b0:5c3:7f98:6db8 with SMTP id 2adb3069b0e04-5c5189db573mr919165e87.66.1797197163417;
        Sun, 13 Dec 2026 13:26:03 -0800 (PST)
Received: from BlackArch ([81.198.238.206])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd328dsm859589e87.63.2026.12.13.13.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:26:02 -0800 (PST)
From: davispuh@gmail.com
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
Date: Sun, 13 Dec 2026 23:25:45 +0200
Message-ID: <20261213212553.43715-1-davispuh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Fri, 11 Dec 2026 09:31, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> Now, there's one subtle reason why we might accept more than 255
> characters: Windows.
> 
> Apparently windows also has a 255 character limit, but when they did
> their (completely broken garbage) UCS-2 thing, they made it be 255
> UCS-2 characters.
>
> That's not the same thing as 255 full unicode characters, but if you
> translate it to a sane format (ie UTF-8), it can become 765 bytes.
>
> Put another way: I think we at the VFS layer should limit path
> components to that. And because 765 bytes is such an odd limit, let's
> just make it be 1kB with the terminating zero byte.

Yes, please don't enforce filename limit smaller than 765 bytes.
My use case is that I have a lot of Unicode filenames/paths on NTFS
filesystem and I haven't been able to copy them to BTRFS filesystem due
to `BTRFS_NAME_LEN`. This is why I have been planning on submitting a
patch to increase it but never got to actually doing it...
I don't remember if there also were issues with path length limit.

PS. This is only reason why I still have this NTFS filesystem and I
would rather copy files and delete it.

Best regards,
Dāvis Mosāns

