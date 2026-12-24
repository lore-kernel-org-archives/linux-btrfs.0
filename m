Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126920;
	b=Eg8Xdje2TEK0PH0Pk3Y3eCj9eFqHQ9sHmNNHCRPJWT33zzFQ3Kqbz9AXhRjM2YKMsFoq
	 L2rXMcMA/UF0yCfCwbepc9kHk8ORacYc2qEJwBnBELyuf0shgjKPXbL8j51MJLBVncDdA
	 eIEhPM8iP0gQ8JjCHvOrvoDP04So+EdJoFcjBrCQcDdhdCXr+LKOHoxW3OJn0TdkJFo/9
	 b2wlvU19dF8kd4zz44kjVPZ0pSrgPiWVpzK90i90ugB4DAtsF2nlo5Zmum7hw749ztVmR
	 0UmR2/0CwqjkEC2M3vhmKLFcRz9efmHmmEZjAFDmAwOK9mJiJVvKlPQeX1kxIMzar7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gAyEQiM3sLZXJDa1zmOh2/Ato4m8ERzn2sK81ZjAFk4=;
	b=xhGutcI2Oc8YvwuFjUsj73CcnJKOoLiYt2J2BBpcnksJ+Kcbk8vQ0wkCxAD+OlqSeqXw
	 GkvBz+tf1Lrth/3zQGLXXHhBTXqV1v4mlCzj6U6MpEDrefXtfX5TqqoZFqNQplulyLKiQ
	 SK8ko5PjptlKocBZs0vZHig/bBeDoc2VHGK9On4Krv03c6r0OYJl7JcXf3fYeltCPzjRi
	 hWOV+4+W9oWbXbfJBDctEcFQh05dwrIbT7/hd82UpSGVXJbuHkntHfIhvHDqTfIg7HGzb
	 42ZNRX732kWeDkHaEtN0zDC8Eyxo5cjA79I2MkP9xSJRwvZ+vakoKTQ9llsJLamCXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyPDXghf;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDDF606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 15:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyPDXghf
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so29052541fa.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 07:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126918; x=1798731718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gAyEQiM3sLZXJDa1zmOh2/Ato4m8ERzn2sK81ZjAFk4=;
        b=KyPDXghfwjtP0Ca9f0s2+4E3UuoR3W9eqT7MyXhERGKzARe8+p81tvVE5WA5U08KxM
         8uDbMDi7fW1R9SkzFiPQjnBBiaXfddn2OGThZs4QOWTm6sUkdG16Ks3RhScIMYjf/h9m
         Og+Xj0GY0MNvDbIRbbR4qLSQqitqU0dje//GDtvSpmXKkx4pkJnsUHUjMOl1Qw3+FIja
         GHrfLUhWtM34Cw3xXU+FW4o4yZS3Q1RZCwt9MOmBABRbGMNBIJNEHkgvNW29pFJY89Pf
         cQVaH8BI2sqtHQVV3rDkfypwb9CQQny81DNm0fUtR2GhRhJNaJU44IGrusfm++KwEX7N
         z5FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126918; x=1798731718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gAyEQiM3sLZXJDa1zmOh2/Ato4m8ERzn2sK81ZjAFk4=;
        b=DAnpRYM6QHLedUvvbIekzzjgPeJJORLFTOPBNI/NBsbAFKOdP88LFopg0TvPoyHL0y
         gEqSu7rkPm9w0F6WRPRWw0pGc0D5DCt2TGTSOhLLLSZBRqPfMJAdZyq07ke0EP+N1pId
         vcSM300I9F8DMp4hQshB3oDmBb3zDy1DRlegaGyASONoe7VCr0ZFXyw0suClDE+x4InI
         tuQGdJr7O4miE/GFbqzALvgvd4NWTA1powf3QBas8frs6Dx2w5wtTMv19yVjygSVXjQr
         Vc8XYnIUDhAwSIe77f0uITYSGMr9Lf4qXoq1FFYG85sL0ZBBMK8ZnWAT2riNrbaUYKw+
         y4LA==
X-Gm-Message-State: AB4q+uHifSF9qoIyZzecKd5lwj+25P9Ob/hN4txC2HeaULzwBma5vLs9
	6ZOVIxibJOYO0crsa0DaqE1d1+jn2hspVWVQFEfhyXS1CTIDKN35aeAsCDwXNQ==
X-Gm-Gg: AZFdTZfGU3UdCMqicOCytsLyQAODVN1tfNUy2oKNvVulGr0KlV+5VFHm1s+s1x3gtay
	DPnf368mHG8vF6mgAldJVmDJ0q9S6Bi20y/n4qOL+nIa1h8kKrAl5NDNh4xe5/SDefrbzmORWdK
	NfWZA1H9ncG3SdIqBdrqaXj6pE33ELa1nCULfi9Db/tzOKzuo5A77pjtAxmKx+hgO6nssUFJwhw
	X1uGH2QLSYNC8//nxAs/O/+0JohC4bBINJ8rdoR7fTOyRjeEtsb3H3Uh/GFclaMC0Ymzlnb8wGv
	3AmLTZscrur7IlctKxRDQVXbDjrKqjfuRsvSPFXQ36tEj+GQrfZtplA+YJWQfDdAXqHrGUTO/ik
	ucWWgVashVL6CvqBYOpw6K8mSvQtNv05/FD//5UXX+nKe3Vob8UfvtmdmnfJXsrbp0Rx/OUruNr
	yzdJB36G87diuHzhtOIKfTD76LMIEkXiDsCqvOABj7jEin5oIXJZk9eaRId4S5jRhBUJSYp6Bd2
	wES8Ay6QwiPNC815QyUt4kdpStBLkUsuLDxyCJD2rdBvkVadmXiNNwdbHJlfFfZBeNQAr65mlry
	zpdvXNdVYoY03rjpoy6sZ5n4kUYX+25BpgRB6NkkX6GALUou8365rfm9b2AjpdjMkTZUXHUNkZz
	RSVJ0RQzgR3+h1/WWpqTJTnZ4OQ==
X-Received: by 2002:a2e:b8cb:0:b0:3a9:9c1f:1b9e with SMTP id 38308e7fff4ca-3c253589d89mr23516261fa.4.1798126917686;
        Thu, 24 Dec 2026 07:41:57 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm32273351fa.5.2026.12.24.07.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:41:56 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 2/3] btrfs: zoned: pivot away from an untracked active block group
Date: Thu, 24 Dec 2026 16:41:49 +0100
Message-ID: <20261224154152.827489-2-illofspeed@gmail.com>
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

check_bg_is_active() activates a metadata or system block group when it
is first written. If no active zone is left, it makes room by finishing
the previous block group of the same type, but only the one tracked in
fs_info->active_{meta,system}_bg, and it tracks only block groups that
it activated itself. A block group that was already active at mount
time is not tracked. When nothing is tracked and the activation fails,
nothing is finished. In a transaction commit the write of the extent
buffer then returns -EAGAIN and the transaction is aborted.

On btrfs for-next (25ded2c60db9, 7.4-rc7) this happens with a 2 GiB
null_blk device with 64 MiB zones and zone_max_active=11, "mkfs.btrfs
-O zoned -d single -m dup" (btrfs-progs 6.14), mount, write 100 MiB
with conv=fsync, unmount, mount, "btrfs scrub start -B", then "sync -f":

  BTRFS error (device s25t): error while writing out transaction: -EAGAIN
  BTRFS error (device s25t state A): Transaction 14 aborted (-EAGAIN)

With btrfs-progs 7.3 the same sequence commits at this limit (3 of 3
runs). I did not look for the limit at which it aborts with that
version.

Other postings deal with the same state:

- "[v4,2/4] btrfs: zoned: recover active non-data block group roles on
  mount" (<c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>)
  assigns the roles at mount and finishes the other active block groups
  there. The review asked whether that is reached on a read-only mount,
  and the author deferred the patch.
- "[REF,2/3] btrfs: zoned: track active metadata and system block groups
  on mount" (<20261206161017.50644-3-waautomata@gmail.com>) tracks the
  first active block group of each type at mount and finishes nothing.
- "[REF,3/3] btrfs: zoned: finish active block groups when metadata
  activation fails" (<20261206161017.50644-4-waautomata@gmail.com>)
  finishes data and then metadata block groups when the activation
  fails.

This patch changes nothing at mount. Which of the active metadata block
groups was the tree-log one is not recorded on disk, so a role assigned
at mount is a guess, and finishing the rest needs a writable device.
Here a block group is only looked for where the write would fail
otherwise, and a read-only mount finishes no zone. A block group also
loses its tracking after the mount, when the pivot gives up on it with
-EAGAIN and clears the pointer while the block group stays active; that
case is covered as well. With tracking at mount as in [REF,2/3] the
lookup is still needed for the block groups that stay untracked, and
works unchanged, as it only runs when nothing is tracked.

So when nothing is tracked and the activation fails, look for another
active block group of the same type, skipping the tree-log block group,
block groups on conventional zones only, which hold no active zone,
block groups that are already being finished and block groups that hold
no active zone on a device that has too few of them left for the new
block group. Prefer one without unsent IO, then the one with the least
unallocated space. Track it and pivot away from it as from a tracked
one. If it has unsent IO, the pivot gives up as it does for a tracked
block group and the block group stays tracked. A transaction commit then
flushes it and retries the extent buffer, see "btrfs: zoned: fix race
when pivoting the active metadata block group"
(<20261221085439.mp-90865885@gmail.com>); other writers skip the extent
buffer. The same is done when another task allocates from the selected
block group while the pivot has dropped zoned_meta_io_lock, and the
finish returns -EAGAIN. Tracking was empty before and would be empty
again otherwise, so the commit would see no change and abort instead of
retrying.

That retry ends. The next round finds the block group tracked and goes
on only if extent buffers were submitted, if the block group left the
active list, or if something was allocated from it again. The zone
capacity and the number of active block groups limit that. If the finish
returns -EAGAIN again in that round, the existing code clears the
pointer as for any tracked block group; the commit sees that change as
well, and the round after it selects the block group again. The finish
returns -EAGAIN only for unsent extent buffers. A failed zone finish
returns another error and takes the block group off the active list,
too.

A device has too few active zones left if btrfs_zone_activate() would
fail on it: the stripes that the new block group has there are counted
against the zones that are left, so a DUP block group with one zone left
still needs one. A stripe whose zone is already active is not counted,
as in btrfs_zone_activate() since the previous patch. Finishing a block
group that only holds zones on other devices would waste its space, and
the activation would fail again. The activation and the search are done
under one hold of zone_active_bgs_lock, so that no zone finish returns a
zone and no activation takes one between the failed activation and the
search, which would hide the shortage or the block group to select.
btrfs_zone_activate() is split into a locked part for that; its other
callers do not change. btrfs_reset_device_zone() returns a zone without
that lock when it resets a zone that a partial activation left active,
after that block group was removed unused; "btrfs: zoned: don't wait for
a zone finish that nobody can do", the next patch, puts that under the
lock. If such a zone comes back in between and ends the shortage, the
search selects nothing and the write of the extent buffer fails, as it
does without this patch when the zone comes back right after the failed
activation.

One pivot may not be enough. With a profile on several devices the
selected block group may hold an active zone on only one of the devices
that need one, and a block group with a SINGLE profile returns only one
zone to a new DUP one. So after a pivot that finished a block group,
start over: activate the new block group, or select the next block group
to pivot away from. An activation in between can take the zone on one
device and fail on another one; the previous patch lets a later round
complete it. This ends: every round takes one block group off the
active list, and a finished block group is not activated again. The
search does not prefer a block group that returns more zones, so it can
finish more block groups than the best choice would.

Activation is still not guaranteed, e.g. when the active zones that are
needed are held by data, by the tree-log block group or by block groups
with unsent IO. The write then fails as it does without this patch. The
unallocated rest of a finished block group is lost until the block group
is reclaimed, as with every pivot. As in the existing pivot,
do_zone_finish() does not account that rest as zone_unusable while the
block group is writable; "[v4,2/4] btrfs: zoned: recover active non-data
block group roles on mount", named above, contains a change for that.

This depends on the pivot race fix named above: the adopted block group
goes through the pivot, which needs its own reference and the restart.
With several devices it also needs the previous patch, see there.

Tested on btrfs for-next (25ded2c60db9) with a debug kernel with lockdep
and BTRFS_ASSERT, null_blk in a VM, 10 runs per kernel. "Unpatched" is
plain for-next 25ded2c60db9; every patched kernel also has the pivot
race fix. With the sequence above the transaction was aborted with
-EAGAIN in 10 of 10 runs unpatched. With this patch and the previous
one, 10 of 10 runs completed without an abort or a lockdep report, and
"btrfs check" was clean.

With RAID1 metadata on three devices with different active zone limits,
two untracked metadata block groups and no active zone left on the third
device, the commit aborted with -EAGAIN in 10 of 10 runs unpatched. With
this patch and the previous one, 10 of 10 finished the block group that
holds an active zone on the third device and committed without an abort.
With no active zone left on two of the devices and no block group that
holds a zone on both, 10 of 10 runs aborted unpatched. With this patch
and the previous one, 10 of 10 finished two block groups and committed,
in both pivot orders. When the first pivot frees the device of the new
block group's first stripe, this patch without the previous one aborted
in 10 of 10 runs (the retry fails on the stripe that is already active);
in the other order it committed in 10 of 10.

Not marked for stable: older kernels first hit a scrub hang in
btrfs_zoned_activate_one_bg(), which btrfs for-next removed and which is
not in mainline yet, so a backport would need that change as well.

The analysis, the patch and this message were drafted and reviewed with
LLM assistants. I reviewed the change and checked the test results
against the logs.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
Cc: <stable+noautosel@kernel.org> # needs the removal of btrfs_zoned_activate_one_bg()
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
 fs/btrfs/zoned.c | 210 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 200 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 258a71f00..ee2a72b12 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -71,6 +71,7 @@
 
 static void wait_eb_writebacks(struct btrfs_block_group *block_group);
 static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_written);
+static bool zone_activate_locked(struct btrfs_block_group *block_group);
 
 static inline bool sb_zone_is_full(const struct blk_zone *zone)
 {
@@ -2203,6 +2204,145 @@ out:
 	}
 }
 
+/*
+ * Check if @device has too few active zones left to activate the stripes that
+ * @block_group, a metadata or system block group, has on it. This makes the
+ * same decisions as btrfs_zone_activate(), without taking a zone. As there, a
+ * stripe whose zone is already active needs none, e.g. after an activation
+ * that failed on another device, and a stripe on a conventional zone needs one.
+ */
+static bool device_lacks_active_zones(const struct btrfs_device *device,
+				      const struct btrfs_block_group *block_group)
+{
+	const struct btrfs_chunk_map *map = block_group->physical_map;
+	const struct btrfs_zoned_device_info *zinfo = device->zone_info;
+	int left;
+
+	lockdep_assert_held(&block_group->fs_info->zone_active_bgs_lock);
+
+	/* A missing device has no zone_info. */
+	if (!device->bdev || !zinfo->max_active_zones)
+		return false;
+
+	left = atomic_read(&zinfo->active_zones_left);
+	for (int i = 0; i < map->num_stripes; i++) {
+		if (map->stripes[i].dev != device)
+			continue;
+		if (test_bit(map->stripes[i].physical >> zinfo->zone_size_shift,
+			     zinfo->active_zones))
+			continue;
+		if (left <= 0)
+			return true;
+		left--;
+	}
+
+	return false;
+}
+
+/*
+ * Check if finishing @bg returns an active zone that the activation of
+ * @block_group needs: an active zone on a device that has too few of them left.
+ */
+static bool pivot_returns_zone_for(const struct btrfs_block_group *bg,
+				   const struct btrfs_block_group *block_group)
+{
+	const struct btrfs_chunk_map *map = bg->physical_map;
+
+	for (int i = 0; i < map->num_stripes; i++) {
+		const struct btrfs_device *device = map->stripes[i].dev;
+
+		if (device_lacks_active_zones(device, block_group) &&
+		    test_bit(map->stripes[i].physical >> device->zone_info->zone_size_shift,
+			     device->zone_info->active_zones))
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Activate @block_group when fs_info->active_{meta,system}_bg is not set. If a
+ * device has too few active zones left for that, find an active block group of
+ * the same type to pivot away from instead, e.g. one that was already active at
+ * mount time. Both are done under zone_active_bgs_lock, so that no zone is
+ * returned or taken between the failed activation and the search.
+ *
+ * Skip the tree-log block group, which is handled separately, and block groups
+ * without sequential zones or already being finished, as finishing those
+ * returns no active zone. Also skip block groups that hold no active zone on a
+ * device that lacks one for @block_group. The selected one may still return
+ * fewer zones than @block_group needs; the caller then comes back for another.
+ *
+ * Return: true if @block_group is active now. Otherwise false, with *@tgt_ret
+ * set to the block group to pivot away from, with a reference held, or to NULL.
+ */
+static bool activate_or_find_pivot_target(struct btrfs_block_group *block_group,
+					  struct btrfs_block_group **tgt_ret)
+{
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
+	const u64 type = (block_group->flags & BTRFS_BLOCK_GROUP_TYPE_MASK);
+	struct btrfs_block_group *bg;
+	struct btrfs_block_group *tgt = NULL;
+	bool tgt_unsent = false;
+	u64 min_avail = U64_MAX;
+	u64 treelog_bg;
+
+	lockdep_assert_held(&fs_info->zoned_meta_io_lock);
+
+	spin_lock(&fs_info->treelog_bg_lock);
+	treelog_bg = fs_info->treelog_bg;
+	spin_unlock(&fs_info->treelog_bg_lock);
+
+	*tgt_ret = NULL;
+	spin_lock(&fs_info->zone_active_bgs_lock);
+	if (zone_activate_locked(block_group)) {
+		spin_unlock(&fs_info->zone_active_bgs_lock);
+		return true;
+	}
+	list_for_each_entry(bg, &fs_info->zone_active_bgs, active_bg_list) {
+		bool unsent;
+		u64 avail;
+
+		if (bg == block_group || bg->start == treelog_bg ||
+		    (bg->flags & BTRFS_BLOCK_GROUP_TYPE_MASK) != type ||
+		    !test_bit(BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE, &bg->runtime_flags) ||
+		    !pivot_returns_zone_for(bg, block_group))
+			continue;
+
+		spin_lock(&bg->lock);
+		/*
+		 * do_zone_finish() sets ZONE_FINISHING before it finishes the
+		 * zones and clears it when it removes the block group from the
+		 * list. Finishing it again here would only wait for that.
+		 */
+		if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &bg->runtime_flags)) {
+			spin_unlock(&bg->lock);
+			continue;
+		}
+		avail = bg->zone_capacity - bg->alloc_offset;
+		unsent = (bg->meta_write_pointer < bg->start + bg->alloc_offset);
+		spin_unlock(&bg->lock);
+
+		/*
+		 * Prefer a block group without unsent IO, as the pivot cannot
+		 * always wait for it. Then prefer the least unallocated space,
+		 * as finishing the block group wastes it.
+		 */
+		if (!tgt || (tgt_unsent && !unsent) ||
+		    (unsent == tgt_unsent && avail < min_avail)) {
+			tgt = bg;
+			tgt_unsent = unsent;
+			min_avail = avail;
+		}
+	}
+	if (tgt)
+		btrfs_get_block_group(tgt);
+	spin_unlock(&fs_info->zone_active_bgs_lock);
+
+	*tgt_ret = tgt;
+	return false;
+}
+
 static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 			       struct btrfs_block_group **active_bg)
 {
@@ -2227,11 +2367,29 @@ again:
 		}
 	} else if (*active_bg != block_group) {
 		struct btrfs_block_group *tgt = *active_bg;
+		bool activated = false;
+		bool adopted = false;
 
 		/* zoned_meta_io_lock protects fs_info->active_{meta,system}_bg. */
 		lockdep_assert_held(&fs_info->zoned_meta_io_lock);
 
+		/*
+		 * Only block groups activated here are tracked in *active_bg,
+		 * but others, like those already active at mount time, hold
+		 * active zones too. If nothing is tracked and no zone is left
+		 * for @block_group, track one of those and pivot away from it.
+		 */
+		if (!tgt) {
+			activated = activate_or_find_pivot_target(block_group, &tgt);
+			if (!activated && !tgt)
+				return false;
+			*active_bg = tgt;
+			adopted = !activated;
+		}
+
 		if (tgt) {
+			int ret;
+
 			/*
 			 * If there is an unsent IO left in the allocated area,
 			 * we cannot wait for them as it may cause a deadlock.
@@ -2250,8 +2408,19 @@ again:
 			btrfs_get_block_group(tgt);
 			btrfs_zoned_meta_io_unlock(fs_info);
 			wait_eb_writebacks(tgt);
-			do_zone_finish(tgt, true);
+			ret = do_zone_finish(tgt, true);
 			btrfs_zoned_meta_io_lock(fs_info);
+
+			/*
+			 * -EAGAIN: @tgt has unsent IO, e.g. from an allocation
+			 * while the lock was released, and stays active. Keep
+			 * it tracked if it was adopted above. A transaction
+			 * commit then sees the change, flushes it and retries.
+			 */
+			if (adopted && ret == -EAGAIN && *active_bg == tgt) {
+				btrfs_put_block_group(tgt);
+				return false;
+			}
 			if (*active_bg == tgt) {
 				btrfs_put_block_group(tgt);
 				*active_bg = NULL;
@@ -2276,8 +2445,18 @@ again:
 			 */
 			if (*active_bg)
 				goto again;
+
+			/*
+			 * One pivot may not return a zone on every device that
+			 * lacks one, or not as many as a DUP block group needs.
+			 * Start over, too, to activate our block group or to
+			 * find the next one to pivot away from. A finished
+			 * block group is not found again, so this ends.
+			 */
+			if (!ret)
+				goto again;
 		}
-		if (!btrfs_zone_activate(block_group))
+		if (!activated && !btrfs_zone_activate(block_group))
 			return false;
 		if (*active_bg != block_group) {
 			ASSERT(*active_bg == NULL);
@@ -2442,7 +2621,7 @@ int btrfs_sync_zone_write_pointer(struct btrfs_device *tgt_dev, u64 logical,
  *
  * Return: true on success, false otherwise
  */
-bool btrfs_zone_activate(struct btrfs_block_group *block_group)
+static bool zone_activate_locked(struct btrfs_block_group *block_group)
 {
 	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_chunk_map *map;
@@ -2453,15 +2632,10 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 	bool new;
 	int i;
 
-	if (!btrfs_is_zoned(block_group->fs_info))
-		return true;
-
-	if (unlikely(btrfs_is_testing(fs_info)))
-		return true;
+	lockdep_assert_held(&fs_info->zone_active_bgs_lock);
 
 	map = block_group->physical_map;
 
-	spin_lock(&fs_info->zone_active_bgs_lock);
 	spin_lock(&block_group->lock);
 	if (test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags)) {
 		ret = true;
@@ -2529,13 +2703,29 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 	/* For the active block group list */
 	btrfs_get_block_group(block_group);
 	list_add_tail(&block_group->active_bg_list, &fs_info->zone_active_bgs);
-	spin_unlock(&fs_info->zone_active_bgs_lock);
 
 	return true;
 
 out_unlock:
 	spin_unlock(&block_group->lock);
+	return ret;
+}
+
+bool btrfs_zone_activate(struct btrfs_block_group *block_group)
+{
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
+	bool ret;
+
+	if (!btrfs_is_zoned(fs_info))
+		return true;
+
+	if (unlikely(btrfs_is_testing(fs_info)))
+		return true;
+
+	spin_lock(&fs_info->zone_active_bgs_lock);
+	ret = zone_activate_locked(block_group);
 	spin_unlock(&fs_info->zone_active_bgs_lock);
+
 	return ret;
 }
 
