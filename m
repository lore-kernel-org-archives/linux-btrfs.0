Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119924;
	b=qbfD/FFmVmc6QDMzHqZzd2nXPz/MwRkHaOkk4+hmQ7nLFbXqynYZOIYcSKt6W4lzEhfl
	 OPADTSggfK2KNUurC4AhcRddcurWG3+5e9gvw7FzmJDnSdbR5uD5wzrl3vL6LLtiyeA7m
	 MEBiGWoLAbFs69ojZZl+c2e2lUTTjCs6N3kuZM6SFC2PBm5yHQ7w2kHhVMdXjeEbEnZwL
	 5v3dM2yBq+QKM2iorwsGvC/U4dIoPwyUi5t5M/c0Ct3ev1zo6TC3ePW8dLvWG5xqxZlmt
	 YFS/H2lhIoVKksf3FQOFxz2Yky1Ec3E6GTeI9eRv4zPZPtsJmNlu6ayC36Mu98L6dVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119924;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iqBtKZbonHZD5Rza9izAE39qV50Jfi/cn/Dui7/1mHY=;
	b=D234k/2oCYunhyekosCL4nrpNfNHBrbYkeyVvsOPHRYDaO9nFaYuWbQlJOJQJe71se2P
	 //vcwDXPphFELtC0bN2EYUTkzT8/I86KlGYHP0gwFBs1SuMapDQy5SprMroZcGmrDxBAz
	 fGlt6mlO+roRtqOcAmwUxRR/Nq3K7UcwgdEaFAgFqssxidUbXaJesEpBr0DfMnq6bd4+z
	 xFv/738CmbzsnWVH2R6/XVet/rUzI8On4jUm94f/LQvbn3EjtNSy1pd9H0hCZ6RjfUpy2
	 NdFls+ACR9JEmv8UYfzr8GECEOz/L+Yb/dD5oaHyPdhv1B1BAoZMtHs0TiYSld3+EhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTJlO2Ki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9625D606A321
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTJlO2Ki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232131F000DB
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119924;
	bh=iqBtKZbonHZD5Rza9izAE39qV50Jfi/cn/Dui7/1mHY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QTJlO2KiOgieMc3J0q6XJFdCQPCSklWtTkWtD9K76WCuMEPag35RFywOS6ALbMHuv
	 t6v9LWMo5gGWywqUd1ImFwAyg0UfB8mq7go2kH2GzH1gLV6WdZsKm3kFKJwV08TdYo
	 jrD74QfYe/Sk71nk6uDurfGSCBA4R4sIyXYvwTAP1w9c2LRQeGZDJ0bDEhaytQ1VXO
	 4lvsH0eitMVf5K+ytmWQy/KqGtgLlObOCcteCXVpwmcVpu7UeR2e7iqngfSuQ+G+WX
	 yMC/9IGRAtKRpJgYsvjdFBBaD7lC756FACZYL0QeWjwHYVGCCAlPMlw2vSitVm3eGr
	 wtrdGVixhCjsQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so1966102e87.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:45:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGIMtsRDTkK0MygYzCzOQVOo75ur1J+YmF4PFshvQb0RyM/7UEQQ5WI60XKlAyVFhe+vI40ne+vtbf1Eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF24v6964+aktlHJJ2fz5IU8NPRMglt+TecmO7QH5MX6WxF7uwm
	4RYxqQexVx144W2YxX0nJ/pRrr2Oka9jGNQFaunDh/gK3G3rS42rKVkGov14w00er+bOaBBr+Bp
	c0UtUwEfa5tv7LTVMECz/iUEb8TVfeDY=
X-Received: by 2002:a05:6512:461c:b0:5c5:cb07:c977 with SMTP id
 2adb3069b0e04-5c5cb07cbf3mr977699e87.59.1798119922395; Thu, 24 Dec 2026
 05:45:22 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222043729.116482-1-26031212468@stu.xidian.edu.cn> <20261224051348.169473-1-26031212468@stu.xidian.edu.cn>
In-Reply-To: <20261224051348.169473-1-26031212468@stu.xidian.edu.cn>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 24 Dec 2026 13:44:46 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5cpes_fDD6-Y+NKhFvV-4EbOhabW04a3XWFKDJj9QdwA@mail.gmail.com>
X-Gm-Features: Aa3M54o7BsSL-ZKMysqprb_0Y9BdjOUJ1rXYfketPm55cY-PC3L5e1QSgwKd98Y
Message-ID: <CAL3q7H5cpes_fDD6-Y+NKhFvV-4EbOhabW04a3XWFKDJj9QdwA@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: keep relocation data inode alive with reloc control
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: dsterba@suse.com, mason@kernel.org, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com, 
	25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 5:14=E2=80=AFAM Haoli Zhang
<26031212468@stu.xidian.edu.cn> wrote:
>
> The relocation data inode is used by concurrent COW paths through the
> reloc_control. On an error path, btrfs_relocate_block_group() can reach
> cleanup while a COW path still holds a reference to the reloc_control,
> allowing the inode to be freed while it is still in use.
>
> Wait for existing reloc_control users to finish before dropping the data
> inode. Serialize reference drops and completion notification so the last
> user does not access the reloc_control after waking the owner. Keep
> relocation active until the synchronous inode cleanup is complete.
>
> Also protect relocation-root lookups and snapshot preparation with
> reloc_control references. Grab a relocation root while holding the mappin=
g
> lock, and pass the held reloc_control reference to the root-update helper=
.
> The transaction-side check only samples whether relocation is active, so
> mark that lockless pointer read explicitly.
>
> Fixes: ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure =
with concurrent COW")
> Reported-by: syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dc435d32981ccbda358da
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
> ---
>  fs/btrfs/relocation.c  | 103 +++++++++++++++++++++++++++++++++++++------=
-----
>  fs/btrfs/transaction.c |   3 +
>  2 files changed, 81 insertions(+), 25 deletions(-)

This is way too complex for a rather simple problem.

AI can be an amazing tool to speed up development, code understanding
and review, but please, don't just send out the first thing the AI
gives you.
Sometimes the output is insanely complex and long, and sometimes it's
even buggy.

Here is a much simpler approach that does the job:

https://lore.kernel.org/linux-btrfs/5b6203ae928b15112a0ed761bfd94e0e7756678=
0.1798118977.git.fdmanana@suse.com/

In the future, also please base the patch on the for-next branch in
github, as Sashiko was not able to figure out what branch it applies
to:

https://sashiko.dev/#/patchset/20261224051348.169473-1-26031212468%40stu.xi=
dian.edu.cn

Thanks.

>
> Changes in v2:
> - Replace the refcount wait with a lock and completion handshake.
> - Protect remaining relocation-control lookups and acquire relocation-roo=
t
>   references while holding the mapping lock.
> - Mark the transaction-side lockless relocation-state sample explicitly.
>
> diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
> index 630a7ad..bd6a40b 100644
> --- a/fs/btrfs/relocation.c
> +++ b/fs/btrfs/relocation.c
> @@ -7,9 +7,11 @@
>  #include <linux/pagemap.h>
>  #include <linux/writeback.h>
>  #include <linux/blkdev.h>
> +#include <linux/completion.h>
>  #include <linux/rbtree.h>
>  #include <linux/slab.h>
>  #include <linux/error-injection.h>
> +#include <linux/spinlock.h>
>  #include "ctree.h"
>  #include "disk-io.h"
>  #include "transaction.h"
> @@ -180,6 +182,10 @@ struct reloc_control {
>         bool found_file_extent;
>
>         refcount_t refs;
> +       /* Serializes ref drops with the users_done notification. */
> +       spinlock_t refs_lock;
> +       struct completion users_done;
> +       bool wait_for_users;
>  };
>
>  static struct reloc_control *get_reloc_control(struct btrfs_fs_info *fs_=
info)
> @@ -211,23 +217,53 @@ static noinline_for_stack void free_reloc_roots(str=
uct list_head *list)
>
>  static void put_reloc_control(struct reloc_control *rc)
>  {
> -       if (refcount_dec_and_test(&rc->refs)) {
> -               struct mapping_node *node, *tmp;
> +       struct mapping_node *node, *tmp;
> +       unsigned long flags;
> +       bool free_rc;
> +
> +       spin_lock_irqsave(&rc->refs_lock, flags);
> +       free_rc =3D refcount_dec_and_test(&rc->refs);
> +       if (!free_rc && rc->wait_for_users &&
> +           refcount_read(&rc->refs) =3D=3D 1)
> +               complete(&rc->users_done);
> +       spin_unlock_irqrestore(&rc->refs_lock, flags);
> +
> +       if (!free_rc)
> +               return;
>
> -               if (rc->extent_root)
> -                       ASSERT(rc->extent_root->fs_info->reloc_ctl !=3D r=
c);
> +       if (rc->extent_root)
> +               ASSERT(rc->extent_root->fs_info->reloc_ctl !=3D rc);
>
> -               free_reloc_roots(&rc->reloc_roots);
> -               rbtree_postorder_for_each_entry_safe(node, tmp,
> -                                                    &rc->reloc_root_tree=
.rb_root,
> -                                                    rb_node)
> -                       kfree(node);
> +       free_reloc_roots(&rc->reloc_roots);
> +       rbtree_postorder_for_each_entry_safe(node, tmp,
> +                                            &rc->reloc_root_tree.rb_root=
,
> +                                            rb_node)
> +               kfree(node);
>
> -               if (rc->block_group)
> -                       btrfs_put_block_group(rc->block_group);
> +       if (rc->block_group)
> +               btrfs_put_block_group(rc->block_group);
>
> -               kfree(rc);
> -       }
> +       kfree(rc);
> +}
> +
> +static void wait_reloc_control_users(struct reloc_control *rc)
> +{
> +       unsigned long flags;
> +
> +       spin_lock_irqsave(&rc->refs_lock, flags);
> +       rc->wait_for_users =3D true;
> +       if (refcount_read(&rc->refs) =3D=3D 1)
> +               complete(&rc->users_done);
> +       spin_unlock_irqrestore(&rc->refs_lock, flags);
> +
> +       wait_for_completion(&rc->users_done);
> +
> +       /*
> +        * The final user completes users_done while holding refs_lock. R=
eacquire
> +        * it to ensure that user has finished accessing @rc.
> +        */
> +       spin_lock_irqsave(&rc->refs_lock, flags);
> +       spin_unlock_irqrestore(&rc->refs_lock, flags);
>  }
>
>  /* Helper to delete the 'address of tree root -> reloc tree' mapping. */
> @@ -399,20 +435,24 @@ bool btrfs_should_ignore_reloc_root(const struct bt=
rfs_root *root)
>   */
>  struct btrfs_root *find_reloc_root(struct btrfs_fs_info *fs_info, u64 by=
tenr)
>  {
> -       struct reloc_control *rc =3D fs_info->reloc_ctl;
> +       struct reloc_control *rc =3D get_reloc_control(fs_info);
>         struct rb_node *rb_node;
>         struct mapping_node *node;
>         struct btrfs_root *root =3D NULL;
>
> -       ASSERT(rc);
> +       if (!rc)
> +               return NULL;
> +
>         spin_lock(&rc->reloc_root_tree.lock);
>         rb_node =3D rb_simple_search(&rc->reloc_root_tree.rb_root, bytenr=
);
>         if (rb_node) {
>                 node =3D rb_entry(rb_node, struct mapping_node, rb_node);
> -               root =3D node->data;
> +               root =3D btrfs_grab_root(node->data);
>         }
>         spin_unlock(&rc->reloc_root_tree.lock);
> -       return btrfs_grab_root(root);
> +       put_reloc_control(rc);
> +
> +       return root;
>  }
>
>  /*
> @@ -601,12 +641,12 @@ static int __add_reloc_root(struct btrfs_root *root=
, struct reloc_control *rc)
>   * helper to update the 'address of tree root -> reloc tree'
>   * mapping
>   */
> -static int __update_reloc_root(struct btrfs_root *root)
> +static int __update_reloc_root(struct reloc_control *rc,
> +                              struct btrfs_root *root)
>  {
>         struct btrfs_fs_info *fs_info =3D root->fs_info;
>         struct rb_node *rb_node;
>         struct mapping_node *node =3D NULL;
> -       struct reloc_control *rc =3D fs_info->reloc_ctl;
>
>         spin_lock(&rc->reloc_root_tree.lock);
>         rb_node =3D rb_simple_search(&rc->reloc_root_tree.rb_root,
> @@ -849,7 +889,8 @@ int btrfs_update_reloc_root(struct btrfs_trans_handle=
 *trans,
>         }
>
>         if (reloc_root->commit_root !=3D reloc_root->node) {
> -               __update_reloc_root(reloc_root);
> +               if (rc)
> +                       __update_reloc_root(rc, reloc_root);
>                 btrfs_set_root_node(root_item, reloc_root->node);
>                 free_extent_buffer(reloc_root->commit_root);
>                 reloc_root->commit_root =3D btrfs_root_node(reloc_root);
> @@ -3947,6 +3988,8 @@ static struct reloc_control *alloc_reloc_control(st=
ruct btrfs_fs_info *fs_info)
>         btrfs_backref_init_cache(fs_info, &rc->backref_cache, true);
>         rc->reloc_root_tree.rb_root =3D RB_ROOT;
>         spin_lock_init(&rc->reloc_root_tree.lock);
> +       spin_lock_init(&rc->refs_lock);
> +       init_completion(&rc->users_done);
>         btrfs_extent_io_tree_init(fs_info, &rc->processed_blocks, IO_TREE=
_RELOC_BLOCKS);
>         refcount_set(&rc->refs, 1);
>
> @@ -5561,8 +5604,15 @@ int btrfs_relocate_block_group(struct btrfs_fs_inf=
o *fs_info, u64 group_start,
>  out:
>         if (ret && bg_is_ro)
>                 btrfs_dec_block_group_ro(rc->block_group);
> -       if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
> +       if (rc->data_inode) {
> +               /*
> +                * The reloc_control is no longer published. Wait for exi=
sting
> +                * users to finish before dropping the inode used by COW =
paths.
> +                */
> +               wait_reloc_control_users(rc);
>                 iput(rc->data_inode);
> +               rc->data_inode =3D NULL;
> +       }
>         btrfs_free_path(path);
>         reloc_chunk_end(fs_info);
>  out_put_rc:
> @@ -5927,13 +5977,16 @@ void btrfs_reloc_pre_snapshot(struct btrfs_pendin=
g_snapshot *pending,
>                               u64 *bytes_to_reserve)
>  {
>         struct btrfs_root *root =3D pending->root;
> -       struct reloc_control *rc =3D root->fs_info->reloc_ctl;
> +       struct reloc_control *rc =3D get_reloc_control(root->fs_info);
>
> -       if (!rc || !have_reloc_root(root))
> +       if (!rc)
>                 return;
>
> +       if (!have_reloc_root(root))
> +               goto out;
> +
>         if (!rc->merge_reloc_tree)
> -               return;
> +               goto out;
>
>         root =3D root->reloc_root;
>         BUG_ON(btrfs_root_refs(&root->root_item) =3D=3D 0);
> @@ -5948,6 +6001,8 @@ void btrfs_reloc_pre_snapshot(struct btrfs_pending_=
snapshot *pending,
>          * reserve extra space.
>          */
>         *bytes_to_reserve +=3D rc->nodes_relocated;
> +out:
> +       put_reloc_control(rc);
>  }
>
>  /*
> diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
> --- a/fs/btrfs/transaction.c
> +++ b/fs/btrfs/transaction.c
> @@ -605,7 +605,8 @@ static inline bool need_reserve_reloc_root(struct btr=
fs_root *root)
>         struct btrfs_fs_info *fs_info =3D root->fs_info;
>
> -       if (!fs_info->reloc_ctl ||
> +       /* This only tests whether relocation is active; it does not dere=
ference it. */
> +       if (!data_race(READ_ONCE(fs_info->reloc_ctl)) ||
>             !test_bit(BTRFS_ROOT_SHAREABLE, &root->state) ||
>             btrfs_root_id(root) =3D=3D BTRFS_TREE_RELOC_OBJECTID ||
>             root->reloc_root)
>                 return false;
>
>
