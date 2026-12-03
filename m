Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299031;
	b=TO0qYOXyDc++t9JjwAH6Vc0U/0RvU9OAAJStD2sr603WUeanU+atWUXYcRpKQhLl7QRE
	 eIhHU7PlHBuLh3dtMUmhqnyOOZsvaPNlO0LcUOmAk3NHqPNV6wllhLX6/wWhwSCJLL53m
	 MKur6ddLOLHzjLIAqK9OirVl6l1iLNlQqIYqWLMvZWKbLhhG1mvbcYNCCrUPN7sfVSOpG
	 iR8AFN/EdrYTUBl6+jg7IWjxae1z/Cwskp/iMVUHoxxG2MAKN98J6CcF+RrvIahMUMRoS
	 plnZPu0NKU5w0lMo4Oq+cUz1ze7R0Sh8kY5i7YtG7bhrQs7hF4JP/TjAtfgg9w2OOBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299031;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9AbaXH6Dc4uJqswK5EbmOVmk6yyUzkhaoB0qZrVTxSY=;
	b=XyGuK8z1Gb3lCqqbFj/zAlMIby/vnpkxiWz0Rz2vCrC0aVYUTIHjiXu+rjc2Fnm5Cc/+
	 81E/4NOHfCouYPhZ88K81wypm7xtR7503GR6H+S07rcm9cHn5m7f63KPI+K8aUDVbAbR+
	 h8khIBrjqVBeBo85VzoKgcLKiKTOQ/6a+DJfmeTK6x+wbprz3JVLw2IWB5GBPGm/hWXL0
	 R2Gof6GZf6fGdf3e9mRCrOZ9did4QL/BxDL5smj0xKP6FPKfxiHlsMa2d+/9eadTeskr/
	 Xe0H0Wea5qUZGo/sjN6ayggvd9S4ANX/bU/B5Z4X32uSdoHyscR5vlE4FPUKj1aAo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWhGR7ZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41277606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 11:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWhGR7ZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70FB1F00896
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 11:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299030;
	bh=9AbaXH6Dc4uJqswK5EbmOVmk6yyUzkhaoB0qZrVTxSY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jWhGR7ZP83vyrKzd2IMbXvw6bN73YTZAbtb5FsT9SgFKXNVDy4ssu5MquqrEW4mMS
	 u7DKmdUrzXND8Z1mEtlNTSzqGdyRrmTbJAm+FKUH/GHpOMf+ejf1MvURL3hEajXg7X
	 ZIRjxRswTCAsVDlTeSuwo3dUmqRkTBpMe5HHHy0Oj2QMuzqumUgnQCsSr87aV443ay
	 kY1HO8t+SltSB45Cgde12FVDZ2CiOm4HOP7flEqG7hKmaUqyErnG4BoMOVk6VhYPpe
	 znlW4noGpIgwjPizM55HmlYhtyIG8z6lEyIwpMkQOjMDp5U0Om48Wbx/y8hkshXlXb
	 4+33E8bCW/ueQ==
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2da166818so8513265137.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 03:57:10 -0800 (PST)
X-Gm-Message-State: APuU4Z82wYx0WLMfnx2mcCGtlt92IxjSPM+9GJddOu4PI3Ysg4I28VWu
	SdoQiSPugQtr9khSEy6eSrDldL6Eh6HZClEQZSg0w3z9galxr4EHbN/+n6rbJJoP2RmfAl87742
	itw9girTbW6dDs1EoLdaop7MOt898CbM=
X-Received: by 2002:a05:6102:14a3:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7d7393ae1e1mr33487817137.7.1796299030131; Thu, 03 Dec 2026
 03:57:10 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202160202.398649-1-mc@raidlab.org>
In-Reply-To: <20261202160202.398649-1-mc@raidlab.org>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 3 Dec 2026 11:56:34 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4f4Oj=cR+bYGtFkQUkc_42UB3b6anL_v3+TnT1TNQsXg@mail.gmail.com>
X-Gm-Features: Aa3M54oMYWhmqyk-xjoCSick74Vw87yyzq6tHjtMRGlAb_WuI2TIiikQvLiyE5I
Message-ID: <CAL3q7H4f4Oj=cR+bYGtFkQUkc_42UB3b6anL_v3+TnT1TNQsXg@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix fsync returning before the log is committed
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:03=E2=80=AFPM Miroslav Cimerman <mc@raidlab.org> w=
rote:
>
> btrfs_inode_in_log() lets fsync return 0 without syncing the log if the
> inode was logged after its last change and that log is committed:
>
>   last_sub_trans <=3D inode->last_log_commit
>   last_sub_trans <=3D root->last_log_commit
>
> However, last_sub_trans is the log transaction of the inode's last
> change, not the one the inode was logged into. The two differ when an
> fsync of another inode commits the log in between. The second check
> then passes while the log transaction that holds the inode is still
> being committed:
>
>   inode F changed in log transaction 0
>   fsync of another inode commits log 0, root->last_log_commit =3D 0
>
>   fsync A of F                        fsync B of F
>
>   btrfs_log_inode()
>     log F into log transaction 1
>     inode->last_log_commit =3D 0
>   btrfs_inode_unlock()
>   btrfs_sync_log()
>     btrfs_write_marked_extents()
>                                       btrfs_sync_file()
>                                         skip_inode_logging()
>                                           btrfs_inode_in_log() =3D=3D tru=
e
>                                         return 0
>     write_all_supers()
>     root->last_log_commit =3D 1
>
> The same happens inside log transaction 0 without another fsync.
> btrfs_add_log_tree() sets root->last_log_commit to 0 before log
> transaction 0 is committed, so an inode changed and logged in it passes
> both checks as soon as it is logged.
>
> A power failure before fsync A's log commit completes loses the data
> that fsync B reported as durable.
>
> Start root->last_log_commit at -1, as log_transid_committed already
> does, and when btrfs_log_inode() logs an inode, set last_sub_trans to
> the log transaction it was logged into. A later change is still caught.
> btrfs_set_inode_last_trans() lowers last_log_commit when the inode item
> is updated, and a write that is not complete yet is in the ordered
> extent list of the next fsync. With the -1 start, root->last_log_commit
> is always below the log transaction being committed, so the ASSERT in
> btrfs_sync_log() can use <.
>
> Fixes: 257c62e1bce0 ("Btrfs: avoid tree log commit when there are no chan=
ges")
> CC: stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

I've made a few tweaks to the changelog to make it easier to
follow/read and pushed it to for-next on github.
Thanks.

> ---
> Found with FuzzyRAID, a fault-injection tester for RAID.
>
> Reproduced on for-next with a test-only delay at the start of
> btrfs_sync_log(): after a fresh mount, a direct write, fsync A of the
> file (delayed), then fsync B of the same file, then a power failure
> right after fsync B returned (dm-flakey dropping writes). Also with an
> fsync of another file between the write and fsync A. The write is lost
> on stock and kept with the fix.
>
> Backport note: the btrfs_log_inode() hunk needs the logging_new_name
> check from bfe3d755ef7c ("btrfs: do not update last_log_commit when
> logging inode due to a new name"). Without it, inodes logged under
> btrfs_log_new_name() get ctx->log_transid 0.
>
> This patch was prepared with help from an LLM.
>
>  fs/btrfs/btrfs_inode.h | 2 +-
>  fs/btrfs/disk-io.c     | 2 +-
>  fs/btrfs/tree-log.c    | 9 +++++----
>  3 files changed, 7 insertions(+), 6 deletions(-)
>
> diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
> index c9893a1e433b..289d29a25915 100644
> --- a/fs/btrfs/btrfs_inode.h
> +++ b/fs/btrfs/btrfs_inode.h
> @@ -215,7 +215,7 @@ struct btrfs_inode {
>         u64 logged_trans;
>
>         /*
> -        * Log transaction ID when this inode was last modified.
> +        * Log transaction ID when this inode was last modified or logged=
.
>          * Protected by 'lock'.
>          */
>         int last_sub_trans;
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index fde9f4c4ea11..0b9868b3f60b 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -991,7 +991,7 @@ int btrfs_add_log_tree(struct btrfs_trans_handle *tra=
ns,
>         root->log_root =3D log_root;
>         btrfs_set_root_log_transid(root, 0);
>         root->log_transid_committed =3D -1;
> -       btrfs_set_root_last_log_commit(root, 0);
> +       btrfs_set_root_last_log_commit(root, -1);
>         return 0;
>  }
>
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> index 2a014087dd83..4c7cd9059ee8 100644
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -3575,10 +3575,9 @@ int btrfs_sync_log(struct btrfs_trans_handle *tran=
s,
>          * root->log_commit[index1] to false and any task attempting to s=
ync the
>          * log must wait for the previous log transaction to commit if it=
's
>          * still in progress or wait for the current log transaction comm=
it if
> -        * someone else already started it. We use <=3D and not < because=
 the
> -        * first log transaction has an ID of 0.
> +        * someone else already started it.
>          */
> -       ASSERT(btrfs_get_root_last_log_commit(root) <=3D log_transid,
> +       ASSERT(btrfs_get_root_last_log_commit(root) < log_transid,
>                "last_log_commit(root)=3D%d log_transid=3D%d",
>                btrfs_get_root_last_log_commit(root), log_transid);
>         btrfs_set_root_last_log_commit(root, log_transid);
> @@ -7271,8 +7270,10 @@ static int btrfs_log_inode(struct btrfs_trans_hand=
le *trans,
>          *    a power failure unless the log was synced as part of an fsy=
nc
>          *    against any other unrelated inode.
>          */
> -       if (!ctx->logging_new_name && log_mode !=3D LOG_INODE_EXISTS)
> +       if (!ctx->logging_new_name && log_mode !=3D LOG_INODE_EXISTS) {
> +               inode->last_sub_trans =3D ctx->log_transid;
>                 inode->last_log_commit =3D inode->last_sub_trans;
> +       }
>         spin_unlock(&inode->lock);
>
>         /*
>
> base-commit: 6dc1b4de5a72572f84cc3af901172205d2b82ff2
> --
> 2.53.0
>
>
