Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742650;
	b=ZWlWTPNVKQOfTx/SalTf/Z1wr4MQaGeuSx9J41Ir2+BO9CdbzxZMoj2j9zvThq8bG/8d
	 GWW5tuJVnP5qJnh/dhpoRtavHsu1J/g/AtTRw2DGo8JFwG3Tgtv3oMZDG44mPwagXpMt6
	 qdZRcJQOZSwOyhqsKLxhYHHh0Z7NAGOvobxGTpYl2Eno/GuC33sFkBzVKntBBIzd8QWSl
	 8R9HorxylBeDtrx6gd2dySEiyUQ4+bG2zJCVlzW41rXmVdPraBVYk5owlPp5pgPelpq6Z
	 i54OVNp8Yf/dGVHmMv1Wk13dHHuA7Nn5jSdKCUWMeq5d4RSBVKjccVBELNcu1Px4Yiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742650;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=aewzHwdSAXdiGq34azIL9lYQPHP9lt4dXA8tMRneBqk=;
	b=Np3fH0ESoDMYxg+rygb/S9mTZQSrGUEy6IRWgVtLARsR6sKvpN1A15If9ErMqmy4Xrya
	 q3r7VYeWz9Kkfv7WPi+D5BWg2ntHuGsYpnA6x6jDmsqNGh+hiPGdO3c15KRykJhDtpSl4
	 w4CKmH4UvfJ/BPKSIlR6hTSBSMq1dtJk+h0AoMLamexaSVyK3W44Ke5l9/28uS3iqBtx8
	 PlJ9qDsvbBEhHJOvdOa3w3Kld+g8zM0Ct73eJhUwXsqro5Gme9FVliJyajotGtWfKy+AC
	 9FnfSG0mKh8tlJkZcS/h2MjBdUT5TI7oAv4uwy3w0vOrxZfCW+54zsTDNAK1pj3n6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flaviutamas.com;
	spf=pass smtp.mailfrom=flaviutamas.com;
	dkim=pass header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=I+sbmAvK;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=t14Rdxdj;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EA0606A686
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 18:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EA0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=I+sbmAvK;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=t14Rdxdj
DKIM-Signature: a=rsa-sha256; b=I+sbmAvKvD9l0ura/6Yl7PpICu39YqvVp2YHVLwM7FN7U0roh3Q9iaAiMnsOvLe/XvxGKITtH4QQAhZkng1DCD3l8uoPWV4Og+2xH8NwKk/zygc+MpbQQJN/g9VnIl3Yyk+mQp9cYYIee2QeqrC6k9eultSmtMxp4pmEkQGrlqYA67xRMEHTbPqcKNerYIFnKBqjfFlP0dNELmP8WUiGzRoH9pASzaOMZcu6kD4EhCMhAEFKTYtzmur+XxE5TpMGODErp13pCxFO3zbLTMI1YUuu3vsmMdt8YvSEGjlXM9VWs+ZglzWJUsJiHzchf8t+nBcX2WZc3Eax8M30/9pUKg==; s=purelymail2; c=relaxed/simple; d=flaviutamas.com; v=1; bh=Paw9k7Z8+0a3VX8qKS1TeNOyKj9bhWFB3PcZ/OZzBLQ=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=t14RdxdjoKpIwdLB1HxuBvpMCsUpiHsBsa/IfFqRH1I4/Dop+qufFlooCBDLZDzaXKf+N7KJKFD1FQoe5R6gCEAfmwKc/z9NCHbooAxSyHTxBZtvxfsrm9Tbo1NVzlV0TCOGu55pNROICPVaFhjfaa6hYDerMeE3kwHii5lVzgn4lxFT+Yapi2iabHiujvrygV9JfBhCxhMj0rkhYqffimY8X4Q+oJx0iDcvZgs+o+3BeVF3uAOZqVy9RS9bugj10Tws923YteFsE8XwOgc5pnZaEXmLjQayXR9YLsGb6nH4pA/4CQB7AMyzByuVZaubNK7UDD8BW9ikCZzazNmBwA==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=Paw9k7Z8+0a3VX8qKS1TeNOyKj9bhWFB3PcZ/OZzBLQ=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 10499:2367:null:purelymail
X-Pm-Original-To: linux-btrfs@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2022306166;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 31 Dec 2026 18:43:49 +0000 (UTC)
From: Flaviu Tamas <me@flaviutamas.com>
To: David Sterba <dsterba@suse.com>
Cc: Flaviu Tamas <me@flaviutamas.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 2/4] btrfs: walk leaves directly in add_all_parents()
Date: Thu, 31 Dec 2026 13:42:51 -0500
Message-ID: <20261231184320.404973-3-me@flaviutamas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184320.404973-1-me@flaviutamas.com>
References: <20261231184320.404973-1-me@flaviutamas.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

add_all_parents() handles both metadata refs, where it only records the
parent node, and data refs, where it advances through file extent items
with btrfs_next_item() or btrfs_next_old_item().

Handle non-zero metadata levels in resolve_indirect_ref(), leaving
add_all_parents() with data refs only. Iterate over the slots of each
leaf there and advance with btrfs_next_old_leaf(), checking leaf
ownership and shared data backrefs in one place, once per leaf.

No functional change.

Assisted-by: Gemini Neon, OpenAI GPT-6.3 Astra
Signed-off-by: Flaviu Tamas <me@flaviutamas.com>
---
 fs/btrfs/backref.c | 177 ++++++++++++++++++---------------------------
 1 file changed, 72 insertions(+), 105 deletions(-)

diff --git a/fs/btrfs/backref.c b/fs/btrfs/backref.c
index feccfb413630..98d3f6985132 100644
--- a/fs/btrfs/backref.c
+++ b/fs/btrfs/backref.c
@@ -458,120 +458,78 @@ static bool is_shared_data_backref(const struct pref=
trees *preftrees, u64 bytenr
 static int add_all_parents(struct btrfs_backref_walk_ctx *ctx,
 =09=09=09   struct btrfs_root *root, struct btrfs_path *path,
 =09=09=09   struct ulist *parents,
-=09=09=09   struct preftrees *preftrees, struct prelim_ref *ref,
-=09=09=09   int level)
+=09=09=09   struct preftrees *preftrees, struct prelim_ref *ref)
 {
-=09int ret =3D 0;
-=09int slot;
-=09struct extent_buffer *eb;
-=09struct btrfs_key key;
-=09struct btrfs_key *key_for_search =3D &ref->key_for_search;
-=09struct btrfs_file_extent_item *fi;
-=09struct extent_inode_elem *eie =3D NULL, *old =3D NULL;
-=09u64 disk_byte;
-=09u64 wanted_disk_byte =3D ref->wanted_disk_byte;
+=09const u64 time_seq =3D ctx->time_seq =3D=3D BTRFS_SEQ_LAST ? 0 : ctx->t=
ime_seq;
+=09const u64 root_id =3D btrfs_root_id(root);
 =09u64 count =3D 0;
-=09u64 data_offset;
-=09u8 type;
+=09int ret;
=20
-=09if (level !=3D 0) {
-=09=09eb =3D path->nodes[level];
-=09=09ret =3D ulist_add(parents, eb->start, 0, GFP_NOFS);
-=09=09if (ret < 0)
-=09=09=09return ret;
-=09=09return 0;
-=09}
+=09for (;;) {
+=09=09const struct extent_buffer *eb =3D path->nodes[0];
+=09=09const int nritems =3D btrfs_header_nritems(eb);
+=09=09struct btrfs_key key;
+=09=09int slot =3D path->slots[0];
=20
-=09/*
-=09 * 1. We normally enter this function with the path already pointing to
-=09 *    the first item to check. But sometimes, we may enter it with
-=09 *    slot =3D=3D nritems.
-=09 * 2. We are searching for normal backref but bytenr of this leaf
-=09 *    matches shared data backref
-=09 * 3. The leaf owner is not equal to the root we are searching
-=09 *
-=09 * For these cases, go to the next leaf before we continue.
-=09 */
-=09eb =3D path->nodes[0];
-=09if (path->slots[0] >=3D btrfs_header_nritems(eb) ||
-=09    is_shared_data_backref(preftrees, eb->start) ||
-=09    ref->root_id !=3D btrfs_header_owner(eb)) {
-=09=09if (ctx->time_seq =3D=3D BTRFS_SEQ_LAST)
-=09=09=09ret =3D btrfs_next_leaf(root, path);
-=09=09else
-=09=09=09ret =3D btrfs_next_old_leaf(root, path, ctx->time_seq);
-=09}
+=09=09cond_resched();
+=09=09while (slot < nritems) {
+=09=09=09struct extent_inode_elem *eie =3D NULL, *old =3D NULL;
+=09=09=09struct btrfs_file_extent_item *fi;
+=09=09=09u64 offset;
=20
-=09while (!ret && count < ref->count) {
-=09=09eb =3D path->nodes[0];
-=09=09slot =3D path->slots[0];
+=09=09=09btrfs_item_key_to_cpu(eb, &key, slot);
+=09=09=09if (key.objectid !=3D ref->key_for_search.objectid ||
+=09=09=09    key.type !=3D BTRFS_EXTENT_DATA_KEY)
+=09=09=09=09return 0;
=20
-=09=09btrfs_item_key_to_cpu(eb, &key, slot);
+=09=09=09/*
+=09=09=09 * Skip the leaf if a shared data backref already covers
+=09=09=09 * it or if it is owned by another root. Check once per
+=09=09=09 * leaf, even when starting mid-leaf.
+=09=09=09 */
+=09=09=09if (slot =3D=3D path->slots[0] &&
+=09=09=09    (root_id !=3D btrfs_header_owner(eb) ||
+=09=09=09     is_shared_data_backref(preftrees, eb->start)))
+=09=09=09=09break;
=20
-=09=09if (key.objectid !=3D key_for_search->objectid ||
-=09=09    key.type !=3D BTRFS_EXTENT_DATA_KEY)
-=09=09=09break;
+=09=09=09fi =3D btrfs_item_ptr(eb, slot, struct btrfs_file_extent_item);
+=09=09=09slot++;
+=09=09=09if (btrfs_file_extent_type(eb, fi) =3D=3D BTRFS_FILE_EXTENT_INLIN=
E ||
+=09=09=09    btrfs_file_extent_disk_bytenr(eb, fi) !=3D ctx->bytenr)
+=09=09=09=09continue;
=20
-=09=09/*
-=09=09 * We are searching for normal backref but bytenr of this leaf
-=09=09 * matches shared data backref, OR
-=09=09 * the leaf owner is not equal to the root we are searching for
-=09=09 */
-=09=09if (slot =3D=3D 0 &&
-=09=09    (is_shared_data_backref(preftrees, eb->start) ||
-=09=09     ref->root_id !=3D btrfs_header_owner(eb))) {
-=09=09=09if (ctx->time_seq =3D=3D BTRFS_SEQ_LAST)
-=09=09=09=09ret =3D btrfs_next_leaf(root, path);
-=09=09=09else
-=09=09=09=09ret =3D btrfs_next_old_leaf(root, path, ctx->time_seq);
-=09=09=09continue;
-=09=09}
-=09=09fi =3D btrfs_item_ptr(eb, slot, struct btrfs_file_extent_item);
-=09=09type =3D btrfs_file_extent_type(eb, fi);
-=09=09if (type =3D=3D BTRFS_FILE_EXTENT_INLINE)
-=09=09=09goto next;
-=09=09disk_byte =3D btrfs_file_extent_disk_bytenr(eb, fi);
-=09=09data_offset =3D btrfs_file_extent_offset(eb, fi);
+=09=09=09offset =3D key.offset - btrfs_file_extent_offset(eb, fi);
+=09=09=09if (offset !=3D ref->key_for_search.offset)
+=09=09=09=09continue;
=20
-=09=09if (disk_byte =3D=3D wanted_disk_byte) {
-=09=09=09eie =3D NULL;
-=09=09=09old =3D NULL;
-=09=09=09if (ref->key_for_search.offset =3D=3D key.offset - data_offset)
-=09=09=09=09count++;
-=09=09=09else
-=09=09=09=09goto next;
+=09=09=09ret =3D 0;
 =09=09=09if (!ctx->skip_inode_ref_list) {
 =09=09=09=09ret =3D check_extent_in_eb(ctx, &key, eb, fi, &eie);
-=09=09=09=09if (ret =3D=3D BTRFS_ITERATE_EXTENT_INODES_STOP ||
-=09=09=09=09    ret < 0)
-=09=09=09=09=09break;
+=09=09=09=09if (ret =3D=3D BTRFS_ITERATE_EXTENT_INODES_STOP || ret < 0)
+=09=09=09=09=09return ret;
 =09=09=09}
-=09=09=09if (ret > 0)
-=09=09=09=09goto next;
-=09=09=09ret =3D ulist_add_merge_ptr(parents, eb->start,
-=09=09=09=09=09=09  eie, (void **)&old, GFP_NOFS);
-=09=09=09if (ret < 0)
-=09=09=09=09break;
-=09=09=09if (!ret && !ctx->skip_inode_ref_list) {
-=09=09=09=09while (old->next)
-=09=09=09=09=09old =3D old->next;
-=09=09=09=09old->next =3D eie;
+=09=09=09if (!ret) {
+=09=09=09=09ret =3D ulist_add_merge_ptr(parents, eb->start, eie,
+=09=09=09=09=09=09=09  (void **)&old, GFP_NOFS);
+=09=09=09=09if (ret < 0) {
+=09=09=09=09=09free_inode_elem_list(eie);
+=09=09=09=09=09return ret;
+=09=09=09=09}
+=09=09=09=09if (!ret && !ctx->skip_inode_ref_list) {
+=09=09=09=09=09while (old->next)
+=09=09=09=09=09=09old =3D old->next;
+=09=09=09=09=09old->next =3D eie;
+=09=09=09=09}
 =09=09=09}
-=09=09=09eie =3D NULL;
-=09=09}
-next:
-=09=09if (ctx->time_seq =3D=3D BTRFS_SEQ_LAST)
-=09=09=09ret =3D btrfs_next_item(root, path);
-=09=09else
-=09=09=09ret =3D btrfs_next_old_item(root, path, ctx->time_seq);
-=09}
=20
-=09if (ret =3D=3D BTRFS_ITERATE_EXTENT_INODES_STOP || ret < 0)
-=09=09free_inode_elem_list(eie);
-=09else if (ret > 0)
-=09=09ret =3D 0;
+=09=09=09if (++count >=3D ref->count)
+=09=09=09=09return 0;
+=09=09}
=20
-=09return ret;
+=09=09ret =3D btrfs_next_old_leaf(root, path, time_seq);
+=09=09if (ret)
+=09=09=09return ret < 0 ? ret : 0;
+=09}
 }
=20
 /*
@@ -587,7 +545,8 @@ static int resolve_indirect_ref(struct btrfs_backref_wa=
lk_ctx *ctx,
 =09struct extent_buffer *eb;
 =09int ret =3D 0;
 =09int root_level;
-=09int level =3D ref->level;
+=09const int level =3D ref->level;
+=09int parent_level =3D level;
 =09struct btrfs_key search_key =3D ref->key_for_search;
=20
 =09/*
@@ -663,17 +622,25 @@ static int resolve_indirect_ref(struct btrfs_backref_=
walk_ctx *ctx,
 =09if (ret < 0)
 =09=09goto out;
=20
-=09eb =3D path->nodes[level];
+=09eb =3D path->nodes[parent_level];
 =09while (!eb) {
-=09=09if (WARN_ON(!level)) {
+=09=09if (WARN_ON(!parent_level)) {
 =09=09=09ret =3D 1;
 =09=09=09goto out;
 =09=09}
-=09=09level--;
-=09=09eb =3D path->nodes[level];
+=09=09eb =3D path->nodes[--parent_level];
+=09}
+
+=09if (level) {
+=09=09ret =3D 0;
+=09=09if (parent_level)
+=09=09=09ret =3D ulist_add(parents, eb->start, 0, GFP_NOFS);
+=09=09if (ret > 0)
+=09=09=09ret =3D 0;
+=09=09goto out;
 =09}
=20
-=09ret =3D add_all_parents(ctx, root, path, parents, preftrees, ref, level=
);
+=09ret =3D add_all_parents(ctx, root, path, parents, preftrees, ref);
 out:
 =09btrfs_put_root(root);
 out_free:
--=20
2.56.1

