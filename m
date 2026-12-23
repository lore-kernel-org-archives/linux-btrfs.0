Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994667;
	b=FpW113kIJ1Ba9skLZH1B19/fLpO1oaP6gJR2iq40kHabyOTMiqYi2RPbRYvYUIFiYFHs
	 L/RHAp/tghpSoDEvgPMxGyeBDhvuDRVWdcUpBiE4uAKyOt85TOUjROmTE76UO/ro5Rsx1
	 QQ1QGS0usgbBVD8yZVB8f0WdYpTPopUV46Knvct9iQqaGpOEJkpc1jP6xsxSO0A/tuP/F
	 Kay/4aXoWzMtlUxKCdpkVz1gMOhb1keaWreDqiWZYXPop5NZ511R69r0V/Hw8yZuIzAKL
	 tzH2LLg1tG8NvVuXXLCbzeSfmaYMNzqgTYg2uvIGX6Lc16YDUQK4eTd119ETcmHAOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994667;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=bw/y4m5kjvCWZz37198zhJKfhx5eSacUXMlj41jnUJI=;
	b=B9MCMuHxLTvi0S44ctX6RJRcjjHfNE8c8B6B8QKLFJsya/WGvgpmRUx4rWkK0CjkyzuV
	 8sipj0PbLx9hx0Y2i5tHMoS6pyLodRflITY9MG9/gGDHBitRo/vYLcGJgDQpg1U6uM6Z/
	 dEGLvTiT1/bcdN5POrG2+3xsFk/1Aey1pBPx2IhEws8VT4DfKmpAqbiJlhB9fCpNGonWS
	 ZHwG2CTH1oMqw/QHFCb3unSYGBcLIZ1UHAD6BoVV1A3zM6arsbxnXvJII6vc9iXrcUiuB
	 sW6b6/urpRPgOmraDyvYqDD0tW1gyYebbO8DxaQcDqT8DiDnkEFN85RO91J6i+VhJFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Emx5ytlg;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Emx5ytlg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F8E606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 02:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Emx5ytlg;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Emx5ytlg
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D36C41F45B
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 02:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797994664; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=bw/y4m5kjvCWZz37198zhJKfhx5eSacUXMlj41jnUJI=;
	b=Emx5ytlgCfNiHxSfIvb6CUG4XYmNpggPB98axxhLTLjdTE1JOBVPkassTKtsoIdfcaNH/q
	7hBUZxFoxb8gxanPO08/+GRHM/82xgqbhueawvfrdwfaJkEIAFRmqKMSUZZIJkWt3Atk3G
	2BydZM8zO2H/AAuTNI+U3POScI/qi4M=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Emx5ytlg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797994664; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=bw/y4m5kjvCWZz37198zhJKfhx5eSacUXMlj41jnUJI=;
	b=Emx5ytlgCfNiHxSfIvb6CUG4XYmNpggPB98axxhLTLjdTE1JOBVPkassTKtsoIdfcaNH/q
	7hBUZxFoxb8gxanPO08/+GRHM/82xgqbhueawvfrdwfaJkEIAFRmqKMSUZZIJkWt3Atk3G
	2BydZM8zO2H/AAuTNI+U3POScI/qi4M=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CC0EF134E6
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 02:57:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6CfiCqc4K2uyLAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 02:57:43 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs-progs: tune: reject setting seeding flag with missing devices
Date: Wed, 23 Dec 2026 13:27:25 +1030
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
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: D36C41F45B
X-Spam-Flag: NO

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

