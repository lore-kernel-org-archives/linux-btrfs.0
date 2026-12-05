Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462789;
	b=21+5oVoqeOyzPenTt7S2eGB/1ew5ouv6ZRbRTfGTWkCenGG+Np2Oza1VD0etB3iQ94lS
	 s+zw7Fs0sckgJ/Ztsw3GN4izp8HOCVqtQc73rZEP2Bno2nTAIfMD6R+fCkj1207rWfO1A
	 KOxLDznYWtW03EdOjlaG0euwCOAzK5LMiJUsUFdN8jAgwXpFxDaUMohrK2+y0qxbCjcdk
	 8rXfXHppVhW8bxXlF6klFqmgLRbZrrUMEKmqUXiRL7uc4wXsF5A+3nZLqF41qa36CUgCU
	 +Pi/qeEM/mAZGgKwNcmqvq8Wuoe4507j6XVkupvf3QJyvyKINmrbADc8s/NeS8vNt8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z/Tpx5bug3bYkTKuSFu1vWzV4BqRMz3+QwS3c6sAsmw=;
	b=Szil+CyFft+aH+AXH3NUR7J6/svnKcYWCBdQH35xX5UYLs7tUy6o5rwjVCI8Z4BGmAbM
	 pJES/VruzyEdt5lOikSW0SuEYVTbs7YRalU1/bGaxixT/mEnGeGVWOvC+49NgCfi8RY8x
	 5OPtEVIo4rTyXd55IR+ubs/hqQWIak/Jlf7Fpu3jtMDrD7KCHxSdVizoR1yN+QxVk5WZu
	 2lYUhNxrcUWTtdsG+dSifP2Jt5ATW+uMvIsUE7QM/5CgWHbNh7tgo49F/htHIyffYMfdQ
	 o/lf5eh6w4umajD2GqfKqLTbvlCnsWRUenauNrQwfenTyezxkxIPP/vclksn/qmty/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy3N7kcs;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D058E606A32F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 09:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D058E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy3N7kcs
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff20cf4f3so1399131fa.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462787; x=1797067587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/Tpx5bug3bYkTKuSFu1vWzV4BqRMz3+QwS3c6sAsmw=;
        b=Oy3N7kcs1V0IRTFtgdMUIdLj2O0fm1p1Bp+c1YDA1JaOYdatlpdwSciAhEoOdgAPSw
         KIrDdf+3/SFtK05DkXrz9M3wyySl1s0pCBegXxjbE+XlTJ0zz86+kiRoJiz1bfdX2atL
         CIBSbOFYmoj+8RCEjLC94oZrU/3c9WUneub2ukXxvwvYAd8Wmmi0zOIP/e9zAc02YX1q
         TE2rzhOXU3BQ+3ZEQo4r7nr6MUz9vj+7LBUUyzELm3o0l5F1jIQ2OlPbMg0LVM75/oEd
         ZtCAXKksnJGc92rN51SzeWZT2h47vFaM1nNqumjtSVYMHjNDIYvBNa6FQkAQJp4StCLC
         i4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462787; x=1797067587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/Tpx5bug3bYkTKuSFu1vWzV4BqRMz3+QwS3c6sAsmw=;
        b=k8ZGJsbqXpxQ+p+CD9qFIl5UdJ5w90q9KnH3BiBayAJoQFS9f9cwGEdTzd7m2GfV/5
         mCmBz9gzW3gY0PuBt26xqwnJDH61WGZyWscVquiNCDOZOvfRaJQx+ktZQTPztUiEDdDa
         QPzz6912YH7Px50Zc7kaAxd9JCv0bGeUUffI6s2H7BsviL41crSokWAUc+2SLGBa4sKG
         QB4E5y3AF8/qeAoFgJlDVvVbKtSFuyV6WGqaD7RNMTkF8z8zaMEjyRNIL3D3kZxEq8ZA
         +Hk7c+0QOfaCSdqSAEqeVIlq8/uOjTJ42MQ7oRU6YHNeVNtIyitK5sqDV6S9dMCIUcf9
         yXOw==
X-Gm-Message-State: AB4q+uGQ5Yk7MY3zB4agom/0/Y7zhIxY5Daw9jd20hsulgafaRUjqxpH
	CG007h4ZNAuM4bSw/h49X0qNqaE27DMATfhySiPlNvFshYxSA5YsGsIjpmDkrfmHjUo=
X-Gm-Gg: AZFdTZetkFY3PPq6+fuJt1BHXjmY3HlV95jWFEtSzA13+UhF7E0RW9vHwTpvBzdLWDG
	kCxkBElDnwUNQKY/1OHct7eJjbeBoJIInos6QCqKo38cZkH4LuA1cby0imrtSQMqLJa1hbVUbMO
	5I+Yx2xOuZoAAcGCJzPM2YvOVVQSxyhDRoxA+QBo/SMsctoX4jHQ8VcmJS9kGXXvkJSPnvo6XTj
	sqCNrKXf2fHSMRBp+EFUBLBiF7JZFaV440QClN5X610TzGKxB6iqRiizJKEjBJxZgCsM3F23FLb
	k+cS0y/weVsp0DYwC7WwLKk4nkDYU11PHXLLMTg1zpQoCQtzVcRqnXfj/UGjSK01BlFzT/zLgKv
	2DP9utf27V1BB4agFT2PeRQtzgZLzcDMYKwls1mO8VMip6dKwRk+urfDf4Ledv/JvADuIAtWE7D
	+1RlOZZkiYMO/jcKceuvI2EM/lBQkc0PIklQNJI1mTdFpzll4Fa2Zg7NYbq8eBA1EkdV1y3RP99
	e4U/lvngWkl9XRDKBNgsaNW/selTowncrxOHgcNe4tl5zn4PuqUNCwIuwSQEytemgxbEIC7pjkW
	wzas9K7Oj1ffQ8u3C5yOFdnS5qZssVj1HuYhGZfHRhjNPEV962Mv76EKcOH72klqrJ1iMkJpdzE
	LkKsiYLYtD2JqMJevvSkfg9r30uxat55uaLe4ido4Ntvq7y3lVjN5nKGKdpNvyTpMxY0AcGOndl
	acsDH0W4XR8t6mCgv5JFAS7HGFYrV9xCnVoYxPTkUxvgGNnfVZmqPodidje3AmDDhgLTo=
X-Received: by 2002:a05:6512:61a4:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c38ba42bd6mr719458e87.2.1796462786895;
        Sat, 05 Dec 2026 01:26:26 -0800 (PST)
Received: from DESKTOP-OSM01RO (82-181-175-194.bb.dnainternet.fi. [82.181.175.194])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a720a1sm1290303e87.34.2026.12.05.01.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:26:25 -0800 (PST)
From: Ijtihed Kilani <ijtihedk@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Chris Mason <mason@kernel.org>,
	Ijtihed Kilani <ijtihedk@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: skip block groups lacking requested copies without a caching wait
Date: Sat,  5 Dec 2026 11:26:21 +0200
Message-ID: <20261205092621.5000-1-ijtihedk@gmail.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

When find_free_extent() finds a block group without all the profile
bits it asks for, and it asks for extra copies that the block group
doesn't provide, it jumps to the loop label instead of skipping the
block group like it does for every other mismatch. The code at that
label waits for the block group to cache and jumps back to
have_block_group if ffe_ctl->cached is false and
ffe_ctl->retry_uncached is not set. That wait was added by
commit cd361199ff23 ("btrfs: wait on uncached block groups on every allocation loop").

ffe_ctl->cached is only updated at have_block_group, so at that point
it still describes the previous block group, and with the clustered
allocator retry_uncached was cleared when that block group was
released. If the previous block group wasn't cached yet, we wait for
the mismatched one and then allocate from it, for example a DUP or
RAID1 extent from a SINGLE block group, or, on a filesystem with the
MIXED_GROUPS flag but no mixed block groups, possibly from a block
group of another type, which
commit 2a28468e525f ("btrfs: extent-tree: Make sure we only allocate extents from block groups with the same type")
meant to prevent.

Since the MIXED_GROUPS commit, every block group with mismatched flags
is skipped anyway, so the jump to the loop label gains nothing. Skip the
block group directly.

Fixes: cd361199ff23 ("btrfs: wait on uncached block groups on every allocation loop")
CC: stable@vger.kernel.org # 6.6+
Signed-off-by: Ijtihed Kilani <ijtihedk@gmail.com>
---
I found this by reading the code, with the help of an AI coding
assistant (Claude), while looking into a syzbot -ENOSPC report. I
reviewed the analysis and the change myself. I have no reproducer: I
tried to get an allocation into a block group with another profile
through this path, with a debug message on such allocations, but my
setups never reached it, so the fix rests on code inspection.

Tested on misc-next 4927a8fb7326 with KASAN and lockdep in QEMU: no new
warnings with W=1; a balance convert to RAID0 of a 1G filesystem while
a process creates and fsyncs files, and a mixed file workload, both run
clean with btrfs check clean afterwards.

 fs/btrfs/extent-tree.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index d59289ce3294..55fb69ad48f7 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -4687,19 +4687,6 @@ static noinline int find_free_extent(struct btrfs_root *root,
 		 * for the proper type.
 		 */
 		if (!block_group_bits(block_group, ffe_ctl->flags)) {
-			u64 extra = BTRFS_BLOCK_GROUP_DUP |
-				BTRFS_BLOCK_GROUP_RAID1_MASK |
-				BTRFS_BLOCK_GROUP_RAID56_MASK |
-				BTRFS_BLOCK_GROUP_RAID10;
-
-			/*
-			 * if they asked for extra copies and this block group
-			 * doesn't provide them, bail.  This does allow us to
-			 * fill raid0 from raid1.
-			 */
-			if ((ffe_ctl->flags & extra) && !(block_group->flags & extra))
-				goto loop;
-
 			/*
 			 * This block group has different flags than we want.
 			 * It's possible that we have MIXED_GROUP flag but no
-- 
2.47.3

