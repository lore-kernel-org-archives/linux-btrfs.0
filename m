Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024713;
	b=MAeEGgYKtYh1cAwywvMRgRiDSTwE6+z9J0wT4wKQkJHXwdjKVpnFUs5IkWSwC2UYTPTj
	 Myn6H+0LJw+uupiEIl8t5fCbMglUlvu8ZKw6epflkGI9exK5q9XtjUj1txEaRm2sljn0L
	 DfWtlGAoiK0f43NifjCjgvdkvGb2TLxS71cwnKJRkAQb3ri54j+MKy1z6G6KddMTPPY+C
	 fA8DwQEf1CDU0ibHbC4n7lFzfFsiPa14neOskF+gCJz2oa7FJS8lbU7S9CzWab/csouho
	 uiOBVlHux3o6gegT/W2PMu2FhrQIr+tFxxTer5gyPvhz0zQwkBw2hTybR0PSvLEqbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pDat7n/n5JifXdStbJfmXcXhBKJs9zG0BLhEhcgmBt4=;
	b=sodYej0IB78hB12Hr37CejJLTYmD2hzH8BBfaDlWnrYpvG0adeyxj1XzXUVBTcwbJ+UH
	 KY9yI9fVvOz6Z7UiRh5mNux/Ou4KNYlTlCtsq1lpmzhM9m6jrAaf7zksLTCIla2U9pwN6
	 CylypRJzF847TY1YGfGfGZN99FMkbQgY/Jklo8RZ+Vz37YEJ+AHVR/6G9jl/+BEcdv8K4
	 PpdAF2QJCuEG4brdmn0sKBi+bAp/PdcPJ2gA0mW8bm89ig2uQH8dHsQwRdlmRAcBfdpE1
	 byC8Fxp49SlsKEm9CHq26I/yPlMNTFk1M/lXrh8R4WvWqlowdckaOpBMoWrWz1IxPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KT9ddGRs;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933E7606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 21:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KT9ddGRs
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ae474103so226366666b.3
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 13:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797024711; x=1797629511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDat7n/n5JifXdStbJfmXcXhBKJs9zG0BLhEhcgmBt4=;
        b=KT9ddGRsRpcN7nx5TVNekTehE1N+WW+6RnJ7TU7H6gy1PL9F13ccDpD16WiwUS7epc
         AYP7vob9Pt+N1fbl3r24JU3EjLQk6fXDiy4yDYxdH1xsJR8FiqfbvMToNKBA+saxgIkB
         E8lH2WqZILKaWIV1xnZrhr3ozbhNbQJWJrFbZGY3rxSZ8oPxn2M84NMr6ksoJ1PDA487
         rNyLAkirJH+vpIvZoWydb7uAzt2y1MZTxZm0FleknQUGH3uDPS+EOkNLHT10FpNvyD1k
         L4i1OYYJcbxE3YmSmaNkWUTQI3upZKIlCGuSUsvFGY2DM5CLKppsI2Q1HV5biLRWPCoc
         cptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024711; x=1797629511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDat7n/n5JifXdStbJfmXcXhBKJs9zG0BLhEhcgmBt4=;
        b=Pm2vmjOI7GVk2214+ZmqaMv0NVfYx0Iu6JcMzfYgZrNm/wn2wx9gpIMEpfrYSpB2ZX
         jCkoq0+VKqwwNhw++ixjLu1oFlt5nXxKlAoTHF6zUvKqLSF2ie2OqXBldnIdqCYNTVmT
         Sf65JnUnrxPeYF5v/PkWdPEe3XTuqbBPbHe0hfXAOtAkvGQ9D971yJ7PznGb7baajvqi
         KiMnoZGxZUf0vdG9LRgmU6caZ0BnKB/dLh8f7wkd3VfLzv4Ab4kUjlaktj/61gZAl/hO
         d5bgw6uA184wCYUHle5J2ybkshjYG4O59l3lkYjHu9c6viyTmEBKKkyDj5b6PdRbtWr2
         tr0g==
X-Gm-Message-State: AB4q+uFsfKdxB5HzaRCBy5xTdt3jnw5if1aTGUMAMXzlZv4kXvnW2zxk
	Vi/GchxniYgZ9bV6k2THHqWK6mEcV5M73Q6HD6B3WHV9U5ag0h4tuZaU
X-Gm-Gg: AZFdTZdcqm1K8AEG3KqirezFmBDsWu8a+EJ4M/iCg7V5dt6PRUxBfyTm2p+g3PCzUi4
	C0x9hwUIH3Hy27iTKwNIS7uBWqvGKjp8WRVbOPcpQKtOpbcksWFDxlhbO0FQ0vjSFWomfHr8gZM
	gdaYL/cfzZMi09sy9JVGCNvJTkr1ZGGWEg97en/69Gs/7+oDBVb2l1N01FFhyD3XgyLOqRxSFnG
	wzYjZCyO66c97c5RtF5NdsiMVKlAWoOAXyVYxJbZ0DlQCQBp46XJbjfhZpwSsxFb3eNIkmzRj6c
	zVAwmaKxpEPjixSL0ogMHS9U+mVl3HS+8IcLtDUtMhqjDoLF2aBOkqD3PCV9mtau3b7PhpXqOi1
	od866dKDlH6+qrR0o661m4k//gLvORKcVia25aWhECNMt+0sA5PyRAvpNQWQ5SrIdGCS3orHo6z
	YimONvpCEPLkqiboshUskMaGsA95YREEROQlkuphCY+uAtciAmfGXKTotwVZ6ZL46PAYb4aepPz
	6JAZeFbjUyLvZ/SPq3gTOeM7CRy6DnCJNi1rt9B/aelK7IZXGENjQKyhyf71zEFa9wlingT7kJg
	VFqKjrNeNhaPRq1okh7ig2Dc52r0iTbGXJax7yfG+oT0rTiQgVhHw08=
X-Received: by 2002:a17:907:934c:b0:c55:46d2:ad04 with SMTP id a640c23a62f3a-c55d120e7fbmr294105166b.38.1797024710828;
        Fri, 11 Dec 2026 13:31:50 -0800 (PST)
Received: from torstein-desktop.internal ([2a01:799:3a1:9700:fe9:182b:6a1a:6197])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm123929066b.44.2026.12.11.13.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:31:50 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Chris Mason <mason@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH v2] btrfs: end the repair when a repair read fails at submission
Date: Fri, 11 Dec 2026 22:31:40 +0100
Message-ID: <20261211213140.1690783-1-torsteine+linux@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cbe80e0b-b682-4a0f-811a-cabc28e22677@suse.com>
References: <cbe80e0b-b682-4a0f-811a-cabc28e22677@suse.com>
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

Give the repair bio an end_io, btrfs_repair_submit_failed(). When the
repair read fails before it is sent:

1. The repair ends, and the original read gets the error.
2. The other mirrors are not tried. Their csum lookups read the same
   csum tree, so they fail too.

Two repair bios can fail at the same time. Set the error with cmpxchg(),
so the first error stays.

Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
v2:
- Give the repair bio its own end_io, btrfs_repair_submit_failed(),
  instead of a special case in btrfs_bio_end_io() (Qu Wenruo)
- Set the error of the original bio with cmpxchg(), here and on the
  "no mirror left" path (Sashiko)
- Remove the reference to an unrelated patch

v1: https://lore.kernel.org/all/20261211183802.1112404-1-torsteine+linux@gmail.com/

 fs/btrfs/bio.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 2e12a6d7e16f..5c8e60eaeecd 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -183,7 +183,7 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 		mirror = next_repair_mirror(fbio, mirror);
 		if (mirror == fbio->bbio->mirror_num) {
 			btrfs_debug(fs_info, "no mirror left");
-			fbio->bbio->bio.bi_status = BLK_STS_IOERR;
+			cmpxchg(&fbio->bbio->bio.bi_status, BLK_STS_OK, BLK_STS_IOERR);
 			goto done;
 		}
 
@@ -202,6 +202,15 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 	bio_put(&repair_bbio->bio);
 }
 
+static void btrfs_repair_submit_failed(struct btrfs_bio *repair_bbio)
+{
+	struct btrfs_failed_bio *fbio = repair_bbio->private;
+
+	cmpxchg(&fbio->bbio->bio.bi_status, BLK_STS_OK, repair_bbio->bio.bi_status);
+	btrfs_repair_done(fbio);
+	bio_put(&repair_bbio->bio);
+}
+
 /*
  * Try to kick off a repair read to the next available mirror for a bad sector.
  *
@@ -264,7 +273,7 @@ static struct btrfs_failed_bio *repair_one_sector(struct btrfs_bio *failed_bbio,
 
 	repair_bbio = btrfs_bio(repair_bio);
 	btrfs_bio_init(repair_bbio, failed_bbio->inode, failed_bbio->file_offset + bio_offset,
-		       NULL, fbio);
+		       btrfs_repair_submit_failed, fbio);
 
 	mirror = next_repair_mirror(fbio, failed_bbio->mirror_num);
 	btrfs_debug(fs_info, "submitting repair read to mirror %d", mirror);
