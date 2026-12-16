Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444570;
	b=tskHJwpv9GCSUoiYhJend8BfGbD7I0hXaV5yiFwX2oIkhvu6VNhVhWVLkybEEFGxbT1I
	 24OQRqw7Z/mBJejuzpp5zpQatlNiKrqD0r6g4JeOXInRN85ZC0Skdm/jQuyCRI3lBmYAa
	 iUM05p/m31mbeSlXeO5vrH4nb/pfj1cM7fyAQeiFf2SAxGLL0QFb7Hpd+umQQdEckoRlJ
	 Dnl+SWKc+nO5Vjh4w0osIHzxdDliIacA8VwDIug2pyl+Qfpaj63kwQ0pHfs1tllX85ivj
	 BdZJuqidgriLV/G5vKaEEDBQiTIQmw051z5jPZmqvhtmg8gpeeerZ+LiLX7Yfx2TxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mud642Y6UWgo+lawgITStSLsvbqYHtf4PrVEz6+cozI=;
	b=12Hn063LhgsffdevwyVCEwjtaelBtsofH8TuYNgvIYWgklJD0x1bhW3d5+fVg36ZmhBh
	 +7lISYHtuJbicrfGzpOZwKD++UQbjcD4JCRLB91WFV5Y0VNmDEuLDDARjWkpMkQKoeD5M
	 y0VHiSN/GUWFrdj4JER8hT0gc8JNBExPh3XcJLeqR5sRYOvptsfPWjrMoc6a/1ltd0q1D
	 sm+QZ+fMDRnqdfbmgV+vpm69pMNig+v5xAPkrCmLi+uz0uovq8rhe+GbIH0rhKqmW777H
	 vTZDqYR7dBeO4A8I/Rdslq1Z6zmAgNQRZRgVDx7KrzX0LjxKJ+1Xo5n/PI3gndVJZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/IbwUAu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B270606A33E
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 18:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/IbwUAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1490F1F00936
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 18:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444570;
	bh=Mud642Y6UWgo+lawgITStSLsvbqYHtf4PrVEz6+cozI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=J/IbwUAu4Zxt+og1RChFBF+B4+OjSjeE3MyoIQYhOii5O0zsOSypttveu8EdG2O2z
	 2A5BWTeDU3KMIV73Q9pi33EgVP28X2n+9Idpxvn6jQHZ1B+zCAmQ0vt6NklBeoMiQX
	 M+YxzyxBpsHtx9q4uqVERhFwwjS3lvcmY80wdrV6ZBVy4B/DA2q9/V/rm0TvgIsPCa
	 TZ/GdmLhCHZK70FFoVaoaU4NbYCfH5K1noZXYrwtVDdT1evDbDOR7IC35ypusg3btb
	 JthZUzgH/kxSm8HX1Iwxi8EVmq5/iEJVaIsMgf5h9rrW/G9TNn6/f3Zjt4UKBAAuoK
	 RlgxoT/QLUs6A==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso1604622e87.2
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 10:09:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVcasekS0nDo2mWzlwO68S4znJf0X7StK1B+09HAp0AtJeSuyb/vxzkxuYerKL9Ics45Gpyzz3aGYFzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGeDLE6TNl0LTOjvMIxZyiJtUs0kKJa0qlInwtmO8QuwGZZOT8m
	BXao146s2V+xzotsJZARwwcaz5ZrQ0Z1s9yJux4xHFW1ux/Fdy4LGKRi5nMGmP9kp2WilWkwmEH
	RQ+0TUk7KB7nbS90CtUjkHdk9heWNdJo=
X-Received: by 2002:a05:6512:159d:b0:5c5:4aa5:6b55 with SMTP id
 2adb3069b0e04-5c54bcd0e5amr1094721e87.2.1797444568514; Wed, 16 Dec 2026
 10:09:28 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216093955.79961-1-glass.su@suse.com>
In-Reply-To: <20261216093955.79961-1-glass.su@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 18:08:52 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6-FNXK-OTJEDeDDs7aLHAaTKV-qbg+saLOkySjhAkkXw@mail.gmail.com>
X-Gm-Features: Aa3M54oBuA1hvKQPZzslq6y8gUTl75zMYLfCvFo-TFd_STmwa9DdT0N8lVKKhhI
Message-ID: <CAL3q7H6-FNXK-OTJEDeDDs7aLHAaTKV-qbg+saLOkySjhAkkXw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: call _btrfs_get_fsid instead of findmnt
To: Su Yue <glass.su@suse.com>
Cc: fstests@vger.kernel.org, l@damenly.org, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:40=E2=80=AFAM Su Yue <glass.su@suse.com> wrote:
>
> btrfs/285 fails like this, after
> btrfs/284 left its last filesystem on the scratch device:
>
>   cat: /sys/fs/btrfs/<uuid of 284's fs>/allocation/data/size_classes:
>   No such file or directory
>
> Some btrfs tests call `findmnt -n -o UUID` to get fsid but
> findmnt reads the UUID from the udev database not from the kernel.
> Right after mkfs + mount, udev may not have processed the change
> event for the new superblock yet, so findmnt returns the UUID of
> the previous filesystem on the device and the sysfs path does not exist.
>
> The race can be reproduced with:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
>   for i in $(seq 100); do
>         mkfs.btrfs -fq $dev; mount $dev $mnt
>         f=3D$(findmnt -no UUID $mnt)
>         r=3D$(btrfs fi show $mnt | awk '/uuid:/ {print $NF}')
>         [ "$f" !=3D "$r" ] && echo "stale: $f, real: $r"
>         umount $mnt
>   done
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
>
> So use _btrfs_get_fsid, which calls "btrfs filesystem show" and gets the
> fsid from sysfs in btrfs/10,215,282,296.
> For btrfs/285, call _get_fs_sysfs_dev_attr.
>
> Signed-off-by: Su Yue <glass.su@suse.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good, thanks.

> ---
>  tests/btrfs/010 | 2 +-
>  tests/btrfs/215 | 2 +-
>  tests/btrfs/282 | 2 +-
>  tests/btrfs/285 | 3 +--
>  tests/btrfs/296 | 2 +-
>  5 files changed, 5 insertions(+), 6 deletions(-)
>
> diff --git a/tests/btrfs/010 b/tests/btrfs/010
> index f6114c59619b..ed3851227b87 100755
> --- a/tests/btrfs/010
> +++ b/tests/btrfs/010
> @@ -42,7 +42,7 @@ done
>  sync
>
>  # Make sure that we didn't leak any metadata space.
> -uuid=3D"$(findmnt -n -o UUID "$TEST_DIR")"
> +uuid=3D"$(_btrfs_get_fsid "$TEST_DIR")"
>  cd "/sys/fs/btrfs/$uuid/allocation"
>  echo "$(($(cat metadata/bytes_may_use) - $(cat global_rsv_reserved))) by=
tes leaked" | grep -v '^0 '
>
> diff --git a/tests/btrfs/215 b/tests/btrfs/215
> index bd82fb79bfb0..ce9d360f07ca 100755
> --- a/tests/btrfs/215
> +++ b/tests/btrfs/215
> @@ -52,7 +52,7 @@ else
>         _notrun "this test doesn't support sectorsize $blocksize with pag=
e size $pagesize yet"
>  fi
>
> -uuid=3D$(findmnt -n -o UUID "$SCRATCH_MNT")
> +uuid=3D$(_btrfs_get_fsid "$SCRATCH_MNT")
>
>  if [ ! -e /sys/fs/btrfs/$uuid/bdi ]; then
>         _notrun "bdi link not found"
> diff --git a/tests/btrfs/282 b/tests/btrfs/282
> index e3bce0fe99f3..7ad9cecfed3f 100755
> --- a/tests/btrfs/282
> +++ b/tests/btrfs/282
> @@ -39,7 +39,7 @@ fi
>  _scratch_mkfs >> $seqres.full 2>&1
>  _scratch_mount
>
> -uuid=3D$(findmnt -n -o UUID $SCRATCH_MNT)
> +uuid=3D$(_btrfs_get_fsid $SCRATCH_MNT)
>
>  devinfo_dir=3D"/sys/fs/btrfs/${uuid}/devinfo/1"
>
> diff --git a/tests/btrfs/285 b/tests/btrfs/285
> index fb4b4e1f4ac9..77e289cc77a7 100755
> --- a/tests/btrfs/285
> +++ b/tests/btrfs/285
> @@ -10,8 +10,7 @@
>  _begin_fstest auto quick
>
>  sysfs_size_classes() {
> -       local uuid=3D"$(findmnt -n -o UUID "$SCRATCH_MNT")"
> -       cat "/sys/fs/btrfs/$uuid/allocation/data/size_classes"
> +       _get_fs_sysfs_dev_attr $SCRATCH_DEV allocation/data/size_classes
>  }
>
>  _require_scratch
> diff --git a/tests/btrfs/296 b/tests/btrfs/296
> index 19e3fdea7912..df2a50e33d5e 100755
> --- a/tests/btrfs/296
> +++ b/tests/btrfs/296
> @@ -23,7 +23,7 @@ _scratch_dev_pool_get 3
>  _scratch_pool_mkfs -m dup -d single >> $seqres.full 2>&1
>
>  _scratch_mount
> -uuid=3D"$(findmnt -n -o UUID "$SCRATCH_MNT")"
> +uuid=3D"$(_btrfs_get_fsid "$SCRATCH_MNT")"
>  per_fs_features=3D"/sys/fs/btrfs/${uuid}/features"
>
>  # First we need per-fs features directory
> --
> 2.54.0
>
>
