Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780103;
	b=HB9z0WxMkbw5+uMsRpKMmh/fe2BEWfpUxbo1pay3zsw9fN27KLbfEZ6QK+pRKPyawDdF
	 J2f/VGcdfxrHSUJfRPiN+p1itGzBMF2XaKp/38YTtr3FDjAy1w+ZGWnt/MM3SDj8KID2v
	 DtnVzKRC3/hPV4blhMpwknMfBT/fknFGXq7SEb8FVvzFZlgaqRwql/qWdPzsK0CLsOCqp
	 gU/z3unkEJd9cs5leS4wjlW7VM9oroOKlo6pZhi4PYHnwKPXO1pQA3vLztjNL+K5IANza
	 kzO7KOwBjR/B9tdHvtx6m4COIt7lOVbkW9Lw1pnWxsw5nSKh0EZZbDOV8rDfvqnrLYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+oPPCyU/EK75l2SdS7ATsoz3NX/98wMQis6XGIBdUfk=;
	b=Bt4Zvk3UIz5D10EXy0mIKkgdNqmlawHH2fkjH1ipV2VzkUgFJsWFTGhtIwsPNOJUs7gA
	 5wPEJ566MUYxFGWaI+AEP6XuMykfbboAm9oWma2ATy12lgJFqQ0ZUs4yftEIR3uVL94Vr
	 MSj063gAPYYW9LdVqlOO64W081H7F+ZO80adaUfcZqDBiY6TamzX6ouMmFtV6Olkm92QV
	 +fGXOvdIU6RkVHC+tTbOT5bO5rWX5xneAn91HtZOBNUoPWD666PbNF3AMBnDVdHQ/kcLz
	 94zAOyM6/1NOCVZ/V/KJ+uLsRgeeaPu9E2LZF52sBcBbsJ82i+BH+iqBalGRqsiR2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycfmdDkM;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510D6606A33B
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 15:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510D6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycfmdDkM
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso1476576a12.3
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 07:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797780102; x=1798384902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oPPCyU/EK75l2SdS7ATsoz3NX/98wMQis6XGIBdUfk=;
        b=ycfmdDkMsb8uR26KhLm3GerAQNCNI8jbJ5hAtc5HRy6vu7StLtRgPujd5piQNqgpue
         8EPvd4kCukOUkr+PhFo/xC0g0m0yDbpbi5jZ7Ql+NZLaMPwOHEPBKFft0TzAV+TB93nB
         RfePMwR6gppbKPKiK3GmaEaSP1w+WY4+YyE0AEvegn/sCnB7vGcLU0luluLdJeFLXO5P
         JzZ5n7Pkhul/3PJDwTCMebMd9uwtb7RXGaWf6MqAoDUg7EWp8AhYfwEZiL/uzIR0tcN2
         s1n/Umx5FI/EpoYj6bHWMAeqi7NSlcAc83s7prDQXfcODazkcqHwHvzUDibbeUWIt+nJ
         3UrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780102; x=1798384902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oPPCyU/EK75l2SdS7ATsoz3NX/98wMQis6XGIBdUfk=;
        b=jDmMYlJpqIiNhXnp+i2lav7kCnbQXCvQBiGzU9erw1opFKHMWkB1vizkYnW+IaUN03
         xhFcvqXhl50rdbGoZ6mqj7RwajgHYeqmhDGh8VsOGFTJPZszrVW9F2oqqeMyJuAhmsDI
         3AXDFCa45rhO378bOIBKkAcXBsske0n4yg5rPFGwnk3OXJRrY4rkRr3S7yO63zwR/vir
         ApQmQJzmsd9anZajZ/RT1s3oihhrVxS4XOWi1o1N8CnZzFWjHEzsjJXWWhW5Bcg5JSkk
         u1G7rY0oJMlF2scat7oFe24v6MYprncMD3YSd/hoZIpz1XSIPKuRv/69ASF5ihEK2M5Q
         z9bg==
X-Forwarded-Encrypted: i=1; AL+hErG7ntZbPY84xzyXs4Vpfn8E8qGK5Vb6xmqXIz88LEt21yVPweHrnZsoUzP0Wv91BlicabBehl8ApuT87Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF09obOwh+QQlUMIOmlfD/WI2clMWzBcp2u68ArWci7ZP+h6IPl
	zPh+Gm/lKxPQJ731hlqg+77l4CzBBk/I7ipvQVBorApH26GI4CrdR3UBx2x9ng==
X-Gm-Gg: AZFdTZcuxKI6B+AQQNAldz/h5OtjnhBc/cSweo0sakDqiFKE5em2/RY6+md2pGrBD3P
	ENIQ8q0Dpn7LcrEQd0KKFq69oxkFqkbc7GKnxk8exbZNXcVcQkk1Eyk3jOl/d0Ek1QEPZlrU7rZ
	1gEbFhf1yP/K48IGyREfvXEylhA8SIcmKm4fneO06xxi3IEBxdeSfB1M0myKJl7oAf4q9SOqyGY
	habaBiK4CwmoMSNfE0+olMuvcZis9d9G7TLY2sAQmnzIPbMBf2JsAlgc1kiH4rJc07RhOivy3VP
	ArcuxCzjBmL5TtJ+maWSGbBcmjMMyWzBXj1ynarBlXgIL3R5PTlA1aUV7VVBuo4GHggpxxdLtjo
	ONwY+QP1Rm5Qmp7Qr64SdcXXFf/Wc46dfodD3hdvIkqCf+CIsn1DXCzQZJ5wb6a7gNU0WAcoGWz
	w2ZlrOiZoqGUTZqBOivSIqHPcJPfu2Snkvd8z9nd/nQ7n4pQ3IfpEtG/QLN845BUNSZrHoZNRvu
	0L1ALIDeEKRaB+iyn6M2nk5qW1VY3n22O/ljKgFQPseJHQizEKiuhVcdcDGe1UAlaldzC6oZ32/
	fC/X6WqrsXxOZesQMLy5rWA8PK+GIp2kwo1+JTUqqM/DeUfnZTo=
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id adf61e73a8af0-42cb399a957mr3810809637.2.1797780102451;
        Sun, 20 Dec 2026 07:21:42 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d435:e6::17:33e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm3635262a12.29.2026.12.20.07.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:21:42 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: syzbot+6931616d57696102d8aa@syzkaller.appspotmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [syzbot] [btrfs?] WARNING in __add_block_group_free_space
Date: Sun, 20 Dec 2026 22:21:39 +0700
Message-ID: <20261220152139.129510-1-ngocthang2710.1999@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6a791c94.01d0871a.3a0d52.009a.GAE@google.com>
References: <6a791c94.01d0871a.3a0d52.009a.GAE@google.com>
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

The -ENOSPC comes from find_free_extent() skipping block groups of the
old profile while a SINGLE -> RAID0 conversion is stuck on a full
device, although they still have free space. Testing a last-resort
fallback to block groups of the same type with at least the same
redundancy.

#syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 9b0a5c6b96f3c..834b7a4977172 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -3766,6 +3766,30 @@ enum btrfs_loop_type {
 	LOOP_NO_EMPTY_SIZE,
 };
 
+/*
+ * Allocations normally only use block groups of the wanted profile. Once that
+ * profile is out of space and no new chunk could be allocated for it (e.g. a
+ * profile conversion stopped on a full device), fall back to block groups of
+ * the same type that are at least as redundant. Otherwise we fail with -ENOSPC
+ * while the space_info still reports free space, and abort the transaction.
+ */
+static bool can_use_other_profile(const struct btrfs_block_group *bg,
+				  const struct find_free_extent_ctl *ffe_ctl)
+{
+	const u64 type = ffe_ctl->flags & BTRFS_BLOCK_GROUP_TYPE_MASK;
+	const struct btrfs_raid_attr *want, *have;
+
+	if (ffe_ctl->loop <= LOOP_ALLOC_CHUNK)
+		return false;
+	if ((bg->flags & type) != type)
+		return false;
+
+	want = &btrfs_raid_array[btrfs_bg_flags_to_raid_index(ffe_ctl->flags)];
+	have = &btrfs_raid_array[btrfs_bg_flags_to_raid_index(bg->flags)];
+	return have->ncopies >= want->ncopies &&
+	       have->tolerated_failures >= want->tolerated_failures;
+}
+
 static inline void
 btrfs_lock_block_group(struct btrfs_block_group *cache, bool delalloc)
 {
@@ -4682,29 +4706,12 @@ static noinline int find_free_extent(struct btrfs_root *root,
 		ffe_ctl->search_start = block_group->start;
 
 		/*
-		 * this can happen if we end up cycling through all the
-		 * raid types, but we want to make sure we only allocate
-		 * for the proper type.
+		 * This can happen if we end up cycling through all the raid
+		 * types, but we want to make sure we only allocate for the
+		 * proper type and with enough redundancy.
 		 */
-		if (!block_group_bits(block_group, ffe_ctl->flags)) {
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
-			/*
-			 * This block group has different flags than we want.
-			 * It's possible that we have MIXED_GROUP flag but no
-			 * block group is mixed.  Just skip such block group.
-			 */
+		if (!block_group_bits(block_group, ffe_ctl->flags) &&
+		    !can_use_other_profile(block_group, ffe_ctl)) {
 			btrfs_release_block_group(block_group, ffe_ctl->delalloc);
 			continue;
 		}
