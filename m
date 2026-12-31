Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697545;
	b=oPsZfnJweTj+0bT3jrxsu556ULz1lkVDEXvzureYptE6nE0Qj2MhrQ5oj+O+5T9hdPqO
	 FP/NqgmWneoXZI8SLIurK8mIb7QPQ80j627Vkj8MJhqPD3+ZoTI3Tje9TVhhFwupAPIkO
	 vgyWPOZ+rMWQ2IxSu5knu08IH+HoTtMDKFsaJRgYbHCkRcpXKYiPN352Tn8+GflAHFdoj
	 cKHA09iSOrbtty79Cs5fUdJj6TgmlNr8h/m6gC0Hkg5tTo9JF6+stANz/4uNvsNOewHr4
	 grHJ0QS/Y2wRmNhs2UPlHvD34gPXZoDDNNOD/Ymt27GIUf4WUIBVtQmsE3OQrOxdf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VUwMQxHVBSa+n4aNuDWBd2H8RmdSut45/05qJfRVqFM=;
	b=Grjf9vaxOjaX7hWj58Atjs1qJ7RhnWzooiGuMAM34zElTcvT3wovOiuN94xxpm162qtc
	 GZLw6cGKS+q5nCFIgphlpf6CfgacGZUyt2+/fMWY7nOsGq486f1VEqZN7qTx2Htyq55XK
	 2PSsmbTvUOhE6TU6lpWpalbQVethmlIbebi1PTASuDK5qkdzAjqfgpGFsSjl8yAOXfIxj
	 P2PxMRGS8usaEDM+5rAf5Ka6pJJpWtEAxpmWztJktcu7NO8cmrUVqok12pKpGOLwz6GJW
	 Gc5V23myqgFDIAZcxNgEfbLa23aGtnUeezJhXzfgMw7nExABbH4uPuLNClBnWTjlavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OihBviTD;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FAB606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OihBviTD
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so13642594eec.0
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697544; x=1799302344; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VUwMQxHVBSa+n4aNuDWBd2H8RmdSut45/05qJfRVqFM=;
        b=OihBviTDAcs1pFtUDKnrtIr2miPJs5r+i/T3F580djoZ38D6RttELkUrvRvTzQmq2w
         tzLCPHs2poFHck68g5/I1Nm7d7UxSn8UiRwPCldciWlcioGa3Il8MrW6qWD2htYhaZGA
         rSjzJDuW7JdW4bfJXs8ogvTobVq+O+PCAz/npy2M9yCb4PeCq0k8Fspg0sMyX8ahdEwO
         nAOeP9kVJTjrOnq+QQbPBHm0vPhkqaQZGDyJDBVpgmOBgBeaPTs+AeGn+m6AbgV9o6p7
         X+715g9NGRWoiG6CPiL0VCGOgJMbrC3TiuRQW/j2VN59WFFi/YWxLqS+LT7pMASp3z2E
         XdPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697544; x=1799302344;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUwMQxHVBSa+n4aNuDWBd2H8RmdSut45/05qJfRVqFM=;
        b=a+ev7wp95owwLZCLi7lfDrm3PlZpSbbthou/RqiV7C1I5S4sSaQOR59tKhtdGJMaBN
         N6ZRrwLYNYBiS5cHwgtrg1g/wlbfzmTs8o+YLAksr08FPjBlaVrXwzs7Ib6HTD6OyMVT
         zgZ6TJPsyUC4nCHnC3yyAQq4PQXWAM8lCFOt3uQRAKnIH14KhpZIb8AQkL6fA9OEp4fS
         xFeCq06hx6612+Yc2XtX0LwRbAaP/fG0eW3K4mApy6v7/rBwfwgeWjI10X3jAhK5vWTJ
         5AqQW7EBW2XfOx/xXBLDS/cGpqZ4TcRaqbJl5VeaTy5jjrdIObeq27t56GwxyvOtC6k7
         UlSw==
X-Gm-Message-State: AB4q+uH31XxWg+/RLu2eODSMw4J1kUiVAVCZKkuFhDQQ4vIssaIQGvOr
	srULlOU4QlUK66f1uDjzKxK5e/mR1B4McdaXsPvgxWJm3sXpRQXaKp+z
X-Gm-Gg: AZFdTZcaCq9wgVqGVYKm1yJby+jyK+DNP5XAovvHARDqWxzJ0pLQC1gF1GHj9IxF6E5
	03xDVvoM2DGeVsDDMe6ieE7eq4QfO0tEnacE3zKp3aNLEfCa9pEgr3t2rQlgTJkmPbkEeyieYmp
	wgwz7QpxFpbAD+Mro3fLXOc1mSEG4JiveP/zzQXqazvtKv+nNKTUqAk4tDXnaEUuydfJj8Q6GwX
	0c6TGdWFGrL7EvRCwyFryGEOyCNu1iZZ0+CUbpO7nx4+CKq/w1brNqD49W5WXWzQnmbQyDiGE2w
	HgypX/x0xFT9FYB/MQB+215aV967HujBuDqOcZNbzAxzfxNZeGMEA5IcXjD88wOlxFp6so444Y/
	m+XT5Ni+h/yBIBY+J1ZNTC9M/E1mZZsRH1buu9ekyy4DOV4tiv7eTWCqPkVs2/oxEGm0TD35lBR
	GRB66NpxjIvZ1ERADvaTDRF0qNDqJsxz+xHaEGfciHDkDL7gacKSwZxgb6UJp2/6HmT4jaqqDw2
	YTXda1yvq3YxhBNI/+ylC30nNQbB0vUCduJ9eMwug3eKk8nSkp6XgBCfUsoPU9BU8oAdPtzYsP+
	cU7b04lpFA+Tw/K3dFnp7xgoWxrMV4trJzoYwURLj6O8nAoRHwdVhSF2hrk/tZGgwkwSal7aDUX
	63OAhVze+ujnPBwrLCQ==
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id 5a478bee46e88-38b2791031emr46334806eec.17.1798697543636;
        Wed, 30 Dec 2026 22:12:23 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm74255185eec.25.2026.12.30.22.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:23 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 3/8] btrfs: don't abort the transaction if copying remapped data fails
Date: Thu, 31 Dec 2026 03:12:03 -0300
Message-ID: <20261231031202.3-ciro.iriarte+software@gmail.com>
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

If copy_remapped_data() fails, do_remap_reloc_trans() and
move_existing_remap() abort the transaction, so one unreadable block makes
the whole filesystem read-only when a balance reaches it. Without the
remap tree the balance just fails.

The abort in do_remap_reloc_trans() was added by commit 73db0fad673a
("btrfs: abort transaction in do_remap_reloc_trans() on failure") to
prevent an inconsistent remap tree from reaching the disk. That is needed
for the steps after the copy. But the copy comes before any change to the
remap tree for the range: the mapping still points to the old location,
and the new one is only reserved. Ranges moved earlier are complete.
The free space tree entries which may have been added for the destination
block group are valid on their own.

So release the reservation and return the error without an abort.

As the filesystem now goes on, also drop the reservation count of the
destination block group in the error path of do_remap_reloc_trans().
Otherwise a later relocation of that block group would wait forever. Only
do this for data, btrfs_reserve_extent() drops the count for metadata. The
other places dropped it a second time for metadata, fix them too. That had
no effect so far, as nothing waits for the count of metadata block groups.

Fixes: 73db0fad673a ("btrfs: abort transaction in do_remap_reloc_trans() on failure")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/relocation.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4e02f00..4d4a2c3 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -4298,6 +4298,7 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 	const bool is_data = (bg->flags & BTRFS_BLOCK_GROUP_DATA);
 	struct btrfs_space_info *sinfo = bg->space_info;
 	bool mutex_taken = false;
+	bool copy_failed = false;
 	bool bg_needs_free_space;
 
 	spin_lock(&sinfo->lock);
@@ -4371,6 +4372,8 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 	ret = copy_remapped_data(fs_info, new_addr, dest_addr, dest_length);
 	if (unlikely(ret)) {
 		btrfs_release_path(path);
+		/* The remap tree has not been changed yet, no need to abort. */
+		copy_failed = true;
 		goto end;
 	}
 
@@ -4466,13 +4469,16 @@ end:
 	if (mutex_taken)
 		mutex_unlock(&fs_info->remap_mutex);
 
-	btrfs_dec_block_group_reservations(fs_info, dest_addr);
+	/* For metadata btrfs_reserve_extent() has already done this. */
+	if (is_data)
+		btrfs_dec_block_group_reservations(fs_info, dest_addr);
 
 	if (unlikely(ret)) {
 		btrfs_free_reserved_extent(fs_info, dest_addr, dest_length, 0);
 
 		if (trans) {
-			btrfs_abort_transaction(trans, ret);
+			if (!copy_failed)
+				btrfs_abort_transaction(trans, ret);
 			btrfs_end_transaction(trans);
 		}
 	} else {
@@ -5189,11 +5195,13 @@ static int do_remap_reloc_trans(struct btrfs_fs_info *fs_info,
 		}
 	}
 
+	/*
+	 * The remap tree has not been changed for this range yet, so there is no
+	 * need to abort the transaction if the copy fails.
+	 */
 	ret = copy_remapped_data(fs_info, start, new_addr, length);
-	if (unlikely(ret)) {
-		btrfs_abort_transaction(trans, ret);
+	if (unlikely(ret))
 		goto fail;
-	}
 
 	ret = btrfs_remove_from_free_space_tree(trans, new_addr, length);
 	if (unlikely(ret)) {
@@ -5218,7 +5226,8 @@ next:
 	if (dest_bg)
 		btrfs_put_block_group(dest_bg);
 
-	if (made_reservation)
+	/* For metadata btrfs_reserve_extent() has already done this. */
+	if (made_reservation && is_data)
 		btrfs_dec_block_group_reservations(fs_info, new_addr);
 
 	mutex_unlock(&fs_info->remap_mutex);
@@ -5252,6 +5261,9 @@ fail:
 	if (dest_bg)
 		btrfs_put_block_group(dest_bg);
 
+	if (is_data)
+		btrfs_dec_block_group_reservations(fs_info, new_addr);
+
 	btrfs_free_reserved_extent(fs_info, new_addr, length, 0);
 
 	mutex_unlock(&fs_info->remap_mutex);
-- 
2.55.0

