Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877982;
	b=A6BL3PMdcPnitYFPmeE17IFtzdIFpmGemcdfB6gH3uonKkvqpPcgy2dMw/qwwyZ32R2Q
	 i0Jy1jipvWVtyFFjK9wdxrALlXXtAvAr9oybwMiCqJEGowgFFgpqN1w3SUetUr7PA570+
	 gMc5YqzVAQ1I4BgBpKsnjj4rlfnGNJtUDUicW+kSr3gbJyGGWvE7dQ/PHvThXgDdqkCcm
	 Fo7vV9ZtVsb2IcebLwP0IBMZeVsZhZDeN0iuPgwQ6j3koQ3KbK59oZhvD/ui1BiDpv/PY
	 dofs6z4dIUGdp6L/YXJJIuimcvZ5gbdcmPAHH1Yz6o/iK2L0Ybm6n9mglUj1SYS5Pig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dI8b/LeN4sRaXxzT5OukWJriHk/786W9kZJHGuJ8l38=;
	b=GPu8cifITdXycVSU5+FnTMEqSZbgwKk6f80gJp5AH9XKCafZD0PBRgdfdczPzg3Z4Ov3
	 cubH+X9+C7EkdGf/76yP0Vw9B02MO/9hYYPFTl/fupRLDfYrJnfOwcVgfY/toCOL1o89P
	 KM5IVh8MGuJkkRHMNjQeMa1sBFLLc1DfC1pUj6qv6qgLwG0ICNh4At6i+1RK1u4ihZOL1
	 z1fBqx18ZzagAqKURrywN7Rd5AbiXh0P2cfSe4Ic2XgeiBCCl0WESHZ+xA4PJ/fEYWphl
	 fXTy92mQVGu3eu+m4tLcZxuM/XI/J//16W6d3gAJxNaTW0hZE9OOd+lx7yFbnVF6GeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=markrose.ca;
	spf=pass smtp.mailfrom=markrose.ca;
	dkim=pass header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=JcbRgrfi;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0750B606A323
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0750B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=markrose.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=markrose.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=JcbRgrfi
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso297468a12.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 20:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=markrose.ca; s=google; t=1796877981; x=1797482781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dI8b/LeN4sRaXxzT5OukWJriHk/786W9kZJHGuJ8l38=;
        b=JcbRgrfixkrJnKuw4Z1wmLDrwkW5Cl+eAyqrhZ054ZE7kduf/fB+/emh5IgIdCu7hg
         3Mj7SWU6xoXhmu4Eeo6SZieMA6z439e20jREwyCDS5x/k4e1ERcejWE0uYbzGw8CGvMK
         WzoyqWWkF9nNflP5uGVpKNWBk6Q1Mkl0L+rec=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877981; x=1797482781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dI8b/LeN4sRaXxzT5OukWJriHk/786W9kZJHGuJ8l38=;
        b=fagByaWyGrdP+04cK8iCqL9BfbPRSzBFm427XJiGSXDQUJQgDbe6JZXk0Ts3Z9SnQN
         WSoXMcXoDAvuRDIGkUIPz/09n7yrqKMmBbTbXoInLenowGrh1D3ZEf16PoikUQZpl8ew
         aLufHYH7FSMyonsnzUeJoboac+vITLSjM7bk0mkC+00DAnCG57yCy+/rI2RmsLAIB/gM
         FYA+omDQS0OtVGiamh/YyJt0OU9uBGZzeSglwxoekeyQy6iV/90R1vo0MsKX++mgLLf0
         JTX/kTcARcNyPaoQ2+Km80w8aOqEjEfGbGlN1QCHFkV6JCAR77UR+JHl40elqAzepB1S
         EK5A==
X-Forwarded-Encrypted: i=1; AL+hErFW2OWZKVAzpWFpNpbxFbFNorvsitaYgB/MLCtNM5jKL7XqhATRbSMQU3Bjq3QjP39RBMh3XnU17Vt6gA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/P5jWq/PPxIirOH/YG1Zxu9/iHQ1W7bOzqc0/bGETO0g8zBUub
	gfS2bjj0Saad7w6DdigaXk9o6w3PtJNZWs3YUctj7fFqKp1PEpbHm0Nx6Rdd8KpjFKo=
X-Gm-Gg: AZFdTZf985/8mVXMFY12bTsAvz8T/gUXCuT4doOyrfjrB2y78b0QqruRmPVdZlDGxJy
	eUWz4QDLmE6kF9OMCHsMO75xrGS12evkBJg1eifFTbE90WjevETEjm9n71hBayVZJUpPHqtqhnq
	8wXYZ5eQ2wkOmviLKB8NLd9UILfWMh0INWy3ZXf9T024+qVVgzCO0fUbpBEZgITEpRtPUPqhc/d
	NuQ8F9/u+Dlel9FWGEUK0PoSi1lJrhEEWGTF6yBHyM6utOe4+qItXctQJETR8MK2dR86KyRc88p
	gDs4f3BL0NP5+lMdhPwQ63L6mfqJ01niT8YFoGD6jp/raWAScQ9F0as+Jm3sZYc7TcdIk59fb3W
	vZG8g98ykhS8YzkEtwY2o0kvyj7pJjMqr0yylFkhpxd/rewAO4oPt9VnxSe+6uDc/vF4h2OSVnF
	0eTtifedq7Vh2UOALeqHJY1p3NLAr8U4HS/FTcaDNL3a0A36CAUuhjcGU0x9MkUcfm5tXvZu9aS
	DRLz4GknX3/GHWaQNXD7+0YQVP6XT2/ajP9+ADTBuu8vJm8gGb0mknP1Tr3/Ue0laXNzXFMfgvK
	pJpLASpVBtvPjSW/fTEIEBhTACOI8P0ZlOGUaPzsqMEQjd/fOEgY
X-Received: by 2002:a05:6a20:a10b:b0:400:751c:926c with SMTP id adf61e73a8af0-41daeeb4a86mr1416395637.28.1796877981284;
        Wed, 09 Dec 2026 20:46:21 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e7242sm2694994a12.9.2026.12.09.20.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:46:20 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	anand.jain@oracle.com,
	Mark Rose <markrose@markrose.ca>
Subject: [PATCH] btrfs: fix divide by zero in the round-robin read policy
Date: Wed,  9 Dec 2026 22:45:39 -0600
Message-ID: <20261210044539.111503-1-markrose@markrose.ca>
X-Mailer: git-send-email 2.56.1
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

Reject values above U32_MAX in the sysfs store (before rounding to the
sector size, so that round_up() cannot overflow, and again after it),
ignore them with a warning when they come from the module parameter,
and treat anything below one sector as one sector in btrfs_read_rr().

The round-robin policy is only available with CONFIG_BTRFS_EXPERIMENTAL.

Fixes: 6d7a9154955e ("btrfs: introduce RAID1 round-robin read balancing")
Fixes: e426286cfa6f ("btrfs: configure read policy via module parameter")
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

 fs/btrfs/sysfs.c   | 12 ++++++++++++
 fs/btrfs/volumes.c | 17 +++++++++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 89b0a4ef40..e4842bfb10 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -1328,6 +1328,15 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
 		if (value != -1) {
 			const u32 sectorsize = fs_devices->fs_info->sectorsize;
 
+			/*
+			 * rr_min_contig_read is a u32; a larger value would be
+			 * truncated (4G becomes 0) and btrfs_read_rr() would
+			 * divide by zero. Checked before rounding so that
+			 * round_up() cannot overflow, and again after it.
+			 */
+			if (value > U32_MAX)
+				return -EINVAL;
+
 			if (!IS_ALIGNED(value, sectorsize)) {
 				u64 temp_value = round_up(value, sectorsize);
 
@@ -1336,6 +1345,9 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
 					  value, sectorsize, temp_value);
 				value = temp_value;
 			}
+
+			if (value > U32_MAX)
+				return -EINVAL;
 		} else {
 			value = BTRFS_DEFAULT_RR_MIN_CONTIG_READ;
 		}
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index ecd814e336..7cd0b049ee 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -1304,8 +1304,15 @@ static int open_fs_devices(struct btrfs_fs_devices *fs_devices,
 		fs_devices->collect_fs_stats = true;
 
 	if (value) {
-		if (fs_devices->read_policy == BTRFS_READ_POLICY_RR)
-			fs_devices->rr_min_contig_read = value;
+		if (fs_devices->read_policy == BTRFS_READ_POLICY_RR) {
+			/* rr_min_contig_read is a u32, see btrfs_read_policy_store() */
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
@@ -6673,6 +6680,12 @@ static int btrfs_read_rr(const struct btrfs_chunk_map *map, int first, int num_s
 	total_reads = percpu_counter_sum(&fs_info->stats_read_blocks);
 	min_reads_per_dev = READ_ONCE(fs_info->fs_devices->rr_min_contig_read) >>
 						       fs_info->sectorsize_bits;
+	/*
+	 * The module parameter path does not round the value up to a sector,
+	 * so anything below one sector shifts down to zero: treat it as one.
+	 */
+	if (!min_reads_per_dev)
+		min_reads_per_dev = 1;
 
 	for (int index = 0, i = first; i < first + num_stripes; i++) {
 		stripes[index].devid = map->stripes[i].dev->devid;

base-commit: 3aaf85c188dd26161e41380bc3247f8c98717cd3
-- 
2.56.1

