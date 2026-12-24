Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126917;
	b=ATIakAHd50K3FHE02YZI9L8FNwx77gx/BP5l+SAvZ6o62AxXe1+4aa+X9/M6R+apM/lK
	 c6ucL9Cyl2wE1mdRbubSKRRkv14+AlcCES3sUycx29mVxDjM6zO3APYmEAOpvxAfm+h1f
	 gKd7KlzLO8XBwDwwXKTuq7Rogf6bRRnqq6HBonfW8XJsXVTfCpXAAgnD0PustHZkiiqPc
	 TkpMQ6MopYWlkiX6v5qdOeZ0TZ3Hn9LhdSr2dacilc22ecK84hosYF9E2E/z26F16BmGJ
	 gtbtEQppsdu7HkT8mkX7iP9mHcf+obi0n6RbxN3JZuaogpFEmmBUkEizRP6N0avBiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ipw5wDfusB/2Sm3TM1K54yNBYvaUvwHvuZAopOz5Ug=;
	b=0Ize4MgBUKYb0Y+8oQO7IZIuml1HaqSeb16NUwRH/Wd2ncc3wc/qdB7GKP1UANi0/fQU
	 ZDqECp6wkrvSIJ7uIeI0dU4C9ZODuGOeB1EuWeEsFX/S4nhoGY5YzLE/FKB9SS2a76hu1
	 523N97TLHNjOrOOBlPiShbDFlrrl47xZIf0to2uKsa+dKXTwm3x45sWIBT+hEBs4DrtI+
	 eTV/qIxgNAUMRsG7i42oyDqNi25LnzVBey2MNjM7QYlWl33WgwkO+QeYtl0h9MXXWryBN
	 l219DrHhe47PpiApcAs4Al1p+KOMXNiuiSp2NGuWwS4EQaoDxioMphXFcJjGx3y2ipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QylphNsa;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7263D606A32A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 15:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7263D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QylphNsa
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5c670079bso1215901e87.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 07:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126915; x=1798731715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ipw5wDfusB/2Sm3TM1K54yNBYvaUvwHvuZAopOz5Ug=;
        b=QylphNsanlKSM9QG4NKdeberhoLK4yrfi73TSXvy8GJ3xHL9/l6YWI7iWVNocGDFn1
         2SM/Ie6Dj5vrs2HLntxxPSml/qDPv0MaZ+GbxqRWGoiEADWz84RKJiZcBZ9aGTgr29UM
         mEAvKMGamsC0b6GxedQZN8XdYy1/0uGVoN9jmVInM0SnYNMlxU4NWDVbHZwu8KJ4L9YW
         sje2RpaKYhgBTFTxjOf5a4hw/Um50rPZl7Xee4Fj9+ws20gExvTzKeW0ZgQL6142zgxE
         AmFCGT5LfSsJBnO785fBF0KAEfzZ5V40reXlRhiL4uyiuRxzK6qhRrJg0CX4QFS1dnq0
         59+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126915; x=1798731715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ipw5wDfusB/2Sm3TM1K54yNBYvaUvwHvuZAopOz5Ug=;
        b=pjarIKmsmWHfuu6sqHpDisQHw4kz0s/fKOV1FpHvLx4WFLThnfUC8LmLwVTOuiz8Px
         25AJnHE8tnOrScZHKKxRFxdDOyHw7qClvQoyy3v3kSpUg7aHQLqs+G6JuxHfm0zrsONP
         QsQy697URuek4wqF9/88GULRB+o3IU18eYD5yEx4FEkusSm4PZLwZJVhb/Pf+JOVOqv2
         2O7XC1tJba8hkA3qDurtYlhjJf7+qAVluw36urO1bC9b5bYhcJ46rB3XktEoRz7lh0UN
         tmWWYDP7QiS7JIxMYq+xNkjDH3C1+XfJfrK/vFBThyQOYFCK+ouUwqx+WCDbeLZGsNWq
         QUnQ==
X-Gm-Message-State: AB4q+uGYF4BxDCBKlZWu7Ri83g0XwuxvYYaXpieHjYQC88zjDHcTOHKB
	hD7Ntndr2OCTcoqw+FuH3GizKYMr2JHB6c1T3T3muv1GQlmCjOWY1D6T8T3zUA==
X-Gm-Gg: AZFdTZdE/dw1yXMeN9Thkuof9kpc7VA+Xv+O7kw4pYQdrvXPhb3hQGHVRU+nABZq1qC
	yuXuNuqWLtiuL8+YJsSLsZdRFsyy1MKq8BntPNVnWjHLAkXriD0ZhAy+Al1iGtbglASp5t/pVCA
	D4V+8OXP5UZ8XSbPi3AAtdDbo7OVkC429lesV2H/hBufFiGtyhthKY9poHorS7Lxl3gsPhPDrqM
	G0a0rXLmUIG9ZVL5DaSagvVISyMnjwFSr62x8sUXOk2n7L0wKjcjW1P3z5pYzi6t63i8VWHQt+F
	54czZ7eojTNDBUGcGPIHdGeWz7GImqeTV1KmNmnrDtXJDa/3MXxzoFwRpMVbj3TzZ0oE6wmKvkz
	iocwUSeQxtF40iiOI3hz9o8zxp8IvDWmtJXzzusdMCws4LhglPui9RjI3eXjQoUDIJFXilzJVml
	QmulSoDiTq8eZfOdKWpp3XKk+j9ispB6KVgvN7//CcPsDgj1pyVNtpV/gHosx8mfuaPs089ndKV
	U7hrATuFL70fvKOxK67+/t+SAup2vQD5zXiT1zDyq36wNgJgGiwsgaXuw/8UmMGfLnsvCiLCdzl
	uoKhfXXaHa3bVJjC50azNw/ezsa9b7+TcF1FcV9fmxZs3F/VSOqDF4CU1kiROzeMtL806YERfHZ
	K6z5XFMTF0TELyDt0YRd1hlDzoQ==
X-Received: by 2002:a05:6512:8342:b0:5c5:c52c:de35 with SMTP id 2adb3069b0e04-5c5c52ce1d2mr796296e87.5.1798126915188;
        Thu, 24 Dec 2026 07:41:55 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm32273351fa.5.2026.12.24.07.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:41:54 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 1/3] btrfs: zoned: don't ask for a free active zone for an active stripe
Date: Thu, 24 Dec 2026 16:41:48 +0100
Message-ID: <20261224154152.827489-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224144517.m2r-98020228@gmail.com>
References: <20261224144517.m2r-98020228@gmail.com>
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

btrfs_zone_activate() goes through the stripes of a block group. For
each stripe it first tests that the device has an active zone left and
then calls btrfs_dev_set_active_zone(), which takes one only if the zone
of the stripe is not active yet. A stripe whose zone is already active
therefore fails the test when its device has no active zone left,
although it needs none.

A block group gets into that state when its activation fails on a later
stripe: the zones of the earlier stripes stay active and the block group
is not marked active. If the device of the failed stripe gets a zone
back and the activation is tried again, it now fails on the first
stripe, whose device gave its last zone to this block group.

With RAID1 metadata on the devices A, B and C, a new block group on A
and B and no active zone left on A and B:

  a zone is returned on A
  the activation takes it for the first stripe and fails on B
  a zone is returned on B
  the activation fails on A, with the zone of the first stripe active

The write of the first tree block of the block group then fails with
-EAGAIN, in a commit the transaction is aborted. "btrfs: zoned: pivot
away from an untracked active block group", the next patch, gets there
in one write: it returns the zones by finishing one block group after
the other and tries the activation in between. It needs this patch for
that case. Tested with RAID1 metadata on three devices and two pivots
needed, 10 runs per kernel. "Unpatched" is plain for-next 25ded2c60db9;
every patched kernel also has the pivot race fix that the next patch
depends on. When the first pivot frees the device of the first stripe,
the commit aborted with -EAGAIN in 10 of 10 runs unpatched and in 10 of
10 with patch 2 without patch 1; with both in 0 of 10, and "btrfs check"
was clean. When the first pivot frees the device of the second stripe
instead, no partial activation happens and patch 2 without patch 1
commits (0 of 10 aborts).

Test the zone first and skip the stripe if it is active. Nothing else
changes for such a stripe: btrfs_dev_set_active_zone() took no zone for
it and the reservation was not touched.

"[REF,1/3] btrfs: zoned: avoid partial zone activation leak on failure"
(<20261206161017.50644-2-waautomata@gmail.com>) checks all stripes
before it activates any, so that a failed activation leaves no zone
active, and its check skips an active zone in the same way. If it is
applied, this patch is not needed. This patch does not undo a partial
activation; it only lets the next attempt complete it.

Found by review of the next patch, then reproduced as described above:
the block groups are filled so that the pivot order produces the state.
The test kernels carried a print-only diagnostic hook that logs the
activation state and changes no decision. Patch 2 was tested with and
without this patch, as described above and in its message.

The analysis, the patch and this message were drafted and reviewed with
LLM assistants. I reviewed the change and checked the test results
against the logs.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
 fs/btrfs/zoned.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 501af3b85..258a71f00 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2493,6 +2493,14 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 		if (zinfo->max_active_zones == 0)
 			continue;
 
+		/*
+		 * This zone is active already, e.g. from an earlier attempt
+		 * that failed on a later stripe, so the device does not need
+		 * an active zone left for it.
+		 */
+		if (test_bit(physical >> zinfo->zone_size_shift, zinfo->active_zones))
+			continue;
+
 		/*
 		 * For the data block group, leave the active zones reserved
 		 * for metadata, tree-log and system block groups. A negative
