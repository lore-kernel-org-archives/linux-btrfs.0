Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305858;
	b=XyiYRUAVE6RA2mbpYTqpYkw/ZMQ2SFjwMgImDKk/0FLJHpis2z28BAM45IAt6JIHN8rd
	 gFiHIlT7Xvqu6Ip/wB8tHCYnr/gg2Txn6xgDuAcVujoRcLZKGjgYY+T9COPLi8f9Bbsf2
	 Lo4JvHO6oQRizn4awDLOKFvJ4YysX+o/r2TFSZzFb9QXgfxFG24qra9el/jqXnriVCjOM
	 DhgcILmI8rmNfqy71rTIQat/8Wxi8r1XzAdVvXcNygpfpUV8Iso8mSwo9m14+cWncFY/h
	 SKASJd1jjtaCiAeO9OYQEJA7jvTD6CbWStO7ZUZKeJ9mm6sWt+unPmbCHLZ/bnxYfbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305858;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=P0Sgk54unOIDDVTHiqK5EhTQ1WJbweXFxY7QLDJXlwA=;
	b=MTywr8urGLcovDQPMK+VQpfykqrvS1GZiN+K7x5yH6mXxwLO9koDi0asCVDpgj5DKypE
	 7rfZoN1bMkmZ3BtJmh54jk+npx1knGAysjNaHbRmJ/3vM4PtpXV2Y+W3PbMjFYPCJRy2W
	 xV6tUznpL16NFKUWRfF9B/TujilFcoh/ZWFYvQovFJ6dxS8KLmgakxx9UNj8xoctn0rum
	 oYjD/xBUf0o2nRR6e8vcILUxZQ2h55yRJiIPjU0uj+TzI6MuX58z9bNyw0UYg9M8CJbuG
	 9xjefFnWWNDftgs+JcDRAcfxiXVK1QWqE4EwimPhpf/Kx9QRFUq7O7f+kmEJueG6P2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idsfID9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C50D606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 13:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idsfID9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EC31F00896
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 13:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305858;
	bh=P0Sgk54unOIDDVTHiqK5EhTQ1WJbweXFxY7QLDJXlwA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=idsfID9q0aNCF91xoAtVyp3MWi1xmt1DH/DiRbeoMb+oFXPaTFJj7UINVT3SCe5OT
	 LaQJWqWsROs7V9KfgzOVMsRCMsZ478MxnDkrTNSK1ysqtxhYcPb9j0dKrdNvNXGarT
	 gnX0sC43lUzKTlP63AfsSE98whY1hrojuE1j9FD/3aoFUTxFY1yHELuNyhtRxDG3ZN
	 Q3p+vkuAtO6NjF2Ku9kf5i3s/D79dzFR19087JAFVgV1jwUBndRCEpWpOsqPGt/fSw
	 6kLty3n86howzTcaYE/eBHA6D5UNXhdtTOD94XZTNEOs/ryP2bjf8/Pd9LmZkVWaKV
	 CI1pqWGJx+w1Q==
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso8458860137.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 05:50:57 -0800 (PST)
X-Gm-Message-State: APuU4Z/NClYHXvMG3q7Q6Y3ojjoD7DyR6wUZNStbnih5QbdTAwPTpFUd
	ZlAsF/aUZX/Ct49JS4BhAqMAV2D86r0H/fyRxPfEWXI/hlgiwoT5e/7vZDRdjii0G52qFSCPwtZ
	YvJxAJ22kiqUC3WgCMPGo01vjWG3G8No=
X-Received: by 2002:a05:6102:14a3:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7d7393ae1e1mr33790759137.7.1796305857185; Thu, 03 Dec 2026
 05:50:57 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203001743.401733-1-mc@raidlab.org>
In-Reply-To: <20261203001743.401733-1-mc@raidlab.org>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 3 Dec 2026 13:50:20 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7kZ1SjvE5p_5tOnKnjO76b+uYM7cLqbKiQKd+17gGm5Q@mail.gmail.com>
X-Gm-Features: Aa3M54ru1qocKDLFOF3VFzRj5cyDCAX4Kn_JFXNzdnpFhUz6LnYT3yzP6ErQQYc
Message-ID: <CAL3q7H7kZ1SjvE5p_5tOnKnjO76b+uYM7cLqbKiQKd+17gGm5Q@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix fsync of an evicted file logged only as existing
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:17=E2=80=AFAM Miroslav Cimerman <mc@raidlab.org> =
wrote:
>
> btrfs_inode_in_log() takes a file as logged if it was logged in the
> current transaction after its last change:
>
>   logged_trans =3D=3D generation
>   last_sub_trans <=3D inode->last_log_commit
>   last_sub_trans <=3D root->last_log_commit
>
> A directory fsync logs its new files with LOG_INODE_EXISTS. This sets
> their logged_trans but not their last_log_commit, so that a later fsync
> of such a file still logs its data. However, an inode that was evicted
> and loaded again starts with last_sub_trans and last_log_commit both 0.
> The check then passes, and the fsync of the file returns 0 without
> logging its data:
>
>   mkdir /mnt/dir
>   sync
>   xfs_io -f -d -c "pwrite 0 64K" /mnt/dir/foo
>   touch /mnt/dir/bar

Adding this file bar is not needed.

>   ( cd /mnt/dir; sleep 60 ) &    # keep dir in memory
>   sleep 0.1

There's a simpler way to keep a file/dir in memory:

exec 73< /mnt/dir

(73 was picked randomly, could be anything >=3D 3).

>   echo 2 > /proc/sys/vm/drop_caches
>   xfs_io -c fsync /mnt/dir
>   xfs_io -c fsync /mnt/dir/foo
>   <power failure>

I've updated the changelog, making it simpler to understand by adding
comments and removing the unnecessary file bar:

      mkdir /mnt/dir
      sync

      # Use direct IO, so that when we fsync the file below, it has no
      # ordered extents and skip_inode_logging() returns true.
      xfs_io -f -d -c "pwrite 0 64K" /mnt/dir/foo

      # Keep an open fd on the directory.
      exec 73< /mnt/dir

      # Evict all inodes except the directory (it has an open fd).
      echo 2 > /proc/sys/vm/drop_caches

      # Fsync the directory before the file.
      xfs_io -c fsync /mnt/dir

      # Now fsync the file, it should persist the data.
      xfs_io -c fsync /mnt/dir/foo

      <power failure>

>
> After log replay foo has a size of 0.
>
> Start last_log_commit at -1, so that an inode counts as logged only
> after it was logged with LOG_INODE_ALL.
>
> Fixes: 2f2ff0ee5e43 ("Btrfs: fix metadata inconsistencies after directory=
 fsync")

I wonder why you are tagging that commit.
It did not change the logic of how inode->last_log_commit is
initialized or updated, or the logic of btrfs_inode_in_log().

The right commit is: 46d8bc34248f ("Btrfs: fix a bug in checking
whether a inode is already in log")
Which is the one that adds inode->last_log_commit and initializes it
to 0 and adds it to the logic in btrfs_inode_in_log().

I fixed that in the patch before pushing it to for-next on github.

I've also sent an fstests test case to prevent future regressions:

https://lore.kernel.org/linux-btrfs/6b753eda6aa996301d0ed075f305f1927459046=
a.1796305225.git.fdmanana@suse.com/

Thanks.


> CC: stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
> ---
> Found while analyzing a FuzzyRAID finding.
>
> Reproduced on for-next with dm-flakey dropping writes after the last
> fsync: the data is lost on stock and kept with the fix.
>
> Prepared with help from an LLM.
>
>  fs/btrfs/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 539b1851a477..2e1cb26a5aa1 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -8057,7 +8057,7 @@ struct inode *btrfs_alloc_inode(struct super_block =
*sb)
>         ei->dir_index =3D 0;
>         ei->last_unlink_trans =3D 0;
>         ei->last_reflink_trans =3D 0;
> -       ei->last_log_commit =3D 0;
> +       ei->last_log_commit =3D -1;
>
>         spin_lock_init(&ei->lock);
>         ei->outstanding_extents =3D 0;
>
> base-commit: 6dc1b4de5a72572f84cc3af901172205d2b82ff2
> --
> 2.53.0
>
>
