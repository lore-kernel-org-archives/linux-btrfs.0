Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903326;
	b=J8qAQG5+rddk12NO/HgbS91e215Jxl610Go6FNiSqdSvSF4/akIz93HU7oknu7+GAMe+
	 xHzQuxGvrCg9YkJPUiBJ19RGHT2VjJuVJlQlAQ5L7WAWrzcV9lBwZgJmB7RE6TBrhPujk
	 Nl36H4tBzNBWGY+QBo5gAEBPYv0pLvxbyhesP4VweNmByoDaH4+84zQNpMWpuGy9XmHCD
	 ModIpgbz45j32VXBj6ztzWUGPoko5/M3AfptwHJQcVMoUvNPZwhnKrVr+lMxmNHe+KyyJ
	 Z8dmSfUHBwPv4SFzhO82CJunRY6H0rzghlKgphPFzM5t53aiit0KWds/jwUoUdMXkcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903326;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rdEDqBPoB+aQ9m4wUEIX9JRMs8UvWdN2WB17O3qyI9I=;
	b=fMB+duOVaRONKe0HlkE/64PYwVW4n37PZwv/nrxhJ/uBmluMrDBMfp88FCG+UaaY/SBh
	 eZ/u16Y0O4EauT9wAypjCKIVlkM4MN8BDSxkwPW/M+4oxlhHEcEXcXu+pBVB0ss8joKTy
	 hW/BqVErpFARrr5ROqQ5CFYkh2nwYKZjSNcfTBT6vKtwCrcvff1JDWrrTRjXf3pvu87JP
	 xfev+HEsq9GOgdF26gpFoh0lYzTlAsKqHuN2LLuArQBSA2UTPOb0Q6SAWehrO1wE8QCoJ
	 /g/eLud7eXnXTsiQAhgTO1Jb/n95fVtGLUq+Q3hkmlJUuaZmTxx46Mf1AxleZtlvRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkVeykUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEB7606A323
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkVeykUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812EF1F00A11
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903326;
	bh=rdEDqBPoB+aQ9m4wUEIX9JRMs8UvWdN2WB17O3qyI9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RkVeykUe7OtksD26Z/XNn7OODxOwWKkARJzS80MbpYkMf01R/pCtatS8lSvU0NYax
	 zKJaZnj78IShfkgwbB/Ztt1XBeOjNFM7usM+Zy4NLXV6Uktn0gWPumMSesMKHjY1Ls
	 DX2s0ezZj8COoK8GCWhgwZPess/AqrK4vkOkMyRxtqpLaUsa34cNvWMF8B7iqhSUE7
	 YXA52iUjdbucc6RtUdFwpHiQyaAA8pxAPlIRW36nLIm9a1+N/jUJKv8ah+0AMX3FbG
	 F2g8fh2DUqOKYudlpnBqJTqeD7BtCYoK2UBM2tVhonNs5reVFVVG42R3V+WcOiaKJW
	 RBAP13WaCj39w==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1315361e87.2
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 03:48:46 -0800 (PST)
X-Gm-Message-State: AB4q+uFvoEZDwql95BdbDvckPKShnIhwKqD0NoF8O0JtkZ2nGnYQoUdt
	2o+KzFu+JYdbNdbIfy2tvjMNblVr8AZWforYnbKJMuWcukWRYYIbZx+k/Tv7MccKDaN5+8Sw/86
	zJfQQZ7buZQBt3c4WlBVnGB4Z3dnrShA=
X-Received: by 2002:a05:6512:220d:b0:5c3:3a8b:9df with SMTP id
 2adb3069b0e04-5c3b4bbc937mr1499469e87.32.1796903324939; Thu, 10 Dec 2026
 03:48:44 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143939.2275221-1-johannes.thumshirn@wdc.com> <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
In-Reply-To: <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 10 Dec 2026 11:48:08 +0000
X-Gmail-Original-Message-ID: <CAL3q7H64MCiU4xp0z9vCy-0LtB4P+4ADLqbYEbYxi=01VDBZdg@mail.gmail.com>
X-Gm-Features: Aa3M54pasM3C2H1CNt_G6sqGd0UCcC9d97JlBw1Xxanv46AanMJrdZN04B3aiN0
Message-ID: <CAL3q7H64MCiU4xp0z9vCy-0LtB4P+4ADLqbYEbYxi=01VDBZdg@mail.gmail.com>
Subject: Re: [PATCH 1/2] btrfs: zoned: keep active zones for a metadata
 block-group switch
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>, 
	Boris Burkov <boris@bur.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:41=E2=80=AFPM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> btrfs_can_spare_active_zone() lets data take a new block-group as long as
> one zone is left on top of the reservation and the GC spare. With the
> metadata, tree-log and system block-groups active the reservation is zero=
,
> so data keeps activating zones until only one is left.
>
> Switching to a new DUP metadata block-group needs two zones, while the fu=
ll
> one keeps its zones until its zone finish has completed. Activating the n=
ew
> block-group fails and the transaction commit aborts:
>
>   BTRFS error (device vda): error while writing out transaction: -EAGAIN
>
> Also keep back the zones needed to switch the metadata block-group, two f=
or
> DUP and one otherwise. Clamp a negative reservation like
> btrfs_zone_activate() does, it holds nothing back.
>
> Fixes: 61653f46ee23 ("btrfs: zoned: allocate a new block-group per file")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> ---
>  fs/btrfs/zoned.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> index 23c79191a7d8..046bd120b4fc 100644
> --- a/fs/btrfs/zoned.c
> +++ b/fs/btrfs/zoned.c
> @@ -2763,22 +2763,32 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_=
info *fs_info, u64 flags)
>  {
>         struct btrfs_device *device;
>         const int needed =3D (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
> +       int meta_switch;
> +       unsigned int seq;
>         bool ret =3D false;
>
>         if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
>                 return false;
>
> +       /* Keep enough zones to switch to a new metadata block-group. */
> +       do {
> +               seq =3D read_seqbegin(&fs_info->profiles_lock);
> +               meta_switch =3D (fs_info->avail_metadata_alloc_bits &
> +                              BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
> +       } while (read_seqretry(&fs_info->profiles_lock, seq));
> +
>         rcu_read_lock();
>         list_for_each_entry_rcu(device, &fs_info->fs_devices->devices, de=
v_list) {
>                 struct btrfs_zoned_device_info *zinfo =3D device->zone_in=
fo;
> +               int reserved;
>
>                 if (!device->bdev || !zinfo || !zinfo->max_active_zones |=
|
>                     !test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_sta=
te))
>                         continue;
>
> +               reserved =3D max(READ_ONCE(zinfo->reserved_active_zones),=
 0);
>                 if (atomic_read(&zinfo->active_zones_left) >=3D
> -                   READ_ONCE(zinfo->reserved_active_zones) + needed +
> -                   BTRFS_ZONED_GC_SPARE_ZONES) {
> +                   reserved + needed + meta_switch + BTRFS_ZONED_GC_SPAR=
E_ZONES) {
>                         ret =3D true;
>                         break;
>                 }
> --
> 2.56.1
>
>
