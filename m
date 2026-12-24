Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126922;
	b=NtO85LeFCc4etrW9IC9qgsYadW/ne0CQsTo7LQJNUs9KmEj9gR7GA4ASSX0a81dvLN9r
	 Zd0pL/vMLVx7ShoGUZwHo1fz7gdy8xZIBYsRzICIkUndjQlcODoypDURCBOaH7xsJNRwL
	 5SNjsDDo/k++8xYc3iYdUl3yB4gwDl+P1rZsS71CGRL5iUzWGAlsJDBtpAuOIdK/ZQ3LI
	 JAitaRpSTXxysnozHVyYkfxMdABbxoLTha9SlTZqbDlUxKdOBYcZ9e7sCrB1gday4B6lY
	 R3xGNxJehhg7U1LhLSrX3YQGxHlgexKFVBPA6vNudWmSvn9JNXtG9aIqV3qT+doM1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z5909X+O4AOzKEsiowkjSn66dVbVZnNtSvKopCh+4Jk=;
	b=NM2jmzA5Rq/KlcBji/4+gs2FSdaDAl9LnttoRO97PQPKeLpmuvDAdBWMmeEj43A1UtiH
	 Rpou9+WOqlE5RK4g2sf80s8ydgt03sd7bVrxmgMJl/itdTMLLo//aB6N/zbPqCaJmDc3O
	 TWkGPMrw+Zsu12kJ/jMgQOqDHYXVWClrdKNA3qjuWi8808pno8FSCOYUZMJEnBxQwoeRn
	 STW8VoFAZ8E8H7j/M//JlhbhYOJauqYKL8GwlwHVH6/YuF2J013fPxxRMRxV8HMQliZAf
	 katIUnjF8w2PAFpTebAmYkKC7x+7NCwo4zNzu0jOXntcUNQdiOfGSWuIpXfVoT8XJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x8/5gifY";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFE7606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 15:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8/5gifY
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso29983041fa.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 07:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126920; x=1798731720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5909X+O4AOzKEsiowkjSn66dVbVZnNtSvKopCh+4Jk=;
        b=x8/5gifY8eBN22wktoIJsRBU6S4fxt5Z5vtca5zdv5ywCl1o6JUk/itStwjKTEwqT9
         0P2V9Lt9FbzMbnrvH58WF+vS1no43KC2iKukAjLGH7CdaN5FGiGrcUTqIZooj4URjFNk
         KC+NluHT/zqKn+ScWx5j/Z0a/TlzBU8rcDIDRoa0+vjppg9ZzWPHVxrumZqZ0jtZry6k
         wpEhWekDVQhpItSHvMPN8z7sLrkGkVYhWYJUQ+gfUgLQZWknRwH3jmHe9MYACBfsJAWy
         eQFX3aVu5COmvDNWK8grVTA4DlM1jvog7g6t3fgWKl1vwbYg83hLKJJmv7Vb8n+phssA
         ASxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126920; x=1798731720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5909X+O4AOzKEsiowkjSn66dVbVZnNtSvKopCh+4Jk=;
        b=LKzFSc7ZDsmC83G78tOobh0dIhyJPWjkTOH64ZlSkKNr9mzAKJOsgdiTtUF/0QWHp6
         q1NLsCurOPlYw7mZp4XsOZTdVICJHESM351LiAnnszDf9jfCt1vqn17js9Il0KDxWvvC
         fr5wIbx72T6UDOvBUr59CHlBQ2D5uQj3qF4tEkw270Id1Kleu9/UoXVsBNOlDXu5HCYR
         WPWDdBbE1XRhwlrIyqs98wupy1ybz4pWVi/kXXSzjIGTiP+wles78zM9CFzW1RbPvIpc
         3A7qg+LXRLKTY2oz3ZURex6T6BWtnFV24ZjWRhoY5ygQ3p/qpst8Q9JRK9Yigb6dZmX4
         GGyA==
X-Gm-Message-State: AB4q+uGyE0MA7RggX3YgqFVbbOXF6x3hQl1dUn+A6Dr8N8krFYns1Io5
	NMfyqE3k1jVIt3zyOZtZC9avEz7h8/Y1qF83w/pnQDOS9WVSjjV64+F2WeqPlQ==
X-Gm-Gg: AZFdTZcXaQAwOF5DuqlRcUfiL/6pASG6BIJlzKF4DVLMmfv0EFMyyxbTZ5Yzobk02MF
	Sw066l4Gx/QoV2nikfMEz3VyOVvm0BVwnlYHUgTH0DFsWvGEvqXYMjxWIqSYIp99qzCWQC9eCWq
	CaEi4VmCIK6/BNP/wQiUqw8m+CjtFe392lmlzOv+5o/yLrT++iMT6fwacBz69hSP0e9nKJIP5wn
	ojivltgcg1YQ67rVKU3uaXIPElASv4JQTLLPf9us2JTmQFEwmP0QgjATzfze/8i/EWbGFWwb0jB
	fvUp7/nUQjCt9IURxSIFO163rHd9uRIJpIxxgNj5MSuWdimSTahKNedyxcggZM4kBx4ufgRJj3L
	T/TYE4EIW+YI/n+xa1+uLARzqUHR7PBTTg51oNKQr4ZE3qs38en0k++wAo4FLlBcz0aSiD/AN0s
	ffbUYoUuLkRRS/vF9sLGS3azjHvn3b4b+rJxq7fMjhu/UlDfXsOgUeZs78UnwHhfrnOp2ykC9Dw
	zXDNWVFzvPkxda0pEBR6IZVkrnnIZ9a1ofP6+mi7Icxgm8+gklnAmrMMcQEGbYqc6Z7iMAAP8rv
	6TrmsiESKvgL3lQIKU7lZDzfhL6bQuLGsrHHopnOcGlyh5XWVZkOPbYy8FhusworQ0WrhO9GbYe
	cJX/bnNZZ8R2fBF6evGQq7fwN4w==
X-Received: by 2002:a05:651c:312c:b0:3c2:94f4:39fe with SMTP id 38308e7fff4ca-3c294f43ee3mr20441841fa.13.1798126919302;
        Thu, 24 Dec 2026 07:41:59 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm32273351fa.5.2026.12.24.07.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:41:58 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 3/3] btrfs: zoned: don't wait for a zone finish that nobody can do
Date: Thu, 24 Dec 2026 16:41:50 +0100
Message-ID: <20261224154152.827489-3-illofspeed@gmail.com>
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

When a data allocation on a zoned filesystem finds no active zone left
and no block group that it can finish, find_free_extent() can return
-EAGAIN. cow_file_range() and btrfs_new_extent_direct() then sleep
uninterruptibly until BTRFS_FS_NEED_ZONE_FINISH is cleared. The bit is
cleared when a zone finish returns an active zone. The wait was added on
the assumption that "there should be ongoing IOs that will finish a
block group". Nothing checks that assumption.

It does not hold when the only active data block group is the data
relocation block group reserved at mount time. That block group is
activated while it is empty. Without a running relocation no IO can fill
it, btrfs_zone_finish_one_bg() skips it and btrfs_zone_finish() returns
-EAGAIN for it. If it holds the last active zone available to data, the
first data write sleeps forever.

With a 2G null_blk device (64M zones, 8 max active zones), mkfs.btrfs
(btrfs-progs 7.3) with -d single -m dup, mount and

  dd if=/dev/zero of=/mnt/f bs=1M count=100

the async reclaim worker hangs and dd waits behind it for a metadata
reservation, in reserve_bytes(). The worker, on btrfs for-next
(25ded2c60db9):

  cow_file_range+0x405/0x840 [btrfs]
  run_delalloc_cow+0x8d/0x120 [btrfs]
  writepage_delalloc+0x349/0x7e0 [btrfs]
  extent_write_cache_pages+0x2b7/0xac0 [btrfs]
  btrfs_writepages+0x75/0x130 [btrfs]
  do_writepages+0xd0/0x170
  filemap_writeback+0xb8/0xe0
  start_delalloc_inodes+0xd9/0x3d0 [btrfs]
  btrfs_start_delalloc_roots+0x182/0x270 [btrfs]
  flush_space+0x3bd/0x660 [btrfs]
  do_async_reclaim_metadata_space+0x84/0x190 [btrfs]

(with btrfs-progs 6.14, whose mkfs leaves one more zone active, the same
happens with 9 max active zones). The device has 2 active zones left and
2 reserved for metadata. The others are the superblock zone, the SYSTEM
and METADATA DUP block groups and the empty data relocation block group.
With DUP metadata such a device has no active zone for data at all: one
for the superblock, six reserved for metadata, tree-log and system, one
for the data relocation block group. -ENOSPC is the answer that fits,
and the writer gets it only with this patch.

Decide this where the allocator is about to return -EAGAIN, so that both
callers are covered and neither wait needs a timeout:

- If a zone can be activated, continue with a new chunk.

- Return -EAGAIN, and let the caller wait, if a relocation is running,
  if there is an active data block group other than a data relocation
  block group with nothing allocated or reserved in it, or if a metadata
  or system block group holds an active zone above the reservation for
  them (reserved_active_zones is negative on that device). Only in the
  last case does finishing a metadata or system block group give data a
  zone.

- Otherwise return -ENOSPC. Nothing can be finished that gives data a
  zone.

A block group on conventional zones only is not counted. It is marked
active when it is loaded or created and holds no active zone, so
finishing it returns none.

btrfs_zone_finish_one_bg() returning -EAGAIN, for a block group that
still has reservations, goes through the same decision.

The check, the scan and the set of BTRFS_FS_NEED_ZONE_FINISH are done
under one hold of zone_active_bgs_lock. btrfs_can_activate_zone() set
the bit after dropping the lock and could leave a waiter asleep although
a zone was free. For the decision to hold, every path that returns an
active zone has to do it under that lock and clear the bit afterwards.
do_zone_finish() does: call_zone_finish() returns each zone under the
lock, before the block group is taken off the active list, and the bit
is cleared after that. btrfs_reset_device_zone() did neither: it returns
the zone if it is still marked active and did not wake anybody. Make it
take the lock and clear the bit when it returned an active zone. A zone
can be marked active there: when btrfs_zone_activate() gets a zone for
the first stripe of a block group and none for a later one, it keeps the
first, and the block group holds an active zone without being active. If
that block group is removed unused, the zone finish skips it and the
discard resets the zone and returns it. ("[REF,1/3] btrfs: zoned: avoid
partial zone activation leak on failure"
(<20261206161017.50644-2-waautomata@gmail.com>) deals with that leak.)
This was found by reading; I have not seen a writer miss that wake-up.
The chunk allocator skips zones that are not empty before it gets to its
own reset in btrfs_ensure_empty_zones(), except for the second zone of a
DUP device extent that starts on a conventional zone. As a waiter may
now wait only because a relocation is running, also wake the waiters
wherever BTRFS_FS_RELOC_RUNNING is cleared, also when the relocation is
cancelled before it starts.

In the reproducer the write now fails with -ENOSPC. When the error
comes at writeback, the data of a buffered write is lost and fsync
reports the error. That is still better than a reclaim worker that
sleeps forever and a writer that waits behind it.

What does not change:

- The wait at a negative reservation. When a metadata or system block
  group holds an active zone on a device whose reserved_active_zones is
  below zero, at -1 as at -2 and below, the allocation returns -EAGAIN
  as before and the writer sleeps until a zone is returned. Such a block
  group is finished when its last extent buffer is written, by a pivot
  in check_bg_is_active() or when it is removed. The waiting writer
  causes none of these, so without metadata writes that fill or switch
  the block group it can sleep without an end, with or without this
  patch. The patch only makes sure that this state is not answered with
  -ENOSPC, as a zone for data can still be returned there. It is not
  fixed in this series.

- While a relocation runs, also a background reclaim, the allocation
  waits as before. A relocation that itself waits for this writer is not
  detected.

The decision does not depend on how long an IO or a zone finish takes,
so a slow device does not see new errors.

Tested on btrfs for-next (25ded2c60db9, 7.4-rc7) with a debug kernel
with lockdep and BTRFS_ASSERT, null_blk in a VM, with this patch on
top of "btrfs: zoned: fix race when pivoting the active metadata block
group" and the two patches before it:

- The reproducer above hangs on plain for-next, without any of these
  patches, in 3 of 3 runs. With this patch 0 of 10 runs hang: dd,
  which does not call fsync, returns, a sync of the file reports
  -ENOSPC, and "btrfs check" is clean.

- Not tested on this base: the wait while relocation is marked as
  running and its end when the relocation is cancelled, and a
  reservation of -1 or -2 with a metadata block group that holds the
  zone above it, where the writer keeps waiting with and without this
  patch.

Not for stable as it is: the decision reads the active zone accounting
as it is since v7.4-rc6 (a negative reserved_active_zones is clamped to
zero for data, only stripes whose zone is active are charged, relocated
block groups give their zones back), and relies on two things that only
btrfs for-next has: finished zones are returned under
zone_active_bgs_lock, and the filesystem error paths clear
BTRFS_FS_NEED_ZONE_FINISH ("btrfs: zoned: don't wait for a zone finish
after a filesystem error", 45677fbe80a6). A backport needs those changes
first.

The analysis, the patch and this message were drafted and reviewed with
LLM assistants. I reviewed the change and checked the test results
against the logs.

Fixes: 2ce543f47843 ("btrfs: zoned: wait until zone is finished when allocation didn't progress")
Cc: <stable+noautosel@kernel.org> # needs the v7.4 active zone accounting first
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
 fs/btrfs/extent-tree.c |   8 +-
 fs/btrfs/relocation.c  |  15 +++
 fs/btrfs/zoned.c       | 209 ++++++++++++++++++++++++++++++++++++++---
 fs/btrfs/zoned.h       |   7 ++
 4 files changed, 226 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89..df516392c 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -4285,6 +4285,8 @@ static int can_allocate_chunk_zoned(struct btrfs_fs_info *fs_info,
 
 		if (ret == 1)
 			return 0;
+		else if (ret == -EAGAIN)
+			return btrfs_zone_finish_pending(fs_info, ffe_ctl->flags);
 		else if (ret < 0)
 			return ret;
 	}
@@ -4303,9 +4305,13 @@ static int can_allocate_chunk_zoned(struct btrfs_fs_info *fs_info,
 	 * caller to try again and hope it progress something by writing some
 	 * parts of the region. That is only possible for data block groups,
 	 * where a part of the region can be written.
+	 *
+	 * The caller may sleep until a zone is finished, so only ask for that
+	 * if some block group can still be finished. Otherwise this is a plain
+	 * -ENOSPC, unless an active zone was returned in the meantime.
 	 */
 	if (ffe_ctl->flags & BTRFS_BLOCK_GROUP_DATA)
-		return -EAGAIN;
+		return btrfs_zone_finish_pending(fs_info, ffe_ctl->flags);
 
 	/*
 	 * We cannot activate a new block group and no enough space left in any
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab..5c9e3ab70 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -3901,6 +3901,18 @@ out:
 	return &inode->vfs_inode;
 }
 
+/*
+ * A zoned data allocation may wait for a zone finish only because
+ * BTRFS_FS_RELOC_RUNNING was set, see btrfs_zone_finish_pending(). Let it check
+ * again wherever the bit is cleared, also when relocation is cancelled before
+ * it starts.
+ */
+static void wake_zone_finish_waiters(struct btrfs_fs_info *fs_info)
+{
+	if (btrfs_is_zoned(fs_info))
+		clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
+}
+
 /*
  * Mark start of chunk relocation that is cancellable. Check if the cancellation
  * has been requested meanwhile and don't start in that case.
@@ -3924,6 +3936,7 @@ static int reloc_chunk_start(struct btrfs_fs_info *fs_info)
 		/* On cancel, clear all requests. */
 		clear_and_wake_up_bit(BTRFS_FS_RELOC_RUNNING, &fs_info->flags);
 		atomic_set(&fs_info->reloc_cancel_req, 0);
+		wake_zone_finish_waiters(fs_info);
 		return -ECANCELED;
 	}
 	return 0;
@@ -3941,6 +3954,8 @@ static void reloc_chunk_end(struct btrfs_fs_info *fs_info)
 		btrfs_info(fs_info, "chunk relocation canceled during operation");
 	clear_and_wake_up_bit(BTRFS_FS_RELOC_RUNNING, &fs_info->flags);
 	atomic_set(&fs_info->reloc_cancel_req, 0);
+
+	wake_zone_finish_waiters(fs_info);
 }
 
 static struct reloc_control *alloc_reloc_control(struct btrfs_fs_info *fs_info)
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index ee2a72b12..373399d61 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -1172,6 +1172,7 @@ int btrfs_reset_device_zone(struct btrfs_device *device, u64 physical,
 			    u64 length, u64 *bytes)
 {
 	unsigned int nofs_flags;
+	bool freed_active = false;
 	int ret;
 
 	*bytes = 0;
@@ -1183,12 +1184,27 @@ int btrfs_reset_device_zone(struct btrfs_device *device, u64 physical,
 		return ret;
 
 	*bytes = length;
+	/*
+	 * Return the active zones under zone_active_bgs_lock, see
+	 * btrfs_can_activate_zone().
+	 */
+	spin_lock(&device->fs_info->zone_active_bgs_lock);
 	while (length) {
 		btrfs_dev_set_zone_empty(device, physical);
-		btrfs_dev_clear_active_zone(device, physical);
+		if (btrfs_dev_clear_active_zone(device, physical))
+			freed_active = true;
 		physical += device->zone_info->zone_size;
 		length -= device->zone_info->zone_size;
 	}
+	spin_unlock(&device->fs_info->zone_active_bgs_lock);
+
+	/*
+	 * An active zone was returned without going through do_zone_finish().
+	 * Let the tasks waiting for a zone finish retry their allocation.
+	 */
+	if (freed_active)
+		clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH,
+				      &device->fs_info->flags);
 
 	return 0;
 }
@@ -3049,21 +3065,19 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_info *fs_info, u64 flags)
 	return ret;
 }
 
-bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
+/*
+ * Check if there is a device with active zones left for a new block group with
+ * @flags. The caller holds chunk_mutex and zone_active_bgs_lock.
+ */
+static bool have_active_zones_left(struct btrfs_fs_devices *fs_devices, u64 flags)
 {
 	struct btrfs_fs_info *fs_info = fs_devices->fs_info;
 	struct btrfs_device *device;
 	bool ret = false;
 
-	if (!btrfs_is_zoned(fs_info))
-		return true;
-
-	if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
-		return false;
+	lockdep_assert_held(&fs_info->chunk_mutex);
+	lockdep_assert_held(&fs_info->zone_active_bgs_lock);
 
-	/* Check if there is a device with active zones left */
-	mutex_lock(&fs_info->chunk_mutex);
-	spin_lock(&fs_info->zone_active_bgs_lock);
 	list_for_each_entry(device, &fs_devices->alloc_list, dev_alloc_list) {
 		struct btrfs_zoned_device_info *zinfo = device->zone_info;
 		int reserved = 0;
@@ -3101,9 +3115,32 @@ bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
 		if (ret)
 			break;
 	}
-	spin_unlock(&fs_info->zone_active_bgs_lock);
-	mutex_unlock(&fs_info->chunk_mutex);
 
+	return ret;
+}
+
+bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
+{
+	struct btrfs_fs_info *fs_info = fs_devices->fs_info;
+	bool ret;
+
+	if (!btrfs_is_zoned(fs_info))
+		return true;
+
+	if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
+		return false;
+
+	mutex_lock(&fs_info->chunk_mutex);
+	spin_lock(&fs_info->zone_active_bgs_lock);
+	ret = have_active_zones_left(fs_devices, flags);
+	/*
+	 * Set the bit before dropping the lock. Active zones are returned
+	 * either under the lock (btrfs_reset_device_zone()) or before the
+	 * block group is removed from the active list under the lock
+	 * (do_zone_finish()), and the bit is cleared after that. So a zone
+	 * that this check did not see is returned after the bit is set, and
+	 * the bit is cleared after it is set.
+	 */
 	if (!ret) {
 		set_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
 		smp_mb__after_atomic();
@@ -3114,6 +3151,154 @@ bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
 		if (unlikely(BTRFS_FS_ERROR(fs_info)))
 			clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
 	}
+	spin_unlock(&fs_info->zone_active_bgs_lock);
+	mutex_unlock(&fs_info->chunk_mutex);
+
+	return ret;
+}
+
+/*
+ * Check if finishing a metadata or system block group gives an active zone to
+ * data. Its zones go back to the reservation for metadata and system block
+ * groups, see call_zone_finish(). Data gets them only on a device where more
+ * such zones are active than are reserved, that is where the reservation is
+ * negative. The caller holds zone_active_bgs_lock.
+ */
+static bool zone_finish_frees_data_zone(const struct btrfs_block_group *block_group)
+{
+	const struct btrfs_chunk_map *map = block_group->physical_map;
+
+	lockdep_assert_held(&block_group->fs_info->zone_active_bgs_lock);
+
+	for (int i = 0; i < map->num_stripes; i++) {
+		const struct btrfs_device *device = map->stripes[i].dev;
+		const struct btrfs_zoned_device_info *zinfo = device->zone_info;
+
+		/* A missing device has no zone_info. */
+		if (!device->bdev || !zinfo->max_active_zones)
+			continue;
+
+		if (zinfo->reserved_active_zones < 0 &&
+		    test_bit(map->stripes[i].physical >> zinfo->zone_size_shift,
+			     zinfo->active_zones))
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Decide what a data allocation should do when it cannot activate a new zone
+ * and could not finish a block group.
+ *
+ * Returning -EAGAIN makes the callers of btrfs_reserve_extent() sleep until
+ * BTRFS_FS_NEED_ZONE_FINISH is cleared, which happens when an active zone is
+ * returned, or when relocation ends. Only ask for that if some active block
+ * group can still be finished and that gives an active zone to data. This does
+ * not bound the wait: a block group that can be finished is not finished at a
+ * known time.
+ *
+ * Return 0 if a zone can be activated now, -EAGAIN if the caller should wait
+ * for a zone to be finished, and -ENOSPC if no active block group can be
+ * finished in its current state with a zone for data as the result.
+ */
+int btrfs_zone_finish_pending(struct btrfs_fs_info *fs_info, u64 flags)
+{
+	struct btrfs_block_group *block_group;
+	bool pending = false;
+	int ret = 0;
+
+	mutex_lock(&fs_info->chunk_mutex);
+	spin_lock(&fs_info->zone_active_bgs_lock);
+
+	/*
+	 * The check and the scan below see one state, because an activation
+	 * takes the zone and adds its block group to the list under the same
+	 * lock. If a zone can be activated, nobody has to wait.
+	 */
+	if (have_active_zones_left(fs_info->fs_devices, flags))
+		goto out_clear;
+
+	/*
+	 * Set the bit before looking for a zone finish to wait for, under the
+	 * lock, as btrfs_can_activate_zone() does: a zone that is returned
+	 * after the check above, or a relocation that ends after the test
+	 * below, clears the bit after it is set.
+	 */
+	set_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
+	/*
+	 * Order the bit before the tests of BTRFS_FS_RELOC_RUNNING and of the
+	 * filesystem error below. Pairs with the clears where relocation stops
+	 * and in the error paths, see btrfs_can_activate_zone().
+	 */
+	smp_mb__after_atomic();
+
+	/* A running relocation can fill the data relocation block group. */
+	if (test_bit(BTRFS_FS_RELOC_RUNNING, &fs_info->flags))
+		pending = true;
+
+	list_for_each_entry(block_group, &fs_info->zone_active_bgs,
+			    active_bg_list) {
+		if (pending)
+			break;
+
+		/*
+		 * A block group on conventional zones only is active from the
+		 * start and holds no active zone, so finishing it returns none.
+		 */
+		if (!test_bit(BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE, &block_group->runtime_flags))
+			continue;
+
+		/*
+		 * A metadata or system block group is finished when its last
+		 * extent buffer is written, by a pivot in check_bg_is_active(),
+		 * or when it is removed. Wait for that only if it gives a zone
+		 * to data.
+		 */
+		if (!(block_group->flags & BTRFS_BLOCK_GROUP_DATA)) {
+			pending = zone_finish_frees_data_zone(block_group);
+			continue;
+		}
+
+		/*
+		 * Without relocation, a data relocation block group that was
+		 * never allocated from has no IO that can fill it, and
+		 * btrfs_zone_finish() refuses to finish it. Any other active
+		 * data block group is counted as before: the end IO of its
+		 * last extent, btrfs_zone_finish_one_bg() once its
+		 * reservations are gone, relocation or removal may finish it.
+		 */
+		spin_lock(&block_group->lock);
+		if (block_group->alloc_offset || block_group->reserved ||
+		    !test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
+			      &block_group->runtime_flags))
+			pending = true;
+		spin_unlock(&block_group->lock);
+	}
+
+	if (pending) {
+		spin_unlock(&fs_info->zone_active_bgs_lock);
+		mutex_unlock(&fs_info->chunk_mutex);
+		/*
+		 * No zone gets finished after a filesystem error, see
+		 * btrfs_can_activate_zone(). The waiters test for the error
+		 * when they are woken up.
+		 */
+		if (unlikely(BTRFS_FS_ERROR(fs_info)))
+			clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
+		return -EAGAIN;
+	}
+	ret = -ENOSPC;
+
+out_clear:
+	/*
+	 * Either a zone can be activated now, or nobody is going to clear the
+	 * bit. Clear it before dropping the lock, so that it is not seen set
+	 * without a reason, and so that other waiters check again.
+	 */
+	clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
+	spin_unlock(&fs_info->zone_active_bgs_lock);
+	mutex_unlock(&fs_info->chunk_mutex);
 
 	return ret;
 }
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 5d2236a96..30a11c530 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -88,6 +88,7 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group);
 int btrfs_zone_finish(struct btrfs_block_group *block_group);
 void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group);
 bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags);
+int btrfs_zone_finish_pending(struct btrfs_fs_info *fs_info, u64 flags);
 int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical,
 			     u64 length);
 void btrfs_schedule_zone_finish_bg(struct btrfs_block_group *bg,
@@ -251,6 +252,12 @@ static inline bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices,
 	return true;
 }
 
+static inline int btrfs_zone_finish_pending(struct btrfs_fs_info *fs_info,
+					    u64 flags)
+{
+	return 0;
+}
+
 static inline int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info,
 					   u64 logical, u64 length)
 {
