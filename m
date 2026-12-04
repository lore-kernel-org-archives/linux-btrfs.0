Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378457;
	b=ucKwuq2ubOk2Wt5BuwJihYWvv3ypb0i/8Fg1S5G1HLB/PFk9GdKe2Jx22ehvIoVo0AgS
	 WKh8ezqMNUR3Iu4eI3zdut7jOVRRbK8pgYmdtaQB7LwJHBZGk52ytQQZ2djD7tp1fDqhq
	 Vm1VBabxgJEbMw/zXl/6G7Hp8Zh2xuomE/iwebHbEOy1tDoE3Dy/QQ3GmWxfAFJQjf16w
	 JjsOoSwOTd/IeoTTlpuktwRlnTsLfhNKVwTfYkQ1tUMAZrgN3RkZ9xmAVztlOj3OKNbD5
	 MPvBGVcxXzdcpJTiXwnrGxefGH8LAJGf7Wa7X6j1euBmPbx9FIv8AeU/Z6oU5BmkaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378457;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z5yTWRHpK2C333yZphNDK5Htv5dm7iL//V/cD+THhF8=;
	b=LYxDVR2I/gvfU8/kCc+81Y9/Wi3NNMI/No3007Sje3ztV8JMCCuTSwulZHYnEUBcxYgS
	 NhLD4lBHGreFJvtcDbI3/UaYq7UXO594M2Ufz0oEOEAppOprGXmNJzHfcLcjunN2OuTce
	 NEIoi/EpKNlYkX6D1jnCR8tJG5/y9U8YSEoKywwyN5N6groIuhG8anrK5rrw2LX8B4Pdo
	 3+IsnyxWNHlXUmFChKzFcFXZIoEbn0saK+sr5k/jfmHb39L3U0MdfYb+V0ibneNEbgn9h
	 Od5/0c90JDAP9jdyAisoEHh58WjE3Y4c4HU4tSSvOeX80hfoqriD7xaUYmnjhxBkzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La+FKmEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4A6606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 10:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La+FKmEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10FB1F000CE
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 10:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796378456;
	bh=Z5yTWRHpK2C333yZphNDK5Htv5dm7iL//V/cD+THhF8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=La+FKmEXbBusaVOOoyEM0/GHVEo73NuH8A3/75/yA110aqjspivdIsVq7lHknN0/W
	 M09eYGvG2jP8dOuwTlwoz7rbJD8Dz0ivT3AeNgX2Y8v3WXjLT7w9oku8bbRri/ytqc
	 JupQv+4bphxJsdnngq6Rq2dWF5ad9mJD6skDJDjHafgZNOqxv9NKrzFLnHpugeVk+C
	 /K829boum2mryhNLU8+Hh2DrDlHmpmS9nSZxU+6cPEmkUbsEnxpMclqw9KbasInXZY
	 BaLKSo8p4PJXx8PLr0JvR8/A6MhdJtryZ7xQehKQnzdUOb2KgdgZnX5KOMCzNd+3b/
	 iNHUyFY3GlmGg==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adef977ad9so6278341fa.1
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 02:00:56 -0800 (PST)
X-Gm-Message-State: APuU4Z/htx/E4QlTZqgMW0V9rzZPlPJiKGWPAZnKyP2BWGDIa1XF/4Yq
	d/VJPuBM6ceqHBjuV8odwG8mG+hmimW3DvTp2qfBnq7+V/cmeA/W+7jWoW2H21EkwzQqydNxSD+
	X3FXRqYy7GRHQbevl0m67u9+YDpu2NOU=
X-Received: by 2002:a2e:b889:0:b0:3ac:48a0:e253 with SMTP id
 38308e7fff4ca-3b0045127a2mr4042781fa.23.1796378455145; Fri, 04 Dec 2026
 02:00:55 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <a45f65e97fcb1638ded93415a2ee773ffff2a15f.1796338712.git.wqu@suse.com>
In-Reply-To: <a45f65e97fcb1638ded93415a2ee773ffff2a15f.1796338712.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 4 Dec 2026 10:00:18 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5dat09YbEYJ=KQ3roVA=k4gaAv4C6Or8AkALmepfVMDg@mail.gmail.com>
X-Gm-Features: Aa3M54qQ1kJ_z8d8ZQOlGnwG_QqaTAF49DfoXiTEGQp92QX6nlVquCk4ohqtcfs
Message-ID: <CAL3q7H5dat09YbEYJ=KQ3roVA=k4gaAv4C6Or8AkALmepfVMDg@mail.gmail.com>
Subject: Re: [PATCH] btrfs: warn about interrupted device removal at mount time
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:59=E2=80=AFPM Qu Wenruo <wqu@suse.com> wrote:
>
> There is a small window during device removal:
>
>   btrfs_rm_device()
>   |-btrfs_shrin_device(device, 0);
>     |-btrfs_start_transaction()
>     |-btrfs_dev_set_disk_total_bytes(device, newsize);
>     | Now @newsize is zero, so the device item size will
>     | be zero.
>     |
>     |-btrfs_commit_transaction()
>       Now the on-disk dev item has zero total bytes.
>
> That before the next transaction which removes the zero sized device item=
,
> a power loss happened.
>
> Then at the next mount, btrfs sees the zero sized device item, and won't
> remove it.
>
> Just give a warning about such case, it's very rare thus I do not think
> we should even bother an auto-removal.
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/volumes.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index ecd814e3363d..c1d124277696 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -8088,6 +8088,12 @@ static int read_one_dev(struct extent_buffer *leaf=
,
>         }
>
>         fill_device_from_item(leaf, dev_item, device);
> +
> +       if (unlikely(btrfs_device_get_total_bytes(device) =3D=3D 0))
> +               btrfs_warn(fs_info,
> +"Interrupted device removal for devid %llu. Please remove it by \"btrfs =
device remove\"",

So the first letter in log messages should start with a lowercase letter.
Most of our log messages are like that, and it's also what we have here:

https://btrfs.readthedocs.io/en/latest/dev/Development-notes.html#error-mes=
sages-verbosity

Also, use "with" instead of "by".

Something like:

"interrupted device removal (devid %llu), remove it with the 'btrfs
device remove' command"

With that fixed:

Reviewed-by: Filipe Manana <fdmanana@suse.com>


> +                          device->devid);
> +
>         if (device->bdev) {
>                 u64 max_total_bytes =3D bdev_nr_bytes(device->bdev);
>
> --
> 2.56.1
>
>
