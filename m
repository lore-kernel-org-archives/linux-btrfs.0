Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014291;
	b=asKbeoYyu9EfAaJtbeTxWigeEcFDVNPFg95atpp6XyRgcEq2rcDnCKzSk6CsYA2xyvlM
	 jFyAjklUnYvzLOgYAUh9/juR1y/Dw1ivQ32wkJLzNEYq04nfrxfVxEfN0hK2HOjJdpP8S
	 o341IF1+E+bQVQaQhFM5fCs+h+2xvqvXWb69Uwa0EPFpjcEJ0UyW6gm3LlmaBf+zGnkN9
	 D8eohS+m14H6OBxuhUlAM4lt79z8+KJqrRbtRNxQDlK1yHiM4pL6eerH+NQzNJS0bf8hd
	 oos8mjk8IXe1MAk704sJ5anetoMXlLt1x9FrbSCa8Wq9o2psKuw4+gfSvS7ZCb10eKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oGv5k3sfeiU9sZIQva/PIz6k0Dgr/2QZ4Y2GrfDB25M=;
	b=oTiSMCKLzEXiccgwJyz4AdQv3fedMbc3bDpDriAPMxmJSg5t9EDz2xmnMM5WUSdIhL7s
	 RqO4S3bS2jIainH2TFw5jIqEIM8pdHX0pbLPOfbBX0GQ4z5hRaa7yPUenk/XfVS3YmmoZ
	 dzuYYfE6z7SDBCotV1P9pleRQrwwzv9HcWli2irNXpv72mJoj3kEAxuY/mmbiUn3dmtUD
	 FdGgtcqogh16ayCZGxWlFsl8eRGL3NwFx+Q5WDbNwudFGNECbGNp5ZOAFqVukjnjqVzd6
	 rglqHxA4MfX5rPSlKtI1cEO5XiO3TcjdoWo9lKBjx3bOj6NZpnZlAPUMvODCi8We8CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfIiil+q;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524D1606A31D
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 18:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfIiil+q
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1333395a12.0
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 10:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014290; x=1797619090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGv5k3sfeiU9sZIQva/PIz6k0Dgr/2QZ4Y2GrfDB25M=;
        b=rfIiil+q47EkPi9H53vkB4DsTs5LqubnamwceSrnyBthTalyL7IBek2uiO6jbmXgt+
         HgCJc6M1jr2tnbnwiTaWH+/tjMM6QF9HUGa3a/v/bg8T7uCwrJBsImmX47C9z7YxrIMa
         9uaHBt3lyBZ8TGY9HPB07uiuo9npVngdkQ+wLXE7cNvJ4drmneSYxlTdGrAJWlVktp59
         U7WoUqME9s5+mlc0a5nRCLw1VHILdXvaik80v/YOUpyal6pB2e/mI7PXG0EA4/2LMz19
         9t6ZTdSDityfitkf0EvSlQjpqOLS4JUlBOS663+fZ9pboo19R8+3iC/uZ3zDFAUObD7h
         wang==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014290; x=1797619090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGv5k3sfeiU9sZIQva/PIz6k0Dgr/2QZ4Y2GrfDB25M=;
        b=DNpQ86dN8azQlYylBSdtTPpopiz0sVNDKj3L8nKURBbr0EpGefROQDxIeMaO+vKxwk
         H3GLsVjwFi7ngpnOF2zSXD7elDBWAZduVA2290eHb5yPNtPfa3bE09wetZEvE1CGY8Vl
         l9k7qKJXRAbaeAcnzLrNOcc8PESbkWwn5kD+7wkf5O9/QEk5mlZphTppkQFrDfZ1BUts
         bGKDUxA05nZnerWjiuSCD0mAtgBLxlA90ToAlFTc1rqeP0Jpr1SL3sSHHSeMv+mA9zRU
         oI/u0WQnIyokO3uZfDH3sV8RSmD2ezhb52Cx5hT+M/d9wHvX5N3XmvrjYZ7xqD/x9VJj
         hwiQ==
X-Forwarded-Encrypted: i=1; AL+hErFuvYl9NVa9PJpWrNmCTikfvvfN+5wHbsqQLcW+h9PiifCxnJysFDHn8f4gPdHFY0C4HTQ2RBbrMEpkTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWBLX/ZxDDye57WIHBtJDKDzC+s+KQTdu+AXWiChn7Bv+b79bb
	Mrc82B9N/gRRCovJjkQdHMvf/h2wQzenmJpAdldGzm8AJoFnp1hGNud3
X-Gm-Gg: AZFdTZcV/wyTotlxO2sx9Gpg9rxzsePWDnfWA5PdtUsSx+Gdviu8rcHygjb+jcY243B
	rv63bD6K8TgQsPg5kfEKE3Qqw409BLrZkai3bVNSXFTvkh9u2gye7TjKwrBpXJ19b/jppFEtkXL
	kbSYtRMfn/wE99InpM5Iq+ropVkit+NsntYJQPTPwQ/R2MUHZEpetuYd9MXLLAlMj6TcUX5SULl
	vDB8nd0SGHbGB8nmxnEX52qFdzgR1589GEwceplldEIqhsNbb4gMiOc0pRlptML2KMMWLXjds9r
	AAtg+wyp+N+g8qmZ0yEJPdp4XUkVFcMOkABdpCGycOPKj9Mq+3Zj4wdTj5gyk3xXIQKLvRQ8jG4
	sQJvN4EL2uMtf8QehhSPWvEF9X7enr8l4Me4/Y3P0rOvKkqguNnxcBk2vxBylUXtntejIjFV/ue
	EU1uymdQhdrU+0DxB8J/oFXph5WJjtVnAX5B8mYFAP5RLzCJsrDgFOsO+Qq4aGh8fFcWaw2Jvp6
	kjdYozylFjzpkS/ZT1F9n6K9ykRaJM0h+5pEE6bzn8qbuDIsfBneOjOVF41Thnot5THSC5gaxDx
	32DlkWP2zKmja+HTb7+lfIAxK9l35EkJUNpk7+J3Z4i1pVrdv7dzKqc=
X-Received: by 2002:a05:6402:2350:b0:6ba:c756:73cd with SMTP id 4fb4d7f45d1cf-6c16cc954d4mr2528501a12.22.1797014289628;
        Fri, 11 Dec 2026 10:38:09 -0800 (PST)
Received: from torstein-desktop.internal ([2a01:799:3a1:9700:fe9:182b:6a1a:6197])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6c160f28b04sm942009a12.34.2026.12.11.10.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:38:08 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Torstein Eide <torsteine+linux@gmail.com>,
	linux-btrfs@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH] btrfs: end the repair when a repair read fails at submission
Date: Fri, 11 Dec 2026 19:38:01 +0100
Message-ID: <20261211183802.1112404-1-torsteine+linux@gmail.com>
X-Mailer: git-send-email 2.53.0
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

End the repair as failed instead, so the original read gets the error.

Do not try the next mirror. Its csum lookup reads the same tree.

### Related

A related patch fixes a different bug:

  "btrfs: fix bytes_may_use underflow after a failed tree block allocation"

Link: https://lore.kernel.org/all/20261118170332.992625-1-vlad.wing@gmail.com/

Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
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
 
-- 
2.53.0

