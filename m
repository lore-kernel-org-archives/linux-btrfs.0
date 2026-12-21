Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823479;
	b=YALghf4JPTKhHtNlvIGkWerHN9ePKb1sc4+G0fqRlFFQU+1d7Ey88AQovO8yjDAyquqW
	 ILQm7sE2EH+wPIYDJnMiQjl9JJPAbEqoaw95QPg+guAkiMa7LDERzfVpvf4KRcSKEbXcR
	 H7cqDg+y4xP4oe8NU2GSrhG2qf07VH2ACSA6lqsTscFQi+6fz7t8bhPKIHgX/CNawYg7v
	 +dXj6hVCrq9IL9NB/zri9o2FrfOBjhsnTPyBtU+baXkTAshbju4ZkanR+jHW9kECZ6hs8
	 3MzUwRg/TTLI6Usbrd31F0vjy2ghYpremoUz8MbwJWMKvmO0FOcqv5ElLEWS2bdKwLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823479;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fxXbBWH5rzLjriJclTmKfY8OAqvgdmKzSfiZpa9XYGw=;
	b=zR+jgk7d20wpJR+jkZsaHpJuqMypSMJTSXadw1MDf/WFU3bk8fjryeOwGtSjKze56SEn
	 ZBiYBqRZa62R2Gxjh7qi0lZoRKAdFI4bJarh0H64jcuyIbC0F3FZDnseMYPfZuCrRliRV
	 xra+98NMqtH0nzsQ2KJzc5MZ1uxA973GS9gULoMKD1yAmKis+vZ8Qst/eU+jHbOZtYk6v
	 pbgGkPCn6pqApBV47wkuJ0jVdzHSdvfTGvcHZsIzWNcsfKHi6hdEIGPCT9fHCRocnUkrZ
	 6bakIRK5pZFXO7ZaOU30fCXS7byTXqzcZI1L6MK+3sO4no/L6f27rsNc64nD0ix1bjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="h+ZDDK/8";
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB287606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 03:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB287606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=h+ZDDK/8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797823476; x=1798082676;
	bh=fxXbBWH5rzLjriJclTmKfY8OAqvgdmKzSfiZpa9XYGw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=h+ZDDK/85Da7lCpTIEyLC5RMtaB2OQXfjSA08gTH2BvNn2CfcDt1ylGYO/Cv3Q8dw
	 GOiPwLjP1vxK9QSw887/ymHPZ8N416YkE8f//Zjzk3wzU/VjaMZmA2Ftzmq5udHTE8
	 YOJJS2rqr5Y2c5/slNA5muSKyPdigpbvYcXjC85xpBvqIQPW5ibz6sF3mFq5LzJVZe
	 2461P8xXFJy+AiTpEESDx3xn2nosFrr0ZCKA3w2HiXvYfOv+tCxnRJKW0EAhyE1ZZ1
	 VD/YyqAwPAtZQ/lvlsc1z3mJ+ET8gT7MYmHuiaHTNJsjI+M2G01EEp64A9/Qpqr7pG
	 vfKruDu0Njseg==
X-Pm-Submission-Id: 4jt3XL6XPMz2SchC
From: Miroslav Cimerman <mc@raidlab.org>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v4 1/3] btrfs: zoned: use zone append for every copy of a mirrored write
Date: Mon, 21 Dec 2026 03:24:22 +0000
Message-ID: <20261221032424.399036-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221032424.399036-1-mc@raidlab.org>
References: <20261221032424.399036-1-mc@raidlab.org>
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

Since commit b39b26e017c7 ("btrfs: zoned: don't zone append to
conventional zone"), btrfs_submit_dev_bio() uses zone append only if
can_use_append is set in the btrfs_bio. For a mirrored write,
btrfs_submit_mirrored_bio() sends the original bio to the last stripe
and a clone to every other stripe. The clone is set up with
btrfs_bio_init(), which clears can_use_append. So on a zoned filesystem,
every copy of a mirrored data write but the last is a regular write at
the allocated address.

A regular write to a sequential zone has to arrive at the zone's write
pointer. Writes to one zone can arrive in a different order than they
were allocated, for example from two writers. The copy that arrives too
early then fails:

  extent A at offset 0, extent B at offset 64K of one zone
  last stripe (zone append):  B, then A: both written
  stripe 0 (regular write):   B fails, the write pointer is still at 0

A RAID1 write succeeds with one failed copy. A buffered write then
completes with one copy less. Only the device's write error counter and
its "errs: wr" log line show it. The failed write also leaves the write
pointer of that zone behind, so every later regular write to the zone
fails too.

Copy can_use_append to the clone, as commit c757edbef980 ("btrfs: fix
copying the flags of btrfs_bio after split") does for split bios.

Fixes: b39b26e017c7 ("btrfs: zoned: don't zone append to conventional zone")
CC: stable@vger.kernel.org # 6.18+
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 fs/btrfs/bio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c715c452ab9f..635e0b0860cd 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -538,6 +538,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
 		bio_inc_remaining(orig_bio);
 		btrfs_bio_init(btrfs_bio(bio), orig_bbio->inode,
 			       orig_bbio->file_offset, NULL, NULL);
+		btrfs_bio(bio)->can_use_append = orig_bbio->can_use_append;
 		/* We need to use endio_work to run end_io in task context. */
 		bio->bi_end_io = btrfs_clone_write_end_io;
 	}
-- 
2.53.0

