Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905998;
	b=wZYc7HPBPn/WVHyW7lsyeqspweuvKGxgLfWXvrbsQ1wQoozhEjtwHwaBG4PNvLzyngWz
	 JNWHpqgicEs6KLJhSI6YmCCYHOPQtH4AIi2vLL5u3CfjgLCjEXqgvGH8vx4fHDDcnDsRY
	 2bPDtu5xnRJFIOlDFa9G8vtFabmYjDfKP96ea6Oi2xWkzEU9rIwaa4qMUBQDuCvICshzg
	 9TVF6QDGstQIzMyOn6DP0UGvJ4owVzPHyNNepnbMG5GZQQ5Y6A/U9Oev7ZbBOFS8k4ZwE
	 VkncRhsffQKOwldctye8zOhdUz21kOclAPpZyIU8vsU2mMi+4Asl1J5WnB3ImLJCrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905998;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=6tIGvftYw80Ro+DvNbty5Wm39r4TI6YfLahDJm1jl2g=;
	b=p0+8RUcRRDs+I3KRolaEc3/4htLQBU+tVnkPBTw5F8GgVCFjxVHp2+0yapKrqXUsxpUF
	 JlPZuw2DDLRujjg76e7tEALkqprSkG3lGdhhCn1HOuA4GT6cwGSrZ/T70T4wryyO09Agt
	 foBKHdC08enKyLBPrqQrTsLwmBR2xkCrtVKAFZu9PgMuvtc6hK9KXkD4gzrpEvmFxZxtc
	 dRvjBgPGJGONX33chRc45RUqwB1RtFUA2TWoQHA0D6wpenhIqp2LVvrbcuIc3TMgoTWRi
	 tNsPWFkxbRVMrER+xOqbERObjwxDeo0Hr2LmkTlv+hRE9e1wMq+ika8I5B99m8rD9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=n6s7c5qY;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=n6s7c5qY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53255606A323
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 22:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53255606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=n6s7c5qY;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=n6s7c5qY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A138F1F793;
	Sat, 28 Nov 2026 22:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1795905990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6tIGvftYw80Ro+DvNbty5Wm39r4TI6YfLahDJm1jl2g=;
	b=n6s7c5qYjq7kPxo/O2rZLzaGQU9LZ2pURfX3HkfeX4otocgWb0WPWUz6LT8gEHOQdqzDri
	qtKFailvHT++XCGePuJUbqfqk1B+6IZTPClfyvw/Vv7KIZMqG5H1dBHL4x8LaCwFyLBmus
	KEgULEyCpeQW/hLPDn10ERHXC+hoJ7Q=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1795905990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6tIGvftYw80Ro+DvNbty5Wm39r4TI6YfLahDJm1jl2g=;
	b=n6s7c5qYjq7kPxo/O2rZLzaGQU9LZ2pURfX3HkfeX4otocgWb0WPWUz6LT8gEHOQdqzDri
	qtKFailvHT++XCGePuJUbqfqk1B+6IZTPClfyvw/Vv7KIZMqG5H1dBHL4x8LaCwFyLBmus
	KEgULEyCpeQW/hLPDn10ERHXC+hoJ7Q=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3A86013485;
	Sat, 28 Nov 2026 22:46:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xu9MEMFZC2teUQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>); Sat, 28 Nov 2026 22:46:28 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Wesley Atwell <atwellwea@gmail.com>
Subject: [PATCH 2/2] btrfs: scrub: report read-only and failed write correctly
Date: Sun, 29 Nov 2026 09:16:07 +1030
Message-ID: <273c73599265203d74dda885dec9f5645609dd97.1795905947.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795905947.git.wqu@suse.com>
References: <cover.1795905947.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

As long as there is a good copy, scrub will report a corrupted block as
repaired. But this can be wrong in the following cases:

- Read-only scrub
  The corruption is repairable but no write is submitted, so the
  corruption is still there.

- Write failure
  Write is submitted but failed, so the corruption is still there.

Fix the mismatch and strictly follow the UABI by:

- Add is_sector_corrected() helper to report the repairbility
  This also changes the error message, now we put the repairbility
  report at the end.

  This will affect scripts parsing the kernel dmesg for scrub errors,
  but those messages can be rate limited in the first place, so it's not
  a reliable tool for monitoring.

  Please note that, for zoned btrfs the corrupted block will be reported
  as "fixed up", as long as there is a good copy, no matter if the
  relocation succeeded or not.
  This is the existing behavior, this patch is not making it worse or
  better.

- Treat read-only and failed write as uncorrectable errors
  The UABI only mentioned write failure. So read-only scrub behavior is
  undefined.
  Here I treat read-only the same as write failure.

The current limit is that btrfs_scrub_progress has no way to tell if a
block can be repairable but not repaired.

In the long run we should expand btrfs_scrub_progress, but that will be
a UABI change, and require a dedicated series.

Reported-by: Wesley Atwell <atwellwea@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261128-btrfs-scrub-write-error-revalidated-v1-1-be9f21eede17@gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/scrub.c | 60 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 44 insertions(+), 16 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 9ce22c069a96..5c633d7c8e1e 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1014,6 +1014,23 @@ static void scrub_stripe_submit_repair_read(struct scrub_stripe *stripe,
 		scrub_stripe_put_io(stripe);
 }
 
+static bool is_sector_corrected(const struct scrub_ctx *sctx,
+				const struct scrub_stripe *stripe,
+				unsigned int sector_nr,
+				const char **desc_ret)
+{
+	if (sctx->readonly) {
+		*desc_ret = "repairable but read-only scrub";
+		return false;
+	}
+	if (test_bit(sector_nr, &stripe->write_error_bitmap)) {
+		*desc_ret = "repairable but write failed";
+		return false;
+	}
+	*desc_ret = "fixed up";
+	return true;
+}
+
 static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 				       struct scrub_stripe *stripe,
 				       const struct scrub_error_records *errors)
@@ -1023,7 +1040,7 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 	struct btrfs_fs_info *fs_info = sctx->fs_info;
 	struct btrfs_device *dev = NULL;
 	const unsigned long extent_bitmap = scrub_bitmap_read_has_extent(stripe);
-	const unsigned long error_bitmap = scrub_bitmap_read_error(stripe);
+	unsigned long error_bitmap = scrub_bitmap_read_error(stripe);
 	u64 physical = 0;
 	int nr_data_sectors = 0;
 	int nr_meta_sectors = 0;
@@ -1068,7 +1085,7 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 					   ((u64)sector_nr << fs_info->sectorsize_bits);
 		const u64 sector_physical = physical +
 					   ((u64)sector_nr << fs_info->sectorsize_bits);
-		bool repaired = false;
+		bool has_good_copy = false;
 
 		if (scrub_bitmap_test_bit_is_metadata(stripe, sector_nr)) {
 			nr_meta_sectors++;
@@ -1079,30 +1096,41 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 		}
 
 		if (test_bit(sector_nr, &errors->init_error_bitmap) &&
-		    !test_bit(sector_nr, &error_bitmap)) {
-			nr_repaired_sectors++;
-			repaired = true;
-		}
+		    !test_bit(sector_nr, &error_bitmap))
+			has_good_copy = true;
 
 		/* Good sector from the beginning, nothing need to be done. */
 		if (!test_bit(sector_nr, &errors->init_error_bitmap))
 			continue;
 
 		/*
-		 * Report error for the corrupted sectors.  If repaired, just
-		 * output the message of repaired message.
+		 * Report error for the corrupted sectors.  If repairable, just
+		 * output the message.
 		 */
-		if (repaired) {
-			if (dev) {
+		if (has_good_copy) {
+			const char *desc;
+			const bool corrected = is_sector_corrected(sctx, stripe,
+								   sector_nr, &desc);
+
+			if (dev)
 				btrfs_err_rl(fs_info,
-		"scrub: fixed up error at logical %llu on dev %s physical %llu",
+		"scrub: error at logical %llu on dev %s physical %llu, %s",
 					    sector_logical, btrfs_dev_name(dev),
-					    sector_physical);
-			} else {
+					    sector_physical, desc);
+			else
 				btrfs_err_rl(fs_info,
-			   "scrub: fixed up error at logical %llu on mirror %u",
-					    sector_logical, stripe->mirror_num);
-			}
+		"scrub: error at logical %llu on mirror %u, %s",
+					    sector_logical, stripe->mirror_num,
+					    desc);
+
+			/*
+			 * If not repaired, the block should be reported as
+			 * uncorrectable.
+			 */
+			if (!corrected)
+				set_bit(sector_nr, &error_bitmap);
+			else
+				nr_repaired_sectors++;
 			continue;
 		}
 
-- 
2.56.1

