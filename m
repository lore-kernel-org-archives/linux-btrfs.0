Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390151;
	b=Gu2lESJLfKyWKTz/4YO9QMhHInNWAHPgrZ0V01ndW9Erk696EsaPCjAJe6FHR0Vu1HPU
	 f93HUSUJtJAM/IEstWARO2xK8pkxaFk8+sDZ/WSHb0Tsn5nDiFuHjQ+jFK5ygG8FqBjmz
	 omUEMt9+dg+W1DoOtlWZyDR/Be+roV7+m42nme3445wpgkuxNw6WjHVte60AQhQb2Y9jz
	 nilxF9pOhGDaQxW3ZM10wDtymTJdjCLacK6vTo39srDeGeYm81RHwqyzovMMEsDQZsymu
	 XTDGKsCcAI0a/o7XHZSTJvyO0a9rq4j/V88ktprvOVKQ8GY6v9C+ae7pT/cw/Uf0NRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jGtbRaQmsaEeZU251xNDZf60pmg3zAvwhSjIX3NqcxA=;
	b=WMY+8ghGHAf/a7xWYKv0yaAshzgaS5LU5nqJPNJ2po9kDFhdYYMaAktOF3mZwjX6MKTS
	 Ra4/+2DNtq+LBwFQ5oMae5lysbPopVjILNxATaPlkzYuNHujdGStflLmW5aO1OCWZN1jz
	 BO4zj8fomGF6O3HibeRBJKUZS+nEKR551QNPjdNl0Cv1ZMXXFpahzu+wMqw8yF4N6wMl4
	 43kdsY2z+FD5JzWPemseREEgCLxcFtZETlWPC4VWcEYC+0lVa0Mjn560ZQfoEJ/QA3QPr
	 2TaUuB3oIE8wFmaWTw7TaBb9pN6+Q6nXEQZZ/OlnnJTZHljBzrlvkdEulWZMFBpNpNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbzsnMFt;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0F1606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbzsnMFt
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59da68672dso726161766b.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390149; x=1798994949; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jGtbRaQmsaEeZU251xNDZf60pmg3zAvwhSjIX3NqcxA=;
        b=FbzsnMFtztiDjkCfLH8qsp+ScroOgbow7F6pdjPGOA1+CMw9ATsc8/3qUnomdotQlG
         p0YkAaFkt+7dNjM3xq14P2ABhAZ6FENZjvw8Wf2ZNapEkYlez8/Trzd6f1lhR3bCk0sR
         qBhfWhMn69zcXt2k7dwkdujrGn//kky1EjV/75FTmHZLZpHDDVz1d3LMC9IN3Eho0K3A
         7i1JNSdlyy0ZRe9VZD2Zullg7cdnIBLoExIDG+znNsu8G9+qDDjf66m7MkdIGFBmBXKP
         u6EBYy7Fxc5RljuJh4H1uPKLqEZO1+Q7EwYcB7OR2M1DDkV1fqV5bsvb1X6VsFaaSZ6O
         joOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390149; x=1798994949;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGtbRaQmsaEeZU251xNDZf60pmg3zAvwhSjIX3NqcxA=;
        b=TtGwv3CxKmHDbbcDD6lpvBrYkoyPXcdCZpXLLINqXh9Kb/VxXC500FkofhqGGKriUD
         cwlUsoOgyzLaKPb6rX5mZIn+GWJ1VMMXEZLnWThMGe6dkxCecYOmX3QdBqwKqrVcCcP1
         7Pb45+SbNZkyGOXI9H7EgW0C9K2UNIr6Xeg9f3s/4ohbhmNlI8BfxgmPMBAZ4q5os4iL
         Nr2LC0QK3Krg2KLXINZT2r0PUh9IP0T/ul2nj8p+Q9sIWZvg/fx6B8k/P8jRTDGQ2JMP
         KLZy5G4TOJneO2HlE/v33Af7buieX8nwR50NJp2kQOjEi9rl9EL6D0BwQNuyvZzdv4gn
         4Hnw==
X-Forwarded-Encrypted: i=1; AL+hErE8FNl+10/XlnTD+WsRMYEOwuMX0xmIR5s620Y5vUp8X2X0aYz0YyiS+KF6qhOaSJ7SX0+qyBkK0i/liQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5ntxDpO2Dw6KuNVVli336y6xwBk53JaoI6qzJ6bfA3i8CGaR7
	gski15RBCwZRTuQTzqlVrbccElJP504g1In9I/Eac8+rhIjxVs4kZiSg
X-Gm-Gg: AZFdTZcJgfYvU43xCiOETXXQKCCsQcUcQUp6TJfO+S2a+VXTISDRw7XEhh1Rq+vfYX3
	zfSccukuWMmicAE02Ia9SJMeGGi80iFjPew5FGxS2hadfnBbAnoUe02VJHCsVxrIB03jGa5u4BL
	ydSdOGgElfIHLBS4/ixU7SlhfPtmNv4ptLGd9RxIu30mYbye5ErxAN+kaABwGjiXQOunqQRvSg1
	Bwm7fmZFs0074y6L58FtNKOYtJN5Et2Rfvj0KJgL5mVOVdpYyWw3F5WnKtLEtG5aQLEAiov4Orj
	ymPxXW8BtzDKKKw72PmYkVhSn4mFOzJfW1esZLJt2W+MxMMS6FMfD3627GRzj2gPZxdOvq//TDW
	ZjitYFyZqHOI/NaNsW6tvlAUXM9ff6zvu6b6nD7CXts004kWNhYT1m2NFscRiyfq7ijFs+MC3Ei
	r2miSMh8jYrM107SUjysRubGyw357lO9b5XusGS4VzAdb7mnLvE7hI8sg2UirPho7jHf7cOBgB0
	Hlim4AGsDLaOP0Q10Atu37oxzmUpeMEU6Tduks16LmLz5JzeGq36ZK1/x+8R1C5RjmvfMZ2Ejza
	oDe/irkylZCOcmS8J3blGBCngsDX5g/1wtwcIWkiJ3zQNYjfVzWuCoT3A3Q=
X-Received: by 2002:a17:907:86a1:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c59ea7f87a7mr1131387766b.15.1798390148852;
        Sun, 27 Dec 2026 08:49:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:49:06 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:43 +0100
Subject: [PATCH v4 4/7] btrfs: scrub: fix frozen block group leak when
 dev-replace fails to commit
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
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-4-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390133; l=1196;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=zjSdPxmAozPud1Zk5fzB83WCThXPW5rlRvvqkh31oHg=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBbFkbDL3QCe7mGFtrqcG58bppnX9GV1Fm0WzI/SVtgQvPTK2taDJe+rA59zqrtBbBghUHwsq3i
 tnHYV6y03Ugg=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

scrub_enumerate_chunks() freezes each block group, so that its chunk map
stays while the block group is copied. If finish_extent_writes_for_zoned()
fails, the error path does not unfreeze the block group. If the block
group is removed later, its chunk map stays in the mapping tree.

Unfreeze the block group in this error path too.

This comes from reading the code. The step normally fails only after a
transaction abort, so no effect in normal use is known.

Fixes: de17addce7a2 ("btrfs: zoned: implement copying for zoned device-replace")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index e19e2b307800..2ac999274c80 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2899,6 +2899,7 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 			ret = finish_extent_writes_for_zoned(root, cache);
 			if (ret) {
 				btrfs_dec_block_group_ro(cache);
+				btrfs_unfreeze_block_group(cache);
 				scrub_pause_off(fs_info);
 				btrfs_put_block_group(cache);
 				break;

-- 
2.53.0

