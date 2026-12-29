Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581154;
	b=F9lpqlsD5Y17WH9Li2aPqObFZuiDaKNZEPfXEocApb4t9Kn4ub3wlHPAvBaoxIA3ro0g
	 UJUl+MGtDICFXcBXT4l6L0nwxFhHh+tKFcYOS9uadbgDa0hIYfwmKFysGPGkuR3p7pJdM
	 nh2N0r3B55FjFfZ91tbc9WHwaqRtpPKuwpFpb1Xaq5vnG6i0dlJo7dQZMaItNtDOUP9Mz
	 Uo8VIs4vOpkyOWa/eTKDfecQvkPH834YuGNNJfKYF7DnE/rSsafSTAjamfDDUjLLQL12x
	 hnSy0kvrYUn4h6qkGoW4hVd2WNMneG8xJlM63ed6ILM9OG7qPo0W1wG8nfECzEsqDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpImGKulogxLmQoR9Xcka4f3AWdmGVRlcBw5pKr5l/k=;
	b=NjSMiC3LQiTP+C2/UI62E55NLMmjLRVvRkYPdXGN/iUwpxoLKpTsjO5t5iKi+zau3SKM
	 3NNFb9VTLpNIuLK3GpOzUZ1xvzgMvvYH5zSrOHuNxA6haZaK+pSbErEA3NsEoDImz2/S2
	 24EwHUNRe0fQ4ER5WhlUwuWpMqZmopV4FcZ9hdvKEACt8NCL3xcETlR0A9M0oOmOGnpR1
	 z7D5FBSeQ80MwktvCnhPQVjJ/8PWMnX18T+dnZ/0F7t1xmiE5VoS62v/NAdzmP131QUcC
	 Jqxr8G/2p/N5ikXVSxxSkVlhsEyO9EKenMH+vLjec6w7YDj/qHe3XGTEvamEBxjSWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUyWIDOR;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F38606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 21:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUyWIDOR
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso2097097a12.3
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 13:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581153; x=1799185953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpImGKulogxLmQoR9Xcka4f3AWdmGVRlcBw5pKr5l/k=;
        b=zUyWIDORWIvS/eJKMmH0YtXHSPAfJn5zhNOJ6qv9nRZi35w0hFFPBWiWb5EyimKiGS
         MDMZD/1Y/KNcDy2WvUQuSDbIR7n3Ay6XXNJxYESWTvrK/A6B4hwLs8P9dALkFfphhCD5
         s21frP8cwizHTe5Ifzp5nJHTH8yy36If2lXQerKbMVLCfHcRU9spFL4YaC8BNJeO9pFb
         WPzobLKpMARa41PZM5sqlyM4dn6dQU9dlMABzf2hTi4sh2RY7CYdUD5qFXgGK03vlKka
         A/7TaUCMv9PYuMHCneORHsdQURQ5dOmHX1gPxxjcNhx8m8nI/Ic1qJWFJ1xlKk2hH6TE
         mytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581153; x=1799185953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpImGKulogxLmQoR9Xcka4f3AWdmGVRlcBw5pKr5l/k=;
        b=eLnNUXJDRpZNPOwn8W/5XrQHq/AdWA/eRsRRUrsbt8VcxKigzyoeMepLvQaBcuuG5K
         YyDRvPVgcwGi8r+iLQJijxRL8deXFnlUnHqJdiIZgxeDhnqA9SNUZOnpyTeBuZy+R6WZ
         q8FLOlAcVo0PPdKLPzCWtqwgcptu3HJg0qNkdAcCKUwbBxyUiZ/ivTKzdPKzAkGpi8WG
         IibSf4WlfQZB/oBkUGTsykvFdkAF9V3QWcTrB1Ts7A5eBcfjYmocrLt4geqfuExWdjW8
         Gw0FOx9Ko+eAzjiCgqcQh7SvGL9nvcRjOZJmbY+0UlH/tSnkY2XmWJ4pyRFQjVA/U0/A
         /mAA==
X-Forwarded-Encrypted: i=1; AL+hErGgPZuPGS1CLTD93dToSX2GOVSoWsIfyWhEf0CZLjGrsQlZglpc+XwUm78laa8v+krZ/8Id6pqmSNqGXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYKP7GYtwNpKmFEnHhS2HmRt5VyX8b5Udd43g2qF6oqObFVlmS
	885cHPB4bVZDXNvB+NO0pnSpN/jTTw5R5hAEHfS83IxpPL5d4pHu4NAJ
X-Gm-Gg: AZFdTZdBaL+b+IZ1M1xl/j8eQ/p1/BLXgIZt3ZbjVcfjT2RAgrE1lrL984vu1CZJfYA
	0hKqebcPpfZKiLloBoU9EVETRVWJcZ1aemElyo/IJsFL8BGOphrIXnIJlGzn9cOeqGo3jJk7mE3
	Qv+wH/dgjKpRlsAA+vP4dwNVjkewufAXLHNhqIp44h+0aEDWc0vQxVjWjj8zpUWCHLCv/QgUjft
	xHnXNWxZgy+ItPfSv5iVLIC8Z/Lr1VBBjbs1V9f9Hhy6zrouZyedVGREAmD386QnAxon5paQ94A
	tmgFW2yft4+Hrv0oB7UXkQEA027naN1GaKHjdM6CKBDx+//9WPKAZpfROZkwBRetxJA1bXn6khq
	tL10JYXV3M+zomEAoasysaNGSPL+wtIIFrchvLE/qfUipu96SdzFdb/ehu3BRUMac3+WjqB6Cj0
	VJZXenVvJ9zGT0cex9/Pkom0XnNI8lJbcs+XFMz5l6SX9+IEk33i8lUITzMlLDemrsRv+oT22XE
	MlyUPo/Dg9gA+QRhXG0GemSDP2pqxXmtiQBEI7VC+QmG2APBuTickoMSuE79Z4lQhF+4Qa5xKI5
	RyxFIZu51mqgnbI6BuY6REMa8S1EXjyl13hEzbe6Onog1Te9JuiOoEDLRidvIq1EvW22rTtreCM
	HScdf9wI4BbyxNoL+jDwM6BhXobESRoIYtsM4DZItOSGHBP0OKjeu
X-Received: by 2002:a17:90b:4fd2:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3bbbb7bf3afmr17452230a91.32.1798581153395;
        Tue, 29 Dec 2026 13:52:33 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm22056895b3a.15.2026.12.29.13.52.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 13:52:32 -0800 (PST)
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
Subject: [PATCH] btrfs: accept a list of rescue options again
Date: Tue, 29 Dec 2026 13:52:16 -0800
Message-Id: <20261229215216.53298-1-evanfengff@gmail.com>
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
option did before the conversion.  Set the options only when every
name is known, so that a refused value changes nothing.

Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
mount, the remounts work, and a refused list leaves the options as they
were. Found and written with the help of an AI coding assistant.

 fs/btrfs/super.c | 99 ++++++++++++++++++++++++++++--------------------
 1 file changed, 57 insertions(+), 42 deletions(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..40736fb64e8f 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -256,7 +256,7 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
 	fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
 
 	/* Rescue options. */
-	fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
+	fsparam_string("rescue", Opt_rescue),
 	/* For compatibility only, alias for "rescue=nologreplay". */
 	fsparam_flag("norecovery", Opt_norecovery),
 
@@ -590,49 +590,64 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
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
+		unsigned long long rescue = 0;
+		int slot = ctx->use_backup_slot;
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
+				btrfs_set_opt(rescue, USEBACKUPROOT);
+				slot = 1;
+				break;
+			case Opt_rescue_usebackup_slot_0:
+			case Opt_rescue_usebackup_slot_1:
+			case Opt_rescue_usebackup_slot_2:
+			case Opt_rescue_usebackup_slot_3:
+				btrfs_set_opt(rescue, USEBACKUPROOT);
+				slot = token - Opt_rescue_usebackup_slot_0;
+				break;
+			case Opt_rescue_nologreplay:
+				btrfs_set_opt(rescue, NOLOGREPLAY);
+				break;
+			case Opt_rescue_ignorebadroots:
+				btrfs_set_opt(rescue, IGNOREBADROOTS);
+				break;
+			case Opt_rescue_ignoredatacsums:
+				btrfs_set_opt(rescue, IGNOREDATACSUMS);
+				break;
+			case Opt_rescue_ignoremetacsums:
+				btrfs_set_opt(rescue, IGNOREMETACSUMS);
+				break;
+			case Opt_rescue_ignoresuperflags:
+				btrfs_set_opt(rescue, IGNORESUPERFLAGS);
+				break;
+			case Opt_rescue_parameter_all:
+				btrfs_set_opt(rescue, IGNOREDATACSUMS);
+				btrfs_set_opt(rescue, IGNOREMETACSUMS);
+				btrfs_set_opt(rescue, IGNORESUPERFLAGS);
+				btrfs_set_opt(rescue, IGNOREBADROOTS);
+				btrfs_set_opt(rescue, NOLOGREPLAY);
+				btrfs_set_opt(rescue, USEBACKUPROOT);
+				slot = 1;
+				break;
+			default:
+				btrfs_info(NULL, "unrecognized rescue option '%s'",
+					   p);
+				return -EINVAL;
+			}
 		}
+		ctx->mount_opt |= rescue;
+		ctx->use_backup_slot = slot;
 		break;
+	}
 #ifdef CONFIG_BTRFS_DEBUG
 	case Opt_fragment:
 		switch (result.uint_32) {

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.39.3 (Apple Git-146)

