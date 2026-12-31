Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742650;
	b=LM+gHuboTWG4LO4dlxuN8X8UhNhKAXlTBlWDHd1xQy+JhQ6lheDxsK3pPp/psRpFeptD
	 XvLgkQ7o0EP4CXeRUBwx7LPLxtk1THLa2tnXuqqw/NtxWUEvllqpC+V7aihwp6JjtLVeC
	 fASQpn91eht/7fBB81zrzyYgYHISIv2VEaWIG1/z0pqR66gY/As3+E32eLnli4EXiUq9u
	 d23FhQOam/BNcaj3GDHk6fWmxMAYIGL/mvIxd8w9ZENhco48VE3P96ynKDBTl8oAIxJAq
	 U23PZr4cXJEwo2o23ic8f9v3b1rf2ddoUA3XLssWOUDrOJAVFsXO0/kAT73x61b4xOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742650;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=gI9NyhfHZdsCkTn97XWgL3UPdZmPqp9o0hhl38kQYNk=;
	b=em78tfEpUtxfhW89SyZidbRoZp0UKH4L4zRKGH9Ld69EP3L9iuN/0/LNGFD86LJQ7um1
	 E/5xl8dZ/zYQQCq1SumGJSUo8MNWRxlKMDMebO0qWp0JjylaAj89YoUFdGru0VJRrAOjP
	 QDk7nxWnvRzg48yT98NbWig9jDQVl0fcod18Hniv0XNjd5SwF8uCVKKTqev4KcQAs/XGZ
	 5Uq9FY9Nt/S9gzY+IayV2xBNix+lKxfhEr0PqyyE5HgcU4NEigc9Jq7Wm0IdH4Wd8V2U7
	 uWIL76ehuTYY8Sr52nlKlUG/tyrrRTl6iriX8dSfEfKL5xxgeKru4KQAfdUvx76kwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flaviutamas.com;
	spf=pass smtp.mailfrom=flaviutamas.com;
	dkim=pass header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=MJLGH0Ik;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PKQ0VFdM;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BF1606A684
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 18:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BF1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=MJLGH0Ik;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PKQ0VFdM
DKIM-Signature: a=rsa-sha256; b=MJLGH0IkCXb2IcTupBbYFN2Zf1oMi+hm85+PIK+FVwEEQmaqmEFLg01O/mIeOzmSa668pEiIebTyOXG2S8EzAIZkCt/ewJKYa4uCu2ygzvSUtnWjjCIRPjz/vX1RPIozbaQPkMa/W+4tzE/gf4zpZlQjRrilP3yapbN1pwF4/weFut0URZTIVWqcpVrDmCMOnIkIX0R744NtlNC8F00gBsKoKFxrMFTdq0VS9pKwWi2/B/t0pyI/saRote4iuEPekDGDVk2VmpDwNkUDZqiBrL2+wYy+1NI4mCu4Cwd6O9DNtd/+F14hmotLJHLWVUhdDTQIFUbKAXpA1GmOTyvSIQ==; s=purelymail2; c=relaxed/simple; d=flaviutamas.com; v=1; bh=qh83v2X6HaykGoRRO5KEGhfc748T7Hm6fcMUywmn41Q=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=PKQ0VFdMiRmFX6jNRPOENt8K+7nhl45QVynt6w4eNwTeBnUJ4XYS38ZwD1AvN4ncHq3ho3sdIGm26GAhYg/jq73OLRondQXy0xQnPBXlZ6aNfpzJH3whVQdSlmPwJirNIF19pOaqBz2GvpBxBJvWhWRSs328Xck2MA3/UjRtwTYFO9jhMfPKyyt5o++CspPNPcoN+FgHsyiFhjWZH7KHJ1K02PYTV/mGe9ve6PHG6YH5F9wR+oYkx/cBRIsXWmziykkhULVnO4byGpFtNtjm/Nz+oeIF5pO9H4ly3EFn8jVfmc/aCL5zl0R6K3jTUfK9O7ihSqWNEnjsVkvi6pBlRA==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=qh83v2X6HaykGoRRO5KEGhfc748T7Hm6fcMUywmn41Q=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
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
Subject: [PATCH 3/4] btrfs: record resolved indirect refs without a parent ulist
Date: Thu, 31 Dec 2026 13:42:52 -0500
Message-ID: <20261231184320.404973-4-me@flaviutamas.com>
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

Resolving indirect refs currently stages parent leaf bytenrs and
extent_inode_elem lists in a temporary ulist, then copies them back onto
prelim_ref entries in resolve_indirect_refs().

Accumulate inode lists directly on the prelim_ref instead via a new
record_data_ref() helper, copying a ref into preftrees->direct only when
its matching file extent items span multiple leaves.

A ref whose matching file extent items are all filtered out by offset is
now freed, instead of being added to the direct tree without a parent.

This removes the temporary parents ulist and prepares for batching
multiple indirect data refs for the same inode in a single tree walk.

Assisted-by: Gemini Neon, OpenAI GPT-6.3 Astra
Signed-off-by: Flaviu Tamas <me@flaviutamas.com>
---
 fs/btrfs/backref.c | 161 ++++++++++++++++++++-------------------------
 1 file changed, 70 insertions(+), 91 deletions(-)

diff --git a/fs/btrfs/backref.c b/fs/btrfs/backref.c
index 98d3f6985132..420e63f9e5be 100644
--- a/fs/btrfs/backref.c
+++ b/fs/btrfs/backref.c
@@ -455,14 +455,55 @@ static bool is_shared_data_backref(const struct preft=
rees *preftrees, u64 bytenr
 =09return rb_find(&target, &preftrees->direct.root.rb_root, prelim_ref_fin=
d_cmp);
 }
=20
+/* Split a ref only when its file extent items span multiple leaves. */
+static int record_data_ref(struct btrfs_backref_walk_ctx *ctx,
+=09=09=09   struct preftree *direct, struct prelim_ref *ref,
+=09=09=09   const struct extent_buffer *eb, const struct btrfs_key *key,
+=09=09=09   const struct btrfs_file_extent_item *fi)
+{
+=09struct extent_inode_elem *eie =3D NULL;
+=09int ret;
+
+=09if (!ctx->skip_inode_ref_list) {
+=09=09ret =3D check_extent_in_eb(ctx, key, eb, fi, &eie);
+=09=09if (ret =3D=3D BTRFS_ITERATE_EXTENT_INODES_STOP || ret < 0)
+=09=09=09return ret;
+=09=09if (ret > 0)
+=09=09=09return 0;
+=09}
+
+=09if (ref->parent && ref->parent !=3D eb->start) {
+=09=09struct prelim_ref *copy;
+
+=09=09copy =3D kmem_cache_alloc(btrfs_prelim_ref_cache, GFP_NOFS);
+=09=09if (!copy) {
+=09=09=09free_inode_elem_list(eie);
+=09=09=09return -ENOMEM;
+=09=09}
+=09=09*copy =3D *ref;
+=09=09if (copy->count > 0)
+=09=09=09copy->count =3D 1;
+=09=09ref->inode_list =3D NULL;
+=09=09prelim_ref_insert(ctx->fs_info, direct, copy, NULL);
+=09}
+
+=09ref->parent =3D eb->start;
+=09if (eie) {
+=09=09struct extent_inode_elem **tail =3D &ref->inode_list;
+
+=09=09while (*tail)
+=09=09=09tail =3D &(*tail)->next;
+=09=09*tail =3D eie;
+=09}
+=09return 0;
+}
+
 static int add_all_parents(struct btrfs_backref_walk_ctx *ctx,
 =09=09=09   struct btrfs_root *root, struct btrfs_path *path,
-=09=09=09   struct ulist *parents,
 =09=09=09   struct preftrees *preftrees, struct prelim_ref *ref)
 {
 =09const u64 time_seq =3D ctx->time_seq =3D=3D BTRFS_SEQ_LAST ? 0 : ctx->t=
ime_seq;
 =09const u64 root_id =3D btrfs_root_id(root);
-=09u64 count =3D 0;
 =09int ret;
=20
 =09for (;;) {
@@ -473,7 +514,6 @@ static int add_all_parents(struct btrfs_backref_walk_ct=
x *ctx,
=20
 =09=09cond_resched();
 =09=09while (slot < nritems) {
-=09=09=09struct extent_inode_elem *eie =3D NULL, *old =3D NULL;
 =09=09=09struct btrfs_file_extent_item *fi;
 =09=09=09u64 offset;
=20
@@ -502,27 +542,12 @@ static int add_all_parents(struct btrfs_backref_walk_=
ctx *ctx,
 =09=09=09if (offset !=3D ref->key_for_search.offset)
 =09=09=09=09continue;
=20
-=09=09=09ret =3D 0;
-=09=09=09if (!ctx->skip_inode_ref_list) {
-=09=09=09=09ret =3D check_extent_in_eb(ctx, &key, eb, fi, &eie);
-=09=09=09=09if (ret =3D=3D BTRFS_ITERATE_EXTENT_INODES_STOP || ret < 0)
-=09=09=09=09=09return ret;
-=09=09=09}
-=09=09=09if (!ret) {
-=09=09=09=09ret =3D ulist_add_merge_ptr(parents, eb->start, eie,
-=09=09=09=09=09=09=09  (void **)&old, GFP_NOFS);
-=09=09=09=09if (ret < 0) {
-=09=09=09=09=09free_inode_elem_list(eie);
-=09=09=09=09=09return ret;
-=09=09=09=09}
-=09=09=09=09if (!ret && !ctx->skip_inode_ref_list) {
-=09=09=09=09=09while (old->next)
-=09=09=09=09=09=09old =3D old->next;
-=09=09=09=09=09old->next =3D eie;
-=09=09=09=09}
-=09=09=09}
+=09=09=09ret =3D record_data_ref(ctx, &preftrees->direct, ref, eb, &key, f=
i);
+=09=09=09if (ret)
+=09=09=09=09return ret;
=20
-=09=09=09if (++count >=3D ref->count)
+=09=09=09/* Count filtered items too, but never consume a delayed drop. */
+=09=09=09if (ref->count > 0 && !--ref->count)
 =09=09=09=09return 0;
 =09=09}
=20
@@ -539,7 +564,7 @@ static int add_all_parents(struct btrfs_backref_walk_ct=
x *ctx,
 static int resolve_indirect_ref(struct btrfs_backref_walk_ctx *ctx,
 =09=09=09=09struct btrfs_path *path,
 =09=09=09=09struct preftrees *preftrees,
-=09=09=09=09struct prelim_ref *ref, struct ulist *parents)
+=09=09=09=09struct prelim_ref *ref)
 {
 =09struct btrfs_root *root;
 =09struct extent_buffer *eb;
@@ -632,15 +657,13 @@ static int resolve_indirect_ref(struct btrfs_backref_=
walk_ctx *ctx,
 =09}
=20
 =09if (level) {
-=09=09ret =3D 0;
 =09=09if (parent_level)
-=09=09=09ret =3D ulist_add(parents, eb->start, 0, GFP_NOFS);
-=09=09if (ret > 0)
-=09=09=09ret =3D 0;
+=09=09=09ref->parent =3D eb->start;
+=09=09ret =3D 0;
 =09=09goto out;
 =09}
=20
-=09ret =3D add_all_parents(ctx, root, path, parents, preftrees, ref);
+=09ret =3D add_all_parents(ctx, root, path, preftrees, ref);
 out:
 =09btrfs_put_root(root);
 out_free:
@@ -690,16 +713,8 @@ static int resolve_indirect_refs(struct btrfs_backref_=
walk_ctx *ctx,
 =09=09=09=09 struct preftrees *preftrees,
 =09=09=09=09 struct share_check *sc)
 {
-=09int ret =3D 0;
-=09struct ulist *parents;
-=09struct ulist_node *node;
-=09struct ulist_iterator uiter;
 =09struct rb_node *rnode;
=20
-=09parents =3D ulist_alloc(GFP_NOFS);
-=09if (!parents)
-=09=09return -ENOMEM;
-
 =09/*
 =09 * We could trade memory usage for performance here by iterating
 =09 * the tree, allocating new refs for each insertion, and then
@@ -707,66 +722,39 @@ static int resolve_indirect_refs(struct btrfs_backref=
_walk_ctx *ctx,
 =09 * cases, the tree can grow quite large (~200k objects).
 =09 */
 =09while ((rnode =3D rb_first_cached(&preftrees->indirect.root))) {
-=09=09struct prelim_ref *ref;
-=09=09int ret2;
+=09=09struct prelim_ref *ref =3D rb_entry(rnode, struct prelim_ref, rbnode=
);
+=09=09int ret;
=20
-=09=09ref =3D rb_entry(rnode, struct prelim_ref, rbnode);
-=09=09if (WARN(ref->parent,
-=09=09=09 "BUG: direct ref found in indirect tree")) {
-=09=09=09ret =3D -EINVAL;
-=09=09=09goto out;
-=09=09}
+=09=09cond_resched();
+=09=09if (WARN(ref->parent, "BUG: direct ref found in indirect tree"))
+=09=09=09return -EINVAL;
=20
-=09=09rb_erase_cached(&ref->rbnode, &preftrees->indirect.root);
+=09=09rb_erase_cached(rnode, &preftrees->indirect.root);
 =09=09preftrees->indirect.count--;
=20
-=09=09if (ref->count =3D=3D 0) {
+=09=09if (!ref->count) {
 =09=09=09free_pref(ref);
 =09=09=09continue;
 =09=09}
=20
 =09=09if (sc && ref->root_id !=3D btrfs_root_id(sc->root)) {
 =09=09=09free_pref(ref);
-=09=09=09ret =3D BACKREF_FOUND_SHARED;
-=09=09=09goto out;
+=09=09=09return BACKREF_FOUND_SHARED;
 =09=09}
-=09=09ret2 =3D resolve_indirect_ref(ctx, path, preftrees, ref, parents);
-=09=09/*
-=09=09 * we can only tolerate ENOENT,otherwise,we should catch error
-=09=09 * and return directly.
-=09=09 */
-=09=09if (ret2 =3D=3D -ENOENT) {
-=09=09=09prelim_ref_insert(ctx->fs_info, &preftrees->direct, ref,
-=09=09=09=09=09  NULL);
-=09=09=09continue;
-=09=09} else if (ret2) {
+
+=09=09ret =3D resolve_indirect_ref(ctx, path, preftrees, ref);
+=09=09if (ret && ret !=3D -ENOENT) {
+=09=09=09free_inode_elem_list(ref->inode_list);
 =09=09=09free_pref(ref);
-=09=09=09ret =3D ret2;
-=09=09=09goto out;
+=09=09=09return ret;
 =09=09}
=20
-=09=09/* we put the first parent into the ref at hand */
-=09=09ULIST_ITER_INIT(&uiter);
-=09=09node =3D ulist_next(parents, &uiter);
-=09=09ref->parent =3D node ? node->val : 0;
-=09=09ref->inode_list =3D unode_aux_to_inode_list(node);
-
-=09=09/* Add a prelim_ref(s) for any other parent(s). */
-=09=09while ((node =3D ulist_next(parents, &uiter))) {
-=09=09=09struct prelim_ref *new_ref;
-
-=09=09=09new_ref =3D kmem_cache_alloc(btrfs_prelim_ref_cache,
-=09=09=09=09=09=09   GFP_NOFS);
-=09=09=09if (!new_ref) {
+=09=09if (!ref->count) {
+=09=09=09if (!ref->parent) {
 =09=09=09=09free_pref(ref);
-=09=09=09=09ret =3D -ENOMEM;
-=09=09=09=09goto out;
+=09=09=09=09continue;
 =09=09=09}
-=09=09=09memcpy(new_ref, ref, sizeof(*ref));
-=09=09=09new_ref->parent =3D node->val;
-=09=09=09new_ref->inode_list =3D unode_aux_to_inode_list(node);
-=09=09=09prelim_ref_insert(ctx->fs_info, &preftrees->direct,
-=09=09=09=09=09  new_ref, NULL);
+=09=09=09ref->count =3D 1;
 =09=09}
=20
 =09=09/*
@@ -774,17 +762,8 @@ static int resolve_indirect_refs(struct btrfs_backref_=
walk_ctx *ctx,
 =09=09 * do this last because the ref could be merged/freed here.
 =09=09 */
 =09=09prelim_ref_insert(ctx->fs_info, &preftrees->direct, ref, NULL);
-
-=09=09ulist_reinit(parents);
-=09=09cond_resched();
 =09}
-out:
-=09/*
-=09 * We may have inode lists attached to refs in the parents ulist, so we
-=09 * must free them before freeing the ulist and its refs.
-=09 */
-=09free_leaf_list(parents);
-=09return ret;
+=09return 0;
 }
=20
 /*
--=20
2.56.1

