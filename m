Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477694;
	b=JcDj+e/JgG97QvejE2aH6y0bqE9UErxtRSAqgoqfgn6qPwt/UtP9wct+KMMEvDHNQhU6
	 229a4BkWaGkxbHCrAOmiEPF/GYsfva1VSrH7twOyXL7v+pBz9tGPIf9HaYWoXDPlGDqyq
	 j6DyyxUi+p9AHsQZWGX6tlx263msMdDBaHlrOnMDqoy2kkfSes3V6nTfcSIWeU+CwFzfj
	 o3DyWmxZ6NDunPgwdckakSNMTGUzj9dK6ov24q3x/zwIfv93V5Odh2ldLTtL7RyOy+P+t
	 JPzJ31IBVdQvXtsw9VnpWvo43Dj8+NPsO3q50w9Rc3NFaDPoAWQjiVhK/n6S94X35Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebhU46eQZoF7l/heNYvM89sdN6QbB8o0fwECGq2dm4A=;
	b=qS0jiwRVkcnQkoMd/muh731VoOwP3Z3POKEC3CIgAG3FL/rFjSEequ+o0WTHuSYs3x65
	 imwg5fv+aLocm/0Uh8mV3g5Eu+D8DQdwSqtqZ2Qygo+2zIJinmZonEP6a6ZT2dfa/iEqa
	 +59+z2DH3KRh8l3vu8KzIpNXjwVjJuoxhHvNWlxSoYF/dhtp73D1oudQbTFRxNKOW/HAl
	 +a8qLnv637VkzjbMjwvqGZ5A7LN30CSUEEKA+TR0HI3b34gy6cMFiNa/4BvbAu4+UnBPY
	 nNJgLNpCPrU7aBGvLov4ymSGa87CY2SjvVqEW/zyaHp7vR1BiPjzhQkbNPJr6nNiIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEcC3Apg;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EADD606A682
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 17:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EADD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEcC3Apg
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-52573bfc96aso2330034fac.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477692; x=1799082492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebhU46eQZoF7l/heNYvM89sdN6QbB8o0fwECGq2dm4A=;
        b=jEcC3ApgesvhNO7Ax+hZYAZIp7uxohV5MKMS8Z5cuMsE4X6S4XfRrMzamtSN+rnvvO
         txANDsQvGY2Zew9woUCkkACVm7IYN/2y49Xz72wDkt9MSIkbShKq0JBv9WTfl7LLP20l
         srjs5EkN8yjaPb1Th3lROGp4E5Gw2K/Xi2opj+0kSuENzh8Z13sa/Qf9BsIRQllw8Jjo
         Giv0Oy5E+x5yJue4pp9uSUaPiQX7+LOAckErecu6UWdmVx9VaSCrVgBvi1BZMny0Ya3l
         8gAHszUIrz5EOaGfY39nl4tL3ZmNK2gCGg1NdMjM7ssRFzfHgHmxDe8/fRlbvO+zcZIY
         4dYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477692; x=1799082492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ebhU46eQZoF7l/heNYvM89sdN6QbB8o0fwECGq2dm4A=;
        b=Ji7XH+VpycD7uoj9Hk47xIMTcJB0ixVDimS9lT8rpg1gE3bKw3Fw201fMjA8MQ8ASB
         Hku9v+HoVLIeEK8ACMA0GjdeUyuV6fN+4Dl/fDq0bt4MbRhMh6F4CLWP5nwpBAYHNn/D
         yGSKRdNOAjJKYkFqcG3SBCMrDtfKi4giaKR67fzI6yoyS5LRwDCuPYUNTN4WvTTZcnGA
         lVS/hSxWPoy2Dv+PEfJJs/a9f83ThN7YqyiCb3qVIdaAbrR4jFmYUYMZO8Ay3asyiFU1
         azPSl+j0qS2ZL+zVYXra+dav0ZHgCyPn2Qao1/bi76/MiJJG8hn9MANArOg65rCpbj29
         FPKQ==
X-Gm-Message-State: AB4q+uFxeNfPUBK7R0LFFFGxBNDcHkokM+8SXIV3cy2cYL6Pah5+wfme
	sqfjyKwA7dgaQQgSZtqUcfZO0nstD6xYTNyhLzkgpnJzFH0/vDuBSF2Q+nK6FDHiO5yXVg==
X-Gm-Gg: AZFdTZfLOj2M3rxOi+wNwxpNkcPYtaI8/4XhRh9ftkykidxeWa8D6+17r4n+X+Rdu5/
	eyixrGZwrF5JIY2qTeoN2VwTZGX6BSNnuN+7CM2TxeRjdZvYhaykao8Wh/9TObXRYvZrFHnH6Ok
	eGgM2WLwaougm0o99t+MRXQy5fbGwMTjoko7l64giTkDhjnE5nsyr96l7flFWITgwOlXqR2LZGD
	doehW4U6gytA4HxKUI+9EBNKVH7bdNQwA9mx7u+F0xKiz131qS/pXMaRiQ7V0Ec19HbF5cBOAoT
	gTgxV8E+IsVuG5JAzAzJz1yZSL2ab0/bE9w8ToR0KNi/piM+vJm0/KyVc/uDcVvIoOVPcTt3HNJ
	C/xJ4kENeE8cNoSM3w0u8D4qoTD892mKRqTa0g9uxc/bRgpfP26LaueQHtLOKp5GVgbpnzULJLF
	ED08ab4Hu8jRN82nYMV27nocWVXidXHNRvDcZL11ZgUjf5976TQVLxb3vN7bzhSfoLLyZBuPtaO
	Mkzg0SFDoZx47xSE2jZ3IPbBmea0uDcLVVawVYtvzoaG6fR4+Wtnq/2xXzUY4uMbUuCBx6sc61g
	Wqtjw7XAeq9AGmU97n4FVBdi0sNj///vgq/C10XsR5gYqGnvawnNNGo4hhNYeLFBzMyOMTX2ndH
	02ESQw3Y1Gw2zcw==
X-Received: by 2002:a05:6808:10ca:b0:4a4:989:bb1f with SMTP id 5614622812f47-5892cc7a839mr13178560b6e.9.1798477692468;
        Mon, 28 Dec 2026 09:08:12 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm19673737b6e.3.2026.12.28.09.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:08:12 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	boris@bur.io,
	hch@lst.de,
	josef@toxicpanda.com,
	illofspeed@gmail.com,
	mc@raidlab.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] btrfs: zoned: do not commit a tree block that was never written
Date: Mon, 28 Dec 2026 17:07:15 +0000
Message-ID: <20261228170716.3821026-3-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
References: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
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

btree_writepages() skips a tree block that is behind the write pointer of
its block group, because somebody else may be writing it already. But if the
block is still dirty, nobody has written it, and nobody ever can. The commit
succeeds nevertheless, and the super block points to a block that is not on
disk. This is how "btrfs: zoned: drop freed tree blocks when removing a
block group" could lose the filesystem without any error.

Return -EIO for such a block if it is a data integrity write. A transaction
commit then aborts before it writes the super block, and the filesystem can
still be mounted. An fsync commits the transaction instead of writing the
log.

Without the patch named above, a balance after some fsyncs now fails like
this, and the filesystem could be mounted afterwards in 20 of 20 runs, with
all files:

  zoned: dirty tree block 2684370944 is behind the write pointer 2684502016 of block group 2684354560
  Transaction 31 aborted (-EIO)

This can not hit a block that somebody else writes: the write pointer moves
past a block only after its dirty flag was cleared, both with
fs_info->zoned_meta_io_lock held. Freed blocks do not matter, nothing points
to them.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
CC: stable@vger.kernel.org # 6.12+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
 fs/btrfs/zoned.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 5e9c6d4d8243b..9deb37640df6e 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2276,6 +2276,7 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
  *   0:        @ctx->eb is at the write pointer. You can write it.
  *   -EAGAIN:  There is a hole. The caller should handle the case.
  *   -EBUSY:   There is a hole, but the caller can just bail out.
+ *   -EIO:     The write pointer is past @ctx->eb, it can never be written.
  */
 int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 				   struct btrfs_eb_write_context *ctx)
@@ -2320,9 +2321,28 @@ int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 	/*
 	 * Since we may release fs_info->zoned_meta_io_lock, someone can already
 	 * start writing this eb. In that case, we can just bail out.
+	 *
+	 * The dirty flag is cleared before the write pointer moves on, both
+	 * under fs_info->zoned_meta_io_lock. So nobody has written a block that
+	 * is still dirty here, and nobody ever can. Do not let the super block
+	 * point to it.
+	 *
+	 * If the block group was removed while the lock was released, the block
+	 * is in a new one and gets written with that.
 	 */
-	if (block_group->meta_write_pointer > eb->start)
+	if (block_group->meta_write_pointer > eb->start) {
+		if (unlikely(wbc->sync_mode == WB_SYNC_ALL &&
+			     test_bit(EXTENT_BUFFER_DIRTY, &eb->bflags) &&
+			     !test_bit(EXTENT_BUFFER_ZONED_ZEROOUT, &eb->bflags) &&
+			     !test_bit(BLOCK_GROUP_FLAG_REMOVED, &block_group->runtime_flags))) {
+			btrfs_err_rl(fs_info,
+	"zoned: dirty tree block %llu is behind the write pointer %llu of block group %llu",
+				     eb->start, block_group->meta_write_pointer,
+				     block_group->start);
+			return -EIO;
+		}
 		return -EBUSY;
+	}
 
 	/* If for_sync, this hole will be filled with transaction commit. */
 	if (wbc->sync_mode == WB_SYNC_ALL && !wbc->for_sync)
-- 
2.56.1

