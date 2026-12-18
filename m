Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576808;
	b=AEmtKw3C0bZADMRDK+XKel3AmyN59T3zXSRyyKQkw0CidS0M7B/HUbOqC5mydtd8BTRx
	 rrLovdcz/z3l6B20+4a9RMUOyEgJusg76LrKYNieiyrIYFdWFBqNNCk++33XmntH+SOuE
	 0lve/LE0t5ONJ0EK1yzfZPEOUzXNX3oBCCQQd7CEUSi2s3s+zF611LWj9LA+8JUDP32QC
	 gBll+2clopfB8WqQEncuszqcUdUaoF35bpoRsrOs6PY/aALgoD0/JuDyZli4on7YYmtDd
	 11OpPve8DVSMpWqikF/0pv/OsJlA/aGQHCIDPD4OFAZGHnWduwq90UPekL6cgR0XHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oTqoQUa0eqBhjwJDAppA3XDwAGHuupmaKlx2CRE80Kg=;
	b=2jdA0EKiA1Eduo+NqqaEbh4eJtgpgoySMP9V1fKDfxsOCsMvLYez1BJLM2HKsoL2eZ1H
	 xbQfq8wzyRg4IR/WN3WzxlwmPTbLBPwzD494ItzhJzf8v/J4ulMe4PtCLy4HK6wjWWNSy
	 SGIPHUmLyJt+QGEBZaX3QHy9pmkvOwBZQJcAQHdJDRxkySnqc9yC0CPHstYyfuvTAKgsS
	 6FrX5M5KK1BkBpwfIzwIgtV/5xZKRiwYJDXTKnxX6rAFNDNJfGDkC89lR0/bcVlKz3In7
	 6wC9ogqD6KKpWQleDtp9NR5QeN58i4lZwKQWitR3/f1a6veFplp2cX30umahqD0gFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYFEWKFt;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347D6606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 06:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYFEWKFt
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so785885a12.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576807; x=1798181607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTqoQUa0eqBhjwJDAppA3XDwAGHuupmaKlx2CRE80Kg=;
        b=SYFEWKFt+x0VGkJYUJ7Oj+Qqz92E9JK4UsytInMBMuIbWFzlWI35vWwk///slGdHa9
         rNHHuVrMhxWFtUh9VnCJj7vGbvt94f/wscw4ePDA58UHJtsbm+r5mNvyTaPvJpAQ/iuM
         Q6sB5rUtump25svgaII6IimG9BPOONxaxeMpzL+oVi3WkvjwsWB9uFLpslt52efXKcLA
         sAFSq5iuhcL2oMKhePFbfhL4sVtlN7D0hu+FhTbtspQ6VrbXJvP8Tl1B2buea5uBtch3
         vYxsq3HP7eNx2lRTAgeq6MCWbTPWxgKuitbEzXX2PA3VsDyTv9WLn+W5zv8Tq5FRsnq/
         lWBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576807; x=1798181607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oTqoQUa0eqBhjwJDAppA3XDwAGHuupmaKlx2CRE80Kg=;
        b=UfCGmk9LwD51KUHpWheIcTT/N+bq5pG2sItcyi/tZK1D0qvrjbcJuWY7Q0TK9JLjOZ
         OiBslpkDwGGVOlfqxwSJ4U1QqxIIOuUFg6OEFkrwRogUFxYMOW9iH9TFBzP6xAzoUqA9
         cd0rGXXulDkXkTVN/J43corbehcSt0zYH3jwaTWoxRBEarKU0DWxM6iz8IM38A1/MfJA
         THvPUgADfrXdq5omOQ2GLXvvc+ckTwrOJYGQ+e9RlllXnJ6pUs9ZSCZvBZlutfZyIQL2
         dwWQqW0Cb/bg0EieuIt/13KMnHuriU+sLe+7h8lC2YBmcVoFxxMTQlBHappx2NWg5Fz/
         BpSw==
X-Gm-Message-State: AB4q+uEL3ZiFvdN71+uLpuLVlMoSyBqZO94Ev4dr4ZrUDzaK1T+G5te5
	9R9yYnUBpgKCjyslj9/VEp7ZEv9wy7ZKFrqkklyjVT9EXw8cd9FcLTh85c2LM++B
X-Gm-Gg: AZFdTZcVRmVSSxMBG8T4UaS/YJe/88VhK7HGaSrUyD8NOsJE53OYNFSGwt2wXyoz0yK
	h4uPzqPLw9mUeq520F5T3XaTk8Jkhw0ZQE3laMAeWMJY/Htu2VwR0pAPyi/f2reNObZXtIXxSQv
	sT/JG9/YBFO3ZhMM3jOB8ceo3S2l22YSye1JUB0kARq62gGQqVveXNuq0l+rW5HFKQDGzLwOqob
	x3RKBdtPHec/G49F+FNisNb1vRRkcAYTB0w3bUMspGANwPoB705Gjo24MEp8gWc/GXuP7Y22y8m
	Cmv9vyVAz4Gr9OJP13EQY1IKl7mqG90Zt8Jks047Wim7TdXssLGWSgqavt2/uS3aTFClY2h6utV
	yVk4q2t35LCeG0qanOPDVcdCcrwd/wMyDy90u8/x0Qb9IVXDLWywRP8v/O1VjyPJEOKpaifhwvl
	4EtZMqD0wATIOZQ0Kv0gaZ7QMKlPVdIT+rs+v7S/DhpRrauw/JhKwFxp6+fa3OdCs++SW1n24Yr
	jbKuP7Q21kY/OTz6RMMU/iCEsMzwrf5PGs7prJu1IP4cFx5dVZRbC16CmtQfpced9nug0paTwFG
	T53eQKcIhlIkWHO0Lru3YC2hFLTdihDTk0LA25fllpUV/fdeptnmCxjcRA==
X-Received: by 2002:a05:6a21:3b8d:b0:423:6335:4f78 with SMTP id adf61e73a8af0-42b42000f0fmr1217889637.7.1797576807380;
        Thu, 17 Dec 2026 22:53:27 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3da80d89dsm8544311a12.4.2026.12.17.22.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:53:26 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 2/5] btrfs: mark empty block groups unused when mount-time queueing fails
Date: Fri, 18 Dec 2026 11:53:03 +0500
Message-ID: <20261218065306.947057-3-umer.saleem.lke@gmail.com>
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

In read_one_block_group(), an empty writable block group with async
discard enabled is passed to btrfs_discard_queue_work(). During mount
this runs from btrfs_read_block_groups(), before
btrfs_discard_resume() sets BTRFS_FS_DISCARD_RUNNING. Read-only mounts
never call btrfs_discard_resume() at all. Queueing therefore fails
without taking a discard-list reference. No unused_bgs reference is
taken either, so the block group ends up on neither list and its
initial discard and removal are lost.

Use the return value of btrfs_discard_queue_work() and fall back to
btrfs_mark_bg_unused() when queueing fails, as the non-async path
already does. On a read-write mount, btrfs_discard_resume() later sets
the running bit and punts unused_bgs, so the block group is queued
during the same mount. On a read-only mount it stays on unused_bgs
until a read-write remount.

Fixes: 6e80d4f8c422d ("btrfs: handle empty block_group removal for async discard")
Cc: stable@vger.kernel.org # 7.4+
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/block-group.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 7c587fddbae4..39f85369670e 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -2611,9 +2611,15 @@ static int read_one_block_group(struct btrfs_fs_info *info,
 	if (btrfs_chunk_writeable(info, cache->start)) {
 		if (cache->used == 0 && cache->remap_bytes == 0) {
 			ASSERT(list_empty(&cache->bg_list));
-			if (btrfs_test_opt(info, DISCARD_ASYNC))
-				btrfs_discard_queue_work(&info->discard_ctl, cache);
-			else
+			/*
+			 * At mount time this runs before btrfs_discard_resume() sets
+			 * BTRFS_FS_DISCARD_RUNNING, and read-only mounts never resume
+			 * discard, so queueing can fail. Fall back to unused_bgs so the
+			 * block group is not lost; resume or a later rw remount will
+			 * queue it.
+			 */
+			if (!btrfs_test_opt(info, DISCARD_ASYNC) ||
+			    !btrfs_discard_queue_work(&info->discard_ctl, cache))
 				btrfs_mark_bg_unused(cache);
 		}
 	} else {
-- 
2.47.3

