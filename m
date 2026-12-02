Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229219;
	b=uhfflKnI+BrKdXhPcLD06wvXzLY2SJHMe+txzTNw0gcz24hoZGEUka0fxq2H6uu5MXB2
	 YVUl6EpjjhHURxv5TALvghW7S8+MEM3ygrpitXxDBzgJHY34kj8Lt4vxCMwuOiovF+Riu
	 EyA5GtBhjRxCwau9yGlrcvA6CIopq1OkLCdAJ8kmGeqHCz69kj5J5KHmxavNhdGdvrJ/2
	 SqKD1QEsWX/b5Ys6gCy1thgVwS1hdvN6pXVdE0VA43pYMOcw+7e7HyDztNgpoNm+Xv+nC
	 g9xCuf7pmOhGsKsF66bCzAv4DS8LLqiyK+vAVAqa2MELXirR0skYZE05oLs9DXDr0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229219;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q7IisiJHsUqWsl007ECTQgQ0+zI/2Ls9cnxiDzUBUGw=;
	b=eNRB897CRs37AIHSzE6+EH7H5WTmI248wBFmSIiAIynr4PygORWLAVhdGFF2WuW2AUWo
	 FN46Wm8DnbNaf3sQZy8YVGoAp78CGUhdzoyJKJutjkpBXVvOc1M1SYQGnNqifKDuwAg2Q
	 MIvfjpbi/T1OxvozITiiY92LMksg+3ng00h5DeNGszjsq4ID54eHdarbwy8D1YDX9Txt5
	 pct97SA9+BPU9CNiSxdjzA1CvinMB5udQTDHsw0DjYCelaAc98brqGCrpqXqC2cYxJgWs
	 gJsZlS+WsHleUXqvibfwQek4PtY3vh7PolOhddDd+beYo1lxULZkGQbH1C5ylfUDADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwZnoNek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21A3606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwZnoNek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F9B1F0089F
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229218;
	bh=q7IisiJHsUqWsl007ECTQgQ0+zI/2Ls9cnxiDzUBUGw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nwZnoNekBqhje2zfjwHQDOt8WBMVaI6mv4ARlrMta16ALO58zbVYGvYovIFiObu5C
	 pEHEtyMBuT/oaRVFWvMvD+hKV+u2pbNGzmmqZXzVb4WVSd6aFWDfVCuI5KSzrJ8tNW
	 D5j8auX8CXCEWU+tU95c+M00uJJGX8llSB3MEiUP8Un2AhmCF8NUGI4ionhIt6iDa7
	 mS3DPM/qTCzRhRByT0x184WdA/GAHK4iUB++PQRqJDNwgYhjSiknXab4RcQ+YJ4tIk
	 EHiaLPtqZ5V7+iG2/glpvCuc+8lapzasYlkHvJZyMyA4AT7crNct+th/0JKTWC2pHN
	 IFzPrpwQwkWaQ==
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5eadef147ffso10270831e0c.3
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 08:33:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2eQfV3M6bS8IJJ0N454ToeycEU4+o25VMOqyr9dJ8YVk+VHlhS8lW3wpzHzRMWmQRXoXZDPrIcbEF9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KSR4Hq9W606uTBP9DNV0HgmZUFzDA8pjbggWFOwqzMcPCoLTB
	XJxrT5CS51HOno7JNt9kqOT2FTJUcnq6qM/zqScGOgwDYpdr8lctFXiN4QnZhgAYZIxOzcThIid
	crzxi8AUjCNrJLZEKi8lBVLpj8EOWm6A=
X-Received: by 2002:a05:6122:3b84:b0:5c9:a60b:e5a6 with SMTP id
 71dfb90a1353d-5ee8af7690fmr28007261e0c.17.1796229218064; Wed, 02 Dec 2026
 08:33:38 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com> <20261201-btrfs-inode-flags-race-v1-1-94aebc02daa1@gmail.com>
In-Reply-To: <20261201-btrfs-inode-flags-race-v1-1-94aebc02daa1@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 2 Dec 2026 16:33:00 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6XTPK671wvAAsA_J2JRQ-G5H_y17G1x+=_Z404XXB3Kg@mail.gmail.com>
X-Gm-Features: Aa3M54pb_9fNJQm9LBHK19GclmvrfK3w2NFp5ARxgmZw2nH-cxJq-2q2DXn6Uss
Message-ID: <CAL3q7H6XTPK671wvAAsA_J2JRQ-G5H_y17G1x+=_Z404XXB3Kg@mail.gmail.com>
Subject: Re: [PATCH 1/2] btrfs: fix lost inode flag updates between writeback
 and fileattr_set
To: karthickkumaran.asv@gmail.com
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	Anand Jain <anand.jain@oracle.com>, Boris Burkov <boris@bur.io>, Leo Martins <loemra.dev@gmail.com>, 
	linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:34=E2=80=AFAM Karthick Kumaran via B4 Relay
<devnull+karthickkumaran.asv.gmail.com@kernel.org> wrote:
>
> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>
> compress_file_range() sets BTRFS_INODE_NOCOMPRESS on inode->flags with a
> plain read-modify-write when it finds data incompressible.  It runs from
> a writeback worker and does not hold the VFS inode lock.
>
> btrfs_fileattr_set() (FS_IOC_SETFLAGS / FS_IOC_FSSETXATTR) holds the
> inode lock, but it samples inode->flags into a local copy, starts a
> transaction and possibly updates the compression property, and then
> writes the whole local copy back:
>
>   CPU 0 (ioctl)                  CPU 1 (writeback worker)
>   btrfs_fileattr_set()
>     flags =3D inode->flags;
>     btrfs_start_transaction()
>                                  compress_file_range()
>                                    inode->flags |=3D NOCOMPRESS;
>     inode->flags =3D flags;        <- NOCOMPRESS is lost

So this race does not happen anymore, as in for-next we flush
delalloc, while locking the inode's mmap lock, and before we do any
changes:

https://lore.kernel.org/linux-btrfs/bd1f1a6c32bc00afea7ba59d8c56056f8c4787d=
2.1795461404.git.fdmanana@suse.com/

>
> If the ioctl stores last, the NOCOMPRESS hint is lost and every later
> writeback wastes CPU recompressing data we already know is
> incompressible.  If the worker's store lands last, it can write back a
> stale value and silently undo the user's chattr change.
>
> Fix this by doing all runtime read-modify-write updates of inode->flags
> under inode->lock via a new helper, btrfs_inode_change_flags(), and by
> making btrfs_fileattr_set() apply only the bits it actually changed
> relative to the value it sampled, rather than overwriting the whole
> word. The store is done with WRITE_ONCE() since bit tests of
> inode->flags remain lockless. inode->lock is a spinlock that the
> writeback worker can safely take; taking the VFS inode lock there would
> deadlock against callers that wait for writeback while holding it (e.g.
> fsync).
>
> The race can be reproduced by toggling an unrelated attribute with
> FS_IOC_FSSETXATTR while writing back incompressible data on a
> compress=3Dzstd mount: the file ends up without NOCOMPRESS (no 'm' in
> lsattr). KCSAN also reports it as a data race between
> compress_file_range() and btrfs_fileattr_set().
>
> Fixes: d2b8fcfe4315 ("btrfs: modify local copy of btrfs_inode flags")

It was already racy much before that.

> Link: https://sashiko.dev/#/bug/linux-249f973b-6e85-4fe0-80d5-5b42e7be3e2=
2

In the future use the for-next branch (on github) and the mailing list
(you can search for the sashiko link).

Thanks.

> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> ---
>  fs/btrfs/btrfs_inode.h | 27 ++++++++++++++++++++++++++-
>  fs/btrfs/inode.c       |  2 +-
>  fs/btrfs/ioctl.c       | 15 +++++++++++++--
>  3 files changed, 40 insertions(+), 4 deletions(-)
>
> diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
> index c9893a1e433b..7696ff41f915 100644
> --- a/fs/btrfs/btrfs_inode.h
> +++ b/fs/btrfs/btrfs_inode.h
> @@ -323,7 +323,12 @@ struct btrfs_inode {
>                 u64 ref_root_id;
>         };
>
> -       /* Backwards incompatible flags, lower half of inode_item::flags =
 */
> +       /*
> +        * Backwards incompatible flags, lower half of inode_item::flags.
> +        *
> +        * Once the inode is visible, read-modify-write updates must go t=
hrough
> +        * btrfs_inode_change_flags()
> +        */
>         u32 flags;
>         /* Read-only compatibility flags, upper half of inode_item::flags=
 */
>         u32 ro_flags;
> @@ -389,6 +394,26 @@ static inline void btrfs_get_inode_key(const struct =
btrfs_inode *inode,
>         key->offset =3D 0;
>  }
>
> +/*
> + * Set and clear bits in inode->flags as one atomic update.
> + *
> + * inode->flags is modified at runtime from contexts that do not share a=
 common
> + * lock: ioctls and property handlers run with the VFS inode lock held, =
while
> + * compress_file_range() sets BTRFS_INODE_NOCOMPRESS from a writeback wo=
rker
> + * that cannot take it.  Doing the read-modify-write under inode->lock m=
akes
> + * sure that an update from one context never overwrites a concurrent up=
date
> + * from another.  Readers that only test a bit may keep reading inode->f=
lags
> + * locklessly.
> + */
> +static inline void btrfs_inode_change_flags(struct btrfs_inode *inode,
> +                                           u32 set, u32 clear)
> +{
> +       spin_lock(&inode->lock);
> +       /* Pairs with lockless readers of inode->flags. */
> +       WRITE_ONCE(inode->flags, (inode->flags & ~clear) | set);
> +       spin_unlock(&inode->lock);
> +}
> +
>  static inline void btrfs_set_inode_number(struct btrfs_inode *inode, u64=
 ino)
>  {
>         inode->vfs_inode.i_ino =3D ino;
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 402bbba0b11a..7ea5e4063cb7 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -977,7 +977,7 @@ static void compress_file_range(struct btrfs_work *wo=
rk)
>
>  mark_incompressible:
>         if (!btrfs_test_opt(fs_info, FORCE_COMPRESS) && !inode->prop_comp=
ress)
> -               inode->flags |=3D BTRFS_INODE_NOCOMPRESS;
> +               btrfs_inode_change_flags(inode, BTRFS_INODE_NOCOMPRESS, 0=
);
>  cleanup_and_bail_uncompressed:
>         ret =3D add_async_extent(async_chunk, start, end - start + 1, NUL=
L);
>         BUG_ON(ret);
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 6ebb59d06b0c..5dd981e5dd1b 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -288,7 +288,9 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap,
>         unsigned int fsflags, old_fsflags;
>         int ret;
>         const char *comp =3D NULL;
> +       u32 old_flags;
>         u32 inode_flags;
> +       u32 changed;
>         bool prop_set =3D false;
>
>         if (btrfs_root_readonly(root))
> @@ -322,7 +324,8 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap,
>         if (ret)
>                 goto out;
>
> -       inode_flags =3D inode->flags;
> +       old_flags =3D READ_ONCE(inode->flags);
> +       inode_flags =3D old_flags;
>         if (fsflags & FS_SYNC_FL)
>                 inode_flags |=3D BTRFS_INODE_SYNC;
>         else
> @@ -472,7 +475,15 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap=
,
>         }
>
>  update_flags:
> -       inode->flags =3D inode_flags;
> +       /*
> +        * Only apply the bits we changed relative to old_flags.  inode->=
flags
> +        * may have been modified since we sampled it, e.g. by
> +        * compress_file_range() setting BTRFS_INODE_NOCOMPRESS from writ=
eback,
> +        * and writing back our whole local copy would silently undo that=
.
> +        */
> +       changed =3D inode_flags ^ old_flags;
> +       btrfs_inode_change_flags(inode, inode_flags & changed,
> +                                ~inode_flags & changed);
>         btrfs_update_inode_mapping_flags(inode);
>         btrfs_sync_inode_flags_to_i_flags(inode);
>         inode_inc_iversion(&inode->vfs_inode);
>
> --
> 2.53.0
>
>
>
