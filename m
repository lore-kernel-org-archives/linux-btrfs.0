Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159077;
	b=Gea8MPplvb6ler1r7m8vElDr7ANfehHmcaROgY9QL3+PIWeaRpRQ/zEvMCf4dUjklHUR
	 tc9a39ckvDnHcjNDGEu/2iehobRZlpaqfqXCmOgSG4AroVFI67BnLjythI1aeiiiXNNmc
	 3tVg1C2zWYgm9iHm+28JGo21lREqdisH+7iVn4i5OzFfgu+dQDj/40F8oousGvhjNzMHb
	 zeK0ZQcM2nzURDJeooBwecphht9ofluFyr8qvD6+worjRXakGcjryQEsk1RMf3ieS23K5
	 8miZponKH+H120mIvei8HpDvK4b9TrizroPBQMPiK902EkG55mxd4Ug2uapmz7NgEnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159077;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=SCGyvqpqGRH+XCT0NNRe/pihZco9ykAtlKUoz6o575U=;
	b=dm+M+UdlFO72C2ckbCYoELSvywOPqAdHQaH4xxw8AnAJ0EdOBiHNpSakcP3pnOGHuadh
	 zt/o517A7flhxSLCIdfCVcEduyyZbtayOaF5ox8XFdoSA4xvxsQnxhCl708eYiQqHhIzR
	 7v2IANip353lfBQJ4R1yEfFWI9JAoYu6IATioDKanacIsCPz6/suC2553BEsSG5FIixbG
	 VBkb9yiR+nWtj7N0JNfUb0gkQH7OJ99VKyADQjsa1B4G4Eesn1JjaJznrrsANw2Tq9qcJ
	 zCmYZU2W+PUGbAxoCq5A2a5rwP4DGu4QjF7Hk/v3CRbXy8lmvpFU4Kz1H+Pm3g1AqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=jTucNgUQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YGmVkgE2;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CAF606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 21:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=jTucNgUQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YGmVkgE2
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 23A1E1D00426
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 16:04:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Tue, 01 Dec 2026 16:04:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796159075; x=
	1796245475; bh=SCGyvqpqGRH+XCT0NNRe/pihZco9ykAtlKUoz6o575U=; b=j
	TucNgUQeq49LyAJ0ELa0szEdfOPMNUwx8Efzw79oZcldJ6q8S69gHMSIvj8gsWDV
	TtEfzwz5yu25Sgv6TjJZm/V3qHlg7LgndXHcQFMJNFdetBVy2bFeVjeYmMD4ZWX7
	7119tsd9oVB8tYvEQapXU/iH7GYJ98aCDY9qGvTgr/dDltftVtsCIqK5HprEm9b6
	VNVt/u4wc2O8vUqvF64xtXdh9Q3f+WEjpWtvU0WtuKVJ4En4YmlTvru3/PUB48kG
	qtL3my08+D6+Rca9A8Fgc2/p7jviKzGiPSpnvEoci8ftUjD8wAww6Z9c3wJFlhCe
	SJq3nhcEzmo54eFMqI8Eg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796159075; x=1796245475; bh=SCGyvqpqGRH+XCT0NNRe/pihZco9
	ykAtlKUoz6o575U=; b=YGmVkgE2UrHzeO0MaK3JzmQ4oRmaJmMruYTLNlr8dzyD
	K/TD91ltzbcx0jrNkEqdjOFggdcIVaG0UmmpBuE6P8AnGbYej4HjIcf/DYTTCAbH
	/2iMRTMPYNewCehrbMXdDeO+tD1yMuh7uWW0XrYKjU2Lg11oXJssqOPagDRkznNo
	U8M116NX3YiGY0QGnUYbin4rMBFL1BIgL/PKWmeRfXQIL6gJhqYWk8g+coshpf2F
	m1RGlvZ/QMW2qg3n4oEEYSh2WQPHtKr+U87Lcq2gGp6lxe2BgIIndBVHqKLj7xdi
	Fw0lxktn29kE6stmCKnijsCN9xEubJOqcUnefC5lOA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796159075; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:lPkXUiv6R4y8lP3wJawFpPdK9wWVOTGFnDagCNWzyEaJvvV
	Ar1ZuZIftVmZ1nbMrmYjwRv4qEbotI4coaXO74Xs6J0+vEweMmJD/5sHSYav5Ggk
	vGkHbNKNpuuUdRFKlqG3fslwAOFY1Ct38lQTmDGEqkIvOwi2F3DIuEDvzM6/RPZe
	Sxvg8cQ0e9j2Ju/1hdonZL0ETG1df6gYBrhaGMAy6E3LGhlrddtYb1Apu4zcKB3c
	9iaaA0KN3r8dk4EjRwcGrskhYOHtYXbNdMYKXhfvu7Ej70XkC0DJE5Gv4vNCsT2O
	4KZX/da5vpnrC5OWzUiaHubk6TlJGT3a05j9BJg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5e/+MjNRmdv/3TYT5fdBmTFSOUpxgfVj949Eunh6WWw=:rsvUyG1uCB2dVKfrMcMv9gyQSyyiUUn6KwqZ/wTEjR0=;
X-ME-Sender: <xms:YzYPa8m-1X17gQIK_2PycLiy34cIBQAxA86EVZ05439iqryDCkLRFg>
    <xme:YzYPax1xSqXMJYmYdqC4ZwWsUNsdLGkZP25HyjewV_QpQryorB7gP-nPe3EVb48eZ
    79hJkbGo9BheSx8lVebmBqVnmGVplQnUEUskJFuAnwuh0dponiaIWo>
X-ME-Received: <xmr:YzYPa4QtV-ODX08ZiIYTcfWjusygNiWKocrL03HWU22Hzemo7WszHYSl>
X-ME-Proxy-Cause: dmFkZTEn9P75WuXSkmNbQlmdYicwz9clw0F6kUt5L72eTusUZQMKirC8gO55qE7xkRPaFx
    PN/YYoz9a2D8y7IcoZwGO0PZHbefLNcrqmjv5WR0rM+hQzmorKZWM9YAhIqu7gthYkeimV
    hOsepzbXsKPJyg5tPB+G7vJIACNz7tTqkgCR+oF/4lhAq+I6t7UoIU9a7xlnYTLz5/Bm2W
    wYTHx+yn+3CbOwmU4wXgmtftYMABZ3jsAQT4/juRwGUuQkfRqVuatY90OtTjlszn1Slhyg
    JRFK/s3t5N//L/xzamVITDicPvbIJpFV2P3l9QDVzoMAY93vgEaeyn3bJQnkjA253NJWBq
    N1C2SY/hTaGSAuQeRrbdn76nujH6ZHKIZd5/lXExjV+QLTbQOAmAxYZd216fFpEzaAFAxS
    bzpEIubKd3iBGOjANdMyosl8XEb/UKlRLdWou4wuUhrPwm3nMy8V9dzmFj5hvgyLp4zKAQ
    guxCVtFr4itd+pObTFfqlU7fEmWScPcbaGow9mXX2fFuBlOQ7kUWjmt+WJIq+8LxlV/ZGW
    cG1AtzbwdFRgSxUXqVNmALDaAko5hitLWeN0nK85XZWYT/nB1r3zhaeYbtNIp6FxugC/1t
    hHokOxoOHEAYxQrBGP00yYpnf/5pKdimctBBhL0SUMzpFjQsmFYBa+zwtVcQ
X-ME-Proxy: <xmx:YzYPaztCjbQxEpVqZixAiOJaCivrd2Fsm1YkRgsd6MjNzVpK-444mQ>
    <xmx:YzYPa9ay0OvSZ6G5tZ4pbHYCAHfC84h6Cd799ZNYArnQxxCBLR1jDQ>
    <xmx:YzYPa4tUaPd_x6t_9Z5RLDk27DCWC1oMV3Pq6DJHejO8gdt9MCgb1Q>
    <xmx:YzYPa_GTGWlQwzoU3f9DU4ffjq2rnrR4qI4ALkA4xErLG_f6QKzliQ>
    <xmx:YzYPa6mACrHDQXAclnSxhFmnM98OnKXkYAwhXsp4qrZPKqEkI5rQ1RIc>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 16:04:35 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH 1/2] btrfs: arm periodic reclaim on bytes freed, not net bytes freed
Date: Tue,  1 Dec 2026 13:03:58 -0800
Message-ID: <34a91c18cac6a04d3b2a80c2e34ce465794cf6a0.1796158939.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796158939.git.boris@bur.io>
References: <cover.1796158939.git.boris@bur.io>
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

Periodic reclaim is designed to avoid getting stuck in busy loops by
having a gate (sinfo->periodic_reclaim_ready) which is opened only when
we make forward progress or when we NET free a chunk. It also starts
shut when periodic reclaim is enabled in the first place.

However, it is quite likely on many filesystems that they will grow over
time as users write files. As a result, it is totally normal for the net
free counter (sinfo->reclaimable_bytes) to just sit at some huge
negative gigabytes number and never come close to 0 much less a whole
chunk.

The *reason* I used net in the first place is that the reclaims
themselves free space which tricked a gross counter. But I think net
freeing is simply the wrong signal (we can net free 0 while producing
fragmentation) so gross freeing is the signal the fs state could be
worth sweeping and still prevent terrible loops (you do need to gross
free still..) and the reclaiming attempts will be commensurate with
freeing.

To handle the frees from relocation itself, add a simple bg flag set
while it is relocating and exclude those bgs from the reclaimablye_bytes
counter update.

This situation made it past the original testing of periodic reclaim
because the original implementation had a signed arithmetic bug which
left the gate always armed in the steady growth case. This was fixed by
the patch 19eff93dc738 ("btrfs: fix periodic reclaim condition"), but
left the current state of affairs where it never arms.

So this might not be perfect in terms of its behavior in some weird edge
case of a full filesystem constantly writing and deleting data, but it
should be much better than the broken status quo.

Fixes: 813d4c642251 ("btrfs: prevent pathological periodic reclaim loops")
Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/block-group.c | 8 +++-----
 fs/btrfs/block-group.h | 2 ++
 fs/btrfs/relocation.c  | 3 +++
 fs/btrfs/space-info.c  | 5 ++---
 fs/btrfs/space-info.h  | 8 +++++---
 5 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 0736132624f8..dd13856c4b0d 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -3594,8 +3594,6 @@ int btrfs_update_block_group(struct btrfs_trans_handle *trans,
 		space_info->bytes_reserved -= num_bytes;
 		space_info->bytes_used += num_bytes;
 		space_info->disk_used += num_bytes * factor;
-		if (READ_ONCE(space_info->periodic_reclaim))
-			btrfs_space_info_update_reclaimable(space_info, -num_bytes);
 		spin_unlock(&cache->lock);
 		spin_unlock(&space_info->lock);
 	} else {
@@ -3606,10 +3604,10 @@ int btrfs_update_block_group(struct btrfs_trans_handle *trans,
 		btrfs_space_info_update_bytes_pinned(space_info, num_bytes);
 		space_info->bytes_used -= num_bytes;
 		space_info->disk_used -= num_bytes * factor;
-		if (READ_ONCE(space_info->periodic_reclaim))
-			btrfs_space_info_update_reclaimable(space_info, num_bytes);
-		else
+		if (!READ_ONCE(space_info->periodic_reclaim))
 			reclaim = should_reclaim_block_group(cache, num_bytes);
+		else if (!test_bit(BLOCK_GROUP_FLAG_RELOCATING, &cache->runtime_flags))
+			btrfs_space_info_update_reclaimable(space_info, num_bytes);
 
 		spin_unlock(&cache->lock);
 		spin_unlock(&space_info->lock);
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index d567ed822e55..7acc82edc1f5 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -88,6 +88,8 @@ enum btrfs_block_group_flags {
 	BLOCK_GROUP_FLAG_NEW,
 	BLOCK_GROUP_FLAG_FULLY_REMAPPED,
 	BLOCK_GROUP_FLAG_STRIPE_REMOVAL_PENDING,
+	/* Set while btrfs_relocate_block_group() is emptying the block group. */
+	BLOCK_GROUP_FLAG_RELOCATING,
 };
 
 enum btrfs_caching_type {
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index b60d9a0c5c1d..7e8e7952f799 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -5503,6 +5503,7 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 	if (ret)
 		goto out;
 	bg_is_ro = true;
+	set_bit(BLOCK_GROUP_FLAG_RELOCATING, &rc->block_group->runtime_flags);
 
 	path = btrfs_alloc_path();
 	if (!path) {
@@ -5563,6 +5564,8 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 	}
 
 out:
+	if (bg_is_ro)
+		clear_bit(BLOCK_GROUP_FLAG_RELOCATING, &rc->block_group->runtime_flags);
 	if (ret && bg_is_ro)
 		btrfs_dec_block_group_ro(rc->block_group);
 	if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index d5a84fa97462..325908da0c65 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -2174,15 +2174,14 @@ static bool do_reclaim_sweep(struct btrfs_space_info *space_info, int raid)
 	return will_reclaim;
 }
 
-void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_info, s64 bytes)
+void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_info, u64 bytes)
 {
 	u64 chunk_sz = calc_effective_data_chunk_size(space_info->fs_info);
 
 	lockdep_assert_held(&space_info->lock);
 	space_info->reclaimable_bytes += bytes;
 
-	if (space_info->reclaimable_bytes > 0 &&
-	    space_info->reclaimable_bytes >= chunk_sz)
+	if (space_info->reclaimable_bytes >= chunk_sz)
 		btrfs_set_periodic_reclaim_ready(space_info, true);
 }
 
diff --git a/fs/btrfs/space-info.h b/fs/btrfs/space-info.h
index 0456b0d2d1b4..c4cc380edbc0 100644
--- a/fs/btrfs/space-info.h
+++ b/fs/btrfs/space-info.h
@@ -244,9 +244,11 @@ struct btrfs_space_info {
 	bool periodic_reclaim_ready;
 
 	/*
-	 * Net bytes freed or allocated since the last reclaim pass.
+	 * Bytes freed since periodic_reclaim_ready was last cleared, other
+	 * than from block groups with BLOCK_GROUP_FLAG_RELOCATING set.
+	 * Periodic reclaim can try again when this exceeds one chunk's worth.
 	 */
-	s64 reclaimable_bytes;
+	u64 reclaimable_bytes;
 };
 
 static inline bool btrfs_mixed_space_info(const struct btrfs_space_info *space_info)
@@ -325,7 +327,7 @@ void btrfs_dump_space_info_for_trans_abort(struct btrfs_fs_info *fs_info);
 void btrfs_init_async_reclaim_work(struct btrfs_fs_info *fs_info);
 u64 btrfs_account_ro_block_groups_free_space(struct btrfs_space_info *sinfo);
 
-void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_info, s64 bytes);
+void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_info, u64 bytes);
 void btrfs_set_periodic_reclaim_ready(struct btrfs_space_info *space_info, bool ready);
 int btrfs_calc_reclaim_threshold(const struct btrfs_space_info *space_info);
 void btrfs_reclaim_sweep(const struct btrfs_fs_info *fs_info);
-- 
2.56.0

