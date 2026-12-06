Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566145;
	b=gFMhHFVp0J7K6/+zFOtf0h+H/o5B+Q4vtMQC3QoZ+eF8v+14lXWAoHrCpV9Biac+wnc9
	 7SnfZyzYzTKkCUA4ncQzg2k1r7rYzkE+ISDf6oQFHu0EGCmzsTgiKGIxAQDSlnKHFP/tW
	 qpzUubsiU+pP3+uyFPVheS44cyHisnL7WKuRLS6qVjVSbz4Ac2aaZaTbLNvWAIGkzbznd
	 aSvUTvEzdM+K2y8EFyCYF0jsmamxfjpQVSfmmdGLBCQIIp7IAJTnI+SXXTVFAfQZk0CE2
	 uO/RO2qCXYNXGjeVpUm4mjKl1ntSgAkcOI2ZfD5Q/rdYo2NIvDphfkKxdrVdw12TeKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
	b=gft6InJmFtrGZLNRIzyW8/FFT+Tzuo7Fgkg5W+xt7nXTmDwqK8UglyzOzTFOiPBo8SFR
	 nRjxDu9D49K/vuxOihM+4a8f7kG0+9+Wgx6RdGrq4VeP+ObTpysPRHNzdpJWNZtEOE4pQ
	 p7JKL/IsTKT9oyu+2Xzg3XPUsxIerZH2btwfdI+uNxfqTYCd7t7OjqDu5OZ2x+b5LRVi6
	 k8Yxk+yGDTYTFrSCTUtamW06+K6ElMSgZiWFvyHamsuM4z7W3ymTLYVXmImbQjaNjGaJ4
	 JfIc++CdWanR3aLFFfblK6z/fSS7MtC6IGWe1J95xiMschDjSoULqkq8TposNfKMfYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BED606A333
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 14:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3210425a12.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 06:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566143; cv=none;
        d=google.com; s=arc-20260327;
        b=KnFvtWLQvXlqrFkVb+KrSSOHadgpHEAkh3bjFATKUC6VcGry+UKoyAWtZe3qBCDEh4
         J6iBEzTjam7ipkPHSOwJxEL9/d0BQdUW9CP7YC4Zs7+SKQUmHbqc65tDC9qxJasad4KX
         n0FzHfmxUckqk4fnF50hD1zN/PEiPl1Gn1SMHTeHltHGBfFbYMty3GLKMbJ7fKcY2FwM
         ru0ybkohFwfHOolNDCrZt6CH3bmksR4V4ZHcUw4r88A4lhREwRUbi0U99Z3RuwUBhs8S
         aGZTS1tdP2pgw4Qjj8oL7VKqDJdZ7+HF27NnMXWMmI9aCVnFr0T3b8zkZpwb319hsbSZ
         2FzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        fh=GEfcMgUa4xjZ7+wakR51lXqHRADslTxbSECZIOf71Dk=;
        b=N0GFgOgEd1vyl/ZyKjNsNS/B30/PQxBFL4QcRnQNerwf/CkCeeSHWsUiP+CYRlBlGi
         YszLUWKctcYOG5dxHbVtkeixXi5iG/A43rahtLbHxIrdJoZ8PelUcR4ciQpfqIXyERgs
         q7sOHqnP8Fz+AJP5aci4y+NmG92+XZxVllBa87UlPCmBzllixPiF8MaHJV8GzWJ5nKTy
         fLb0aWvpVygZHGQPI7IwrdAtrvqFFRfLKccyfOT9J+wevLfdo7+58SrR5uZwYj16oTpJ
         7cOtyisQ0olxM2ZfPpNIlwhuV7MXFVvgDeI1rPZcFBUSTRz70X7khBREW05eY1wiuaGs
         ++BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566143; x=1797170943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=cqd9Ygp+MHM31dgK0mRb5YGO1K7Svi690LHFESA9ouBBhEMiKy7jQU3FGjMEDAvFBq
         KaTELCq2cRTcHRnMPusKZcdmSphMnPGvc7FkHZ9fqUOIxSjsEQFw52WCgnb9RIVrKjNS
         FTRLHP+LBENDPoVCLEFMaGVmcnJRLxQNFLz0N6KhGJV7UfKB9E94ubneyLohsnMWfJPT
         oHn4rVJth2JNxdaH6M5IGoR8+7bPOXJe4XAZHkp94Cpu+56DibyNiaxsg7B4ap18gATT
         ZQMgs29P6R7C/YtiwNlpxSqxhto/wHnsKiVdbCLptVwbbiddA/UhYQIqrhlbWvZWTTsS
         kGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566143; x=1797170943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=sciPTfZ/xXT78bgdBPqHi0Xp3y4Mm9P6vpV8yflyQpTF6LBwvdlmPYwp/q8dP2NTTF
         QV/DBxMl7iw/cbR9knN/QMvsNhEu6JrRCktWsNrQFBP8hlTVFogRXwfAJ9dsEeErP4UI
         5NRS9sr1hYaHKnb6dLD2L3mddvo4yoRR8nB3BgRYwklRksS8MaEKojYJtlyzK1r/F1vy
         wfvgb8lTIxxc6RTCCT5dJRt9MMRiDI+9BJqbrxf5w6blWMd7TRSYHVE2UhmgEzFk9Yg/
         twI9AF1z06jl34+D0Mc9kMS7qdAU/fvTpKfvsj9xD1fm0HfB3FafNN6jHquXU6Ql7lxQ
         k3eg==
X-Forwarded-Encrypted: i=1; AL+hErH16ka2pV05KjK7QiLE4PzmEpxUnopOEug+X/qwYfKgJ2W037nWV2B7pgSFuM9FvqiTqYxBoAraHFv+Bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGr2K+BG5QCvT2fVYC/8/jc6onw+ILJTcRpaYj8EMP2ASVn98v
	pyul3rWk3xzQdubvYSkzf2BOBnR6fabYu3fc3Mu+CrtWe4kRu46nNfhcI8FbESRo7fExrg8pZse
	ftejFi/CvYGKFkLKkeNW2VlYDybq92pM=
X-Gm-Gg: AZFdTZdavLxSh5NlzW0T8ma1QXcN4wntZ1QvrSX0tld3Lw/p94euaRFdpderJu+i19p
	q/9iRlBJAiKKJLSG41ykiA4NV+FltF9i/RLFOsjivTigXotIvTmIcaDjCsFpbd95AKub89mCDzT
	bSDs3fmXO8OgsgRGa5CGAB1VxOShdyyh58KAOj1JawySFcgTpEveFFfEh8FmAnWT2i4LYkeTzAo
	P3hS7PfV8tjEZsNrwixxxjE/ek0rpt8TltL7HnzngYeyZ9SH8X1H+sZrY3XY4wzh3U6mhQI00M8
	FfY5YRz23lF+5RVu8sel2Emt4y47+XgqJojv5ZOoipAizZB2uq+pM2wbqBoKZq8l9PAZ/sGk62Q
	rfCGudNlnsreLjZt8vk8ejUT5TVf6s2AVAgmasR34TFyMXp3UQar9e/iegErTQNietbLd7A==
X-Received: by 2002:a05:6402:4441:b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6bcc2252c8bmr4692805a12.36.1796566143330; Sun, 06 Dec 2026
 06:09:03 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
 <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com> <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
In-Reply-To: <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:08:51 +0100
X-Gm-Features: Aa3M54ocJqBJ7cnj9FKqHQ_WaHMapGItpS40Cv5iO58BVwf4nq28l5kv256rrYY
Message-ID: <CAOQ4uxjYcggYvcAsWUFOTfu6dFXSPMgu3NS+ffCwK10x4s040A@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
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

On Sat, Dec 5, 2026 at 11:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 10:14 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 465 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 477 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..dc52edee0ecf
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,465 @@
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
> >> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``F=
S_*_FL``
> >> +flags.
> >> +
> >> +.. note::
> >> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_=
FLAG``
> >> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> >> +
> >> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handl=
ed,
> >> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> >> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> >> +
> >> +   - ``RW``: Read-write.
> >> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> >> +   - ``RO``: Read-only.
> >> +   - ``-``: Not supported by that API.
> >> +
> >> +   Filesystem support may still vary.
> >> +
> >> ++-----------------------+-----------+------+-------------------------=
-------------------------+
> >> +| Flag                  | XFlag     | Flag | Description and Constrai=
nts                      |
> >
> > Flag |....| Flag |
> >
> > That's weird. Maybe | Attribute | ....
>
> Ah, yeah, definitely.
>
> > Also I wanted to say last time and forgot - might be good to add a Valu=
e column
> > where fsx_projid and friends are documented (?)
>
> Yeah, I agree, something like
>
>  | Attribute | XFlag    | Flag   | Value Field | Description  and Contrai=
nts |
>  | IMMUTABLE | FS_XFL.. | FS_I.. |             | .....
>  | PROJID    | FS_XFL.. | -      | fsx_projid  | ....
>
> so empty value (or maybe - as the other columns?) for no value field and
> the name of the field if it has one.
>
> Or would it be better just as X if it has a value field and empty (or -)
> of it has none?
>

- is good

> > Either way feel free to add
> >
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> Thanks, btw I forgot to update the live html, now it's updated:
> https://koraynilay.neocities.org/vfs-masks/fileattr

Looks nice!

Thanks,
Amir.
