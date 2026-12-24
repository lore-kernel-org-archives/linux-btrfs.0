Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119211;
	b=Jg0jMOiLHQqxDlev7HbbIat8zvVhVfvH09415PfAZrW/14xfP6w+rxPDM5HalM7J3KI7
	 3EGTyAAZcsXZZzLGIf2QZkL/Q79XicmBhmaxHNl97RQknBS6gk+I7NkO9bYZeTN5b6hjY
	 fbxJ9pePAPmQthVTqla9x/0s72Z+0zbrTIbzb6i+14fDy1W1M7r6a5mYgy/Sg6CCg3ymQ
	 tKbxiXIi4zyOnVbSCBkNkgttVe5UtVdmyI9ByHt3VhOEz78JXPAyvj9337bzYReYtVg64
	 /mAKx3VPSUyG6RxOV+TP3wG2WrcE9gf1c4Qv3tb2lpAHj1zXkVQA16YL97fU4BgIkyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PDAHb+kYO1qkhv7kvy71aMtfdfqPagZiciPSJrqgzbw=;
	b=ipDIaAERyBKw9oIODu/zKhynOfRVqtAozdLJQJ3+ZP6SVSidcWszpB+HSzSmNGl+6l9L
	 w2oc7NNFd5Tt5H48kO8XJRfQqocgyvlFTyIdn8olm+uA2wYCgxQbsimzVrnrmv+fQVYkx
	 /WHDzE3lgT0REqynJaO1d796/l65E1dNz0V4Pejgl1LUzTnw0VPtnVriDF6JG958DZo0f
	 EKuNkMFBoEElLeJHKt4X6uqBLXVg4v+uxXsi4Jl/r0MnrOQAUqC2pT3ubD/3/DdPdT30Q
	 Y/0AxRK4h09Ne3j+Esl+fjbSivl37f1/4W8ocF5InDTTw0QMEgnWMqMCT9yX8NpCpgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=somZ+z20;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC424606A320
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC424606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=somZ+z20
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566eb60272so452527766b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119209; x=1798724009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PDAHb+kYO1qkhv7kvy71aMtfdfqPagZiciPSJrqgzbw=;
        b=somZ+z20Qn8uWxlUWijRdO71gh8Bm3COxwGk/5wWHPVa/2rgrSPC29yE4fgPFIlQLN
         Q+zIsuEqpPetzHkhLMEV5eDhBBwLuUF+0wtTTmSKepAva/Sf84FDpnofGuTTknPZ4Rto
         i0//dhkLbkZLrv99bOlWbIaxSumo/Y1HJAnnKPp8ema61JFOSshkPFqyf/isLof2nKc4
         uadV4079J/bFoC96Ml+bEn8AyB2EylLqINLAygKKQnabiO2V0pB3yqKEy3SnNkc7oipp
         pVftjBQeNgQ5eV/lngBPkbnTEpR84jExd8UpXYrNiFWlO/2ifY7TLDD7phcJKbbTKOiR
         ZP6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119209; x=1798724009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDAHb+kYO1qkhv7kvy71aMtfdfqPagZiciPSJrqgzbw=;
        b=Jj++udsaNgls9S2ZMgGk8ORsJWxMEA3cwVU2NjqbYcuKzM/qvmicEzqFTmtu6Z59gc
         +028g8ZBG+RgqbBQqfhAkSQqhpBYBEcgWyoAf2JUifcJppvG4KThl3k0m/Wn/DuD1piR
         k8eRCKvHhY1brbjSx9ZItyRkrI2EMSgMov8a3c+xRfqbUgzAVbQ0X4VIPnvu2gOW4z3o
         eOPrPWev7f8iKp+IU9WQk+hRoqoOzazWRy3xlJd+XrWSBlPYTXL9darUJ+ssBf5iv2Fr
         rKaM+fYX7vuVcrv1qDJkjZ8AQAVesgqfpdBzFB4Mlk/tARAYe+LOBaXQvwiWDIQwMCco
         OAPw==
X-Forwarded-Encrypted: i=1; AL+hErFWzn7l+KgCtCgJIVFegjPdW918tnthU/DLaMJsn7Uk/neDjG3WzeSo3LKGNJJ0SVKmucO0QiYuaVT4jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTsMs36b64uzPQQZ2hNMX6UjNEckSFNmUzAmmByfTX+Hrm/hzD
	6ICRRKR6y3U8H8lwzUVnRNJcu/GLYua4EugUC2PXjy7UniD0iRAIVR91
X-Gm-Gg: AZFdTZcXQseuDdum/7Ks7qbPG86E9yJFQ8G9pPoHnU/D4eshsDadpe7bbv5P4nhTB2F
	Yj9n2akjN21z6WsmRs6kDazgmtjxTaQ0WdHUfh1NVKQVdcIxvEcAqH1CpUb9AmIxtRoINbnTfwL
	jifnFCkGrcYoPmqHdPgtoEAU2jhOo90/0PweyZhqVGUgEWhs4la5s/FTxM+KRt4x3ulQlWkSzku
	vfTCm5TeoZiMA0hCjPR/U+gtB6F9IVmXddts67OC5zH1Dye3bM/MI+7xU/tqOvnxdFiG3JOp/Sw
	hXsxvWETD3Expgh9C7HSz5S9vplnim47/rWSs3JBLsT1pUMYpJP7ccpltBLqUWkv33Aer4YSl1f
	zU0pODaPPjLhtWTrIRAu5/1cbiWpiEMP+ocE6/jbGpdmS0eWSD+HifKS1rOxMpOn4mgqGJgdOe7
	+BUoZ0oibPrLscoFbzMjvOkneckSPneIe+X085HooVFllUZI1BGd8rBX2237RrcQEuGr1w6/EEI
	3WUfF8FWyNEjDEHGb03wqHiPPYuz75tX37z20kv79YunFGBMUSZBhZzpKuetCydrEkD6Oko296P
	xATUAdvfPV3MYGMACH++gJR7rVUmNLObJWT6f0le+jwewjKplYYGQyVV3Nk=
X-Received: by 2002:a17:906:478f:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c59ea7d3b6dmr661125666b.16.1798119209157;
        Thu, 24 Dec 2026 05:33:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm442500566b.31.2026.12.24.05.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:33:28 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:33:21 +0100
Subject: [PATCH v3 4/5] btrfs: fix full stripe length of the first new
 raid56 block group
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
Message-Id: <20261224-btrfs-raid56-replace-parity-v3-4-0eb557702f85@gmail.com>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119200; l=1791;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=Y7ng/2/3DOu7L1009QALfRCr/lJYdASkKGbwFRuN/mw=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHOUrIgOK1y2zAQ8sFgHf2mqOuCQ/347DxCrNp1v1fn6YMWpoqSJczbVCR3JQu5d4Lsm51NB8BG
 rxXPQV3+jsww=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

The first RAID56 block group of a filesystem gets a wrong full_stripe_len,
for example when a balance converts the data to RAID5. The value stays
wrong until the next mount.

create_chunk() sets the RAID56 incompat bit after it makes the block group.
But btrfs_full_stripe_len() returns the sector size if the bit is not set:

  create_chunk()
  |-btrfs_make_block_group()
  | \-btrfs_create_block_group()
  |   \-btrfs_full_stripe_len()
  |     No RAID56 bit yet, returns the sector size.
  |
  \-check_raid56_incompat_flag()
    Sets the RAID56 bit.

So far only the allocator uses full_stripe_len, to align allocations to
full stripes. The next patch also uses it to find the extents of a full
stripe, and would skip sectors which dev-replace has to copy.

Do not check the bit. The only caller runs once for each block group, and
the chunk map is already there.

Setting the bit earlier is not safe. The removal of the last old RAID56
block group could clear it again, before the new block group is in the list
that clear_incompat_bg_bits() checks.

Fixes: b036f47996c5 ("btrfs: quit early if the fs has no RAID56 support for raid56 related checks")
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/volumes.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index b93fba0000c3..b66a6413d824 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6605,9 +6605,6 @@ unsigned long btrfs_full_stripe_len(struct btrfs_fs_info *fs_info,
 	struct btrfs_chunk_map *map;
 	unsigned long len = fs_info->sectorsize;
 
-	if (!btrfs_fs_incompat(fs_info, RAID56))
-		return len;
-
 	map = btrfs_get_chunk_map(fs_info, logical, len);
 
 	if (!WARN_ON(IS_ERR(map))) {

-- 
2.53.0

