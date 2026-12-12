Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101128;
	b=OfrJieZiAi6WlMPhUaF4OuC55LrLWOoRo64mxegkVS/JzBwWDWfW93EoJoI/EeWOV5Gh
	 fQ17qYYgfvmTeAAIoOw2qqXgpC0tooqdJJMbRwOmZnhjGTm4itCJdERJrZJEGcXtQslPd
	 0w7JTnwZfMxQZAHFww9jn88t9dscqkY3W1neDcy4U4lt003Fd78nrs5OS7/nbOiI1EvfO
	 vkQ04LNpXSNSPzb10soLQ/hAvr5l16an1czyg8zmVcq+wF8lUyFFcHAlV5zwgBAZV0Cr2
	 LjKaj6MvSSgI//Ano0Hmiz3CTiR5yWqDpwD6rRXctP0cQrK1uPj7hT/MJuYMgWeR0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MYi8qIFNixCy5H7+uB43SB98/FANFRuIYozeKGi3/GE=;
	b=ZA9964ohmROiGfVxIxjsbvwNeeiCNuT1+XKUteeLxyQXr3CxMUwYQLnMtCXKj/ZcFVGa
	 rpMmzRdR5/kG9HqeSxKDKd2zHgKlDbaUPL+AJV7Q4xweW35JPgF3HrajgSTVXioZp+WBP
	 QGBKzwHpGKjX8rf78uK+lUgsev2wO3YWR+Ff8Yy24BVdaTMq+iutcB4UGEK13laRhXyRg
	 TevWboSluMdpSgKejU9d4EI0s4uZcOAHfAtHnIH36v5xIZ61dXbAk+A1aTI+B1CqKbZPN
	 PctemRg0V0+rMpc7n6aXv6dZUXBBGdXbdy2gjrFUlpqMDlonZGmzasdDhQtkhSrtANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOqJTmr6;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3209606A32D
	for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 18:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3209606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOqJTmr6
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso2200506a12.3
        for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 10:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101126; x=1797705926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYi8qIFNixCy5H7+uB43SB98/FANFRuIYozeKGi3/GE=;
        b=mOqJTmr6hjlsvalKMrwEF1oaiudcXfz1KabIiUaZPn94rVHlp2X9mRd43CBUrlS6pd
         UflQtr8UcPAPHIjiuqJLJ0liwoT6iLsI3IgB7p6g5WW8SsVo+G/0SZj81qu/uEJtQl4J
         Y+D64vhxr6ubHhVwZxTEMXJB4kRj+CvLco6MeBRbZ/lLdvYB5vVdOOS2YgRX51iFUzFl
         eERBWAj6QELD84EmCHl7LTl/Cmx+cCf84vrt/LkuTZ5Bmw/2NaCzXxKrF8rYTtJcn1aQ
         Or9bOoygo2ScSqwSNwQloIP+mg+YoTiz4wyogSWLLFA1JUP+2i4Nig025MrHAFuYgxTT
         YO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101126; x=1797705926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYi8qIFNixCy5H7+uB43SB98/FANFRuIYozeKGi3/GE=;
        b=VkZYymEpL3Lb6L4r3/nZ3jCPjWvuWmQEPgDgd9+dzxVKrDAOaJX2NaNTz7QzVkEqYl
         +SxVfZ+mBHzeQ+9sJqYK86fzF6BdgUAztSSKEfWIrJJvvdBNiZCgJ9aW+C7j8ltpQ5cT
         kbk/TEGE6her1U/vHbsLWPnhfd5XO8XNCx+PV6W9vObKHQlC+W5z9obWkrfCcKNVZSwg
         Yz/YEiecgcw3ec9NmMDMuMNYEoxDSXSOYNjeEgGbPvM+X5VA3pF5uNEhNRz+AlKoVt/v
         fQHXS7I8Rdgtj0IqDffRSl6sahGGwKrQxyP0JC/83MxvXMWJECYpvcESSuVSUJe9L+jB
         ztEw==
X-Gm-Message-State: AB4q+uHT8BdLAD6RyQ18ktVF7n+HGszgKGpADXmp6cfvpav+PzhFgj9H
	IvaK7ArTWREOmrS8ky2S9lbfshbfFlxy1vCQ66GO5kYqNGf3kzPMaYKc
X-Gm-Gg: AZFdTZe33hJIcOQF2kVX3yP6kU/OBblknK0W794Y/RDWRPhAj0Z+Si0Ih5eQqzwmX2K
	JY5NVYrp+4xadsv6rvdszRWgOa6FepX326m8hq7e1MSkh6tSHs9mXavmNWzjErEDoNS0+l7fg4F
	WAFQa09LOQUs+NZfY68mk0b7QOO9NzJULPFfHBECM4/vciscc0TE/IKHR1ksrp56yZ0dVy1ewUF
	1Ei53Mo4qIXdlVQsnHyZMYC0zelZsrOwzO2umQ7z978noyMDioyUZ1c+NY8p2sSwtcJKzvocM/l
	7tB5btjPSPiDxRcyH66ebq30hcbNH7V7GzlrM7ebtvDzykh+M70dlQ9DehowohVLmagvMfvInN4
	IUqkCcmPZnkEfF8fUa429jFRea38urtNE/fhIqgKMEWaZlix9uczgCvxON5lWjDMX2NjXtuM1sk
	vZEeT4MzNrfuzoe+0q99ay09PhafX3ssrEBMoM4wdcPzVRCCxTx6r27JD8Bh0wXwXmRIg2eZx8Z
	6XOA2GroAQAm07Pj0kPN+CV2gCk/N9gDC/3toBostq83KzRYlWXV3HSNEzRakcxtq7XqW7FD5CG
	nCln4caBgXukHbZAkS/dmm96NXnm8gxPJ5y1nQIEEAhN20+lp0TZUznA
X-Received: by 2002:a05:6402:2792:b0:6bb:1309:f0b6 with SMTP id 4fb4d7f45d1cf-6c3c214d56cmr1062475a12.1.1797101126170;
        Sat, 12 Dec 2026 10:45:26 -0800 (PST)
Received: from torstein-desktop.internal ([2a01:799:3a1:9700:f183:7d93:fbcb:21e5])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f148fsm339302a12.28.2026.12.12.10.45.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:45:25 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH v3] btrfs: end the repair when a repair read fails at submission
Date: Sat, 12 Dec 2026 19:45:20 +0100
Message-ID: <20261212184520.3529835-1-torsteine+linux@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <V2_MSGID>
References: <V2_MSGID>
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

generic/475 oopses in the first iteration with DUP data and metadata.

### Reproduce

  MKFS_OPTIONS="-d dup -m dup" ./check generic/475

1. dm-error fails all I/O, so a data read fails.
2. The csum lookup of its repair read needs a csum tree block.
3. That csum tree read fails too.
4. The kernel oopses at address 0.

### Cause

A repair read has no end_io. Its completion goes through
btrfs_check_read_bio() to btrfs_end_repair_bio().

But btrfs_submit_chunk() can fail before it sends the read. It then
ends the bio with btrfs_bio_end_io(), which calls the NULL end_io:

 btrfs_check_read_bio()
 | A read failed its csum or I/O.
 |
 \-repair_one_sector()
   |
   \-btrfs_submit_bbio()
     | Repair read of the next mirror.
     |
     \-btrfs_submit_chunk()
       |
       |-btrfs_lookup_bio_sums()
       | Returns -EIO, the csum tree read failed.
       |
       \-btrfs_bio_end_io()
         |
         \-bbio->end_io()
           NULL, oops at address 0.

### Fix

In btrfs_bio_end_io(), end a repair bio as a failed repair:

1. The repair ends, and the original read gets the error.
2. The other mirrors are not tried. Their csum lookups read the same
   csum tree, so they fail too.

Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
v3:
- Go back to the v1 fix in btrfs_bio_end_io().  (Qu Wenruo)
- Drop the cmpxchg() of v2

v2: https://lore.kernel.org/all/V2_MSGID/
- Give the repair bio its own end_io, btrfs_repair_submit_failed(),
  instead of a special case in btrfs_bio_end_io() (Qu Wenruo)
- Set the error of the original bio with cmpxchg(), here and on the
  "no mirror left" path (Sashiko)
- Remove the reference to an unrelated patch

v1: https://lore.kernel.org/all/20261211183802.1112404-1-torsteine+linux@gmail.com/

 fs/btrfs/bio.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 2e12a6d7e16f..40f27db13843 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -102,12 +102,23 @@ static struct btrfs_bio *btrfs_split_bio(struct btrfs_fs_info *fs_info,
 	return bbio;
 }
 
+static void btrfs_repair_done(struct btrfs_failed_bio *fbio);
+
 void btrfs_bio_end_io(struct btrfs_bio *bbio, blk_status_t status)
 {
 	/* Make sure we're already in task context. */
 	ASSERT(in_task());
 
 	bbio->bio.bi_status = status;
+
+	if (bbio->bio.bi_pool == &btrfs_repair_bioset) {
+		struct btrfs_failed_bio *fbio = bbio->private;
+
+		fbio->bbio->bio.bi_status = status;
+		btrfs_repair_done(fbio);
+		bio_put(&bbio->bio);
+		return;
+	}
 	if (bbio->bio.bi_pool == &btrfs_clone_bioset) {
 		struct btrfs_bio *orig_bbio = bbio->private;
 

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
2.53.0

