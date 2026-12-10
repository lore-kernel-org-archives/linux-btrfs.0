Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936351;
	b=AQthsCGH8R4TNw3/F1dtxBT0YmUnY1haNhdlnT3SXwUfxIj4k90PRM+2VtGMQSX7PPkk
	 r8MweYboHsfjyarI8g+UER5M6kjDbJDbkxk5WZihw4VQ0lFIf3AoT5H5WjBqSMJE58t2L
	 V5rR6MFwusNQzUe1ecIGu82yE1ECGCJVSr3tvO6Rjq9bNWxivR4quxmi77Lk7Z1OwOces
	 HPqI0qW7m4Le36gwlmJsFnlZfZOOP6MrkngpJVWbG8NJuj+ufrzMwYDK5dkpkvhYZ/mZH
	 s0MnGDe2VM4iiQiGhIq0PJXSNT2O4i4YgHkEAno/QcWVfhhvRbiQs0YDAqTeWvecwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iz0gBsXsMQwV/38Zj1nnWU5Z3wAskwLRPcUP/dcDC5w=;
	b=fLuE/AbwgYG8/pYtPiE47Gv3G3F5TbC0iunU5bWMRPdjN4mJhpZtvpbw8qAmKw+yaFDz
	 p+jC8DW5z/VPZeuFizRiW+uSEA9nezGnHXnalso2R7ft9Cub4et+iaZJpB+snMXm0YttR
	 LNoIP4B451okNLFRsxnxdReJpCfuABwRrZmWg2g9E1tuzZJyXQEaOdCHpO/LDkHZyo8Y/
	 6R7Mk6/Hf2u4IKkPD61t93mexPqKJlx3ItkOX6VupLnKQew+ZgQml+z6SzAVF2BOHkSeu
	 nlBru1d8GmNar+hiHnSTzlAYJsrE0AUi35D9ooZSuB/DwR9LRA2WRIxFjwD/EBvzTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=markrose.ca;
	spf=pass smtp.mailfrom=markrose.ca;
	dkim=pass header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=fmhCp0GN;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC12606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 20:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=markrose.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=markrose.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=fmhCp0GN
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so55847b3a.3
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 12:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=markrose.ca; s=google; t=1796936351; x=1797541151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iz0gBsXsMQwV/38Zj1nnWU5Z3wAskwLRPcUP/dcDC5w=;
        b=fmhCp0GNGk/NeG2dRa7PhLwCD4214Hwy2w9G/wxv9UOLYW5p+xjqu+iUKtrc/VaWgW
         94dwAzQ3qv/pidwvKCVdYr9JY+97W0MBV30KW5DwUC9wyNc650YpozKgt0/9c0LpPqh3
         kCG/PrDFrDU8/UaMSHzfnBU85mUhO21GnYAgI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936351; x=1797541151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iz0gBsXsMQwV/38Zj1nnWU5Z3wAskwLRPcUP/dcDC5w=;
        b=qbvPAWEVHvrwcvprKbQeuHhINZofG0wVR2zYzWAQEJw7kuX0cRRirGwcZZYSPfMYQJ
         bpKUwKuUWhWG1RD2skkECsUk6hVzbLmi2L54FGqaGTTvBRgeuOv+tsTCrdKpkx3mtYwT
         TuDAe4jGCuwFBk73opRe7m8b/Hk7TDkgdHFuFYq6jN1E4m9IqNW2x8F8SetHt/qVsZyg
         XLuIPDVdZeXq7KR865RniHpwx6572/lj6S8vKS/f++pTGt7wRnN/VCNWuSUC0hol2ybJ
         MYw11ftzCHfZxO3paUW6o/aUg0g2+GA9lGXtDEYmojdS7HEY8JJhq1/c/AyPtZD/EuSw
         Tg1Q==
X-Forwarded-Encrypted: i=1; AL+hErFZRts+8oFJpJbx0pGMdjB0kc5+JLhWwaHF3bxTL0b6shkpT2Wg2BtL8eGSMDuDZPb0PTUuv5d/UpgCpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkidH1bK4lxvbqbJkTJsWTGJLJViidjqikA3L8FQhZQgNYQIzc
	8vnlINmEtQtYIch2ZDHrtXJRyM2imJMRxPuPrbJKWTs9gSPHQ6DcavpBlJdht/e0oBw=
X-Gm-Gg: AZFdTZevZvfqNO/Z39VrpXJ1GFgzMD/buNRw2pT4q/c8bCVMP06i/J3Uc4oDqR4ODg3
	W57KZqnNeul12Hxxh7ZFR/xk+tBzlKvkEVr1/j4oleP8EHIFeEEM1Alvrlf6D0+U6VUvaJ1azg7
	6zdevPSPX9nseKPEz54qLvUEdpnSukQ8qwITIGxFD3Hw5AjH7lS6Zvi8EuPK8cS9y0u64W5qmIO
	RWoW0AGIj79j/ylLZ8uay93MeT7GoDHJ1b4PVhONOAtStXNB4iW/OWVx0ENVRqZhwVj2vekiR9f
	BXs9ilGSpLsyK0UotK90uXttmIM13Qq1cQ1TV/mYL/me8s9snTa7AQODxwnkjtbyzTV1WEFgHC7
	NxpncCJBTe9Qho/jyNBqnMFn/A2kAUYjHv0jvO/mgaf9meZgPMYYMW75hVnivWcD8hS+9rd1Dc6
	B7x1BBblVHMw6iELREoqeFdRpWr39QCF2g3KBgVE8yQEqpgHb8zDKFXPAVygbOieTp9zDx3SUrx
	LVAc4HQpW5diGt3wA3xbwIx6RdkRhSzbybqrc9yO2iyyoYuxYmpsppCrsBU9dXMtFIjDK4j2RD/
	9vkGs93YalKXy34yM0ZTLovTSXZSZZFbIupvAfcKjaTdlKCzMhVfww==
X-Received: by 2002:a17:90b:3c43:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b8ba80cb86mr265222a91.60.1796936350603;
        Thu, 10 Dec 2026 12:59:10 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm109844a91.4.2026.12.10.12.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:59:10 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	asj@kernel.org,
	boris@bur.io,
	Mark Rose <markrose@markrose.ca>
Subject: [PATCH v3] btrfs: fix divide by zero in the round-robin read policy
Date: Thu, 10 Dec 2026 14:58:31 -0600
Message-ID: <20261210205831.309091-1-markrose@markrose.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210044539.111503-1-markrose@markrose.ca>
References: <20261210044539.111503-1-markrose@markrose.ca>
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

btrfs_read_rr() divides by rr_min_contig_read >> sectorsize_bits.
rr_min_contig_read is a u32, but btrfs_read_policy_store() and
open_fs_devices() assign it an s64 parsed by memparse() without a range
check, so "round-robin:4G" (or 4294967295, which rounds up to 4G) is
stored as 0:

  # echo round-robin:4G > /sys/fs/btrfs/<fsid>/read_policy
  # cat /sys/fs/btrfs/<fsid>/read_policy
  pid [round-robin:0] devid:1

and the next read of mirrored data oopses:

  Oops: divide error: 0000 [#1] SMP NOPTI
  RIP: 0010:find_live_mirror+0x2d6/0x310
  Call Trace:
   btrfs_map_block
   btrfs_submit_chunk
   btrfs_submit_bbio
   submit_one_bio
   btrfs_readahead

The module parameter has a second route to the same division: it does
not round the value up to the sector size, so booting with
btrfs.read_policy=round-robin:1 also yields zero after the shift.

Reject values in the sysfs store that would round up past U32_MAX,
checking before rounding to the sector size so that round_up() cannot
overflow near S64_MAX, ignore values above U32_MAX with a warning when
they come from the module parameter, and treat anything below one sector
as one sector in btrfs_read_rr().

The round-robin policy is only available with CONFIG_BTRFS_EXPERIMENTAL.

Fixes: 6d7a9154955e ("btrfs: introduce RAID1 round-robin read balancing")
Fixes: e426286cfa6f ("btrfs: configure read policy via module parameter")
Reviewed-by: Boris Burkov <boris@bur.io>
Signed-off-by: Mark Rose <markrose@markrose.ca>
---

Notes:
    This was found by an AI-assisted review (Claude Opus 5.5 in Claude Code)
    of an out-of-tree btrfs patch series that carries this code; the
    assistant also wrote this fix and the reproducer.
    
    Tested in a QEMU guest on misc-next 3aaf85c188dd with
    CONFIG_BTRFS_EXPERIMENTAL=y and a two-device RAID1 on loop devices:
    "echo round-robin:4G > read_policy" followed by a read, and booting with
    btrfs.read_policy=round-robin:1 followed by mount and a read. Without
    the patch both oops in find_live_mirror(); with it the sysfs write fails
    with -EINVAL, the boot parameter case mounts and reads normally, and
    there are no warnings.
    
    v2:
    - v1: https://lore.kernel.org/linux-btrfs/20261210044539.111503-1-markrose@markrose.ca/
    - Replace the two U32_MAX checks around round_up() with a single
      check against round_down(U32_MAX, sectorsize) before rounding
      (Boris Burkov). Checking only the rounded value would miss inputs
      within one sector of S64_MAX, where round_up() overflows to a
      negative value that passes "> U32_MAX".
    - Also tested round-robin:9223372036854775807, 9223372036854771713,
      4294967295 and 4294963201 (rejected), 4294963200 and 1 (accepted,
      1 rounds to 4096), with a read after each.
    
    v3:
    - v2: https://lore.kernel.org/linux-btrfs/20261210190321.25900-1-markrose@markrose.ca/
    - Pare the code comments down to the essentials (Boris Burkov).
    - Add Boris's Reviewed-by. No functional change.

 fs/btrfs/sysfs.c   |  7 +++++++
 fs/btrfs/volumes.c | 14 ++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 89b0a4ef40..a05863f099 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -1328,6 +1328,13 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
 		if (value != -1) {
 			const u32 sectorsize = fs_devices->fs_info->sectorsize;
 
+			/*
+			 * Values up to this limit still fit in the u32
+			 * rr_min_contig_read after round_up().
+			 */
+			if (value > round_down(U32_MAX, sectorsize))
+				return -EINVAL;
+
 			if (!IS_ALIGNED(value, sectorsize)) {
 				u64 temp_value = round_up(value, sectorsize);
 
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index ecd814e336..86c6c61d20 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -1304,8 +1304,15 @@ static int open_fs_devices(struct btrfs_fs_devices *fs_devices,
 		fs_devices->collect_fs_stats = true;
 
 	if (value) {
-		if (fs_devices->read_policy == BTRFS_READ_POLICY_RR)
-			fs_devices->rr_min_contig_read = value;
+		if (fs_devices->read_policy == BTRFS_READ_POLICY_RR) {
+			/* rr_min_contig_read is a u32 */
+			if (value <= U32_MAX)
+				fs_devices->rr_min_contig_read = value;
+			else
+				btrfs_warn(NULL,
+	"read_policy: round-robin min contig read %lld too large, using default %u",
+					   value, BTRFS_DEFAULT_RR_MIN_CONTIG_READ);
+		}
 		if (fs_devices->read_policy == BTRFS_READ_POLICY_DEVID)
 			fs_devices->read_devid = value;
 	}
@@ -6673,6 +6680,9 @@ static int btrfs_read_rr(const struct btrfs_chunk_map *map, int first, int num_s
 	total_reads = percpu_counter_sum(&fs_info->stats_read_blocks);
 	min_reads_per_dev = READ_ONCE(fs_info->fs_devices->rr_min_contig_read) >>
 						       fs_info->sectorsize_bits;
+	/* The module parameter is not rounded up to a sector. */
+	if (!min_reads_per_dev)
+		min_reads_per_dev = 1;
 
 	for (int index = 0, i = first; i < first + num_stripes; i++) {
 		stripes[index].devid = map->stripes[i].dev->devid;

base-commit: 3aaf85c188dd26161e41380bc3247f8c98717cd3
-- 
2.56.1

