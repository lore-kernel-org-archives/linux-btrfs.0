Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537226;
	b=mlrqwwYkRuyi3Qx+0QdJqerRIIP3eVyEKuT0mKK7prVkUqsFLdpvRzCZkngmM/q5+83/
	 BbYH6OxmZwMgXAiVTTHrfOCMLjpB2e73cuoLSOH65cuyyXECh9jaXEdfOG8GX07aZLJ49
	 1tWDNR1z13xxK8eaJ3ebDaoU74pgi86CBz7ZnHRdhsjhJlOFyvZZqDC2NVtyMnuIS5sAF
	 TBS/G5FATUC9QQGeiopOyanXMfwzZ71PGe1g2aHau06eDJ3FWbXlCRZAmKEcdqdLLnap9
	 7Pv+ZXLhhjTED6WRc+SkQSeaL/1WFe7xmvwhVegZLy27zwV8Rl0HtTCouYYbJwS3q1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQqnJOhEr+x1eHrNwvo3raih9d+USRWMci+nU0Rv2Cs=;
	b=I2b3I2Gv21AtNtUXQjAu1264bcE3aL/fzN3ttO8hgUC4zARtnq7fDKoDRLcc7Ws9K8b5
	 k1ULF6YgzqnLQUX/dH/tr/If/pu0RLYA+vG+gL18p2D5MynqI74wwveLNwtGpQk2DwJln
	 KQLoczFL+5ETENtLGsDRpXPtd3ak6Op3dnCdX1ZIwsxOVTDAPEEpHuWV9r9AzZOpaf00p
	 xrZqyTG9LrrcmOYf3WbwXI3sDYOaGYqVPZmiQVxht8s46U3JNlBvg+Aj2zGWp2mBlq8Vy
	 NTocslC5KOkj2Eelzyn+lWrrUYpfgDQMj+3m/UJY/i9cdqQxD18XqZXEhzC0FogSs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaRB6IPY;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FE1606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 06:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaRB6IPY
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso1234073a91.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 22:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537225; x=1797142025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQqnJOhEr+x1eHrNwvo3raih9d+USRWMci+nU0Rv2Cs=;
        b=IaRB6IPYhcwhUTzbuLclA+s9febA2WTvhga0q8rhniFmkOBMiZvWINv5A1RhqBGYU3
         gTwDZ0qDcXlVVIh71xP1m8mmqTC698umZpAfz2rVLG0IBDI7fWfERqxklRSZPpKScU1Y
         gUoA3Voxw0RB0v9y20YfaN7GyIltIuk4HZ2qEVvpLVNxW4CoLJAoq0+fwDfbwrXOXlbE
         olVw4SXiEG677Kj2sioqFq+Vgow9L+iyqebwyYZPGl1hrltSrLvvu25oB8kpjSK1W1UF
         D1nGo/Wbj6zm6YJAfziM5b7LBSn6d62MLz8BuAvovoqncN7j+MJfda4ebIY6MTkQPsCj
         +rBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537225; x=1797142025;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQqnJOhEr+x1eHrNwvo3raih9d+USRWMci+nU0Rv2Cs=;
        b=aCgPpPU/b72zUEvYT8PFD8h0eymrAV9BZE9c2wfXKpdtAOf9zYrILrog/z3vDHjjOo
         6KTZyMF1gAxKRBPynvp8IC6uGMkw8PPk3EjWQ+aA4jLN5SiFZI/AtMWrO9Tyhshe2HhC
         tOnzKHXRkMKc7N/DPUYKCUMc63d8f7IEl0uuVlAdu+p7Q7QSFwgCF2N0QV+ssp2IzU0C
         d9n4JNRNdUtKEwgIeHTa7x3xvyE9yyZ2EfBk2+FtONbVNwBEaF4Zqf/KP3OqyPM6jXeA
         8K/iGTbRPTCfXUwZ5G+RAgJdLeqd7zccvRYmj543HsihvJu1HBeiNz86u9xj4Jt8ABJg
         DVNw==
X-Forwarded-Encrypted: i=1; AL+hErH7TzLR4alUOQ3oBEcLlg8hoKmyVamjvD+qf0aEHhscMKREuUlv9vmo1AmQsWNG0X4Slwcr1y0WivjPEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKQK8+PlecemVGVpTB2MscB9lsMCi9I6PgbcA/TsB+V/SY0hqW
	5pMR1xHCbZBermKrFkEGwizsonCZzG4PkfZEmBxhuXwdfjWVkzcNxOnK
X-Gm-Gg: AZFdTZfvyaoOtQJtrgza0m8GAsz7epbKbBvc0F2KzSSCejl4/h9GUevlZxpORNWUnqw
	A9ZfJ4sSRmQUlZwY64LunDqEwXqoIQTfMp7XTFo8dpwHTr1i1boEzgAQNy5YjiCGpLG7cSxOt/g
	23ByfHgcGsUac3hvoSfb/zsekX8gLnu9KGOgCyGTwC+1xF06gfNGUppLoEbrZwFGmf5tmqXJF65
	iIavzI5A121D6UATpG8DCGhiAgUac/9ZmUeBkWU/CIIOvWJmRvichIZtoyI7Nhlwvr5quwZMw5N
	3ngZEavketv0fCEgs1HC+qicPTO+gSb3Lroo6bvbGp1B/wvwTz+SSG6Wj9nSgC2xquWHzOMcS72
	3LY2qjy0kaGgHymGm2nG8KLPimn0XA25SUSguJ4uClxbv10XyFDyZNAtrr7L3+b9sB0xCZ6ET/w
	n4G+U6W/fW5EcwduUjXsui2pK+vcesP/q7vFlJHQR8YSqdYGUakYRxo5hbbLefSgST/bhauCKPR
	wbnqp/26rQCrYe93WcKwOnNdOIScCV3cB/jelB0d5KhX+GCyhLHXGNeyUwWlE3zNld5SatLh6HL
	ePeqqc8wEFhaMxKlLc9u1JOdM5Q7+LD55tiYoOtp4QA=
X-Received: by 2002:a17:90b:4cd0:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b5e047a18amr4608106a91.0.1796537224746;
        Sat, 05 Dec 2026 22:07:04 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm4177700b3a.44.2026.12.05.22.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:07:03 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Daniel Vacek <neelx@suse.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: free old device name after releasing device_list_mutex
Date: Sun,  6 Dec 2026 14:06:52 +0800
Message-ID: <20261206060652.4101624-1-r772577952@gmail.com>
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

When a device scan updates a Btrfs device's path, device_list_add()
replaces device->name under RCU while holding device_list_mutex.  Since
commit e8d58aef119a ("btrfs: open code RCU for device name"), it frees
the replaced name string with kfree_rcu_mightsleep() before dropping
the mutex, assuming that sleeping there is safe:

	rcu_assign_pointer(device->name, name);
	kfree_rcu_mightsleep(old_name);

However, device_list_mutex cannot be held across GFP_KERNEL allocations
that may enter memory reclaim (fs_reclaim).  During reclaim, evicting an
unlinked Btrfs inode in evict_refill_and_join() joins a transaction and
takes the superblock freeze lock (sb_internal), while write_all_supers()
locks device_list_mutex under sb_internal to write superblocks.

Unlike two-argument kfree_rcu(), single-argument kfree_rcu_mightsleep()
passes a NULL rcu_head to kvfree_call_rcu(), allowing a tracking page to
be allocated in add_ptr_to_bulk_krc_lock().  When kfree_rcu_sheaf()
declines the pointer (e.g., KFENCE or remote-NUMA) and the bulk-page
cache is empty, it calls __get_free_page(GFP_KERNEL | ...).

This creates a deadlock cycle and triggers a lockdep circular locking
warning: a device scan holding device_list_mutex can enter direct
reclaim and block evicting an unlinked Btrfs inode on a filesystem
freeze or committing transaction, while an fsync() or transaction commit
blocks waiting for device_list_mutex.

Triggering this requires CAP_SYS_ADMIN to update a mounted device path
via BTRFS_IOC_SCAN_DEV or BTRFS_IOC_DEVICES_READY (for example, udev
renaming /dev/root after boot without an initramfs) alongside memory
reclaim evicting an unlinked Btrfs inode.

Move kfree_rcu_mightsleep(old_name) after releasing device_list_mutex in
device_list_add(), initializing old_name to NULL at function scope since
kfree_rcu_mightsleep() ignores NULL.  Because old_name is already detached
from device->name, deferring it needs no lock and also avoids holding
device_list_mutex across a fallback synchronize_rcu() wait.

Fixes: e8d58aef119a ("btrfs: open code RCU for device name")
Closes: https://lore.kernel.org/all/CANypQFYW2+Bph9unThdrYXsfHBF_-pQZjB4ry+_mNS8GGAX7Og@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/btrfs/volumes.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index d297acfcf2fa..a78001fdf273 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -791,6 +791,7 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 	struct btrfs_device *device;
 	struct btrfs_fs_devices *fs_devices = NULL;
 	const char *name;
+	const char *old_name = NULL;
 	u64 found_transid = btrfs_super_generation(disk_super);
 	u64 devid = btrfs_stack_device_id(&disk_super->dev_item);
 	dev_t path_devt;
@@ -899,8 +900,6 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 
 	} else if (!device->name || device->devt != path_devt ||
 		   should_rename_device(device)) {
-		const char *old_name;
-
 		/*
 		 * When FS is already mounted.
 		 * 1. If you are here and if the device->name is NULL that
@@ -982,7 +981,6 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 		old_name = rcu_dereference(device->name);
 		rcu_read_unlock();
 		rcu_assign_pointer(device->name, name);
-		kfree_rcu_mightsleep(old_name);
 
 		if (test_bit(BTRFS_DEV_STATE_MISSING, &device->dev_state)) {
 			fs_devices->missing_devices--;
@@ -1006,6 +1004,7 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 	fs_devices->total_devices = btrfs_super_num_devices(disk_super);
 
 	mutex_unlock(&fs_devices->device_list_mutex);
+	kfree_rcu_mightsleep(old_name);
 	return device;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

