Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385154;
	b=DjdPzjEYNSqC7YFz7IKSkFvaU7c7K961t+TtSpW1ygiiQsKTdeivIfOqYe/Np+G7kjvc
	 77LZk9GiHRzzPThGRd34lMk2872SbNyUygeqtX2hn2PyZfJ/5l3/KhVspQfzid74z6VcF
	 yJnjeszDISAaYsmAf+IWmDKO49040+M6H5FSNUs9coxG8FQ+vE/y0/TZXnprs5SiBmG0I
	 BZHYVrh37zgVXiG4+BvCxCqpZZJLoESpelvWQLGTxl1moMBBAJGcw9IaIodbfyXTwh7uQ
	 oljbeshA0Rn9fFkiOC1U2pT/aqusnfBTsaa88nd+vTvu8QoMBCgSFNtLDCaCylvTeJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385154;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fVkuMRC0EWP2s7zL3qWApyd4kVvU/lQAx86SkORJCIU=;
	b=eeH+NOSU0wgx+QUPcigAiKbw86CPML+LJ4LUNdVxltuaRc/Wui7YDOtqKryGYrVnPv8m
	 egoCKZvEyJ9PahYBOCr3PyOogp1JeGXV+vKDEXbccThob8RObwzekOIIh1gbrSD6wBL5p
	 M3QUCOXPJ8o1OOWFCaBRSSIMGups1DzIH2ai1GbRMn9mARdTM3u0uGgKT9o1SG3y5mifz
	 i3FWU8+GN+wEpyRa/D+N+PtXRzOvP8LZWhNhC21gXN74u5lULYSigBNBPIbiDFTuYFGut
	 Mi1n3sAOls+4HN1dzhpTKrYrXuLBAzlNfT4iHN+W7M1vB7Vg6uJlboXBpGuK208AzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUnZkhFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DD5606A32C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 11:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUnZkhFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD80B1F0092C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 11:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385153;
	bh=fVkuMRC0EWP2s7zL3qWApyd4kVvU/lQAx86SkORJCIU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YUnZkhFBYpzvfrU3x0jKGa6xQWRMA2e2Pokz8pc4lGzc4PHZu0Esd6l8qLmc9lY8f
	 tRx47F1qfz6hJzvV8HTO0hS2s/BUXd5LwxkYMmUWlJEetv8tw5I5ADqOI1L7JyIcUt
	 yby4hknS+7SSXA/ziR6t50QVPveGbUIiPZs64OClcZV57RRHJiSluu7LBGT8jeuwGm
	 DR0EwnbwzDG1ffW8v1OWUkQR680wmK4Rgxx/4xLRWN//xtVvRPWDQCCfIpls0CwVUB
	 eL2dDom32CF9KnUzQZPwXSKvXzQTJ9uWp8xQ3DyO3k1c+bAhTWmAIAyCUL8uUlMPvO
	 M9g1DFwzAo8kQ==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso7956771fa.3
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 03:52:33 -0800 (PST)
X-Gm-Message-State: APuU4Z+SfU/yOzu1aJrvWC4pULXCKa0ByXYb4aT32rAZ1s81LNhyUw9d
	eyboiYB/AbRyxCpJpwc/KK8Z3Z5Ghr0p21COi6g5DUqBR2QQcc7DVhDfwIMf5DdJuJ90kfnr7pT
	wFRw4GpiisNYE/j1rb9ZA4m5TJTe7/Ss=
X-Received: by 2002:a05:651c:31c6:b0:3ac:97e4:4987 with SMTP id
 38308e7fff4ca-3b0043a4345mr4959751fa.7.1796385152115; Fri, 04 Dec 2026
 03:52:32 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796341585.git.loemra.dev@gmail.com> <78b8e7a21ebc02fb5f39c944617e9f33b7a3160e.1796341585.git.loemra.dev@gmail.com>
In-Reply-To: <78b8e7a21ebc02fb5f39c944617e9f33b7a3160e.1796341585.git.loemra.dev@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 4 Dec 2026 11:51:55 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5qqX-q2Y+q16GrQaVShAAazJNhMPvY=L7KQsVhTSZs9A@mail.gmail.com>
X-Gm-Features: Aa3M54pPMlNOw6e4xFL4pIeVrxBaAo7S4hXWILl2aa8GO4ILOBvrKznSZ1MxKhE
Message-ID: <CAL3q7H5qqX-q2Y+q16GrQaVShAAazJNhMPvY=L7KQsVhTSZs9A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] btrfs: refuse NOCOW writes after a filesystem error
To: Leo Martins <loemra.dev@gmail.com>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:57=E2=80=AFPM Leo Martins <loemra.dev@gmail.com> =
wrote:
>
> The first write into a preallocated extent writes its blocks in place,
> with an ordered extent of type BTRFS_ORDERED_PREALLOC. When its data I/O
> finishes, btrfs_finish_one_ordered() still has to mark the range written
> in the subvolume tree and insert the checksums. A fast fsync can log the
> range as written, with the checksums attached to the ordered extent,
> before that.
>
> If the transaction aborts at that point, the ordered extent fails and
> the subvolume tree still has the range as a prealloc extent, with no
> checksums in the csum tree. The blocks still belong to the file, so
> keeping them out of the free space cache, which protects a logged COW
> write, doesn't help. A later write to the same range waits for the
> failed ordered extent to complete. Then its writeback, or the write
> itself for direct IO, finds the prealloc extent without checksums,
> passes the NOCOW checks and overwrites the logged data in place:
>
>   fast fsync            ordered extent completion   later write
>
>   wait for I/O to X
>   log X as written,
>   with its checksums
>   sync log, return 0
>
>   ------------------- transaction aborts -------------------
>
>                         join fails,
>                         X stays prealloc
>                                                     NOCOW write
>                                                     into X
>
> At the next mount, log replay marks X as written with the logged
> checksums, which no longer match its data, and reads of the fsynced
> range fail checksum verification.
>
> Make can_nocow_file_extent() return -EROFS once the filesystem has an
> error. Writeback then fails the range, as all writeback does after a
> shutdown, and direct IO falls back to COW, so the logged blocks stay
> intact for replay. The later write waits for the failed ordered extent
> to complete, and by then the filesystem has an error: either the
> transaction aborted, or the ordered extent set the error itself because
> a fast fsync logged it.
>
> Refuse NOCOW for every extent type, not only prealloc extents. After an
> abort, the cleanup destroys the aborted transaction's delayed refs, so
> btrfs_cross_ref_exist() can miss a reference that only existed as a
> delayed ref. If a range of a NODATACOW file was cloned in that
> transaction and the clone was fsynced, the log references the shared
> extent, and a NOCOW write to the source would change the data that log
> replay gives the clone, with no checksums to catch it. The cleanup runs
> in another task, and it destroys the delayed refs only after the error
> is set, under locks that btrfs_cross_ref_exist() also takes. So test the
> error after the lookup: if the lookup missed a delayed ref that the
> cleanup destroyed, the test sees the error. A test before the lookup
> could pass just before the cleanup runs.
>
> After an error, ordered extents can't join a transaction and fsync
> fails, so data written back then can't become durable. Writeback fails
> the range rather than falling back to COW, which would only allocate
> and write new extents for data that is dropped anyway. No write that
> was reported as durable is affected.
>
> This depends on "btrfs: fix loss of fsynced data when ordered extent
> completion fails".
>
> Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
> CC: stable@vger.kernel.org # 6.10+
> Signed-off-by: Leo Martins <loemra.dev@gmail.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> ---
>  fs/btrfs/inode.c | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index c31b96082686..e6e76e3e4171 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -1841,6 +1841,31 @@ static int can_nocow_file_extent(struct btrfs_path=
 *path,
>         if (ret !=3D 0)
>                 goto out;
>
> +       /*
> +        * After a filesystem error, a synced log can reference this exte=
nt in
> +        * a way the trees in memory don't show, and a NOCOW write would =
change
> +        * the data that log replay restores. A failed PREALLOC ordered e=
xtent
> +        * that a fast fsync logged leaves the range PREALLOC in memory. =
If a
> +        * clone (reflink) shared this extent with another file that was =
then
> +        * fsynced, the cleanup of the aborted transaction drops that fil=
e's
> +        * delayed ref.
> +        *
> +        * The failed ordered extent makes sure the error is set before i=
t
> +        * completes, and later writes to its range wait for it to comple=
te.
> +        * The cleanup runs in another task and sets the error, or has se=
en it
> +        * set, before it drops the delayed refs under locks that
> +        * btrfs_cross_ref_exist() also takes. So test the error after th=
at
> +        * lookup, not before: if the lookup missed a dropped ref, the er=
ror is
> +        * visible here.
> +        *
> +        * Return an error rather than 0: nothing written now can be comm=
itted,
> +        * so writeback fails the range instead of allocating new extents=
.
> +        */
> +       if (unlikely(BTRFS_FS_ERROR(root->fs_info))) {
> +               ret =3D -EROFS;
> +               goto out;
> +       }
> +
>         if (args->free_path) {
>                 /*
>                  * We don't need the path anymore, plus through the
> --
> 2.53.1-Meta
>
>
