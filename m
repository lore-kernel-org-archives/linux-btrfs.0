Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518978;
	b=kiKnV+tIE+vhPoJmDXqOORKLEbOXQpFPuomNMzblAWh7z/HHvsRLUqphwKSwlpkHRXGw
	 hAfeUJbB9yWibmbOWxIXgGs8V05HAyppIv55UGyJKkFqrEvNbiWIV3juhyOEOKvkRSIp/
	 pBjI/aQ+PS/tf141YosmTCiFjU+OtFOpov8WI/tz3wPakou4LM84ZXcIMrCF9AyxAJyv/
	 QLYEHsMTMWC/KolxWFxaBjzl/y3o13OnSEKcFpQ8SRkWvccTeGyftHmoQHR6xNMW+YhD3
	 C1mJkyC1lgOtlWmsmeWm3F2mTebgbFIk/igG/FjkQ00MVKm1BueFdzjlwr1kVDjPLjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518978;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AduXB+FQ8cKlnMaLvFV/o+XDasq2CknFuYA7tPrTE04=;
	b=m+crv5WdCPuxU+jsPPHy40c6Y77H0NLrvctXD7pTF7QVGt6CWMFCvTpk5jNMD1+yXyuO
	 /Xz8kYb9Ri/dfwnxV+SKBTln2gT9xzwHu6hoxRc+7g9XeTRFXONuoFk/9GuIbDqFMh/3H
	 1yAnyj4HSOUgxWPOGrvq+mFTjzB8JyfuClJyoseQKsw1stoLe56RoHxNmNWceefYf+fn3
	 A1s40B4aBU3bxjGcbVtWghflQdbqQMmEcIDSynZxrHfAkFHYDIjqvyULCdimidOf2rCO8
	 ec73dA2wC0qgK6nZqwgQXO3mBWOkUtwyjSlugmAV7+WnmEDhiUmvy9RXxTBk8ETKNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0D6B606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 14:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMB2Pcd49iNrxeoFAA--.14070S2;
	Thu, 17 Dec 2026 22:49:28 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wAXAVd39iNrKPQGAA--.19050S2;
	Thu, 17 Dec 2026 22:49:27 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: linux-btrfs@vger.kernel.org,
	dsterba@suse.com,
	mason@kernel.org
Cc: Quan Sun <m202672221@hust.edu.cn>,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH] btrfs: drop sprout chunk maps before releasing the failed device
Date: Thu, 17 Dec 2026 22:49:25 +0800
Message-ID: <20261217144925.3239031-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IQEQrMB2Pcd49iNrxeoFAA--.14070S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxKrWDAry7urW3XFyruFWktFb_yoW7GF43pF
	s8WFn8KrWDGrnrWrs3Cw40qr4Fkw4vkay5Jr9xAFWFka43JryaqrZ2ka45Z34qyrZ5JF4j
	qFy5t34UuF4DAF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHjb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1DMx
	kIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUv6pPUUUUU
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

init_first_rw_device() sets up the first metadata and system chunks of a
sprout filesystem in memory only, so that the allocation cannot fail with
-ENOSPC against the read-only seed block groups.  Nothing is written to
the btrees at that point.

If a later step of the device add fails, error_sysfs() releases the new
device without removing the chunk maps that point back at it, since no
other structure records them.  fs_info->mapping_tree is then left with
stripes referencing freed memory, and at unmount btrfs_mapping_tree_free()
takes device->alloc_state.lock through a dangling stripe->dev pointer:

  BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
   btrfs_clear_extent_bit_changeset+0x10a
   btrfs_mapping_tree_free+0x1d7
   close_ctree+0x798

Reproduced by adding a device too small to hold the first writable chunk
to a filesystem mounted from a seeding device (btrfstune -S 1), which
makes BTRFS_IOC_ADD_DEV fail with -ENOSPC after btrfs_setup_sprout(), and
unmounting afterwards.

The block groups created along with the maps are left alone: they hold no
pointer to the device and are released by btrfs_free_block_groups() as
usual.  On a zoned filesystem a block group keeps a reference to its map
in ->physical_map, so release that one first, the same way
btrfs_load_block_group_zone_info() does on its own error path.

This is the third reference to a failed sprout device that the error path
has to detach: "btrfs: detach failed sprout device from transaction update
list" and "btrfs: restore active device pointers after failed sprout"
already took care of post_commit_list and latest_dev.  Only the seeding
path is affected because init_first_rw_device() is only called there.

Fixes: 2b82032c34ec ("Btrfs: Seed device support")
Reported-by: Lei Guo <M202572300@hust.edu.cn>
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 fs/btrfs/volumes.c | 66 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 65 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 88a337e3d..fcaabf7bf 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2856,6 +2856,68 @@ static void btrfs_rollback_sprout(struct btrfs_fs_info *fs_info,
 	free_fs_devices(seed_devices);
 }
 
+/*
+ * Drop the chunk maps that init_first_rw_device() set up for a sprout device
+ * that is about to be released.
+ *
+ * Those chunks are only created in memory: init_first_rw_device() deliberately
+ * avoids touching the btrees so that the allocation cannot fail with -ENOSPC
+ * against the read-only seed block groups.  If a later step of the device add
+ * fails, nothing else records them, so the maps are the last references to
+ * @device and btrfs_free_device() would leave fs_info->mapping_tree pointing
+ * at freed memory.  btrfs_mapping_tree_free() dereferences those stripes at
+ * unmount.
+ *
+ * The block groups created along with the maps are left in place: they hold no
+ * pointer to @device and are freed by btrfs_free_block_groups() as usual.  On a
+ * zoned filesystem a block group keeps a reference to its map in ->physical_map,
+ * so release that one first, the same way btrfs_load_block_group_zone_info()
+ * does on its own error path.
+ */
+static void btrfs_remove_sprout_chunk_maps(struct btrfs_fs_info *fs_info,
+					   struct btrfs_device *device)
+{
+	lockdep_assert_held(&fs_info->chunk_mutex);
+
+	for (;;) {
+		struct btrfs_chunk_map *map = NULL;
+		struct btrfs_block_group *bg;
+		struct rb_node *node;
+		bool found = false;
+
+		read_lock(&fs_info->mapping_tree_lock);
+		node = rb_first_cached(&fs_info->mapping_tree);
+		while (node) {
+			map = rb_entry(node, struct btrfs_chunk_map, rb_node);
+			for (int i = 0; i < map->num_stripes; i++) {
+				if (map->stripes[i].dev == device) {
+					found = true;
+					break;
+				}
+			}
+			if (found)
+				break;
+			node = rb_next(node);
+		}
+		read_unlock(&fs_info->mapping_tree_lock);
+
+		if (!found)
+			break;
+
+		bg = btrfs_lookup_block_group(fs_info, map->start);
+		if (bg) {
+			if (bg->physical_map == map) {
+				btrfs_free_chunk_map(bg->physical_map);
+				bg->physical_map = NULL;
+			}
+			btrfs_put_block_group(bg);
+		}
+
+		/* Takes mapping_tree_lock itself, so restart the walk. */
+		btrfs_remove_chunk_map(fs_info, map);
+	}
+}
+
 /*
  * Store the expected generation for seed devices in device items.
  */
@@ -3223,8 +3285,10 @@ int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *device_path
 				    orig_super_total_bytes);
 	btrfs_set_super_num_devices(fs_info->super_copy,
 				    orig_super_num_devices);
-	if (seeding_dev)
+	if (seeding_dev) {
+		btrfs_remove_sprout_chunk_maps(fs_info, device);
 		btrfs_rollback_sprout(fs_info, seed_devices);
+	}
 	btrfs_update_per_profile_avail(fs_info);
 	mutex_unlock(&fs_info->chunk_mutex);
 	mutex_unlock(&fs_info->fs_devices->device_list_mutex);

base-commit: d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7
-- 
2.43.0

