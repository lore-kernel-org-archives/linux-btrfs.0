Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742651;
	b=O2/8df/TvdvhN5J+xnvHykMsMPgKr/060QszYsUEfm3PjiN3f/Q7HGg31qeY8bvohLQg
	 OatcCXEAGY4Moh/Mu1Ag6MHqPerSzJBSM9WfY6ql++FYKEerxscg5gvZBXz/dYiiL6O44
	 6jtezi7Dw4/oYc1Sf+jwcW+2sWUI2dz/KFbHELHcBsc9oX6PEj9MCRN/Bd2BQ7hOffEvg
	 wfO7Xb33cgzXZG3dSj4u20ScftT+bgy419INlenBc0gLGK5He0ctVkX9D0RX/xtMh6Eps
	 AOZVGZx4/CKGAD/NX15YlP2UOi1j5+AjRa+TnrYosnYOTUFFrDUfHTc8RZQGCfH5pNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742651;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=lQ5AG13pzXoi8KQ9K/LCz6h//jB5+gAS8KtO8oZb93k=;
	b=dD0SRu3mT6NWvj9r4cpUsdBSG/imrfryUSZWsLUBArlFZNDjBXY5W/TV05eAAaozJ2Jx
	 CehauYtI1uBVydlEKELRCmai4jGoZLcIonwQOehD/9XFRtrt6XopnzzfMCwZj4k9LJ9jm
	 swmZTDtUh/GfbFu4E6f3DPlNnGHWBshvCTGu1H0Fi+YyAVH8OxxKWj2kMNtDt3jZznTih
	 rSWJ2NIXtpmRkf5ZhD8fhwoSiHpsJpWoup4WnRySXMneRiIzabmGYxP3cdV6HL0+iB9+t
	 TD1Xf7k/vYHiH2oz2raYgJDl/KGs71YpQel7JDCWXdcPJE8GVs1y6PJKbP80ZZMQVsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flaviutamas.com;
	spf=pass smtp.mailfrom=flaviutamas.com;
	dkim=pass header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=IRqjEM6w;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=o6wf3svw;
	arc=none smtp.remote-ip=167.104.49.38
Received: from sendmail-10.purelymail.com (sendmail-10.purelymail.com [167.104.49.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22982606A68C
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 18:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22982606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=IRqjEM6w;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=o6wf3svw
DKIM-Signature: a=rsa-sha256; b=IRqjEM6whpTh5euDjTGwnE5wFErMKF+1HVIubYI6JqJEbgjfHlSUeUv4sIFnCmyeBb2NzmgqD6HxtEB8RN+IJIaoi8vVBLHfCED3Q6RKnHRdC6zKQwD+iLgdnsZNZrzQU1GwCc2YqJnK8NrK8LAyHkUI+F9/e6j6vPrUqxJ2cCzQJHdM18tqLli3Mt+hLzRhVAjMVLEetK3pQ1ujW4gxehaZgVbGWzh8mGFViCDpaN9zMUshNyiR/nZCdqRUCbYdWlo4WO3XGZjKlwslCnA7I85g0KU9P0RWqq7PA56a4GoxlIs+NbB6TPytxA5Bf2m+3Wq/DSYl6dkDj6fk1OiRDg==; s=purelymail2; c=relaxed/simple; d=flaviutamas.com; v=1; bh=qfDmMFLU0bXTMBw0g7SETtIUQnSWXYt+nyj5OoSOiBg=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=o6wf3svwyTpCFgEX+bmCqNiS7IZRWGzWNIa1mhwRTf1/fohOwAY0iwxLQKY5epZ/MIdqn9WOSWpZQaRjdM8TbO094iB8fTMroxadtxRqwftVhjwuRHeb3DQ+GC6Ddej2NgZQ8c7vonfEdPuf9dL8ncYj2TTdzF06+NfFQgf5ym+8cpgj5d+xE8N2ENrZ1sgrQd8BAHhUwd2dwCs29EKCZ2lGteFewqR6GnPOh6Tq3rcyH2v5/0XONGgQfSaCYhgwJ+Sj2Qa4xzp4iMY2RHXw5/ko5cxWG93mcrAhZb4q+swHXkiPzyzG8g7Ahb2yaqQWHPZjEz/nZfyo3LEGPClHGg==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=qfDmMFLU0bXTMBw0g7SETtIUQnSWXYt+nyj5OoSOiBg=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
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
Subject: [PATCH 4/4] btrfs: batch indirect data refs per inode
Date: Thu, 31 Dec 2026 13:42:53 -0500
Message-ID: <20261231184320.404973-5-me@flaviutamas.com>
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

Resolving indirect data refs one at a time can repeatedly scan the
same file extent items. A clone with a file offset below its data
offset produces a wrapped backref offset, forcing a search from zero.
Even non-wrapped offsets can lead to overlapping scans when cloning
slices of a large extent. Both cases can take quadratic time.

Group positive refs for the same root and inode in a temporary rbtree.
Walk the file extent items once, looking up each matching extent by
file offset minus data offset. This difference cannot exceed the file
offset unless it wrapped, so the smallest outstanding offset gives a
lower bound for the next search whenever no wrapped refs remain. Skip
gaps within a leaf by binary search and across leaves by tree search.
Resolve metadata and negative delayed refs separately.

In a KVM guest, warm LOGICAL_INO_V2 queries over 25,000 wrapped clones
went from 8,400 ms to 9.2 ms, and over 10,000 overlapping non-wrapped
clones from 1,300 ms to 3.6 ms.
All 37 benchmark cases returned the expected inode, offset and root
triples. Also tested Btrfs selftests with 4K to 64K nodes and debug
builds with split singleton refs and randomized mixed offsets.

Assisted-by: Gemini Neon, OpenAI GPT-6.3 Astra
Link: https://github.com/flaviut/btrfs-backref-benchmark
Signed-off-by: Flaviu Tamas <me@flaviutamas.com>
---
 fs/btrfs/backref.c | 263 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 186 insertions(+), 77 deletions(-)

diff --git a/fs/btrfs/backref.c b/fs/btrfs/backref.c
index 420e63f9e5be..c05febd05ff2 100644
--- a/fs/btrfs/backref.c
+++ b/fs/btrfs/backref.c
@@ -5,6 +5,7 @@
=20
 #include <linux/mm.h>
 #include <linux/rbtree.h>
+#include <linux/sort.h>
 #include <trace/events/btrfs.h>
 #include "ctree.h"
 #include "disk-io.h"
@@ -455,6 +456,113 @@ static bool is_shared_data_backref(const struct preft=
rees *preftrees, u64 bytenr
 =09return rb_find(&target, &preftrees->direct.root.rb_root, prelim_ref_fin=
d_cmp);
 }
=20
+/*
+ * A backref stores file offset minus data offset, so it is a lower bound =
on
+ * the file offset unless the subtraction wrapped. The tree is ordered by
+ * descending offset: wrapped refs come first, the smallest offset last.
+ */
+static u64 data_ref_search_offset(const struct preftree *refs)
+{
+=09const struct prelim_ref *ref;
+
+=09ASSERT(refs->count > 0, "refs->count=3D%u", refs->count);
+=09ref =3D rb_entry(rb_first_cached(&refs->root), struct prelim_ref, rbnod=
e);
+
+=09/*
+=09 * We can often find data backrefs with an offset that is too large
+=09 * (>=3D LLONG_MAX, maximum allowed file offset) due to underflows when
+=09 * subtracting a file's offset with the data offset of its
+=09 * corresponding extent data item. This can happen for example in the
+=09 * clone ioctl.
+=09 *
+=09 * So if we detect such case we set the search key's offset to zero to
+=09 * make sure we will find the matching file extent item at
+=09 * add_all_parents(), otherwise we will miss it because the offset
+=09 * taken form the backref is much larger then the offset of the file
+=09 * extent item. This can make us scan a very large number of file
+=09 * extent items, but at least it will not make us miss any.
+=09 *
+=09 * This is an ugly workaround for a behaviour that should have never
+=09 * existed, but it does and a fix for the clone ioctl would touch a lot
+=09 * of places, cause backwards incompatibility and would not fix the
+=09 * problem for extents cloned with older kernels.
+=09 */
+=09if (ref->key_for_search.offset >=3D LLONG_MAX)
+=09=09return 0;
+
+=09ref =3D rb_entry(rb_last(&refs->root.rb_root), struct prelim_ref, rbnod=
e);
+=09return ref->key_for_search.offset;
+}
+
+/*
+ * All refs in this tree have the same root and inode and distinct offsets=
.
+ * Ignore the parent, which changes as we find matching leaves.
+ */
+static int data_ref_cmp(const void *key, const struct rb_node *node)
+{
+=09const struct prelim_ref *ref =3D rb_entry(node, struct prelim_ref, rbno=
de);
+=09const u64 offset =3D *(const u64 *)key;
+
+=09return cmp_int(ref->key_for_search.offset, offset);
+}
+
+static void move_ref(struct preftree *src, struct preftree *dst,
+=09=09     struct prelim_ref *ref)
+{
+=09struct rb_node *exist;
+
+=09rb_erase_cached(&ref->rbnode, &src->root);
+=09src->count--;
+=09exist =3D rb_find_add_cached(&ref->rbnode, &dst->root, prelim_ref_rb_ad=
d_cmp);
+=09ASSERT(!exist, "root_id=3D%llu objectid=3D%llu offset=3D%llu",
+=09       ref->root_id, ref->key_for_search.objectid,
+=09       ref->key_for_search.offset);
+=09dst->count++;
+}
+
+/* Data refs for the same root and inode are contiguous in the indirect tr=
ee. */
+static void collect_refs(struct preftree *indirect, struct preftree *refs,
+=09=09=09 struct prelim_ref *first)
+{
+=09struct rb_node *node =3D rb_next(&first->rbnode);
+
+=09move_ref(indirect, refs, first);
+=09/* Resolve metadata and delayed drops individually. */
+=09if (first->level || first->count < 0 ||
+=09    first->key_for_search.type !=3D BTRFS_EXTENT_DATA_KEY)
+=09=09return;
+
+=09while (node) {
+=09=09struct prelim_ref *ref =3D rb_entry(node, struct prelim_ref, rbnode)=
;
+
+=09=09if (ref->level || ref->root_id !=3D first->root_id ||
+=09=09    ref->key_for_search.type !=3D BTRFS_EXTENT_DATA_KEY ||
+=09=09    ref->key_for_search.objectid !=3D first->key_for_search.objectid=
)
+=09=09=09break;
+
+=09=09cond_resched();
+=09=09node =3D rb_next(node);
+=09=09if (ref->count > 0 && !ref->parent)
+=09=09=09move_ref(indirect, refs, ref);
+=09}
+}
+
+static void drain_ref_tree(const struct btrfs_fs_info *fs_info,
+=09=09=09   struct preftree *src, struct preftree *dst)
+{
+=09struct rb_node *rnode;
+
+=09while ((rnode =3D rb_first_cached(&src->root))) {
+=09=09struct prelim_ref *ref =3D rb_entry(rnode, struct prelim_ref,
+=09=09=09=09=09=09  rbnode);
+
+=09=09rb_erase_cached(rnode, &src->root);
+=09=09src->count--;
+=09=09prelim_ref_insert(fs_info, dst, ref, NULL);
+=09=09cond_resched();
+=09}
+}
+
 /* Split a ref only when its file extent items span multiple leaves. */
 static int record_data_ref(struct btrfs_backref_walk_ctx *ctx,
 =09=09=09   struct preftree *direct, struct prelim_ref *ref,
@@ -498,9 +606,11 @@ static int record_data_ref(struct btrfs_backref_walk_c=
tx *ctx,
 =09return 0;
 }
=20
+/* Return 1 if the next possible match requires a new tree search. */
 static int add_all_parents(struct btrfs_backref_walk_ctx *ctx,
 =09=09=09   struct btrfs_root *root, struct btrfs_path *path,
-=09=09=09   struct preftrees *preftrees, struct prelim_ref *ref)
+=09=09=09   struct preftrees *preftrees, struct preftree *refs,
+=09=09=09   struct btrfs_key *search_key)
 {
 =09const u64 time_seq =3D ctx->time_seq =3D=3D BTRFS_SEQ_LAST ? 0 : ctx->t=
ime_seq;
 =09const u64 root_id =3D btrfs_root_id(root);
@@ -515,10 +625,12 @@ static int add_all_parents(struct btrfs_backref_walk_=
ctx *ctx,
 =09=09cond_resched();
 =09=09while (slot < nritems) {
 =09=09=09struct btrfs_file_extent_item *fi;
+=09=09=09struct prelim_ref *ref;
+=09=09=09struct rb_node *node;
 =09=09=09u64 offset;
=20
 =09=09=09btrfs_item_key_to_cpu(eb, &key, slot);
-=09=09=09if (key.objectid !=3D ref->key_for_search.objectid ||
+=09=09=09if (key.objectid !=3D search_key->objectid ||
 =09=09=09    key.type !=3D BTRFS_EXTENT_DATA_KEY)
 =09=09=09=09return 0;
=20
@@ -539,16 +651,38 @@ static int add_all_parents(struct btrfs_backref_walk_=
ctx *ctx,
 =09=09=09=09continue;
=20
 =09=09=09offset =3D key.offset - btrfs_file_extent_offset(eb, fi);
-=09=09=09if (offset !=3D ref->key_for_search.offset)
+=09=09=09node =3D rb_find(&offset, &refs->root.rb_root, data_ref_cmp);
+=09=09=09if (!node)
 =09=09=09=09continue;
-
+=09=09=09ref =3D rb_entry(node, struct prelim_ref, rbnode);
 =09=09=09ret =3D record_data_ref(ctx, &preftrees->direct, ref, eb, &key, f=
i);
 =09=09=09if (ret)
 =09=09=09=09return ret;
=20
 =09=09=09/* Count filtered items too, but never consume a delayed drop. */
-=09=09=09if (ref->count > 0 && !--ref->count)
+=09=09=09if (ref->count < 0 || --ref->count)
+=09=09=09=09continue;
+
+=09=09=09rb_erase_cached(node, &refs->root);
+=09=09=09refs->count--;
+=09=09=09if (ref->parent) {
+=09=09=09=09ref->count =3D 1;
+=09=09=09=09prelim_ref_insert(ctx->fs_info, &preftrees->direct, ref, NULL)=
;
+=09=09=09} else {
+=09=09=09=09free_pref(ref);
+=09=09=09}
+=09=09=09if (!refs->count)
 =09=09=09=09return 0;
+
+=09=09=09search_key->offset =3D data_ref_search_offset(refs);
+=09=09=09if (search_key->offset <=3D key.offset)
+=09=09=09=09continue;
+=09=09=09btrfs_item_key_to_cpu(eb, &key, nritems - 1);
+=09=09=09if (btrfs_comp_cpu_keys(&key, search_key) < 0)
+=09=09=09=09return 1;
+=09=09=09ret =3D btrfs_bin_search(eb, slot, search_key, &slot);
+=09=09=09if (unlikely(ret < 0))
+=09=09=09=09return ret;
 =09=09}
=20
 =09=09ret =3D btrfs_next_old_leaf(root, path, time_seq);
@@ -564,14 +698,15 @@ static int add_all_parents(struct btrfs_backref_walk_=
ctx *ctx,
 static int resolve_indirect_ref(struct btrfs_backref_walk_ctx *ctx,
 =09=09=09=09struct btrfs_path *path,
 =09=09=09=09struct preftrees *preftrees,
-=09=09=09=09struct prelim_ref *ref)
+=09=09=09=09struct preftree *refs)
 {
+=09struct prelim_ref *ref =3D rb_entry(rb_first_cached(&refs->root),
+=09=09=09=09=09  struct prelim_ref, rbnode);
 =09struct btrfs_root *root;
 =09struct extent_buffer *eb;
 =09int ret =3D 0;
 =09int root_level;
 =09const int level =3D ref->level;
-=09int parent_level =3D level;
 =09struct btrfs_key search_key =3D ref->key_for_search;
=20
 =09/*
@@ -612,58 +747,48 @@ static int resolve_indirect_ref(struct btrfs_backref_=
walk_ctx *ctx,
 =09if (root_level + 1 =3D=3D level)
 =09=09goto out;
=20
-=09/*
-=09 * We can often find data backrefs with an offset that is too large
-=09 * (>=3D LLONG_MAX, maximum allowed file offset) due to underflows when
-=09 * subtracting a file's offset with the data offset of its
-=09 * corresponding extent data item. This can happen for example in the
-=09 * clone ioctl.
-=09 *
-=09 * So if we detect such case we set the search key's offset to zero to
-=09 * make sure we will find the matching file extent item at
-=09 * add_all_parents(), otherwise we will miss it because the offset
-=09 * taken form the backref is much larger then the offset of the file
-=09 * extent item. This can make us scan a very large number of file
-=09 * extent items, but at least it will not make us miss any.
-=09 *
-=09 * This is an ugly workaround for a behaviour that should have never
-=09 * existed, but it does and a fix for the clone ioctl would touch a lot
-=09 * of places, cause backwards incompatibility and would not fix the
-=09 * problem for extents cloned with older kernels.
-=09 */
-=09if (search_key.type =3D=3D BTRFS_EXTENT_DATA_KEY &&
-=09    search_key.offset >=3D LLONG_MAX)
-=09=09search_key.offset =3D 0;
-=09path->lowest_level =3D level;
-=09if (ctx->time_seq =3D=3D BTRFS_SEQ_LAST)
-=09=09ret =3D btrfs_search_slot(NULL, root, &search_key, path, 0, 0);
-=09else
-=09=09ret =3D btrfs_search_old_slot(root, &search_key, path, ctx->time_seq=
);
+=09if (!level)
+=09=09search_key.offset =3D data_ref_search_offset(refs);
=20
-=09btrfs_debug(ctx->fs_info,
-"search slot in root %llu (level %d, ref count %d) returned %d for key " B=
TRFS_KEY_FMT,
-=09=09    ref->root_id, level, ref->count, ret,
-=09=09    BTRFS_KEY_FMT_VALUE(&ref->key_for_search));
-=09if (ret < 0)
-=09=09goto out;
+=09while (1) {
+=09=09int parent_level =3D level;
=20
-=09eb =3D path->nodes[parent_level];
-=09while (!eb) {
-=09=09if (WARN_ON(!parent_level)) {
-=09=09=09ret =3D 1;
+=09=09path->lowest_level =3D level;
+=09=09if (ctx->time_seq =3D=3D BTRFS_SEQ_LAST)
+=09=09=09ret =3D btrfs_search_slot(NULL, root, &search_key, path, 0, 0);
+=09=09else
+=09=09=09ret =3D btrfs_search_old_slot(root, &search_key, path,
+=09=09=09=09=09=09    ctx->time_seq);
+
+=09=09btrfs_debug(ctx->fs_info,
+=09=09=09    "search slot in root %llu (level %d) returned %d for key "
+=09=09=09    BTRFS_KEY_FMT,
+=09=09=09    btrfs_root_id(root), level, ret, BTRFS_KEY_FMT_VALUE(&search_=
key));
+=09=09if (ret < 0)
 =09=09=09goto out;
+
+=09=09eb =3D path->nodes[parent_level];
+=09=09while (!eb) {
+=09=09=09if (WARN_ON(!parent_level)) {
+=09=09=09=09ret =3D 1;
+=09=09=09=09goto out;
+=09=09=09}
+=09=09=09eb =3D path->nodes[--parent_level];
 =09=09}
-=09=09eb =3D path->nodes[--parent_level];
-=09}
=20
-=09if (level) {
-=09=09if (parent_level)
-=09=09=09ref->parent =3D eb->start;
-=09=09ret =3D 0;
-=09=09goto out;
-=09}
+=09=09if (level) {
+=09=09=09if (parent_level)
+=09=09=09=09ref->parent =3D eb->start;
+=09=09=09ret =3D 0;
+=09=09=09break;
+=09=09}
=20
-=09ret =3D add_all_parents(ctx, root, path, preftrees, ref);
+=09=09ret =3D add_all_parents(ctx, root, path, preftrees, refs, &search_ke=
y);
+=09=09if (ret !=3D 1)
+=09=09=09break;
+=09=09btrfs_release_path(path);
+=09=09cond_resched();
+=09}
 out:
 =09btrfs_put_root(root);
 out_free:
@@ -723,45 +848,29 @@ static int resolve_indirect_refs(struct btrfs_backref=
_walk_ctx *ctx,
 =09 */
 =09while ((rnode =3D rb_first_cached(&preftrees->indirect.root))) {
 =09=09struct prelim_ref *ref =3D rb_entry(rnode, struct prelim_ref, rbnode=
);
+=09=09struct preftree refs =3D PREFTREE_INIT;
 =09=09int ret;
=20
 =09=09cond_resched();
 =09=09if (WARN(ref->parent, "BUG: direct ref found in indirect tree"))
 =09=09=09return -EINVAL;
-
-=09=09rb_erase_cached(rnode, &preftrees->indirect.root);
-=09=09preftrees->indirect.count--;
-
 =09=09if (!ref->count) {
+=09=09=09rb_erase_cached(rnode, &preftrees->indirect.root);
+=09=09=09preftrees->indirect.count--;
 =09=09=09free_pref(ref);
 =09=09=09continue;
 =09=09}
=20
-=09=09if (sc && ref->root_id !=3D btrfs_root_id(sc->root)) {
-=09=09=09free_pref(ref);
+=09=09if (sc && ref->root_id !=3D btrfs_root_id(sc->root))
 =09=09=09return BACKREF_FOUND_SHARED;
-=09=09}
=20
-=09=09ret =3D resolve_indirect_ref(ctx, path, preftrees, ref);
+=09=09collect_refs(&preftrees->indirect, &refs, ref);
+=09=09ret =3D resolve_indirect_ref(ctx, path, preftrees, &refs);
 =09=09if (ret && ret !=3D -ENOENT) {
-=09=09=09free_inode_elem_list(ref->inode_list);
-=09=09=09free_pref(ref);
+=09=09=09prelim_release(&refs);
 =09=09=09return ret;
 =09=09}
-
-=09=09if (!ref->count) {
-=09=09=09if (!ref->parent) {
-=09=09=09=09free_pref(ref);
-=09=09=09=09continue;
-=09=09=09}
-=09=09=09ref->count =3D 1;
-=09=09}
-
-=09=09/*
-=09=09 * Now it's a direct ref, put it in the direct tree. We must
-=09=09 * do this last because the ref could be merged/freed here.
-=09=09 */
-=09=09prelim_ref_insert(ctx->fs_info, &preftrees->direct, ref, NULL);
+=09=09drain_ref_tree(ctx->fs_info, &refs, &preftrees->direct);
 =09}
 =09return 0;
 }
--=20
2.56.1

