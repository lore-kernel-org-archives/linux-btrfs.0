Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861404;
	b=U91ipVurpsc1N/Z1jleQa+oimHeNO7qeN6/y8DQFy1aLMkeQ4thaLdbj3SHnG5+/b/AP
	 +S4iAS3FE2yv7/n8kfITx6+IRgGloD8Dgg/apSgcB1miTCGXKlGZkIiUEHp5VZdDhJKv/
	 kUjThECcPijDq/4iow8Of48viuKSCwxJl0e8U6fIMQhyLauuhVVUYEEVc+3onVMxFo5gr
	 JI5CnXQDvkjLye0JVKtEFizBT1DzJBiccbT607Cme4Zgqr/zPOD4Q+KTaHwZEWCevPEHp
	 mvgBKE2pyUhbMid4i85u6YcHBnUAADbCJxmSu45y9FOmB8HccIJViAPHY6dBYfYJbRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
	b=rUecJjwQf9NlBa3ITMn3SHrFy+wzphd1VA2YYmOHGOSopE8TkTOHLI5FuK+Y5v9ln9Yj
	 zDv+6eugKBBEdiNP4QLwiV8bpAvxEuIshpTun9dt7tyge1is2HK2N/4bfKL98GjGOrahC
	 LPCRQeYeYcgfDsGBfQgJzTw0UUMXDyK0Rh4syWbrNsoFoCdToRA4eKXWo9o8kfEQXp9fB
	 u4GFcvPMSOhz3g8Ox2LVj4M3l/50JQBBSd/EMvRar/db6L9WoDZaxlSL/SnWJiftnAYjQ
	 UccIyBq4HPs6YHAUB9c40NQHHR0km8BzcqDivAC15AP06l/RCTKVBQ3dmew1v0pZmAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwIsJMZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA881606A68D
	for <linux-btrfs@vger.kernel.org>; Sat,  2 Jan 2027 03:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA881606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwIsJMZj
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7dd7790ed25so4881287137.2
        for <linux-btrfs@vger.kernel.org>; Fri, 01 Jan 2027 19:43:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861403; cv=none;
        d=google.com; s=arc-20260327;
        b=Mdu028GR0bTtGbOG2ZvSDhcvIHk3K2Qc4dkcNoIFxwM4SFDTUakqnLGCj5cyrRO15B
         hGJ3hmqn5fbS4Uwy/KpDTf7sQknBCgQQ8oyVOHh0M3TExmIpUuH1RWl5EU6XCWQ3eebK
         jF4f/jAz83nRWRj4LgoXzlm5NtMcs3EyBRHte50NpGKqAyLnoCfiuzbNuSkx0Y4OTsU1
         sRS/gFUPwv4w/2pmWfRoshzjCA3odsQVbeJVA74gD0M869vtF5A84lbYsxM4FMaJp1q7
         nUHZX7zjVvNHV17Kemlfn3aqUCunWxyim+hXoJUrtJhdrNxMPT7rxg9YegJX52v13mNV
         Ilxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
        fh=uouw66iltKjnPkJr7vB8w1eLqaasGIrhFvIvec7s6eE=;
        b=hRJyjkShTbv/HrAB5ToLbuc32+TfnaXjTooUs4cTNHuuQIlZqv75E7K0YqKx0zbGmm
         1z2WYeBy/Tj5NeN9J04IcVII2YiFSqyvPAW54j1mxxw1Gxiezob98ww5m28Ddhpyy7WO
         wZ1Im26i1FZ6hVim4VacDFWyKxv4P9A7pdHlNPu7yeUkLPSi7FlaeiKabfjhbP3hjUdD
         GHmMZ0dRgjmGjCUnf29rnVhFqEeKRD/V34hZ0jSItutG0MB3DFqD8OJZzzMURbh8trns
         PzN2uMubLlWHZoKdnn4SFWgvZf8CpSCcAcsWsYkwMXU4SkhIKAR2rSoSjrAlyEDkUdTi
         S9Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861403; x=1799466203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
        b=FwIsJMZjxm87jDkpNJK6hInDuVGxYGVNfge7ohwPJuOX9vvgyj3hlh+TOQEUWWyu8r
         B2JrKFw8YWmRMjBEVf1v9MWFgicXVgUTKEwpplikzSeK3L2nlohmkRokkISgYTRj9D8B
         u8G7O8vr7WR2qw1cF2cQoLZ459GnIs/mI5NO+bKhVvURisC8b7xm+9yns48Y9d9zMBNB
         5Lv8T3QoGYXryP2BcR5iexxlR8fVT6Lqyf6HO1agiSqGsrOWhWGslse6q/I3pidKETa4
         ow7GQgAkDZo1qxrh/jj4J+uqK3L8RS4+JZGXFE5HRMHKOG1rrQLsOBOhwbr679hmzahT
         Co5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861403; x=1799466203;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
        b=orIrh1ZV8K7tvaWzYM4EOGk/HRhKsTMJIJxi+lq+S8tyJsmpqUlrq1nYdOVoJ947yZ
         2Mu9SjlxH+/DKTeuU3M4HSPavsHML8y725jt+9iERh6v7YgLFto70J0RV8OCoU3Wv6Zw
         WeGIDhxZqDVlLwEwtoqCb8NiVPzqXv/LluMU9zJl5sr2eG02C4ZlTaJisbMHCtVbiZim
         QPZZX8vgi7vnoBXM4LVJk07LM/ckFzokhUb06JS5JAFXLYdQ0d43LPlYJu27TpLoouav
         /9s73Psn8P3a0FYHh8al/U+qWkN54TGN7vsYRqsCzRp2ZExsp9bGScLmujlfhM6SSbjb
         RfcA==
X-Forwarded-Encrypted: i=1; AL+hErE0bZKkOQ5uyqreAQmEYTC9igpSDr28RsTJj2oszCV2hTBqqIElDV/6DPdbZ3e2NcoWTcc0JZUoJGa6nA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8QolF7E/CGfmbLOEG9m+GMB3qHJAewYF6FhEIEci7I+jD4gCY
	od/vimEnRa11OyWQYK48ug+LDtCpKxsuSjzPhJy9RmtfNc0EZlR3GH53BNBKEndhvoczDjy/aWO
	Xiv5gIn8P4UNEkW4HDwz6D+4VFr8GJvk=
X-Gm-Gg: AZFdTZeUGd3o8Hr60u01r1guwcTPyoF67piYe82Qa5eRJYQGaQXwc4bM1PDPY7i/vQ7
	6vp7Qmioy4rHmTfdMmv++J0pBIp05456ccBBu3Ou1Vm2X8Mbmmm4RcnmvizJvMkHLu+r9s/cIZM
	r9gW1jnG/BFLEcBknwOCx5+d5IahIdAx5t1xxz9HPn6StVISOUxzSksOxWn1gptaQBVTjoBO8qN
	LpXJdLZYx4DSUm/M7jcfoBruUxnoerUWuZcn63LG95FZLqEqEN+42G2ToovAGqTo+XhmRWRKOJl
	jaWnR5jlEL/ccJQgpGwH0tlt3bNwFeUHsxXPspfN2xOQPBPHgPv4hhOEWwYuyOc0daXW1ji0uE7
	hyYVsmTYQVA5HfSxJwLvvaLFSVuYRImzelLpwhmyTU2/4ysW4qkfJkhunNbU=
X-Received: by 2002:a05:6102:54a0:b0:7dd:884e:452 with SMTP id
 ada2fe7eead31-7ddbfe664c5mr10662225137.5.1798861402952; Fri, 01 Jan 2027
 19:43:22 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 19:43:22 -0800
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lorem CDMX <ftruncev@gmail.com>
Date: Fri, 1 Jan 2027 19:43:22 -0800
X-Gm-Features: Aa3M54px0_QpSKjlb41CRKxTb1GheAJ0W56dwupKFeSVGJfeTLggzVy3NeO1TZE
Message-ID: <CAMNKhA52En8B4JgkoOedVBc7OomCJYOaED2OmfSNEjJrsbJPOQ@mail.gmail.com>
Subject: [PATCH] btrfs: tree-log: avoid O(n^2) ordered extent scan in log_extent_csums()
To: dsterba@suse.com, fdmanana@suse.com
Cc: clm@fb.com, josef@toxicpanda.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Fedor Truntsev <ftruncev@gmail.com>

On the fast-fsync path, btrfs_get_ordered_extents_for_logging() builds
ctx->ordered_extents from inode->ordered_tree in strictly ascending,
non-overlapping file_offset order, and btrfs_log_changed_extents() sorts
the collected extent_maps (up to SZ_16K) in ascending em->start order
via list_sort(..., extent_cmp).

Despite both lists being sorted in ascending file-offset order,
log_extent_csums() restarts list_for_each_entry() from the head of
ctx->ordered_extents for every extent_map, resulting in O(N * M)
traversal when many ordered extents are pending during fast fsync.

Maintain a two-pointer cursor across calls from
btrfs_log_changed_extents() -> log_one_extent() -> log_extent_csums(),
advancing the cursor past entries with ordered_end <= em->start so each
ordered extent is skipped at most once (O(N + M) total). Entries
spanning past em_end remain at the cursor for subsequent extent_maps,
and ctx->ordered_extents itself is left intact for post-loop cleanup.

Compiled with W=1 (0 warnings) and boot-tested on Linux 7.4.0 x86_64 KVM
with Btrfs fast-fsync stress tests and CONFIG_PROVE_LOCKING=y (0
warnings).

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 fs/btrfs/tree-log.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a27fbee..0fd77a9 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5090,7 +5090,8 @@ static int log_csums_from_ordered_extent(struct
btrfs_trans_handle *trans,
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
 			    const struct extent_map *em,
-			    struct btrfs_log_ctx *ctx)
+			    struct btrfs_log_ctx *ctx,
+			    struct list_head **ordered_cur)
 {
 	struct btrfs_ordered_extent *ordered;
 	const u64 em_end = btrfs_extent_map_end(em);
@@ -5105,12 +5106,19 @@ static int log_extent_csums(struct
btrfs_trans_handle *trans,
 	    em->disk_bytenr == EXTENT_MAP_HOLE)
 		return 0;

-	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
+	if (*ordered_cur == &ctx->ordered_extents)
+		goto out_csum_root;
+
+	ordered = list_entry(*ordered_cur, struct btrfs_ordered_extent,
+			     log_list);
+	list_for_each_entry_from(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
 		int ret;

-		if (ordered_end <= mod_start)
+		if (ordered_end <= em->start) {
+			*ordered_cur = ordered->log_list.next;
 			continue;
+		}
 		if (em_end <= ordered->file_offset)
 			break;

@@ -5144,6 +5152,7 @@ static int log_extent_csums(struct
btrfs_trans_handle *trans,
 		mod_start = ordered_end;
 	}

+out_csum_root:
 	/* If we're compressed we have to save the entire range of csums. */
 	if (btrfs_extent_map_is_compressed(em)) {
 		ASSERT(mod_start == em->start);
@@ -5161,7 +5170,8 @@ static int log_one_extent(struct
btrfs_trans_handle *trans,
 			  struct btrfs_inode *inode,
 			  const struct extent_map *em,
 			  struct btrfs_path *path,
-			  struct btrfs_log_ctx *ctx)
+			  struct btrfs_log_ctx *ctx,
+			  struct list_head **ordered_cur)
 {
 	struct btrfs_drop_extents_args drop_args = { 0 };
 	struct btrfs_root *log = inode->root->log_root;
@@ -5198,7 +5208,7 @@ static int log_one_extent(struct
btrfs_trans_handle *trans,
 	btrfs_set_stack_file_extent_ram_bytes(&fi, em->ram_bytes);
 	btrfs_set_stack_file_extent_compression(&fi, compress_type);

-	ret = log_extent_csums(trans, inode, em, ctx);
+	ret = log_extent_csums(trans, inode, em, ctx, ordered_cur);
 	if (ret)
 		return ret;

@@ -5387,6 +5397,7 @@ static int btrfs_log_changed_extents(struct
btrfs_trans_handle *trans,
 {
 	struct btrfs_ordered_extent *ordered;
 	struct btrfs_ordered_extent *tmp;
+	struct list_head *ordered_cur = ctx->ordered_extents.next;
 	struct extent_map *em, *n;
 	LIST_HEAD(extents);
 	struct extent_map_tree *tree = &inode->extent_tree;
@@ -5442,7 +5453,7 @@ process:

 		write_unlock(&tree->lock);

-		ret = log_one_extent(trans, inode, em, path, ctx);
+		ret = log_one_extent(trans, inode, em, path, ctx, &ordered_cur);
 		write_lock(&tree->lock);
 		btrfs_clear_em_logging(inode, em);
 		btrfs_free_extent_map(em);
-- 
2.54.0 (Apple Git-157)
