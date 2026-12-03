Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796338358;
	b=yK6s1l4RwzNKvgaJp5uE7+Kr0GIrmHftDzGh+wN94OllmKlqBM3aOJAf+iQIYP6EiLc3
	 SHqu6To4pzx3nFDuYJCmndBbne9wzdC7fW2zKRoqUJVOhuMMDLT02ISKyTmjCqo1jJe9M
	 NQRmgfsSzUI7+fSLLAXKqDDVN/zEXY7b1BDpOk88SIbaLWYbOTUeTXzPaGKwVnM37K8kM
	 K4s06iolnowcSAn0+ScXq02HYXmhLsnVysDreYH4w9AsFVdfn6Q+wjiGTLK6xBJ1RKzTN
	 beUmCWnzowFMnO4rNFHSY366ErZPezirb8NijE3hfgkZVzsnleMkiSSxdaJaOhIPykg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6eMHjSsMO64aQy83DSxAjqWk7589BMN8usEufIoDDMY=;
	b=n4kchfXENI8gU0AJcHJ0gzNj5/ipR5Aysd7SSDp7W6e+oQOVp4s+my2obOQIIuk+LT0b
	 6E8+KIfEczUR6Ia3qTRZSiF7k+im11/528H7/aL+3CfgsN+GWkk0COFjWqYTuAAGoj2vF
	 vwXoZLvq7GclfTrZhiEyXicIbaNsL0YFs8fMLkbT6fX+LASw8TVKNrfT248L9BFLenRqE
	 JH0WF+2dYHWZdJKMeEBTPxRY9ShKduSs+cPljvWmmm9+nWrrinsSIJbdQGttre9+BXTSS
	 05UaW2XQopQfdsg/8v7QzgkWJiTx4ZHrjful1ubSHdoinIXoHsz2NEZFtkeizKgCLUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGTqpUY6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71581606A32F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71581606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGTqpUY6
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2431450a12.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 14:52:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796338356; cv=none;
        d=google.com; s=arc-20260327;
        b=HXjYd5oKB6d9rJ3NFEZBFp4GvJOwSQyZxqjFGO1xBaV5xdNrG5Zz9nrkS4rZWEr39R
         mPflKDd5DF158NLB4sgFVXVHE8ffyeuoeiCDnZigIr0Fws7tf6XHyC/Q4p1ULA9twEt9
         7nPiSAp+R4h6tppCQFP6vRTFSrjLB8nUwdBhwges7EhAIVqI9OgLRb9ljlLb3Hr2nEDF
         nXAgxIiqFGmyu4cWjvrcwuORNNoVZ6R/4DVDoWTtplGVxOQe6pAAtpt+y4NJaoJ6A3Ss
         Ci5Nw71cO18ZLdqyAAxCLQUyFrP9LHwrjrqB5TsoQTlXN8B54Dv4n9M/jP9RvtF9Lv/l
         1gUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6eMHjSsMO64aQy83DSxAjqWk7589BMN8usEufIoDDMY=;
        fh=X/uWv1/dgGxq6u372O0nJHec4pbTyReHgZ6qrg5yikY=;
        b=QxqBCAY4TzDKvUBFd+ECNUCSwC2S2C0D0SOHMKveTuD9fg/xvpd7Pyna3Ea3YTWmrX
         eMGkGU5EUvyc7ZI4Nh+Qa/UNglUcD8VI+pQqmPhSajE8bhCTUUYZHJBSxXSDfda7n+56
         3dJZzOwhd7MxPKVaQ4/YWLgG02PB1jtqZZ16aJCjzIkW0+p+vxTfNEfXW5pu8zVluPL6
         vmnONq7pQXpzpOh58o3WR9A8ffOTj9XO+7NgrO9s2PnGRwx7DoR2auPYg38Bs2YtB1OW
         4Qon2rGwAkQpnzKJoDKJDl2V+7/tLsOdchqoE3jrXdAjv/vasFX6avQ/UhmgY43qOOgP
         jnvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338356; x=1796943156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6eMHjSsMO64aQy83DSxAjqWk7589BMN8usEufIoDDMY=;
        b=aGTqpUY6cNLHy8wJH4wxwDgB/JwYmPFBWm+OoU6onf6jjw2+PStNngvidLcLvG7NcL
         sJ7Qn8DZpGimTJOpAxulqFHNMPaGwcPsl0bVCCt+Dnz+04mijODLXMEqPVujVmmFqNv0
         dNGS7eKfq1lhCc9JkPXsObM6Mk9yAn0ukulNPqcvjVUDNbJA5fGbTRbBDAyRGdLIrZHf
         4OcAKQC0aJvKZt5+2qJeWA4QqheD8ypdx7Ps3gDmiF4CAh7rK7/z4+xClVExNtk9gS+J
         Y+y/pvoyFk4RAIUFbLsH5hsGAsEt+IYNNub4uO+rVRNDWJ3VgNLkyihSBo4iNYLqyLdn
         5FxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338356; x=1796943156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6eMHjSsMO64aQy83DSxAjqWk7589BMN8usEufIoDDMY=;
        b=T0lU15zAh7fOQUwUf/o+a1lA9OzM3Ke+JCpfx+7f24t7xhfZtQ/WrqOAtuCRrg/pQj
         zkUEVm7defbgqn1zCooT8y1OCZbRfVTv3iZV46Wb+dAkr5aNao9zAoM2zVubWbG8TdMI
         iQWc53bfBCKPI94MA/8vHDnaS79YjwFeGF8kDf6NCLaMboT539yI7/uUeonkMoAOhSDz
         xUi5sk3L6e4P0588nKz8qkne4N2DRg7+8Ifd719qQgNnupoWaL6vO1V8on8xBcTi6hNb
         YlJ/9Ay9rR37BrYLvwmaT1k5DE6YTV0XFzhmKaRzG0G6E4tEfJAVkcEQczeWSDQVumFU
         1N3A==
X-Forwarded-Encrypted: i=1; AL+hErGRzKBSE4nOjrg7IOXxyKUzgntot9X7repbF7d2D1oJqKf6gKfkmo5HCmC2/oGqLgrrdjxi9pg7FPrqvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fo+CYrbX/CXGmUe93EvxQnEHgPVQvJJOAT5fMLKXlZx6QVwtr
	vRPLXAJ8TniEo4pNLG8CYkC0JJxpg5VGUh71jDePYeBOal43GLfK772WnhJF9i1x74Jgstwch7q
	C1EfOJihzhDdaw/9zpms+eMBojzSdsdU=
X-Gm-Gg: AZFdTZdr3RAfnimg+hq3/pov0iXfQEe1HG3GYieJifACw1rHaYOBK3iAfmr20IhsM4I
	oqSHwbYena6OmJfKTVk+BkuHgTWFqUBAUnnqWXv3jlwRaw7P5ftrVIePWuv5iad8XMNeRTbM8vZ
	gVdcyZ0W9zr8vGCgEBFNLa3UPgJenaTi+j5Mn2KIAdHY/rA9bwtfEeqCarBbDooSlkOLyp5Zrr0
	gvYTPntL6vPVqsT7Q4xCik8KWpHppFlP9LVSmJ6a8vGvRBeBt6oNd63nCyDJIGxu3MiKXD4iqqn
	GwdotMH3QM2EjmoSitHjJg3acIJpVK9NUuklx5tXsweSUhKmuHDc+xy/iBJbgqll3rXZvdc/SRy
	RUZmxDF9QzKey3ugEGfXN5EXx+JLmJyZxd5OLAFGdiChgL5YysFVaMzlRfZRXwKFryr5+4g==
X-Received: by 2002:a05:6402:1941:b0:6bb:1f5f:fe2b with SMTP id
 4fb4d7f45d1cf-6bc997f11e0mr2372341a12.2.1796338355608; Thu, 03 Dec 2026
 14:52:35 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com> <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
In-Reply-To: <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:52:24 +0100
X-Gm-Features: Aa3M54r9Oo73LiUXQvl9DQLxOaWq51Su4BiYktAdSRaXlVbc-O1z6e8KaL9IX-c
Message-ID: <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 469 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 481 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..ee47ae2c9447
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,469 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way to query and modify file attri=
butes and
> >> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> >> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2cons=
t)`) and
> >> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> >> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> >> +
> >> +The "file attributes" that this document refers to are an overlap of =
the ones
> >> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g.=
 immutable
> >> +or append-only). Not to be confused with "Extended attributes", which=
 are
> >> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`=
.
> >> +
> >> +.. note::
> >> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> >> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> >> +
> >> +Userspace API Summary
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +struct file_attr is versioned by size:
> >> +
> >> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> >> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` =
fields,
> >> +  see :ref:`Masks <masks>` for more details.
> >> +
> >> +.. kernel-doc:: include/uapi/linux/fs.h
> >> +   :identifiers: file_attr
> >> +
> >> +.. _fileattr_flags:
> >> +
> >> +Flag Reference
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +This is the full list of currently implemented xflags.
> >> +
> >> +.. note::
> >> +   In the Mode column, "RO/RW" means that the flag is read-only via t=
he xflags
> >> +   APIs (``FS_IOC_FSSETXATTR`` and file_setattr()), while some filesy=
stems
> >> +   allow modifying its ``FS_*_FL`` counterpart via ``FS_IOC_SETFLAGS`=
`.
> >> +
> >> +   "RW" means the flag is writable via file_setattr() (and via
> >> +   ``FS_IOC_FSSETXATTR`` / ``FS_IOC_SETFLAGS`` where applicable), and=
 "RO"
> >> +   means it is read-only across all fileattr userspace APIs. Filesyst=
em support
> >> +   may still vary.
> >> +
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| Flag Macro                     | Hex Value  | Mode   | Description =
and Constraints                           |
> >> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=
=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> >> +| ``FS_XFLAG_REALTIME``          | 0x00000001 | RW     | Realtime vol=
ume storage (XFS).                        |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_PREALLOC``          | 0x00000002 | RO     | File has pre=
allocated extents.                        |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_IMMUTABLE``         | 0x00000008 | RW     | Inode cannot=
 be modified. Requires                    |
> >> +|                                |            |        | ``CAP_LINUX_=
IMMUTABLE``.                              |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_APPEND``            | 0x00000010 | RW     | All writes a=
ppend only. Requires                      |
> >> +|                                |            |        | ``CAP_LINUX_=
IMMUTABLE``.                              |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_SYNC``              | 0x00000020 | RW     | File writes =
are synchronous.                          |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_NOATIME``           | 0x00000040 | RW     | Do not updat=
e inode access time (atime).              |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_NODUMP``            | 0x00000080 | RW     | Exclude file=
 from dump/backup utilities.              |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_RTINHERIT``         | 0x00000100 | RW     | Inherit real=
time bit on newly created files           |
> >> +|                                |            |        | (directories=
 only).                                   |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_PROJINHERIT``       | 0x00000200 | RW     | Inherit proj=
ect ID on newly created files             |
> >> +|                                |            |        | (directories=
 only).                                   |
> >> +|                                |            |        | Updates requ=
ire ``init_user_ns``.                     |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_NOSYMLINKS``        | 0x00000400 | RW     | Disallow cre=
ation of symlinks (directories only).     |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_EXTSIZE``           | 0x00000800 | RW     | Extent size =
allocator hint (regular files only).      |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_EXTSZINHERIT``      | 0x00001000 | RW     | Inherit exte=
nt size allocator hint                    |
> >> +|                                |            |        | (directories=
 only).                                   |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_NODEFRAG``          | 0x00002000 | RW     | Disable file=
system defragmentation for file.          |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_FILESTREAM``        | 0x00004000 | RW     | Enable files=
tream allocator (directories only; XFS).  |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_DAX``               | 0x00008000 | RW     | Direct Acces=
s (DAX) I/O (regular files and            |
> >> +|                                |            |        | directories =
only); mutually exclusive with            |
> >> +|                                |            |        | ``FS_XFLAG_V=
ERITY``.                                  |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_COWEXTSIZE``        | 0x00010000 | RW     | Copy-on-Writ=
e extent size allocator hint              |
> >> +|                                |            |        | (regular fil=
es and directories only).                 |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_VERITY``            | 0x00020000 | RO     | fs-verity en=
abled, read-only (set via verity ioctl).  |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO/RW  | Case-insensi=
tive lookups.                             |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO     | Case not pre=
served in directory lookups.              |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW     | Project ID v=
alue flag (VER1).                         |
> >> +|                                |            |        | Updates requ=
ire ``init_user_ns``.                     |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO/RW  | Compressed f=
ile flag.                                 |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO     | Encrypted fi=
le flag (fscrypt). Read-only.             |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_HASATTR``           | 0x80000000 | RO     | Inode has ex=
tended attributes. Read-only.             |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +
> >> +
> >> +.. _masks:
> >> +
> >> +Masks
> >> +=3D=3D=3D=3D=3D
> >> +
> >> +In ``VER1``, the fileattr API introduced the ``fa_xflags_rw_mask`` an=
d
> >> +``fa_xflags_ro_mask`` fields, to enable its usage without needing a
> >> +Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXA=
TTR``
> >> +require.
> >> +
> >> +To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the ``at=
_flags``
> >> +argument of file_getattr() / file_setattr(), otherwise the normal beh=
aviour is kept.
> >> +
> >> +.. note::
> >> +   For filesystems that don't support masks (and for userspace withou=
t
> >> +   ``AT_FILEATTR_MASKS``), conversion between the two formats on set =
is handled
> >> +   by the VFS as described :ref:`below <conversion>`.
> >> +
> >> +On file_getattr()
> >> +-----------------
> >> +
> >> +- If the filesystem supports mask reporting, file_getattr() populates
> >> +  ``fa_xflags_rw_mask`` with all xflags it supports modifying on this=
 inode,
> >> +  and ``fa_xflags_ro_mask`` with all read-only xflags it supports rep=
orting.
> >> +- If the filesystem does not support masks, file_getattr() sets to ``=
0``
> >> +  both ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask``.
> >> +
> >> +.. caution::
> >> +
> >> +   Passing the result of file_getattr() directly into file_setattr()
> >> +   like this (e.g. in backup/sync workloads)::
> >> +
> >> +       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
> >> +       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
> >> +
> >> +   is a change of behaviour compared to the old RMW APIs, where unsup=
ported
> >> +   flags were often silently dropped:
> >> +
> >> +   - on filesystems without mask support, file_getattr() returns
> >> +     ``fa_xflags_rw_mask =3D 0``, causing file_setattr() to fail with
> >> +     ``-EINVAL``;
> >> +   - on filesystems with mask support, file_getattr() returns all sup=
ported
> >> +     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() trie=
s to set
> >> +     all of them on ``file2`` and fails with ``-EOPNOTSUPP`` if ``fil=
e2``
> >> +     doesn't support all of them, instead of silently dropping them.
> >> +
> >> +   With masks, the program can inspect ``file2``'s masks first and de=
cide how
> >> +   to handle unsupported flags.
> >> +
> >> +On file_setattr()
> >> +-----------------
> >> +
> >> +- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes=
 to
> >> +  change. If ``fa_xflags_rw_mask`` is ``0``, the request fails with
> >> +  ``-EINVAL``.
> >> +- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left un=
modified.
> >> +- For boolean attributes:
> >> +
> >> +  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xfla=
gs``
> >> +    enables the feature.
> >> +  - Setting the xflag bit in ``fa_xflags_rw_mask`` and clearing the b=
it in
> >> +    ``fa_xflags`` disables the feature.
> >> +
> >> +- For value attributes (like ``FS_XFLAG_PROJID`` and ``FS_XFLAG_COWEX=
TSIZE``):
> >> +
> >> +  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflag=
s`` sets
> >> +    the attribute, taking the value from the corresponding field in t=
he struct.
> >> +  - Setting the flag bit in ``fa_xflags_rw_mask``, clearing the bit i=
n
> >> +    ``fa_xflags`` and setting the field value to ``0`` unsets/clears =
the
> >> +    attribute. If instead the field value is left non-zero, the reque=
st fails
> >> +    with ``-EINVAL``.
> >> +
> >> +- Validation:
> >> +
> >> +  - If the filesystem supports masks, requesting modification of any =
flag not
> >> +    advertised in the filesystem's writable mask fails with ``-EOPNOT=
SUPP``.
> >> +  - If the filesystem does not support masks, requesting modification=
 of any
> >> +    flag outside ``FSX_FSXATTR_SET_MASK`` fails with ``-EOPNOTSUPP``.
> >> +
> >> +Usage Examples
> >> +--------------
> >> +
> >> +See :manpage:`file_setattr(2)` for examples.
> >> +
> >> +Behaviour without ``AT_FILEATTR_MASKS``
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +When not using ``AT_FILEATTR_MASKS``, file_getattr() and file_setattr=
() behave
> >> +in the same way as ``FS_IOC_FSGETXATTR`` and ``FS_IOC_FSSETXATTR``
> >> +respectively.
> >> +
> >> +In-Kernel Filesystem Interface
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Filesystem Operations
> >> +---------------------
> >> +
> >> +Filesystems wanting to implement this API, need to set the ``fileattr=
_get`` and
> >> +``fileattr_set`` functions in ``struct inode_operations``:
> >> +
> >> +.. code-block:: c
> >> +
> >> +    struct inode_operations {
> >> +        ...
> >> +        int (*fileattr_get)(struct dentry *dentry, struct file_kattr =
*fa);
> >> +        int (*fileattr_set)(const struct mnt_idmap *idmap, struct den=
try *dentry,
> >> +                            struct file_kattr *fa);
> >> +        ...
> >> +    };
> >> +
> >> +Internal Structure: struct file_kattr
> >> +-------------------------------------
> >> +
> >> +Defined in ``<linux/fileattr.h>``:
> >> +
> >> +.. code-block:: c
> >> +
> >> +    struct file_kattr {
> >> +        u32  flags;              /* FS_*_FL legacy flags */
> >> +        u32  fsx_xflags;         /* FS_XFLAG_* modern flags */
> >> +        u32  fsx_xflags_rw_mask; /* Supported writable flags (get) / =
flags to set (set) */
> >> +        u32  fsx_xflags_ro_mask; /* Supported read-only flags (get) *=
/
> >> +        u32  fsx_extsize;        /* Extent size hint */
> >> +        u32  fsx_nextents;       /* Extent count */
> >> +        u32  fsx_projid;         /* Project ID */
> >> +        u32  fsx_cowextsize;     /* CoW extent size hint */
> >> +        bool flags_valid:1;      /* Legacy flags valid */
> >> +        bool fsx_valid:1;        /* Modern xflags valid */
> >> +        bool has_masks:1;        /* Struct has valid masks */
> >> +        bool use_masks:1;        /* Set request uses masks (AT_FILEAT=
TR_MASKS) */
> >> +        bool get_only_masks:1;   /* Transitional: fs supports ro_mask=
 on get, RMW on set */
> >> +    };
> >> +
> >> +Fields of struct file_kattr have the same semantics as their user-fac=
ing
> >> +counterparts in struct file_attr above.
> >> +In addition, struct file_kattr has:
> >> +
> >> +``flags``
> >> +    Bit mask of the ``FS_*_FL`` flags, used by ``FS_IOC_GETFLAGS`` an=
d ``FS_IOC_SETFLAGS``.
> >> +
> >> +``flags_valid`` / ``fsx_valid``
> >> +    Selector indicating whether the field to be used is ``flags`` or
> >> +    ``fsx_xflags``. They should be treated as mutually exclusive.
> >
> > Not accurate. On get they are hints, and on set both may be true (e.g. =
ksmbd).
> > Please describe what each means on get and on set.
>
> Ah, yes, will do.
>
> >> +
> >> +``has_masks``
> >> +    Indicates whether ``fsx_xflags_rw_mask`` and ``fsx_xflags_ro_mask=
`` contain
> >> +    valid masks.
> >> +
> >> +``use_masks``
> >> +    Indicates whether the set request uses mask semantics (the in-ker=
nel
> >> +    equivalent of ``AT_FILEATTR_MASKS``).
> >
> > Please describe the contract for a filesystem that accepts masks in set=
:
> > what it receives (only bits within fsx_xflags_rw_mask, value fields zer=
o unless
> > selected, flags_valid false) and that it must change only what rw_mask =
selects.
>
> Yes, right, will add.
>
> >> +
> >> +``get_only_masks``
> >> +    Transitional flag indicating that the filesystem supports ``fsx_x=
flags_ro_mask``
> >> +    on get, but still expects unmasked RMW input in ``->fileattr_set(=
)``.
> >
> > Please document the rule that a filesystem should accept masks on set
> > only after all of its writable FS_*_FL flags have xflag counterparts,
> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> > EOPNOTSUPP. Until then, use get_only_masks.
>
> Right, that's what I was missing about get_only_masks (since I mentioned
> it only in the "adding new flags" part, I had a hunch I missed something)=
.
>
> >> +
> >> +VFS Helpers
> >> +-----------
> >> +
> >> +When implementing ``->fileattr_get()``, filesystems can populate stru=
ct
> >> +file_kattr using either fileattr_fill_xflags() or fileattr_fill_flags=
()::
> >> +
> >> +    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> >> +
> >> +    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> >> +
> >> +This way filesystems can handle flags internally either as ``FS_*_FL`=
` flags or
> >> +``FS_XFLAG_*`` xflags and let VFS translate the common ones (defined =
in
> >> +``FS_COMMON_FL`` / ``FSX_COMMON``).
> >> +
> >> +New and mask-aware drivers should use fileattr_fill_xflags() and set
> >> +``fa->has_masks =3D true`` along with their supported masks, while
> >> +``FS_*_FL``-only drivers use fileattr_fill_flags().
> >> +
> >> +Drivers that only support ``FS_*_FL`` flags can check for unsupported
> >> +xflags in ``->fileattr_set()`` using fileattr_has_fsx(), while
> >> +mask-aware drivers can validate against their allowed xflags masks wi=
th
> >> +fileattr_has_invalid_fsx_masks()::
> >> +
> >> +    bool fileattr_has_fsx(const struct file_kattr *fa);
> >> +
> >> +    bool fileattr_has_invalid_fsx_masks(const struct file_kattr *fa,
> >> +                                        const u32 allowed_rw,
> >> +                                        const u32 allowed_ro);
> >> +
> >> +The table below lists all ``FS_*_FL`` and ``FS_XFLAG_*`` flags and th=
eir
> >> +corresponding translations:
> >> +
> >> ++------------------------+--------------------------------+
> >> +| ``FS_*_FL``            | ``FS_XFLAG_*``                 |
> >> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> >> +| ``FS_IMMUTABLE_FL``    | ``FS_XFLAG_IMMUTABLE``         |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_APPEND_FL``       | ``FS_XFLAG_APPEND``            |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_SYNC_FL``         | ``FS_XFLAG_SYNC``              |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_NOATIME_FL``      | ``FS_XFLAG_NOATIME``           |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_NODUMP_FL``       | ``FS_XFLAG_NODUMP``            |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_DAX_FL``          | ``FS_XFLAG_DAX``               |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_PROJINHERIT_FL``  | ``FS_XFLAG_PROJINHERIT``       |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_VERITY_FL``       | ``FS_XFLAG_VERITY``            |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_CASEFOLD_FL``     | ``FS_XFLAG_CASEFOLD``          |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_COMPR_FL``        | ``FS_XFLAG_COMPR``             |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_ENCRYPT_FL``      | ``FS_XFLAG_ENCRYPT``           |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_SECRM_FL``        |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_UNRM_FL``         |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_DIRTY_FL``        |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_COMPRBLK_FL``     |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_NOCOMP_FL``       |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_BTREE_FL`` /      |                                |
> >> +| ``FS_INDEX_FL``        |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_IMAGIC_FL``       |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_JOURNAL_DATA_FL`` |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_NOTAIL_FL``       |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_DIRSYNC_FL``      |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_TOPDIR_FL``       |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_HUGE_FILE_FL``    |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_EXTENT_FL``       |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_EA_INODE_FL``     |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_EOFBLOCKS_FL``    |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_NOCOW_FL``        |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_INLINE_DATA_FL``  |                                |
> >> ++------------------------+--------------------------------+
> >> +| ``FS_RESERVED_FL``     |                                |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_REALTIME``          |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_PREALLOC``          |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_RTINHERIT``         |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_NOSYMLINKS``        |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_EXTSIZE``           |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_EXTSZINHERIT``      |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_NODEFRAG``          |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_PROJID``            |
> >> ++------------------------+--------------------------------+
> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >> ++------------------------+--------------------------------+
> >
> > Still very much not happy about this section.
> > How about merging only some of it with with XFLAGS table above
> > For example:
> >
> >> +| Flag Macro                     | Hex Value  | Xflags mode | Flags m=
ode  | Description and Constraints                           |
> > ...
> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-insen=
sitive lookups.                             |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case not p=
reserved in directory lookups.              |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Project I=
D value flag (VER1).                         |
> >> +|                                |            |        | Updates requ=
ire ``init_user_ns``.                     |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compressed=
 file flag.                                 |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypted f=
ile flag (fscrypt). Read-only.             |
> >> ++--------------------------------+------------+--------+-------------=
------------------------------------------+
>
> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so we

Yes.

> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and have
> only 1 table instead of 2?

One table, yes.
Writing all the flags there like this and their hex values:

FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT

I think it's just silly and has no place in this doc.

If you want you can tell the story about file attributes, some can be
access by one API, some by another and some by both the story can
tell about the template of the FS_*_FL and FS_XFLAG_* constants etc
and the table could be keyed by the attr name (e.g. ENCRYPT)
and the table will say for each what it is and which API can access it
with which mode, hence:

| Attribute              | xflags | flags  | Description and
Constraints                           |
...
| ``NOCOMP``       |   -   | RW  |  ....
+------------------------+-----+-------+-----------------------------------=
--------------------+
| ``COMPR``          | RO | RW  | Compressed file flag.
                 |
+-------------------------+-----+------+-----------------------------------=
--------------------+
| ``ENCRYPT``         | RO | RO | Encrypted file flag (fscrypt).
Read-only.             |
+-------------------------+-----+-----+------------------------------------=
-------------------+

And then somehow also represent masked only xflags, maybe:

| ``MAYSHAREEXT``   | MRO | - | Maye sharing data extends with other
files.             |
| ``BTIME``                   | MRW | - | Birth time (modifiable on
some filesystems).             |

Thanks,
Amir.
