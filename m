Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697557;
	b=TQJfWth9EkEbO3fcS20bEZLPRf+SgGWSlV6lfrGUi6s7bvuBCnA5/JNSyMVQTpilK5/o
	 URuEnpZkGJYlJx9NmEyQp/dEiNKx1AWRpCYwsuujiuyUZgYuPX07HRU7rGVIGo6sTGiMM
	 QBzkOow1JXiXshY3uPafMWfS/HZMRcAb8BTucCiymk5VTDzPGzW7D/6UXbsEwiJd+CWdn
	 iH25RTEwAGQRP8lEHgPm7pW4g89G3K9FD698mRufvi+l3onfwSG3nbJGFvgamClDFxzbK
	 1GppLWNuypUH5ytGE45J34sjVYzqD2jNgo7HKhJYOiha9ioRhVB4Ap0APvRUj/L6rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y4Kx7vugtHI+xd9b+CRSN+eoWEqlsgk+AepRUcHPkdA=;
	b=VMM2cNMEiy2MjJrMWnuWyClE2FbPdoyxfKbKZzp1j+3mpXPs1yXhfoJrbxkHXk/smIcR
	 nc/rmkmjMJLDwuNNGJ4qdaeVEgKbJjiiniOwe3NEasB7mNeeKlrxbyrqrZjM5iMDyn4FM
	 WK8wyxd523TL3DH48dpHYW5hVi4d5/SL/Z/PQjIYVO61yLWW2nQUjIrj7JOsqWPeAM6MB
	 tLscrpSyXGffk06h+p2h2BKURGHvzIERLvtrckgdxzATwu2vbIYlst0hnVuFJsTwhOy+r
	 8zqpihlS/q1bRCWnRcGr+9MFuFa/XZHhg/A1UdI94o7WKK+SYZ3lTUWaDfyxE1QMhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSpfSR1P;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDF4606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSpfSR1P
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adaf3b69aso8545847eec.0
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697556; x=1799302356; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y4Kx7vugtHI+xd9b+CRSN+eoWEqlsgk+AepRUcHPkdA=;
        b=CSpfSR1P5nCDhwrxTFSPAaiEE6TsEtst/ER4dJqLu9Ju4ZVRyAzSk7R+jCaQJ86v6n
         4V2fTlZoWzxwJceXB/VU5UV2fPR4DKX31BfaXA7/2X99DAU66DtoXddWqK9yQvtUvooX
         dwj7P3w8y/UV7yNaXGW/oF+FjVXuUZmJjlD6rt1mFArSw1g1stF+oCEO2eerixLLKuxb
         /Le4O4Q9AdjeLPi4SdhXsRyCR+iuXusGHAz72D1SyclD/EX/4nvSvhxCjd1s92z01GE/
         rZZLkDR4dg725IBov7BJjnJZd+uVKXQUlkMucVkfK8+f1W6+xqXutgxFN74JFKVF8tTO
         yx+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697556; x=1799302356;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y4Kx7vugtHI+xd9b+CRSN+eoWEqlsgk+AepRUcHPkdA=;
        b=G5y7GQX4EyEf4+7Y5D1dcCLzACmXfrSSSDrxO4AHRJqLjlMKBR0s1WaFeeot00bRYm
         uoMPlpqCFCTsXC7jvsHAJJ/HWAuRGVNlHh5ybC9r75W30Lj3Gfnp8VJagKcONawIqatt
         T3i+pvfe+gLYBo8GfE7EcYAcCv2B90gaa2/iniW0nxJXJfRegY4QDcGN0SxPamFOgcFf
         CXpcCErDWMXjHxF6IJRddMOqjCxtPEUWTiLJ0i0fECCofDNacpDCw3alEW7hj8XP0+JC
         3IlknqLLBLbqNXSK2nl8ZDxvlNMfs8EfhQ26LOTsRPulg8Ng54AUy2STvAezbDeX3noi
         MqIg==
X-Gm-Message-State: AB4q+uFuOWDyBXLtcgtbQCgKf3m3SG4h5kZ9jdTviKVRzE7H3fz1G4l1
	KdVowzthwuc4Buy/0zuaR7AgnCLp83xeBWBlCDcSqdE2Wa540GFoRV8tpiNSo5wxY0c=
X-Gm-Gg: AZFdTZcnx/z0po3geyDkQYUOlpoBGKOCa7Kk1mAnBiny92KBr2UJWPu8XdlHrriefMs
	2/vl3swTq7/LCbI2EIcrqN4cs1JY1Ea2qEK+V7/M2GNJFf0h85XLB5tgI7QKgiy6INmxVMKvblo
	mGVDfYiZ7tTzy9P+Wxwj4ROnHdDemA8ARLCUugpGic2ya884B6IQeHtpyWL6IgQc13nYka3z5EG
	Pg9h+CWn1rDhliYTfo+x9bOQ/0V94ojgNzLp0o/oR2dx4Bt+ID0dsFcUW2/YzTr5/pw6hTk2WO6
	LqINLaA5X7sw6gW3gfdZXQPm4HvGc/7jsxHwwGPKjrHYhSTtPlKYcHolsjcJ4f27uuGu3ds9YFo
	QnjSZcbuqH5FYzBErgFCRZjtMl7NDEkqBbui1cVApcyE+6MbO0XvyF4KNaC7ri6ZNVsPDKL8AoB
	9usg6D3no9SwfPRUa68sr6LaOuDG2SZTP/OvVgS0baRCsz6bLr69lSeOOGsZch1JmBZM76YdeF2
	GSXXIKY4uZQgcrguVzmK8OG9lvLWDMZPEt+G9qBqfYgYfDHnWfnmJYsblFcv2D1GOxoUbW/sOBw
	xFMfhNPtbZ16diMLC7InSpZzE1H8pqbQekztooEJ+fv+bzaT0vDj5rDBhkG90sXrgLUB+Gi6QwH
	ftC98Px6lVPaCCa21tQ==
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id 5a478bee46e88-38d290ab644mr30113875eec.5.1798697555890;
        Wed, 30 Dec 2026 22:12:35 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm90498614eec.3.2026.12.30.22.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:35 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 5/8] btrfs: free the old location of extents that are moved again
Date: Thu, 31 Dec 2026 03:12:05 -0300
Message-ID: <20261231031202.5-ciro.iriarte+software@gmail.com>
In-Reply-To: <20261231031202.0-ciro.iriarte+software@gmail.com>
References: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When an extent that has been moved before is moved once more,
move_existing_remap() adds its previous location to the free space tree,
but not to the free space of the block group in memory. Usually that does
not matter, as the block group is removed at the end. But if the balance
fails before that, the block group becomes writable again. Its free space
is then counted as available, but it cannot be allocated until the
filesystem is mounted again.

Pin the old location, as is done when a moved extent is deleted. The
commit adds it to the free space. With discard=sync it now also gets
discarded.

If the extent has been deleted in the meantime, the space reserved for the
new location is lost in the same way, because that case is handled like a
successful move. Give the reservation back.

Fixes: bbea42dfb91f ("btrfs: move existing remaps before relocating block group")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/relocation.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index eb3bbaf..1995d73 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -4472,6 +4472,7 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 	struct btrfs_space_info *sinfo = bg->space_info;
 	bool mutex_taken = false;
 	bool copy_failed = false;
+	bool remap_gone = false;
 	bool bg_needs_free_space;
 
 	spin_lock(&sinfo->lock);
@@ -4541,6 +4542,7 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 		 * remaps, so we can just return 0 in this case.
 		 */
 		btrfs_release_path(path);
+		remap_gone = true;
 		ret = 0;
 		goto end;
 	} else if (unlikely(ret)) {
@@ -4634,6 +4636,15 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 	if (unlikely(ret))
 		goto end;
 
+	/*
+	 * If the relocation fails later, @bg becomes writable again. Pin the old
+	 * location, so that it is added to the free space of @bg after the
+	 * commit.
+	 */
+	ret = btrfs_pin_remap_range(trans, bg, new_addr, dest_length, true);
+	if (unlikely(ret))
+		goto end;
+
 	adjust_block_group_remap_bytes(trans, bg, -dest_length);
 
 	ret = btrfs_add_to_free_space_tree(trans, new_addr, dest_length);
@@ -4669,11 +4680,11 @@ end:
 	if (is_data)
 		btrfs_dec_block_group_reservations(fs_info, dest_addr);
 
-	if (unlikely(ret)) {
+	if (unlikely(ret) || remap_gone) {
 		btrfs_free_reserved_extent(fs_info, dest_addr, dest_length, 0);
 
 		if (trans) {
-			if (!copy_failed)
+			if (ret && !copy_failed)
 				btrfs_abort_transaction(trans, ret);
 			btrfs_end_transaction(trans);
 		}
-- 
2.55.0

