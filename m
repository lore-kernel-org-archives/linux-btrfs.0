Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474643;
	b=pWtjhlNixTTnHW59bqE4AzI54U0SQOkefz9XfzFeXD/vYvG2Kn89YizYuWqq/uBSaU2z
	 EB1arlITdq0S7RfvzkN7d9SnNwSSuUBZTw3biXx//hUdR8R/kGUWJ68RVUQMTCQeH0zJn
	 qiFfUNaAXpvQ3gGWoNP6v+yF+Kye7nONh2Dvl6EhZ1gt0X+7slG4aprOKTrncIXnDZSW0
	 QGVm7ZJaWmdEbv1NQRS0EvI6SWe011EXHMKfQbYvUtshAWtYuz/xHsxq3Yv84AsL0Dgzq
	 qenOMr+qLwTS8Kgg9gwNqxDB3bBBzdiX4aN0yzjKY7lJ67IELnqVpWCfN0O9SR23p8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P0ExWtrHg/CjYFbfOxuh2soZzEiBzQTalWUwg/9D9qo=;
	b=yy8OH8RdOmJPUW/pFcTPcKe0hwjCgjYvK58aFbN2M73I6fJNtFv61aWZE+dK9znVE8fD
	 gnhg1lif2ln1gRVOKu+A+8T+79HFarmBYyxyfXOti0IbCuI23loKRRsZRKpQIuLS2y5Hf
	 DfJEGSA/yOqEBoKNxlssTJPGtfX2kg85zNpXqR0/3Jt7xCKApMVGEZypHSve3MHG/aD9D
	 A2SJ1XUBUN56nD95iU/hIED/s2uiSCzJtXi/VVxnjfBDNuJuFkWu6cTbxwTjHIKXPa1lc
	 GyRI5iW4zsIJ9+1dq9a1OhKyGAhWVrzEXV7pRcZL+ex6C9U0jLGXgBrkeHdNIyi9mEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwMixCKS;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3E7606A335
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwMixCKS
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6b1afdf5196so2008593eaf.2
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474642; x=1799079442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0ExWtrHg/CjYFbfOxuh2soZzEiBzQTalWUwg/9D9qo=;
        b=pwMixCKSo6N1VgY/HPrr2/RXIMKkhowwKPERXO0ULOx9ZJhHt2XdmP3tT/2yZ1WDLQ
         XGV4Uy2H/Ct5rgXZ7RVX2LVAIy3mNk+27Hh9nt90t+++tNOFUgWs1QktrfBQJyDRnemX
         4nyWZIEN6Bh+npqdm7dIaBa+n8GUQQHmWomwMwQYRgCBVALulUMqHhUg9Equq/wB8SPQ
         JgmKStAISLrss0DQVoI3DoEBa+27uNGg8tTEWQAupoIPcQKVVWt35BQvIcMH7kDfQBfj
         isZJR2FwJDh6iwelkSbsAOCBjjkNNFgMa2K0ulIF615lW6QwB8QrHKCuPuaFSnNpYmFN
         GH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474642; x=1799079442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0ExWtrHg/CjYFbfOxuh2soZzEiBzQTalWUwg/9D9qo=;
        b=HOs1cIOrNSL92JCuKkQWH2OfRBMZ8zNOUl/TDcvNrUy+hpHfQh1TV++q6SU9V1gEs7
         RxkQzsYjIWqamOlwgKRd9tDI+TFPDCieDdaU5hvYaW3O1aeXPm+LVUYI6lxvHBCsym9K
         7VfGeOizJ3TxgANjJkMWTv+A2QBljjWCTOsO3XrBM+kPd6I35x13M+oBXhKkmswEGJ5V
         4bMXm4Q/gUpJI5DkRpXnOs0nScRMkGjFm1uBycifXMim2V0+/AK9G8C9qR6eJ1CEZaSX
         bAW6mAAyqNcINv3J5V3iC4J9XMMwuH0G8J44aFhU05tTByOtBViBZrWt6V+u8+g31I0j
         +W5A==
X-Gm-Message-State: AB4q+uF0FlNNm1nx0Hg9puqE0qUsGspzwAgEtc4mK3UhSRslEh0+koHI
	BHap9AjItCrKqGN4SYYR82bh6E0ziNC3IPWt7DhvQiK6mYp9WD4vHHpBRqfgzpMWtvd9vg==
X-Gm-Gg: AZFdTZfxGhZN4Q3equ2AhOo+TLAXZeSarG9RZn891IRhaDEJ6JDk8ACaLpNwMxkomt5
	Vn3sQk54bd3un2LsgDZHHs+4XHiHTGY9wvATpf4tGb2LpmTTBAEWrR1FgcDkqLI3rJuMxJrS36C
	15m6B/iImeI9+gcRt62mcGQN49ruahBfewqauIQtDkEEnzV7HN7ntV+zFyg8JEIRp09gSEb8x6Q
	pLUR7BFWA2G7sx98tmBxgO0JqRV2npbts9EMO4qoWLoKs3If1DsjGcEEJyHXaWAdgf9GdNIL1Ca
	N6F+Qiuitz/JE3gEsq2r+mag601zDSIQODpshAKouEtk8Wfridtyk4JsMSTgvkM4+bqEGtrXBxk
	6T+xXXH/IrKhxzExjSw/0Fh2rj3s+X8bDn2MQSxEtmSSX/z67E5eljKIgVsgSpx7SuhjDl9nVFR
	K4AO4gPMty5yUCnkoAlPcXXuBIkmuOyjs7b0FkoPh2w24+jM0EypUSiV6Z5t4VyHoBAcCnXshge
	aN+zI24V9HGpOzGhoP1PoVrZhHf1gF5zziavDGTByVlI7tARmEqfabZ+e8a4H0t2xE8kGeGTD3Y
	BJI9io9NpUKrJ2gx4Q/K6upg0QVFVsin8j+ZHEoSrVCwj5xxnmkliBvxdQRcQ5wpWlCTaTFf3gt
	2tuMr51kTt73Ofg==
X-Received: by 2002:a05:6820:a659:20b0:71b:e3e7:82c8 with SMTP id 006d021491bc7-73ac5fbd1f3mr10543748eaf.46.1798474642192;
        Mon, 28 Dec 2026 08:17:22 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5294c4dc7e2sm6040372fac.4.2026.12.28.08.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:17:21 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	wqu@suse.com,
	johannes.thumshirn@wdc.com,
	fdmanana@suse.com,
	gality369@gmail.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: clean up the reloc roots if the recovery of a relocation fails
Date: Mon, 28 Dec 2026 16:15:03 +0000
Message-ID: <20261228161503.3697222-2-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228161503.3697222-1-gdgaidarov+lkml@gmail.com>
References: <20261228161503.3697222-1-gdgaidarov+lkml@gmail.com>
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

If merge_reloc_roots() fails while a mount finishes an interrupted
relocation, btrfs_recover_relocation() skips clean_dirty_subvols(). The
roots on rc->dirty_subvol_roots are then never released, and each failed
mount leaks them and their extent buffers. With CONFIG_BTRFS_DEBUG and an
injected -ENOMEM:

  BTRFS: error (device copy0) in merge_reloc_roots:2037: errno=-12 Out of memory
  BTRFS warning (device copy0 state E): failed to recover relocation: -ENOMEM
  BTRFS error (device copy0 state EI): open_ctree failed: -ENOMEM
  BTRFS error (device copy0 state EI): leaked root TREE_RELOC offset=5 refcount 1

Without CONFIG_BTRFS_DEBUG the leak is silent and has no other effect.

Call clean_dirty_subvols() after an error, too, as relocate_block_group()
does. After a fatal error no transaction can be started, so it only drops
the references, and the relocation is left for the next mount. After
-EAGAIN in zoned mode, it also drops the reloc trees that
abort_reloc_roots() has put on the list.

Fixes: e549093c11a2 ("btrfs: zoned: don't force read-only on transient -EAGAIN from reloc merge")
CC: stable@vger.kernel.org
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2:
- New patch in this series.
- Tested by injecting errors into the merge of the N-th reloc root, with
  KASAN and CONFIG_BTRFS_DEBUG: -ENOMEM and -ENOSPC on RAID1 leaked in 8 of
  8 cases before and in none after, -EAGAIN on a zoned device in 4 of 4
  before and in none after. With the patch, btrfs check is clean after the
  next mount in all cases.
- The -EAGAIN case needed injection. Since 86c76a3fcde5 ("btrfs: zoned:
  don't fail start_transaction() after a forced commit"),
  start_transaction() only passes it on from a failed commit, and then the
  filesystem is already aborted.

 fs/btrfs/relocation.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 3f5dc3bac0a24..51282b1c20c72 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -5779,17 +5779,23 @@ int btrfs_recover_relocation(struct btrfs_fs_info *fs_info)
 	release_recovered_fs_roots(&recovered_roots, false);
 
 	ret = merge_reloc_roots(rc);
-	if (ret)
-		goto out_unset;
 
 	unset_reloc_control(rc);
 
+	/*
+	 * Even if the merge failed, some roots can be on rc->dirty_subvol_roots.
+	 * They hold references and must be cleaned up, as in
+	 * relocate_block_group().
+	 */
 	trans = btrfs_join_transaction(rc->extent_root);
 	if (IS_ERR(trans)) {
-		ret = PTR_ERR(trans);
+		if (!ret)
+			ret = PTR_ERR(trans);
 		goto out_clean;
 	}
-	ret = btrfs_commit_transaction(trans);
+	ret2 = btrfs_commit_transaction(trans);
+	if (ret2 && !ret)
+		ret = ret2;
 out_clean:
 	ret2 = clean_dirty_subvols(rc);
 	if (ret2 < 0 && !ret)
-- 
2.56.1

