Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604190;
	b=yuc1PlA4LVNFFsg3Q6YnsQwF+2sP6jpyTdTYT4MyJUs4VMWhkTNyTPBXPDrcrBlNY9q3
	 jnXX5/r5sGn4CjQHTYT7DzsTHvdmaP8+/HdH/mnmRCuoiItab1Mt6VH/XmupnY1vDSaJg
	 9tBRszF7m5bW0sd5lGdi0l7sWjyF2uX9pCcF3VcFY+eU5H/UhhXQRZNIZ/rs+BLcmeN4p
	 7EY9CS9peWJC/h/LwQPQnXEDjGyd5QIrV36Ee3toC6f/9rlK5czBDIXf1Exd3XMzn7Lhf
	 I/BOy7hMrGQDHRESgiKDmuvmVQiSibrMiBP+npM30HF7w9Z/EEsOwf4CPQl8Ed3u6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pz7N9W6ykOE47vrR2KpWfFAmp1nTT60O9jJL+rL7zT0=;
	b=vh+pIWMrxIqUrY5sz9XWZBwzkGKm7Tf2+1l3bU3EQZJZkC3Cqwobs7Txpx4Q1a4l9Inr
	 jbBd++hI0pIA/+L5k/CuvIS5jRXRMDCITy87looK8BxRChQ33JD6WcgOsA9Xz2i0p8VsE
	 pLpO18uFbKDp8mYCZqqvBvpyhrJLuy+qd6aqc4H/wfvqvIUPZxzfhypVZwwylrldLF6uy
	 Wf5+YSsSGLX1VQRPkcJS/7eseWfqvZP8pVeExAE0QTTb9uXki1BtCJoo4RJZNTiankZdu
	 hevJGYCuUFaSFEZ7svFDSU/spCFFYsC8Ou9mix6teEeYSLvpZkYKGVDQg+uaNcBkIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQGZvWc3;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5309606A335
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 04:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5309606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQGZvWc3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso900712a91.1
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 20:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604189; x=1799208989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pz7N9W6ykOE47vrR2KpWfFAmp1nTT60O9jJL+rL7zT0=;
        b=pQGZvWc3ZmUB4zAzP32llvwHfGQoP1Gi1bCF9mzpGzDKSITuhbuBo4R6dzvSvTUWiC
         QjpUR2Oms2KhFlQLFrSfLRySWQ2l8M7Wft/pya+C6y/6+GfE4yTrPWHtssdk2c6p9b+z
         eYNh/S474wEiUX7cwa9U3yEQnGTXqEYGAzEFasBSko5sgelneJ18UAeitKys49j3X5Oq
         exvAtCvV4yUeQr2vlIr9tGAqUSM0y0H9fcH+GTgMhqwkmIJyoxyiiQzeQac/Qmg5yjgL
         C/bP2jSjn0kKJ8kPJ0xxR3ScGxc+9LERCqLDB7mXNDeh7RPmsiLb7GL3RDqQMIb+/K16
         gJSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604189; x=1799208989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pz7N9W6ykOE47vrR2KpWfFAmp1nTT60O9jJL+rL7zT0=;
        b=Gj1zVqffBNMH6DcRLVvq0wCtZTMBD1WI+rwWhCcsKcdXkuiIKU/ukalC+gyLyUakGz
         1QiDs4LBs/J6yN0ZyEAq1FwIr+K4NINdvsIKXh0U4mhuEcOQsj46pfs/o1EtDZFEYg2a
         EUeIL9nsJ/u9runKq24Wkryv5JNvoK5VjYgdliTFO1ghgNyoy+HtPbRgButv6ruABGGy
         H41Gt5rVE4zYmgPuQ8M8jI/IYyRCb7RRAG++s0chqkD3A8GwyOoGU9gIN/UoI4N8g6q2
         roMSkAlnvGezUoWO/5LZDepIoSksqdbm05Ww4jP7KJ9h8T6pru7xe6JU/EsQ+VfjOVxZ
         Gz1A==
X-Forwarded-Encrypted: i=1; AL+hErEvC8Fbz90vU0dEASZt9R3rcRozbcx13eI29mYEYbVDRR4zrTxmkFmO46aUllD4TykXlc3qKGS4sAzCBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHeeYEMoPEic3MVzaTuLz7OJCrDsZd1JQz2DCNwcajQezvTefge
	MKb8qJZLjgfM9AUwvT7DmcEzF1QVo5+wqzvqXV6Qw0G+Byzl3UyB7JHN
X-Gm-Gg: AZFdTZfsgFuj58UO/orpWRyiNwXL8v+AeEfX9Afw+Qs83+h1PlGoQ9NhUdXyVnt3yEj
	syvwnZ+JbG1dMhlWjpSnX7iVCsNWu/B4vpSJncOZ2RpEKxyntVIBaDuVsUkN1zamZxlJRLBinpz
	ZKwVZy6ODiAW0OHOYUsl9UUGgKpet6/2Fy2I9gwguCVbBvPwWrHcRG8tQSp0GqknZFLMf5ITHOM
	H6+ufbhKlDILYy28AKvrSvUWdeaqB4wnBSwoV/lgD4iiA6Gts0m9PhujwHrDN2jYgRxOiLtCwUb
	eWKOUBekuDklTSi8Q3PAz3a7h1EcUYa5h20PnTvxuhZNPvgzKFj47Ldu1zqwCuSQe9s0tSUrjA9
	jkAZBE9NKktqK87UwY5Ubfx2HLD0BSrXkgJLS7LAkdHkHU0fT5IBZXsj822RatBv8A3QPVPkg3B
	snxLcE3MOzr5/siOq2dHNRwwb1wVqVl0DYnm58wLjjzXpOWueTbtb+WjYt7qgV3+RGRaile8cDy
	wFVmM+S05mPaPM9k32VBnarrQSKjIXOJ9jyStx6mq32lYCH27n43hH3cuIa8flM/29AWpUvNwOx
	ft6chEg+nsH7keH6VCtKvO5wlwdsqVKqIpYNuwdN7m+JFaGiE26DKKASmWpYkAANj+dwvNtUZay
	Ck7GHtQxht00aXr9N23p0SfAyEmr5cFlhyjbe2bkFQScqDsXNxJJfUXV46g==
X-Received: by 2002:a17:90b:39a4:b0:3bc:8d0a:ff57 with SMTP id 98e67ed59e1d1-3bc8d0b020fmr6822205a91.50.1798604189001;
        Tue, 29 Dec 2026 20:16:29 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm13754675a91.12.2026.12.29.20.16.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 20:16:27 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH v2] btrfs: accept a list of rescue options again
Date: Tue, 29 Dec 2026 20:16:23 -0800
Message-Id: <20261230041623.8100-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

The rescue options were added as a colon separated list, but a value
with more than one name has been refused since the switch to the new
mount API:

  # mount -o ro,rescue=nologreplay:ignorebadroots /dev/vda /mnt
  mount: /mnt: wrong fs type, bad option, bad superblock on /dev/vda, ...
  # dmesg | tail -1
  btrfs: Bad value for 'rescue'

fsparam_enum() matches the whole value against the table of single
option names.

btrfs_show_options() still prints the list, so a mount with several
rescue options cannot be remounted either, because mount(8) passes
every printed option back:

  # mount -o ro,rescue=nologreplay,rescue=ignorebadroots /dev/vda /mnt
  # grep -o 'rescue=[^,]*' /proc/mounts
  rescue=nologreplay:ignorebadroots
  # mount -o remount,ro /mnt
  mount: /mnt: mount point not mounted or bad option.

rescue=all prints six names, so the same happens to every mount made
with it.

Take the value as a string and look up each name of the list, as the
option did before the conversion.

Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
v2: set the options directly in ctx; the two local variables of v1 are
    gone (Qu Wenruo). A caller of fsconfig() that ignores the error of a
    refused list keeps the names in front of the unknown one, as
    discussed under v1.
v1: https://lore.kernel.org/r/20261229215216.53298-1-evanfengff@gmail.com

Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
mount and the remounts work. Found and written with the help of an AI
coding assistant.

 fs/btrfs/super.c | 95 +++++++++++++++++++++++++++---------------------
 1 file changed, 53 insertions(+), 42 deletions(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..3bbb42ee76b3 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -256,7 +256,7 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
 	fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
 
 	/* Rescue options. */
-	fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
+	fsparam_string("rescue", Opt_rescue),
 	/* For compatibility only, alias for "rescue=nologreplay". */
 	fsparam_flag("norecovery", Opt_norecovery),
 
@@ -590,49 +590,60 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		if (ctx->commit_interval == 0)
 			ctx->commit_interval = BTRFS_DEFAULT_COMMIT_INTERVAL;
 		break;
-	case Opt_rescue:
-		switch (result.uint_32) {
-		case Opt_rescue_usebackuproot:
-			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
-			ctx->use_backup_slot = 1;
-			break;
-		case Opt_rescue_usebackup_slot_0:
-		case Opt_rescue_usebackup_slot_1:
-		case Opt_rescue_usebackup_slot_2:
-		case Opt_rescue_usebackup_slot_3:
-			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
-			ctx->use_backup_slot = result.uint_32 - Opt_rescue_usebackup_slot_0;
-			break;
-		case Opt_rescue_nologreplay:
-			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
-			break;
-		case Opt_rescue_ignorebadroots:
-			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
-			break;
-		case Opt_rescue_ignoredatacsums:
-			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
-			break;
-		case Opt_rescue_ignoremetacsums:
-			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
-			break;
-		case Opt_rescue_ignoresuperflags:
-			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
-			break;
-		case Opt_rescue_parameter_all:
-			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
-			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
-			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
-			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
-			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
-			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
-			ctx->use_backup_slot = 1;
-			break;
-		default:
-			btrfs_info(NULL, "unrecognized rescue option '%s'",
-				   param->key);
-			return -EINVAL;
+	case Opt_rescue: {
+		char *opts = param->string;
+		char *p;
+
+		while ((p = strsep(&opts, ":")) != NULL) {
+			int token;
+
+			if (!*p)
+				continue;
+			token = lookup_constant(btrfs_parameter_rescue, p, -1);
+			switch (token) {
+			case Opt_rescue_usebackuproot:
+				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
+				ctx->use_backup_slot = 1;
+				break;
+			case Opt_rescue_usebackup_slot_0:
+			case Opt_rescue_usebackup_slot_1:
+			case Opt_rescue_usebackup_slot_2:
+			case Opt_rescue_usebackup_slot_3:
+				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
+				ctx->use_backup_slot = token - Opt_rescue_usebackup_slot_0;
+				break;
+			case Opt_rescue_nologreplay:
+				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
+				break;
+			case Opt_rescue_ignorebadroots:
+				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
+				break;
+			case Opt_rescue_ignoredatacsums:
+				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
+				break;
+			case Opt_rescue_ignoremetacsums:
+				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
+				break;
+			case Opt_rescue_ignoresuperflags:
+				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
+				break;
+			case Opt_rescue_parameter_all:
+				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
+				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
+				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
+				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
+				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
+				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
+				ctx->use_backup_slot = 1;
+				break;
+			default:
+				btrfs_info(NULL, "unrecognized rescue option '%s'",
+					   p);
+				return -EINVAL;
+			}
 		}
 		break;
+	}
 #ifdef CONFIG_BTRFS_DEBUG
 	case Opt_fragment:
 		switch (result.uint_32) {

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.39.3 (Apple Git-146)

