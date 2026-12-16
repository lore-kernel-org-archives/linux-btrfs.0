Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456053;
	b=sAtByIoI9fhoS077HVmyhY89sZs+OH2S0RP1j0zxuNFXbYXBYoMlUvRjPWEc9BJr7zlp
	 6MhkG5PGIXAb+YDHqte9aJf3G/GqKggnZX+JEs+MF8GTFoX0eKKc3BK2j3cWIAeltFzPE
	 7rpFa2ie1rqF+f7ATCKQkfYeyTHgSgwLzUipMxpQynHsJbCiMOvjoblhVMN/QlEinEt5C
	 3SrcazpJKyc/B2T63AaBL9ef/n5wqHvRAf85M2WPs/B6+RgXGIuzkPcAhO45hqwFBFL9+
	 +bkg12/RECXCCAYJBeUcV4IfLr2J89zKRpfkIOgBKipwWrbbEOK8PJJttPeP1CWC3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456053;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J/LjZW1R6A5KvwKIEVEli61scF0Qtf5AAPEkudieu3U=;
	b=VDzgVhoNoy7RB6UP1XSvNr9mRw5C3roau6gc41MgFNuG+OQGiVUdaIrlrrGj3afLooes
	 eJoyFY+ah0Mi2LwzODpl6WABQMGXBno86GUROp3CukuPOuHd3kI/sFdtwFGQVIXRJbpN5
	 v37Cd0G4GWjZ8d+UKgeesZnXSRPdoZzyxePaS78T0CrhmXXRYoAm6xgroDnRGbYgV+OqN
	 DqWSL2oI3QqPVfT7ggcvmO3Tt+fUx8lnBsfIaHuYMGlu/GsAgRvFDv9iM+dl9T1vzQBrm
	 m6JAvUqnlqqzMQkkxGZTjAm3GgIt6HrNtA87UpsPiiXh89PR2bDWE3k1w9VGpGrXdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZhtixuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C572E606A324
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 21:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZhtixuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F6C1F00936
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 21:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456053;
	bh=J/LjZW1R6A5KvwKIEVEli61scF0Qtf5AAPEkudieu3U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hZhtixuK+jHqh5m0FHiKl7vSEGgalcB0g/dq9L2JoU9/pn+PGMDkPWnACUjK8HfML
	 esq3SbujYG0mqWhcZcQmUU/TWGKa/sK6M/oCddCTBubCx8TqCC+p6LuBoHMOIe4CzD
	 J48nd+XSFPugUpe3K27GTsD8JjjkgP/UK4FrSRvc3dxsd76fOkLoVdvXW+VZVEhYAj
	 9FDBl0nv+r8Mnf5ytZMzj6FYYJwWuW8WruZeR+KftTW/TEvduzVaN0LdwPnyMWUExY
	 xZsiCGxfgSqo6BzXZ0oFLGyrCBlI0GVvRsFg4EHB9xphXHPZM/RPoHWesYRkyhoAQZ
	 aXj8m9PtdoG2g==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2278265e87.1
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 13:20:53 -0800 (PST)
X-Gm-Message-State: AB4q+uGAPaGgkTt8W9k/D+Z55aEdYWbJMn+6Rt+uNwwcghNT2SaIJ+Jg
	+v1bpoDE5kVjsx5u+fvveuJy8iB6g+yR9LKPXFixUb0Vpkg1+p5X5cz7ezcUeaUVEbgkFdlBLyQ
	BeeBc3azb+5zT9D8YJFZMJo31XHHbA5A=
X-Received: by 2002:a05:6512:3d0d:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c54dbc6120mr1051972e87.7.1797456051875; Wed, 16 Dec 2026
 13:20:51 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com>
 <b92b824bbabc7bf187a4f0bd52e1dbd55b67f9fc.1797450110.git.fdmanana@suse.com> <9687f8e5-2906-44ba-b0b2-b58164593bbc@suse.com>
In-Reply-To: <9687f8e5-2906-44ba-b0b2-b58164593bbc@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 21:20:14 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6SovgJktk82tOH8Xmtdf04o0JoTQwA5DoKYMpFfQ1fjQ@mail.gmail.com>
X-Gm-Features: Aa3M54oUbwgUKmzTA_cj6YF-w54OkkpVuXygKFSY4TKKdLLA1Lkh_uLenSXInTM
Message-ID: <CAL3q7H6SovgJktk82tOH8Xmtdf04o0JoTQwA5DoKYMpFfQ1fjQ@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: do not make qgroup_rescan_workers freezable
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:50=E2=80=AFPM Qu Wenruo <wqu@suse.com> wrote:
>
>
>
> =E5=9C=A8 2026/12/17 06:13, fdmanana@kernel.org =E5=86=99=E9=81=93:
> > From: Filipe Manana <fdmanana@suse.com>
> >
> > btrfs_qgroup_rescan_worker() runs on fs_info->qgroup_rescan_workers,
> > which is currently allocated with WQ_FREEZABLE. However, the worker run=
s
> > a single long-lived loop over the entire extent tree, calling
> > btrfs_start_transaction() for each leaf and reading metadata blocks fro=
m
> > disk.
> >
> > When the filesystem is frozen prior to workqueue freezing (for example
> > during PM suspend with filesystem freezing enabled, or userspace FIFREE=
ZE
> > followed by suspend), the rescan worker blocks in sb_start_intwrite()
> > inside start_transaction() (or inside ENOSPC flushing via
> > btrfs_join_transaction()). Because qgroup_rescan_workers is marked
> > WQ_FREEZABLE, freeze_workqueues_busy() then stalls waiting for the
> > in-flight work item to finish until the PM freezer times out:
> >
> >    Freezing remaining freezable tasks
> >    Freezing remaining freezable tasks failed after 20.004 seconds (0 ta=
sks refusing to freeze, wq_busy=3D1):
> >    Showing freezable workqueues that are still busy:
> >    workqueue btrfs-qgroup-rescan: flags=3D0x2000e
> >      pwq 48: cpus=3D0-11 flags=3D0x4 nice=3D0 active=3D1 refcnt=3D14
> >        in-flight: 100850:btrfs_work_helper [btrfs] for 20s
> >
> > Even without filesystem freezing, a long-running rescan cannot yield
> > between leaves to a freezable workqueue, and its metadata reads depend
> > on endio_meta_workers (which is itself WQ_FREEZABLE), so freezing
> > workqueues can deadlock any in-flight rescan.
> >
> > Remove WQ_FREEZABLE from fs_info->qgroup_rescan_workers, matching other
> > long-lived background btrfs threads (cleaner, transaction, and uuid
> > rescan kthreads). When the filesystem is frozen, the worker remains
> > safely blocked in sb_start_intwrite() without modifying the filesystem
> > or stalling PM workqueue freezing, and resumes transparently on thaw
> > (including SysRq-j emergency thaw and freeze_super() rollback) without
> > disturbing BTRFS_IOC_QUOTA_RESCAN_WAIT semantics.
>
> Not sure if removing WQ_FREEZABLE can really solve the problem.
>
> IIRC the real problem is, as long as rescan work is queued into a
> workqueue, even if it's sleeping, the workqueue will still be considered
> running, thus blocking PM.

Yes, this won't work; Sashiko has already pointed out a serious problem alr=
eady.
>
> The proper solution is to use kthread, other than workqueue.
>
> That would really match cleaner/transaction/rescan kthreads.

Maybe. I'll probably try that after the season holidays.

>
> Thanks,
> Qu
>
> >
> > Link: https://sashiko.dev/#/bug/linux-4d44a511-02f2-4b2c-b856-b2097e400=
33b
> > Signed-off-by: Filipe Manana <fdmanana@suse.com>
> > ---
> >
> > V2: Change the approach, simply remove WQ_FREEZABLE from the flags pass=
ed
> >      to allocate the qgroup-rescan workqueue.
> >
> >      V1 had the subject:
> >         "btrfs: fix PM suspend with fs freezing when qgroup rescan work=
er is running"
> >
> >          (https://lore.kernel.org/linux-btrfs/2fd12d9ce543c8fdfedb2a824=
eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com/)
> >
> >   fs/btrfs/disk-io.c | 11 ++++++++++-
> >   1 file changed, 10 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> > index 20302219fa4e..7bf16c85cb8a 100644
> > --- a/fs/btrfs/disk-io.c
> > +++ b/fs/btrfs/disk-io.c
> > @@ -2085,9 +2085,18 @@ static int btrfs_init_workqueues(struct btrfs_fs=
_info *fs_info)
> >       fs_info->delayed_workers =3D
> >               btrfs_alloc_workqueue(fs_info, "delayed-meta", flags,
> >                                     max_active, 0);
> > +     /*
> > +      * Do not mark qgroup_rescan_workers as WQ_FREEZABLE: the rescan =
worker
> > +      * runs a single long-lived loop over the extent tree calling
> > +      * btrfs_start_transaction() per leaf (which blocks in
> > +      * sb_start_intwrite() when the fs is frozen before workqueue fre=
ezing)
> > +      * and reading metadata blocks (which depend on the freezable
> > +      * endio_meta_workers workqueue). Making it freezable causes
> > +      * freeze_workqueues_busy() to stall until the PM freezer times o=
ut.
> > +      */
> >       fs_info->qgroup_rescan_workers =3D
> >               btrfs_alloc_ordered_workqueue(fs_info, "qgroup-rescan",
> > -                                           ordered_flags);
> > +                                           ordered_flags & ~WQ_FREEZAB=
LE);
> >       fs_info->discard_ctl.discard_workers =3D
> >               alloc_ordered_workqueue("btrfs-discard", WQ_FREEZABLE);
> >
>
>
