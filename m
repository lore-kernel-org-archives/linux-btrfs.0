Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=et+EjoLEmASnbMKq/7FYkLMgMfiywSckH4Piveg3QA20gZMeQZ9RTMTxw2IGKszY1eP9
	 ZO5LGMbiMMgZU4EpcLZsHJa1MbQsoyovud7WdK6KcopLeakFkWJTtqq4gLM/QkHockIoE
	 Z3qlqMiCJjHKCewh/pqxMqgLzG96X7hh1y3xtqHNWqQCq37oIpCKKi5+MWaSDpvaZO5GN
	 4+SafBPM4B3boIfXwbnhbXQEUQoS5bXDeDdAHfwN6rKS62U0a7I7tfOxzDcz+V10UO1jB
	 QMX3cJvsBlnBo5bjX4VpEYxBf5z++PWmwBqKGZU+KmeADMIczIzd0Y7/TuARjtQcdrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=xMXl0LH2LTntpPeihAQxrL1tVXpVlKfrtZBY3qd089MagvPNfgS87p8BRgWsV+kUaljX
	 gwVIMdYGvwua4aTBtHT/IcGNqURkvoZ0Vf0mLAo33UbC5ROZyJd1s7D7V36ZmQlFgq62t
	 eXHK/JgKhUVYvNPOBTXUtVELhHWsfoPlPFm5CCj/C0Y+X/OtbnWhAeNS0xlhAVLQcTTyY
	 QPqg5tu9XX/HDjOuXZI2av6AypkzZIIZbVLKpnKv/V4ELoXv/6UryksbFAejXmpxzKvJH
	 k1OWmM9xKXCCUpuOZJzV5gNI4H1pVZGrQO/xf2HTKiUabb/xVQ4wn3sE+F2fszgXurw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D2E606A329
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D2E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so12135470a12.2
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=emEej1lezoM4AjL7XFEDAMBMnH4vhmgnUJBQVww910jKDoE0Ix5jx8acbyvi+bj3a2
         oJgLXrLS8jF+hNO0poY7rpoSEP7BqtoUrz9LInyy4Uw6KdnGHKrBogRbalSSEg304w49
         Et1kyrPKwjT7nK0eBOtMah7qzF4Tma6d97X2Br18E/+b4ALMHnSWOcEjSxoNG9ETIoG0
         YakWrQ8/gBmurOMUaqWHMVXQhmBxvYyNQwsBmbkHW4LpT5Oe8/H+ib0LWE02nM5V7GrG
         4F9G92o2OrN5FCtML23XrGMfwbCn1e7Eol1VYe2Mj+vkBVayj7mlQ3WEpW9t+mzQNWkY
         37tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=sZboLoI5Ob1NQxztMwOHd2Zc0m00wV53ZrGeErWi/qo=;
        b=dWoTZuFA0LHicBDf82wcGSo7jTBosHqsInFVik7El97/BR/qX7TZr5HFMWMxQMYbtK
         l7WnEDxdSDE+OEl3Q1MRRa5kTw02y/NXuv9AbLQrChm2AOi6y1pjGJX8nPAipJa+A6MK
         fZlE1VEJKUnzs/MMVejAEOaGkIYdbf4B8MInqWhQyWpnijL9i/TSejNhniy0z4C2/WRJ
         9uxi4lUZpdMm4uPjE3XzIXrKm/I7G03P5qKfm2JklfkA7EV+mEfGOBpVmYi0farntAHG
         TRmdyfbSdJxKuSJvolLW+wj8YQmX9TI65/5tu3sqXCWEDC2oLw3zUvNEF9KzJuLQ5Ok0
         6tlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=G3HlubhiqRL/QkS/YFd9eyYg7nhVKeVT8qMbPunIROvAYRjk58FXQ0o5EQzFLmbReX
         8jOyTAhSX5DnuiLTzFb8cpEHaIwqzZ8VoNaDo7kquSMJYiL29cvaZJR0WDn0lHu5jc5Q
         koAqhUstcEmXSJ6LeCpwvv4XulA1g8GlyfsIE7siWD61twaMMpp7GtTiYakPMg4FTnZ6
         t4+BEdi/wsz5p+Fh0pQF+nJP2qoJQqnJI6riDM2YboTzRunEm88w1LM075HWLwQRZ/iu
         wzYiPOgnTTvXpYzyOxVE26DesOUP1wuOpPmEX3s85bJaziD5FiwWkaUiRaTyivuFO0V8
         tmsQ==
X-Forwarded-Encrypted: i=1; AL+hErHGDAhCMJlfo1X3/oARbUyyun3jWPA+sFwQgFb4/evztTsMmXGtV+R7BLsmzggLUMLtkfN1ZZaFsbvBgQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GfmPHEAsxUGfsc7vN/8ItgHgwfpAH79KS4fj4gM0PFH4k1IK7
	2VSnURu5KjSAKPLzFAtEewOQhKqYRoNaNEmQUAeWx+7rS8v58yL6L4P/gUeqiSsfd04GWabm4am
	5HY1rJ+umILhrBxMXrnihEQ582ua9vfI=
X-Gm-Gg: AZFdTZewpF3TcH2WNsUoXDcteE6dTCO6C31N3ofs4Q/gBTWL2iDjvz4w0F+6FXK21Zy
	kThYxweJYV8GXsJZSltknIvci4WdMIKcZ9hYgKxZWT/e+s7LNdSsf7Dxfav4c/cUFw+BOVqM5WQ
	dT4hX3mJJUe8vGSEUAu+MosrHLPtPcYvyfViFfkCyybGNZrplNW7dds10RI/5cln1Mn31GpZ+hj
	R2koz1TiFq28mytRa6JxpKJXJe/s7HPtdTp1hITWTWuHuR+z4X25DjgDcSxvmjE+ZoWWUsZNX/K
	i31hvCdFAfDEF+05Mt0EzZrpppeAoKSjL0Tzz7tJpzQgwXFbTq1FUmxDKyGQDD8UFaIg8F7346I
	Smi2FQjXqPYTsz4pDFcm0FFTfZI/WZk9PfvHgu83P2V6xZDqdDzdHwV0uuPacxZiJMPekPg==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
