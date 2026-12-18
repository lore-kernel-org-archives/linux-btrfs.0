Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576815;
	b=0KQ+kgSaw0/PiHjKuIThewS+Tcaag787JXAq7X4rapAdp78cT4AC8v/sYDJXNN3WYl4T
	 kvdLICAu3i74hVpxbvPARaWSU8qQ+m18KTFiMQxQstBs08bIspzIv2RlKibPg+48IU1Oz
	 j5o/mQQvyGSuAP9dSIQbScIjZsiq/4jazAK/BPpfDsIYdeY/sZDcBhlkLhE0kYJjj/s0Z
	 jVChyO2or4OuzdSXTAiPdF4CREDIOylOyiI1sdtl7FWajI5cDK1lHGP0u+FyV7M4ryFop
	 pLSoGjQ+jPYbRm9XfG6/tR6Tq3mpdm3VxPYXzr8Z9HXGB5qK2GXP3hhG6y+cmd5eNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ukinFQhSjma6olLM5f/rbPHb9VhQxfvpM6BrxQ/WtDM=;
	b=o9UlYmHU0XytxHIB88o7RRckfaiJmt+llkIWdgBgUfaNs2D6trvRzU4SXr3SR9HNSg2A
	 I5GcKOZLnp/e4SHBi312tjF/WaDiB3hNWgw2t3kCynwC832yFX24VvEhDmnvZQxhBLTWv
	 MDoTXwfCtHNr2ws2FbceKkn3N1v472wIP7ftloNoem2qeJL6x3+JPk8uQEms012EQn0DQ
	 aXvWLI3isdOVA3nIQaWM9AVWi6q8H94Q0l6T/pLW82x7Co5CyeypwiUvH7TknyDk569Cj
	 qBLIeiihHLun0q74aacsNdGFeYGLBDbJp/uopZ44t4obdfRyLrVuFyZ33k8y7lFD21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd25qGvV;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48419606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 06:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48419606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd25qGvV
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so167720b3a.0
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576814; x=1798181614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukinFQhSjma6olLM5f/rbPHb9VhQxfvpM6BrxQ/WtDM=;
        b=Nd25qGvVjqisliEUOs7COvBjMSnNNNNjeiIRy+2tXaP5Qtjt41IzULKdF0YuGCRoU5
         A7qs/fYZp2GXLHcCYKyK8Rnqmf71A7hXpdvxy/+PAcN29Zc/6oulUdu9LJrGWy9HpvQb
         /jpNe5Ryc3pjyN9S3sMoqEuksluih/PjSlwlisXR4XMGgkOncem5Z1RJywNsvGOwXQjj
         LT+2kG7ZuuB9vtoJfAx2pT5vpUKVGheeI5DSYGvcSIBgfdgbZ+x/GuSl7er39Kcoz/An
         oVcHRzPYFf2rBEOyujJCwNoru8Mcq3+YeldmO26MawGCsc92zctL7bsnUm6twXQvajCh
         eEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576814; x=1798181614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukinFQhSjma6olLM5f/rbPHb9VhQxfvpM6BrxQ/WtDM=;
        b=2f6aYy1i1k9ve4WGJxNqlQavVmrW5UqFH0w19wsKb1I2XbbvcMtxEolOzpQn7aZEXB
         9DLX7+ovRu8huJyJsgPlxW10i0ngtHsdUMMGuToeCC/77W5DYNatRy7uW2hIqh7L27LG
         T63lvVXzy+cceAGQaU23zTZXPYKh8uHmRYsaZXZLOlsq9iqFpZmR4POkc8/5ABKXFKej
         otJa1V/j9JF8DtMaHSZcZwVHNQDBUxj7qpHatC/iwoopEtf2cQbPGxw2hCgwsKS7j+LO
         mihB87I+IAWOPhpcWWWmKddnVTkKt9S9Oaq9e+CSlkBWnBm0/honP+WRb+/IadrsJ+N2
         duhA==
X-Gm-Message-State: AB4q+uE7IuqMsavqVRDKj/VvC0nP6CAU/uXk07XqyYJ/Zf1CjJqueWh/
	Asom9+6NSYUWfMTQQ4BN2qehgEvMKGsynC1WMNqdeekVsoA9Ukh9yrelcHlXnh50
X-Gm-Gg: AZFdTZcBRlUn8uqg7Ed8GN6OYWViKr6xiNJlN/vyhK0pj9e5psF3NZZWVtR3/BQCj8L
	8feM5CsyitKm8I+UmI4reRAm9bMdIXA9+OYGTw0Zew4wxLo/3/O/WPO9Efm22xAfT/YSf7HO6YT
	NF/p7FR/CIPvzqltBpN2mz80srEdPSZ4yoOBqoiNDYEbJ6z0hmS2SRJUG6FdGlywHk1V9VCYh3K
	b9JbstWA5dda+R/TaOGZWrxx4ipdZ5K8PfxVhO78VICVKUCaqufdOG1z0ltZZGaBtE5yBaC9JIn
	Dg0+8FiGUKjcQ9QQDn26W/1HWfgjjZgI9R4WmdmSciPmwYVk+sxZZxJ+aJm014zGXgOKVcZBVW2
	N85XyeE/41fgwY4d9bB1bew0F+DGPN5rloifjRGvvG7rIsUiF6GVEYwGDc84BnFsC/W6fMcfglC
	UqH3neHdb7E3NQqHbkn0H0cHYHWVtrrUadeAEyv30Ki+bV5EfwdjSirAlxabTEncmUom2TR1Dob
	gvHbL1BRXaJW32S8daDYoaXnyNYVWTSDHI6XLDXYBLrrwdFPY/9qCZImLEhn5WkkD7+QNsFgx5U
	V/quEXBkvGeNmWdT+HEYo2Jygf/Mrq0/Isar7+yUZa4Wzg5WraVaqGakIA==
X-Received: by 2002:a05:6a00:1146:b0:8e4:226a:1d4a with SMTP id d2e1a72fcca58-8f189889931mr3373693b3a.51.1797576814399;
        Thu, 17 Dec 2026 22:53:34 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8f2383ce549sm410197b3a.41.2026.12.17.22.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:53:33 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 3/5] btrfs: mark empty block groups unused when scrub queueing fails
Date: Fri, 18 Dec 2026 11:53:04 +0500
Message-ID: <20261218065306.947057-4-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
References: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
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

scrub_enumerate_chunks() sets a block group read-only while scrubbing
it, then checks whether it is empty after dropping that state. If it
is, the group is queued for async discard, or passed to
btrfs_mark_bg_unused() when async discard is off, because the
read-only window can keep the cleaner from deleting an already unused
group.

On remount to read-only, queueing can fail: btrfs_remount_ro() calls
btrfs_discard_cleanup() and sets SB_RDONLY before btrfs_scrub_cancel()
waits for the active scrub. btrfs_discard_queue_work() then returns
false without taking a discard-list reference, so the empty group is
not added back to either list.

Use its return value and fall back to btrfs_mark_bg_unused() when
queueing fails, as read_one_block_group() now does for mount-time
queueing failures.

Fixes: 6e80d4f8c422d ("btrfs: handle empty block_group removal for async discard")
Cc: stable@vger.kernel.org # 7.4+
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/scrub.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 17e7dad4a624..0a4b3d6519bb 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2953,10 +2953,14 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		if (!test_bit(BLOCK_GROUP_FLAG_REMOVED, &cache->runtime_flags) &&
 		    !cache->ro && cache->reserved == 0 && cache->used == 0) {
 			spin_unlock(&cache->lock);
-			if (btrfs_test_opt(fs_info, DISCARD_ASYNC))
-				btrfs_discard_queue_work(&fs_info->discard_ctl,
-							 cache);
-			else
+			/*
+			 * If async discard cannot queue the block group (e.g.
+			 * during remount to read-only), fall back to unused_bgs so
+			 * the empty block group is not lost.
+			 */
+			if (!btrfs_test_opt(fs_info, DISCARD_ASYNC) ||
+			    !btrfs_discard_queue_work(&fs_info->discard_ctl,
+						      cache))
 				btrfs_mark_bg_unused(cache);
 		} else {
 			spin_unlock(&cache->lock);
-- 
2.47.3

