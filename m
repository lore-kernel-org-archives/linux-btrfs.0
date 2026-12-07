Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661764;
	b=iOsxw/+BOpAB6PA6uMesm4ZlxaTbv1s0O+qawXy/UtsLvzdXyyZb9zXhnV2zqe2QZiZz
	 gFqJ3fnYv9OPG3v91Uxuu7Y1iGgEa5wORs7uY6l/qp3bP4L61UDF+gtHljwRbH8HZFZpK
	 2K8PDOfMIsF+cXYDQk5gcaVvLHRBTeCu9EXbEgOOdXvAwZzH7RMSaQl34xiZ4MzFTwgfL
	 92rRXuWAp6wY6p2keYthVo9GxJlis1pATmvsvXKLFZCzESunwgnGhUVjsAI1u8PIvXExW
	 awgb+4ODRAjJtiM9+sbdbuukUyP29XEX+1w5A2Lx0uSrdviKRXry3dAx5lYII9ctBbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661764;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SbWSdEXJNb3GJO0UwTySmpWTIs5mdBF8bZ7Z7m9b1Q0=;
	b=GonOwuS7zvzNFI9hGhCdW3pJvhIEGUyLLi3/+N5iwmR7BwdcV2oWFFczNN4qcX3X2pfF
	 I6KLkS8vcwnI5m6l6WT5gMHivM81xOgx8XlnoMAXC53Rlzm9zHm+2ZiHUun5UQ4aoWVEk
	 e5qlVzTcuPUQ5pZHX/GCWNDllCveQ7TYa57jEY+EcBXdL/CH89K/U4lNYH/FlUfDaJwXX
	 rYuZ2JizByojla7bYORLzkhpbucHWn7/3txb+VrGjxjFyw6Jw4Vl5fptT+JsVMuMNO+eK
	 orWs7I9R/J1MRK87VajDTX/EEQFLRo/hdj1v9nVTPswmcvZQpMlwayy3UXfAPNOGzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8VXi50U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C983606A321
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8VXi50U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B08BE1F00A1A
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661763;
	bh=SbWSdEXJNb3GJO0UwTySmpWTIs5mdBF8bZ7Z7m9b1Q0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=N8VXi50UmhVyKI7BrQjLbYtp4KnsU4dPgBPD6rirDAUUn2e7XeQbdWJI9Xj1YQ+qD
	 j92Pa5UefPJhLkPNUgK7KOW8fsEqTX+mvLvxEsxEAAvALB+OfawD1GBN8sgT8D1rDl
	 Pb1Hu234qN0ina9DBJnjLP2PgQmWmLyujMAieIWHJfo7dcLVbItwY3qC9j5WFnyHt/
	 CbHufD0aN+boui2l6LWyYcXZ8FL/zW70usK3gQD+ykKUzI2P5OkGy4OTyXxUOINe5+
	 ZLndmRT0jRIX1ruJYzbJw2OQUZpqqYDPhUPKGZ0Tp07cXcLHLo82D1YKgGibMLS2qn
	 Djww/NsxMOB2Q==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso6678871fa.3
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 08:42:43 -0800 (PST)
X-Gm-Message-State: AB4q+uFauQ0me93jc1N+JdpBuqlS1T2cTTapRqTv7TarQPqeoSMxHLpS
	3bM4P+sFeOv32jKiuyvdsS3O9nK9qZz1jMEqtJcOL17BLq1dMu8IfUB5nisyhOtSZBi1PuyGMG2
	b3aCNUTFGOkwrjuN89g9mfxu3JOt2n4I=
X-Received: by 2002:a05:6512:3d27:b0:5bf:dc47:e4c5 with SMTP id
 2adb3069b0e04-5c3861ce618mr2782587e87.28.1796661762206; Mon, 07 Dec 2026
 08:42:42 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207155606.2837507-1-johannes.thumshirn@wdc.com>
In-Reply-To: <20261207155606.2837507-1-johannes.thumshirn@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 7 Dec 2026 16:42:05 +0000
X-Gmail-Original-Message-ID: <CAL3q7H66xamCM129O9fW_FMQwp-a9vazdsG8X7=Mi9JwYSxDuQ@mail.gmail.com>
X-Gm-Features: Aa3M54qk1AdNBDLZaXRuE_KNYAccLHvT7tY1AgW4TUpu5w-ilbxn1-I6tv0sV-g
Message-ID: <CAL3q7H66xamCM129O9fW_FMQwp-a9vazdsG8X7=Mi9JwYSxDuQ@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: zoned: don't double unlock folios when
 cow_file_range fails
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, Naohiro Aota <naohiro.aota@wdc.com>, 
	Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, 
	Damien Le Moal <dlemoal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:56=E2=80=AFPM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> When cow_file_range() fails halfway through submitting a range,
> extent_write_locked_range() already unlocked locked_folio for the
> submitted part, so the caller must not unlock it again.
>
> cow_file_range() recorded the error and cleaned up the rest of the
> range, but left the blocks of locked_folio in it locked. End and unlock
> the locked range.
>
> Fixes: 898793d992c2 ("btrfs: zoned: write out partially allocated region"=
)
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>
> Changes to v1:
> - Handle the case where locked_folio =3D=3D NULL (can come from
>   submit_uncompressed_range())
> - Handle case where async compression already unlocked the folio
>
>  fs/btrfs/inode.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index c857884b5155..0a9c5f429c3a 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -1657,20 +1657,33 @@ static noinline int run_delalloc_cow(struct btrfs=
_inode *inode,
>                                      struct folio *locked_folio, u64 star=
t,
>                                      u64 end, struct writeback_control *w=
bc)
>  {
> +       const u64 orig_start =3D start;
> +       const u64 locked_end =3D locked_folio ? folio_next_pos(locked_fol=
io) : 0;
>         u64 done_offset =3D end;
> +       u64 unlock_end;
>         int ret;
>
>         while (start <=3D end) {
>                 ret =3D cow_file_range(inode, locked_folio, start, end,
>                                      &done_offset, COW_FILE_RANGE_KEEP_LO=
CKED);
>                 if (ret)
> -                       return ret;
> +                       goto error;
>                 extent_write_locked_range(&inode->vfs_inode, locked_folio=
,
>                                           start, done_offset, wbc);
>                 start =3D done_offset + 1;
>         }
>
>         return 1;
> +
> +error:
> +       if (start =3D=3D orig_start || !locked_folio)
> +               return ret;
> +
> +       unlock_end =3D min(end + 1, locked_end);

Btw, we can get rid of the locked_end variable, initialized with the
ternary operator, with:

unlock_end =3D min(end + 1, folio_next_pos(locked_folio));

Anyway:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.


> +       if (start < unlock_end)
> +               btrfs_folio_end_lock(inode->root->fs_info, locked_folio, =
start,
> +                                    unlock_end - start);
> +       return 1;
>  }
>
>  static int fallback_to_cow(struct btrfs_inode *inode,
> --
> 2.56.1
>
>
