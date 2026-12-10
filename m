Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904252;
	b=BIifmOGasDugNELrb/lw96SzjeJWEKzE8h29MGMgW5oV6ynUnxd7jK/t+BbwUhLuF03V
	 m4fsdPKld1KrjzoPawfX59kpPSeJKTG7cgOekegumwiRUSaW6BCSW6bXi6TbMNEX5Tbu7
	 1dBrqnXGHTZsVcaJOU8l2jsYmtFG8SocPjkgI7mmvLZms5ZMmGYbVli38iA1m9oExaExb
	 rGbRK9iAKzAeE1U8TweA87c+pSA+gBtjRX3u4ohiL23igvU1ftdX/jOr+Kli9bayetCVe
	 e3d/6j6S2/wHHjCcJDvovvZkP7UlFR4yU8qeRy7ucq0xMomSrYI1jJ/+bgY1mUk/Muw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904252;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UrdwkqS1A6XtuD8LKsLkd1skMH1Bo+10OElAt3skvjY=;
	b=n3r38eZJ7EYTayGfgH99OvnzQ6nAAuQwc+/oAtghpNyOBh4BxkdA9RPxlz6MPxM4GBlW
	 fjKF0Hw89VmO1Kj4m+8i8Yq3SzrogtW7Is6oLw292uSOF80BKCuIDxiJFQha5mXxNnecp
	 1WLNfVbFb7TOn9E1x6j1fR12B+9zcb9Fg07JY2dCdU9sXnkKXJVGtReI4jrFW79loMpVs
	 T0Wt35+MVF04+iE00ITRrTWieze/KRfEMjRwYBw/zCNaP901rZYZd6dNP+JrvDOAPYIPJ
	 W/AwJtBtm3JsSQhlhxtOgGozJeDlNFL+cvc7DAUIKfT+CacHWEY8eU64Cp8MZsia05Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLrLMA2w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC28606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 12:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLrLMA2w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCAD81F00A04
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 12:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904251;
	bh=UrdwkqS1A6XtuD8LKsLkd1skMH1Bo+10OElAt3skvjY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NLrLMA2w/XiGIDMVj01xexnJbQCCU+iCLCPUIy8CY+kKD/WMhUE5CGWOL9gNVAWuO
	 uMVhtsOV7n5IR0DWWFMT1+FPaXEp9fNgucq5o+O25ZBt5Pq55Xf9UIbiPYp6DVZPaO
	 eObqCIjL04K7PPyO6BnNBBQli+f7ib8o/+2uIhYbT2WJa20CwXIdqdVV2uAAnSQpmU
	 mnp9Hwg309ufF7LRiI+KZ3DNrS8+WI3ks2x9RbajjKASuj9sP48jwMis6Qu0qzMHXf
	 ezhy3ll1+dwCm3aqXeNKzKjFc4NYkXve1GsN6uRdkkC1J/AhTUOzG8tQ6xm2JO/GBR
	 OZ8RI+iL0CJxA==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so16932281fa.3
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:04:11 -0800 (PST)
X-Gm-Message-State: AB4q+uGyyZQjWjix4PXPOXx/gESLAIza0Sg2GeXSAflPx74Y/w090LkA
	ufTYzFGSZ1mwWbxjjl2UJtg6G7H/UhO3YQ8a5Tp8MA65yLjG6HvO/M8I+pqq3anzQJovD24no1P
	t3pz8TYPsVjNSxYy3VVFa3H6cNHg1XTk=
X-Received: by 2002:ac2:4bc1:0:b0:5c3:a76e:cbd with SMTP id
 2adb3069b0e04-5c3b4c91463mr1663060e87.61.1796904250319; Thu, 10 Dec 2026
 04:04:10 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2a65ecc0f4ddb94b8adf2df365eb94bef684b8a6.1796878431.git.wqu@suse.com>
In-Reply-To: <2a65ecc0f4ddb94b8adf2df365eb94bef684b8a6.1796878431.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 10 Dec 2026 12:03:34 +0000
X-Gmail-Original-Message-ID: <CAL3q7H51iwTN+dVXaSP_iqCfmK=8jHhAn5YrX+=A41Qo++fkoA@mail.gmail.com>
X-Gm-Features: Aa3M54ooaV0aXOdLmoKwKROQTHZL_VrZrhDyDAOnyuGh1t7mwsDiWhZcS0iSoGc
Message-ID: <CAL3q7H51iwTN+dVXaSP_iqCfmK=8jHhAn5YrX+=A41Qo++fkoA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: only create label sysfs file after everything is fine
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, Yifan Deng <cucdylandeng@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:54=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> There is a bug report that at mount time, `/sys/fs/btrfs/<fsid>/label`
> can be create when the transaction_kthread is not yet created.
>
> Then modifying that `label` file during mount can lead to a NULL pointer
> dereference.
>
> The same can happen during unmount in the opposite direction too.
>
> The label file is a special case, as all other writebale sysfs files are
> only touching specific non-pointer members inside fs_info, only label is
> touching the transactin_kthread pointer.
>
> So treat label file differently, using dedicated
> btrfs_sysfs_(add|remove)_label() helpers to create/delete the label
> file.
>
> The label file now appears when the mount completes instead of when the
> fsid directory is created, so that no one can modify the label before
> the transaction_kthread is created.
>
> The teardown also happens early, before anything during umount.
>
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261210034016.1491072-1-cucdyl=
andeng@gmail.com/
> Signed-off-by: Qu Wenruo <wqu@suse.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good, thanks.

> ---
>  fs/btrfs/disk-io.c |  9 +++++++++
>  fs/btrfs/sysfs.c   | 21 ++++++++++++++++++++-
>  fs/btrfs/sysfs.h   |  2 ++
>  3 files changed, 31 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index a7d81d04c773..833fb43a2962 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -3809,6 +3809,13 @@ int __cold open_ctree(struct super_block *sb, stru=
ct btrfs_fs_devices *fs_device
>                 goto fail_qgroup;
>         }
>
> +       ret =3D btrfs_sysfs_add_label(fs_info);
> +       if (ret) {
> +               btrfs_err(fs_info, "failed to init sysfs label interface:=
 %pe",
> +                         ERR_PTR(ret));
> +               goto fail_qgroup;
> +       }
> +
>         if (sb_rdonly(sb))
>                 return 0;
>
> @@ -4368,6 +4375,8 @@ void __cold close_ctree(struct btrfs_fs_info *fs_in=
fo)
>  {
>         int ret;
>
> +       btrfs_sysfs_remove_label(fs_info);
> +
>         set_bit(BTRFS_FS_CLOSING_START, &fs_info->flags);
>
>         /*
> diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
> index 51ad79220057..9f0ba03a1334 100644
> --- a/fs/btrfs/sysfs.c
> +++ b/fs/btrfs/sysfs.c
> @@ -1434,7 +1434,10 @@ BTRFS_ATTR_RW(, bg_reclaim_threshold, btrfs_bg_rec=
laim_threshold_show,
>   * Path: /sys/fs/btrfs/<uuid>/
>   */
>  static const struct attribute *btrfs_attrs[] =3D {
> -       BTRFS_ATTR_PTR(, label),
> +       /*
> +        * The label file is a special one, check
> +        * btrfs_sysfs_add_label() and btrfs_sysfs_remove_label().
> +        */
>         BTRFS_ATTR_PTR(, nodesize),
>         BTRFS_ATTR_PTR(, sectorsize),
>         BTRFS_ATTR_PTR(, clone_alignment),
> @@ -2243,6 +2246,22 @@ int btrfs_sysfs_add_mounted(struct btrfs_fs_info *=
fs_info)
>         return ret;
>  }
>
> +/*
> + * The label store wakes up the transaction kthread, so the attribute mu=
st only
> + * exist while that kthread is running.
> + */
> +int btrfs_sysfs_add_label(struct btrfs_fs_info *fs_info)
> +{
> +       return sysfs_create_file(&fs_info->fs_devices->fsid_kobj,
> +                                BTRFS_ATTR_PTR(, label));
> +}
> +
> +void btrfs_sysfs_remove_label(struct btrfs_fs_info *fs_info)
> +{
> +       sysfs_remove_file(&fs_info->fs_devices->fsid_kobj,
> +                         BTRFS_ATTR_PTR(, label));
> +}
> +
>  static ssize_t qgroup_enabled_show(struct kobject *qgroups_kobj,
>                                    struct kobj_attribute *a,
>                                    char *buf)
> diff --git a/fs/btrfs/sysfs.h b/fs/btrfs/sysfs.h
> index 05498e5346c3..76ccb2967d6d 100644
> --- a/fs/btrfs/sysfs.h
> +++ b/fs/btrfs/sysfs.h
> @@ -36,6 +36,8 @@ int __init btrfs_init_sysfs(void);
>  void __cold btrfs_exit_sysfs(void);
>  int btrfs_sysfs_add_mounted(struct btrfs_fs_info *fs_info);
>  void btrfs_sysfs_remove_mounted(struct btrfs_fs_info *fs_info);
> +int btrfs_sysfs_add_label(struct btrfs_fs_info *fs_info);
> +void btrfs_sysfs_remove_label(struct btrfs_fs_info *fs_info);
>  void btrfs_sysfs_add_block_group_type(struct btrfs_block_group *cache);
>  int btrfs_sysfs_add_space_info_type(struct btrfs_space_info *space_info)=
;
>  void btrfs_sysfs_remove_space_info(struct btrfs_space_info *space_info);
> --
> 2.56.1
>
>
