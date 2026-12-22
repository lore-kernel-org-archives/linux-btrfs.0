Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949243;
	b=N49H/gu39KkoX/LmzED2dhRtHiTmzbS52oE/5YnMWZWsY07/YKd2BKnk8H1z7/GuYLDr
	 iVqzCQ3k9UprqJm+D9AaV6U/oYg/XN6FqxQMAb/hyRY4ljjq5/1q1rRF2QhIlZG+X00Pq
	 2CGpPGCTzd/KJKJYGeJd8e45yiP78edz9tdiuQM7XH9sTJkB1q9uZDDG/B+JwXwADtnto
	 mswBRIplV08pevGUjR0RMl6YX8mheY/ehGG93TI50fY+a7S5/PQhuMUi0Y4vkbdMzLARH
	 vr1ccvioGA3jX/+MIWc6PO8975PGQl7Zdt0G4uSPhUDaAZW2uZ9LnR6kFcv5hRTZgbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lcEnaeLDW1z0CkGqjUPsIJGW2ci1S1EqWQ7rPMNDt0w=;
	b=JUYCoTxE+gygVhS8IDiVbmxwRuljKmrL0QQnD9gSmXuHAYqcPSzr0asD7Ji15wxupbhO
	 shhxcZaYDYkjk5bNoPyHJBOetrUxzEgtuESVmPhyCVFJXzwfOiqBJIZMGi+lQLDnUVEot
	 hHiMXmijsFO0XZAgGyPokx9iKk8LGRt6nH/W80043d5hl6M/QKR04sZpaCD5v2k8W41Fr
	 Q2bgAY+ndfk2IG/wcqzsIwqop4yCJGIu+VKAGSB0LxH1aTCk6mmDx3Cu0tqO5IGg/DXAH
	 O31jFC6xvcSlZ9B8NL2VghztcHCfPfck/RLzSxGdfOFiLyGv5lBjM2xYHGoOHeBtZcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z4QtX/qx";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B39606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 14:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4QtX/qx
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f156ce1844so459727b3a.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 06:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949242; x=1798554042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lcEnaeLDW1z0CkGqjUPsIJGW2ci1S1EqWQ7rPMNDt0w=;
        b=z4QtX/qxiR3JW4ktH4LfYtHl/6bUhXZe24KNZTFnB+8ceLQRA3jDCoDEFCqgudgGBP
         WDDS7oyw7pqaQYj4o484hRUKYKGCS7How6c2tX+pI29xWqXxPVW/dnieVB33tNQeWDtf
         rwuoqbPSEduSEw7n9H5vaIvpFTWmw86NtjeXd+exOl/bDjTvjQjweDq880/zZaWwc4/s
         ICuRDlaapAuAswHCTse15HM1K3Pe9FV9CW2gso129lNC8wsldm9MK3pRJNMgUxJuUEoW
         9ZesGDSiAaxRvsS8bO3fiwhl1KTMoYTq3tco4zd+JN1MvEPvmRHVYZzKTiGk+fADzY7R
         7uPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949242; x=1798554042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcEnaeLDW1z0CkGqjUPsIJGW2ci1S1EqWQ7rPMNDt0w=;
        b=g42qEDeD+Ghwm8LYhDVczGuclUnMamJ51Ec0UCjPBt+zVixaserHnSdmXNBiJRcef6
         25i2BHP0c0xzrVJAmZo+zW2oxtfNom6fdPhI6i/Lvt+fT9YIiMOE2E4z0Gp9I6OxztKl
         ViDz4TxgLaL+MC7roz4x+GprYOKY7T2OrV4LH3D9PEq2RkDU9awm/74TpqIF25Ibb3ly
         ObTz2n3AMZz3+FsOrTclOFbtaTcJY2g3mfaLCgeF0fLU6sxVLcof72K/7h8gamhw1ei1
         51Qmbfcev+GCrj/Z1vRzyRQ4rf35YAY+Y8jogArssw3zjVhaiIv91Y5Otyppjw1weSRG
         Lq/w==
X-Gm-Message-State: AB4q+uFmdPJtS8672YjMvJzpbJ0HELvHfI2AN0eZa1MGKrH2TJRnrJgZ
	dxBx2T5esw6U123rClvsVQ7nDuTQRwDWptX2Vvz5b9xt2V6DIruu8RNfvuRNbCXG0uV5GQ==
X-Gm-Gg: AZFdTZeY6k8OLC41FPr45gxDFEPAJSAn3bN7aCG0v7Yy9N+BcLZFxvEygn/yJ48O/Dy
	vPIITJIRuY/tredUA1r7fHI02r7qqxrjSgfRXldnoF5dm0Gb+5M047a8txb35WJ1kQnLOQJBWGQ
	IsWP3Ug9u3K/oXn+K44ToR4x/VaJyuN02wxGdQN62UhEwVoPKU5QTnyhLhq9wBIydb2M4RtgB2o
	eYKJSAd0JP2ElYUiBax41kFGBUiKYYJmAvtSF17t82qStUYAS54CDi14JL8gN+hPIQkfHtfbrvC
	E4TgdAvboSY7Mko51+6rd4T1OhP6IfI+Rrr9xg+TpEHcRWlIWTcpsLN6+V/LKUSiHMgslWhof12
	KWEn5udgWfISlcqpjYqrDwCs7q0OaY1B9OHyXxnpNlPXzV3pPVxHs+DvJCcMDQuUCCCnGp//gS6
	LQ/kttCudTAy4Oqjv6WDYE7Jh6+PmUkLWLpB6IaJXKtsdvIqcuZVvknDojz4Y2MqIpjGDP6uF61
	hgo6pRtp5OkeOUJ/x6vSwJwYBGKZGFadvCS9zfp61oPJsnIeevwRb9Js9NFEtzEByzfYNF4izep
	jQZi45PtqAHZrTGxik2xBBsnSHOaAnhf2syL7kRJgmfFeZeIP2gH5txMd9W7lwz3aCSgLdg=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr1798642b3a.33.1797949242066;
        Tue, 22 Dec 2026 06:20:42 -0800 (PST)
Received: from localhost ([117.144.16.170])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm8455896b3a.20.2026.12.22.06.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:20:41 -0800 (PST)
From: Teng Liu <27rabbitlt@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Teng Liu <27rabbitlt@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] btrfs: balance: fix single-value limit filter skipping eligible chunks
Date: Tue, 22 Dec 2026 15:16:07 +0100
Message-ID: <20261222141609.288577-1-27rabbitlt@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The btrfs-balance(8) manual documents limit=N as equivalent to
limit=..N.  With fewer matching chunks than N, the two forms can
produce different results.

I found this by letting agent run semantic test (here by semantic test i
mean theoretically two semantically equivalent set of instructions
should have the same outcome) and noticed this surprisingly tiny but
long-lasting bug.

The root cause is that balance limit filter supports two forms:

	union {
		__u64 limit;
		struct {
			__u32 limit_min;
			__u32 limit_max;
		};
	};

with BTRFS_BALANCE_ARGS_LIMIT selecting the single-value form and
BTRFS_BALANCE_ARGS_LIMIT_RANGE the range form.

During the second pass of __btrfs_balance(), the limit_min filter is
applied unconditionally under the assumption that limit_min is 0 unless
the range form is used.  That assumption (we can see in the comment alongside
that piece of code) is wrong: on little-endian machines limit_min aliases
the lower 32 bits of limit.

For example, with -dlimit=10 and a filesystem having a single eligible
data chunk:

1. The first pass counts one matching chunk;
2. The original limit is restored before the second pass;
3. should_balance_chunk() decrements limit from 10 to 9;
4. Reading limit_min yields 9;
5. The check count_data < bctl->data.limit_min evaluates 1 < 9;
6. The chunk is skipped and balance returns success without
   relocating anything.

Reproducer (run as root):

  work=$(mktemp -d)
  mkdir "$work/mnt"
  for limit in 10 ..10; do
      img="$work/data-$limit.img"
      truncate -s 2G "$img"
      mkfs.btrfs -q -d single -m dup "$img"
      mount -t btrfs -o loop "$img" "$work/mnt"
      dd if=/dev/zero of="$work/mnt/file" bs=1M count=1 conv=fsync status=none
      btrfs balance start "-dprofiles=single,convert=dup,limit=$limit" "$work/mnt"
      btrfs filesystem df "$work/mnt" | grep '^Data,'
      umount "$work/mnt"
      rm "$img"
  done
  rmdir "$work/mnt" "$work"

On little-endian machines, limit=10 `relocates 0 out of 3 chunks and leaves
Data, single`, while limit=..10 `relocates 1 out of 3 chunks and changes
the data profile to DUP`.  

Apply the limit_min filter only when the BTRFS_BALANCE_ARGS_LIMIT_RANGE
flag is set would be a simple fix.

Fixes: 12907fc79818 ("btrfs: extend balance filter limit to take minimum and maximum")
Signed-off-by: Teng Liu <27rabbitlt@gmail.com>
---
 fs/btrfs/volumes.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 4cd9033320f7..5c46cda57f29 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -4525,15 +4525,20 @@ static int __btrfs_balance(struct btrfs_fs_info *fs_info)
 		}
 
 		/*
-		 * Apply limit_min filter, no need to check if the LIMITS
-		 * filter is used, limit_min is 0 by default
+		 * Apply the limit_min filter only if the LIMIT_RANGE filter is
+		 * used, otherwise limit_min aliases the lower 32 bits of limit
 		 */
 		if (((chunk_type & BTRFS_BLOCK_GROUP_DATA) &&
-					count_data < bctl->data.limit_min)
-				|| ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
-					count_meta < bctl->meta.limit_min)
-				|| ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
-					count_sys < bctl->sys.limit_min)) {
+		     (bctl->data.flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
+		     count_data < bctl->data.limit_min)
+		    || ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
+			(bctl->meta.flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
+			count_meta < bctl->meta.limit_min)
+		    || ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
+			(bctl->sys.flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
+			count_sys < bctl->sys.limit_min)) {
 			mutex_unlock(&fs_info->reclaim_bgs_lock);
 			goto loop;
 		}
-- 
2.56.1

