Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929463;
	b=AF+n84pQ25CK5w7J8Crd7sE9qmrzqtOVoqPxmEVxlQPyg2BGQEAB8wYbkF3ziXsN0qEF
	 E8SluKP7fvhEbL7wvhicaf2tPEHtgTxEgXloaEjBfTvzy/D8XhTueP7OcVZ43OEvEmOAO
	 GcGjK66Mh9h9sQfS70H+sbiC+cimSP5HHfdZ9SID/peRnQYWCsJzrvbD9f5LUuqTAMAeE
	 WyFJ3jA34EBi2FMpmcpC5LHTSBEh+X2AXTVErB4JKZ+OfTYAG+3UCd/cqCOxSwj6x+qVl
	 lgV+qAKuIc1C53ZDwm9w4iFkbLbnl1M0jyi+9pHQ7KkU4uQCXNEjalD7SBw3mhJHWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lk2q4NQdGQTt/3YyBAH+QFdruggr80HODyFy5XbUokg=;
	b=Lyh7ofNQJVBhqWxGrz1WMuEFt1Qxaj4dzPPieG8Oei0+/hRIexvp5ciMoOyMdHDsRSRV
	 EVP7+Ze32LDzpAJhiIpeWTsYWyPAQFJFfZOBzeEQ4Jyu4AQeSjvKruRyp1xtIHgO/0s/2
	 W/GhE5b8/5iPtZ4rYsYaZZmHUwUlx62AsIpcPCJ+RM1DXMxULCpnfXQY3BZR8GwXkbNP6
	 Bg1IEkdx+ZUmy80deKaJpCb+oFrforL7PAiL3m0IGeTNcpNhYBVw4OJmyjTjUnJ4u6vjh
	 nmGWPbQfdUNOPGsoRztQUSY4j5EHzpmMksCB+X5tYAf7rAntJpf8srcnb+pOoPdBn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=markrose.ca;
	spf=pass smtp.mailfrom=markrose.ca;
	dkim=pass header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=A+rX0jQ0;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F01C606A325
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 19:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F01C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=markrose.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=markrose.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=A+rX0jQ0
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14634f546so88107a12.2
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=markrose.ca; s=google; t=1796929462; x=1797534262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lk2q4NQdGQTt/3YyBAH+QFdruggr80HODyFy5XbUokg=;
        b=A+rX0jQ0zQRAQLkIEqneOnWvRr2fiEIulehrcMJpP4pFo60ek9/JwdsSfSnXg8zwOT
         hvVIxXnNhZW9B7GGrDDwVbaLxH4ZpEjun10XVBdmmu9h9j+07STXo8Gam7vMXysvgX8w
         nZPhuCdEhMiaau2OiKxyBfd7zIfdF78tYWQUk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929462; x=1797534262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lk2q4NQdGQTt/3YyBAH+QFdruggr80HODyFy5XbUokg=;
        b=EMPM2Y7A79N91WRQy/+9KB6NY38OAnyzgI8/A3wfm7ulQk92tpfBn43IBC4Sy9Hwaq
         Csi5PXjTGpPFZcuq4ApjUHm3TrfWRbbfidc2LaPDL33PfhG/GDZ4TxwHOoARveZNCdiV
         Das8p1imQCr6X18/xP/4YiCq8WYdikXBphubEuO79QYZUtpK+2XVvqscDiCOS9qbmeJx
         H/IxQoVpdbYm/Ekk67MjKXsN05T+/F+0PQJuXWJU7LwZJk7nMzjRFZD/U1tAY87gEdbn
         dAlJ1FqxITnbYOjCx/WEl4XvU7eWKPgCFS+L3rvtbRYMDrMOseJf7U2YCXAaD/ehL7nU
         X8Fw==
X-Forwarded-Encrypted: i=1; AL+hErED8ur4/ZVxKd8X9VQyuVqHgvHZFVCQR/po2EIv5dzGte1V2KDMTe7nnPOWvMatXSG6tmS2PKjeJQ2Ccg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjjP5Kb+1c1h4eeYdQglMR+6Qv8m7d5TG926vAtzHhE3BVVD3R
	Uf8bRViUtTO4SK0pD4dqn6ovg4a2BbG0brL/ZWeaMVxmArq4unSc3bILYSCoaIUTNFU=
X-Gm-Gg: AZFdTZdZgFBtmxgXMjj/jOaw6ReLP16CPTLWqVI0uY6a4QR/ZdoXwZ9v/MtdtKqDzJw
	+0LWeh2Eqi4YntADziJK/D1L/E47s0FYUHBLaUagUA7mUZLuyREbqqYTYjXf9ChWrf0UNL9HLfK
	VRPMIcGv+55oPCz3YLdyp9qXy/zWvK+wZyUk6kiso8T66p/A20nWExs/VokAbi/BApACTTqmsdo
	Rw572JAjE9j7TpX/Uqe4HNl/qXDrfzLQsRatN+0FnNcObblpozvK1jYopFubMrGFhGId3CiE2CG
	mcR6iL4swMMleiNGmyGDz3kSl2eFscKf4teOJlnlw26bLtqMedyERBW7yyQaN3kxPurhRaeZXqd
	iOnwARVRXDC1iTWnmQnnTjBh5me7geItLFUZIgStMmsCm+9TOTcs7BZzfAT2x6aRl3UQ8uKMc0N
	f0kiPEzcikCpy3WgQJZkBR/4EimGafBxWYjcYz1EKaUgZTRBdCDE0utGywGj6N1U41X0LwafFM4
	9sFEZgWnhvodfr96W9WWNSQ2qJygoDltIlDXuNAuetd/ExAV+Ga2/jsNTkMheFnWS6oBAtNCX3N
	jXaDM/yQ6qj2/3ZPW2YMCiDCWdy3hIj1kJGwrJawU4YPBsSS9Uy5R4GyLZ9KxA4/EnB8h4jtNg=
	=
X-Received: by 2002:a17:90a:e7cd:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b8ba1dd1d9mr51705a91.7.1796929461659;
        Thu, 10 Dec 2026 11:04:21 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b951fabcsm230653a91.8.2026.12.10.11.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:04:21 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	asj@kernel.org,
	boris@bur.io,
	Mark Rose <markrose@markrose.ca>
Subject: [PATCH v2] btrfs: fix divide by zero in the round-robin read policy
Date: Thu, 10 Dec 2026 13:03:21 -0600
Message-ID: <20261210190321.25900-1-markrose@markrose.ca>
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

 fs/btrfs/sysfs.c   | 10 ++++++++++
 fs/btrfs/volumes.c | 17 +++++++++++++++--
 2 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 89b0a4ef40..2e409976ee 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -1328,6 +1328,16 @@ static ssize_t btrfs_read_policy_store(struct kobject *kobj,
 		if (value != -1) {
 			const u32 sectorsize = fs_devices->fs_info->sectorsize;
 
+			/*
+			 * rr_min_contig_read is a u32; a larger value would be
+			 * truncated (4G becomes 0) and btrfs_read_rr() would
+			 * divide by zero. Anything up to this limit rounds up
+			 * to at most U32_MAX, and checking before round_up()
+			 * keeps it from overflowing near S64_MAX.
+			 */
+			if (value > round_down(U32_MAX, sectorsize))
+				return -EINVAL;
+
 			if (!IS_ALIGNED(value, sectorsize)) {
 				u64 temp_value = round_up(value, sectorsize);
 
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

