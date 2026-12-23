Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995270;
	b=qrSF28dYSia6rxBq0n72e32ed1qSLdbTfqSgHxZCBM9oLVyT5haiEMikwIVHlUkuZ4Vx
	 nRY3LnjFXEH59OTyQn4Lq3ZqukfhW7fWNe9ac2tNsqBa8XW0M9o0XGAuF4R5uxMUbiJNC
	 1TJkDYRqOrHWzaEQV/hNAHRis0Q1cW/oO39uALkPyGsH/R0Ft3EDgM0HHUb1i2Y/9kAIw
	 0IZRrgHp1PU5GNWs3QaLVMhB5PdHwmXqZ7Tfh9aSDua4yTeGMa1HKm5DjwLSTndkL6SBV
	 ZXThGIehc9L6NkpSdmO7UmHuLot2sq+Pzft6SjpI03gdKQIxSmRcSN8/plv0MZRaoxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995270;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=bw/y4m5kjvCWZz37198zhJKfhx5eSacUXMlj41jnUJI=;
	b=lUCLC+b9N9ePky3H4Uyvo4HwfADCnlxtEH0JMPPF1TxelyhyG57yB9Q+FqB724CM1Zop
	 6CuoEWZKTCvlIYm8WBKPSH+qKTONqPD5KK0M6cF622rBHyEo3TnKhh1FF8czieLlS6Kd7
	 vX++Mqv7DKKVXS09zNju8e/HOqKPsyw/hniWVpA1yBx+YOdh0JCU+9vjXlz3C6fc1FXDk
	 l9TSGnq4AEcPGkPysuaS4YewLaDfw0GMpH01bf2MJhOByJcR/38LfeuhzeNyYoN2kBF/r
	 o+CIiGp3WXaq8FISKTfWHrzjhAyoQN2w2ogyUUW4Ld8GyoXlvt3Ed5b6CqMQoH7Qy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VJZpU4HP;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KnU8OilB;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A16D606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A16D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VJZpU4HP;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KnU8OilB
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DFCA521FE9
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797995268; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=bw/y4m5kjvCWZz37198zhJKfhx5eSacUXMlj41jnUJI=;
	b=VJZpU4HPvp7ve+Ug6mY4Q+t7Swzn3o4fGxfQRCtzFmZ3P8zbXmf6U6csCMW+EpSSlzjD4I
	cUzimi8LgSVXOofIH8s0B2ytqhxt9Gw5bISmyKvxwsl0Z7pP/TYxL2OAUOyv8iZQAsSZXy
	cynRNmR7PtpRNUJwRCwvhZOML3durHA=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=KnU8OilB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797995267; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=bw/y4m5kjvCWZz37198zhJKfhx5eSacUXMlj41jnUJI=;
	b=KnU8OilBLYm096SK+6KZn5WFbBrEtuuumtzNttG2LtH2g9TsXNKilREy3jwH9D5d3JVXtL
	XFVHdrSypFGJvpRjWKeLaFeYBQpbaWCCFpc7VpriXtuwmN4CGtDzrIpHU94N7PlFA1wxJl
	kEzJhyqws4K400W+Zd8SYQlkIYApyKI=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B135F134E6
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:07:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id g3gyBAI7K2vDNQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:07:46 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs-progs: tune: reject setting seeding flag with missing devices
Date: Wed, 23 Dec 2026 13:37:28 +1030
Message-ID: <38a433cd466d5bc20926b887ae52f950a7a5bfed.1797994635.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: DFCA521FE9
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01
Message-ID: <20261223030728.AxkDbkmIGGuE85lxW08rwN2Q2BhaqshvZkr4i_b0pYk@z>

"btrfstune -S 1" succeeds on a filesystem with missing devices, without
any warning.

The check on seed device is a little too loose, causing a lot of
unexpected corner cases, including such missing device situation.

Enhance the check to reject setting seed flag when there is any missing
device.

This is inspired by a Sashiko review that kernel even allows multiple
devices with devid 0, including devid 0 in a seed fs.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 tune/main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tune/main.c b/tune/main.c
index 3dd110e0dba9..a492d54771f3 100644
--- a/tune/main.c
+++ b/tune/main.c
@@ -435,9 +435,12 @@ int BOX_MAIN(btrfstune)(int argc, char *argv[])
 	 * operations also change the fsid/metadata_uuid, which are key
 	 * parameters for assembling the devices and need to be consistent on
 	 * all the partner devices.
+	 *
+	 * Changing the seeding flag is also rejected if there is a missing
+	 * device.
 	 */
-	if ((change_metadata_uuid || random_fsid || new_fsid_str) &&
-	     fs_info->fs_devices->missing_devices > 0) {
+	if ((change_metadata_uuid || random_fsid || new_fsid_str ||
+	     seeding_flag) && fs_info->fs_devices->missing_devices > 0) {
 		error("missing %lld device(s), failing the command",
 		       fs_info->fs_devices->missing_devices);
 		ret = 1;
-- 
2.98.0

