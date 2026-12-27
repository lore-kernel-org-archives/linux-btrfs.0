Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390141;
	b=Wy7ERdYVtxRiLgXl1MZNS+XAmNaSLEHXRCU94FBegHCoIuA+Asd6pZYEFEfzloyo5tti
	 gInyOKftGBDJ+RvHzDT65pzgoemafklSz2s2lDc5npN816+wqjHKEkpLQboy4Igx4/4+O
	 1OwLAbK82ToNaiX3RqioedGXXTN4u3WTJFcdAnXRsp5qBfZeohHdOau9ulE4Sl9IO9odR
	 A26C4y6m9lAhUByoLa+YKwIcgVzAEBhqXU7xNOVaUddAwwv/XGUcliV7qnuEXkciuAD06
	 JkPZeE1z27UPCrjsj459r23dEekecK4AavJiAgV0dbJ9Z0+2Tk4AlD1V8fAOsLpMtTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8xavnu2zSZKUjfdYRbW/wiAt4xV37sKhwOjOOISsGgY=;
	b=ldXOdqonZRcG0HVUDWlauzjth6o31WyTPa2CqNhmL3BYMj6lifS4tp2xVcwn1SWcZMYn
	 0BwyxYqocAmgEzL3xAxVM81JOBPvOJ2/8k4tbLShlVb4Q8UkIa84UpbrahyxkjyKVwAzh
	 7ViiLmgrrk6q1L441AobZjf0p3bzBvFAt68mBMocu1noCdEFFERWJ6xCQscNPedduUOil
	 EtT/S2ZpMPF2omp0tBgBhGot43d6WqCP3dtJyROMd2B5xVcN6/RCl9VTgOZveogULn3TY
	 xsTZaS+Vfr+3wImXTWyW7rLxFgemyzhJQY7zP7qO19OAJ4seFPgXi7A8nBx/Pyqjr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHWRZ5lC;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEB3606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHWRZ5lC
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso533349866b.2
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390139; x=1798994939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8xavnu2zSZKUjfdYRbW/wiAt4xV37sKhwOjOOISsGgY=;
        b=tHWRZ5lCeZ9qzImgsmrJWAx/QIzvHVJe1IczxXQoHUFE4smAr57SrclRtu26ew2vQ/
         QHWefPGvn4L/bLf6w4cOEOrcw5Ztx+HUGSENyUjD0Vr3HA28VSjw8RxUZXsMxYNIXogf
         iMrPIpgyh9zNnN4ZJ2uLrVHZ4oqpO8lJ7ZdxIiB1uhQEl2jsSuYvSh9Kc6C35ZJ1fbXz
         joT+IhfWDmRY00i18kVk4bcGH12pono7fLTA/awuOoWpVdR0P/t0yAGkKUTATeNJVBa9
         WO9HgSLpLog+vZBsKbdsu+xggr7XymWcmjn2kqNtyAof+206erJElW/knjftvU9kv5xB
         n7mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390139; x=1798994939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xavnu2zSZKUjfdYRbW/wiAt4xV37sKhwOjOOISsGgY=;
        b=FHGN12XKH/7DRa9dOeUKHcRdMvg5FMgCyzhsO/EQd1ve0kN+YYlaCAXcdR4wzhBPQu
         Qy2EdozPJNKgMWf8jqcKTNDaje3h/9HIGul8Ursqe8NlU611+edJdUHw+mHq91q/z0zR
         F2K4XfQ9jUhDAPJlIX6LrAw0puB5hqXKC/Z+bM9bJMuYv94W7DBRKvmbWePOACLk/Lwi
         I0aeKPWdZPkDcZqjV6TmJK/7++/3xD3V7AfXXJo/fBrNaKesqVYPR8KhscMOyNwg3hLg
         znJMnp35i+Idkk7ZI7BPdl7olE0mS3gNtdKK1icNcOqoEgZ+gC4oTF8RDYDpZTKBorUr
         bsqw==
X-Forwarded-Encrypted: i=1; AL+hErF4z25q/uTOYFYtvRcbnQWm5ufEOoR4V1ln8/6KD4S+40t0F0plDkpdVDIP5921F0bO0fYStiWbA04Xww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRCMQu+pJUMmD8UEDGVPEG3ClIzAQd8axxGDvADQmXdQZ6c4N2
	o+KTap4X2DMauyYm/wMT1PaahNVdg6fxpK3miXJYxS1Mfffn6dlqEPDz
X-Gm-Gg: AZFdTZcN+Cquzi0JztRNb+heDEIt1wXoXxiNjXqxG0ghRqJRRNNeQLUn4rj2I3oKIao
	sxN97Anm0v8N6T0TbQadqycUUBlukykgj61FOhzjo7NiyUxxZrFD/CeP7Y0gvQN7ygJq+XjRPpL
	ssVeb3vLItjDRPekzgyZf8KWb+kKq55SxgovOL+SS5ab9nhVuJu6AGm+TpACh1DTCXwBauSK0x1
	kb1sWYFAyJIbtEQtPMGd7tiiUlzIvt8huwdnb5coVCRKjfDqd8GwbNCJ3btX7/IrRXoxa5GqKO3
	u1XxYXA63Bb61+bQMIQOePn3WuDVVPMzYrFp4+v8NbEr/9oN6pEzn3mODGJ6QXa0wfCZgCbVVUY
	UUro/IEI8Cw4RIHnVv7ZM5iaXtxsNcunHqGv0LE/uEJ8LClkU2nX2T9h812iTtTqh8KhJGnwq+N
	E+9w4VFkHJNt9K6yj3PDVrAkRJHvk4U3LoyPy6L1oVgRxcJweeV8cEv4y1a1HQbwntxrc2lDCcL
	q9qtK0urGwXO93vQXVbWa6vKDqdFzldgrjP5EBIaXokkUCKuspu+EuAsst6M+rDrVqEiBrPSM9w
	SAmmECS6RSwOcu+Eeg2orvwceE4wUyjGDG8NRCgDpoLKaYN9a6C7J6lzOuunBV623SgTkzPfyMR
	YT/jm
X-Received: by 2002:a17:907:da4:b0:c59:bdf2:c5d3 with SMTP id a640c23a62f3a-c59ea94435fmr988104566b.43.1798390138887;
        Sun, 27 Dec 2026 08:48:58 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:48:56 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:40 +0100
Subject: [PATCH v4 1/7] btrfs: fix full stripe length of the first new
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
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-1-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390133; l=1829;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=YbBWzTNgMDedBSgUCqe/ktctcJxV9BS0ZJPrW6a9Duk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QPsQvGG6dnbmi1rX12f/HhWCnYhxeGGI/xXnXcszSqWhsMxTOuQW0dFhwC+bRAF0Xp9SnUwDLEB
 zDB7ololMOQk=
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
full stripes. A later patch also uses it to find the extents of a full
stripe, and would skip sectors which dev-replace has to copy.

Do not check the bit. The only caller runs once for each block group, and
the chunk map is already there.

Setting the bit earlier is not safe. The removal of the last old RAID56
block group could clear it again, before the new block group is in the list
that clear_incompat_bg_bits() checks.

Fixes: b036f47996c5 ("btrfs: quit early if the fs has no RAID56 support for raid56 related checks")
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
Reviewed-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/volumes.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f5800..e9ca048c3986 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6618,9 +6618,6 @@ unsigned long btrfs_full_stripe_len(struct btrfs_fs_info *fs_info,
 	struct btrfs_chunk_map *map;
 	unsigned long len = fs_info->sectorsize;
 
-	if (!btrfs_fs_incompat(fs_info, RAID56))
-		return len;
-
 	map = btrfs_get_chunk_map(fs_info, logical, len);
 
 	if (!WARN_ON(IS_ERR(map))) {

-- 
2.53.0

