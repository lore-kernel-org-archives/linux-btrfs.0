Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=z3AqjqYgZDQnVGT2UlyI3GMcoAtOCWZoIcDQP3zjwTCS8bgfInQoxAwUN4aw3L6gnnNG
	 UQazv+JXDIAsTaKLNxBtUd3iSQ7Lr7/JIQ0n9qNlb6MTP+YX4sY3STp9vByLh1+A9Z2vR
	 k7uRF4TZvd48Xuco4iqhtONpgN7Lqk+1nmYObvfxcyNHaKeHyyn2se1ome4sU+q3lkvRr
	 JKadRYTirFM6+CWwOPYneFg3E55PsBRX5Itl3IB6yUoZVpjTW56fq4K9EtheSYvSHeCdX
	 /qJdbxAloZkCIEf4VK1FPudP/0Toqd0/KTSuSJCgruMFj9T2F3qKsBulaNQoPyMArPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=f/J5CZXMsKP4lRlPxlWmv/fuNXCoYAs0MDgRRteFUb2yN61mlMmkonRex4ACEDJCV9lJ
	 dAGybpNKZBZ1Qoe8XjwHdj8ZtPBG6TOqEeG7SmoVJjuoAq/yuXb9XE3+uKHJVyWz1Ma16
	 VT5fR+1EU8G/5iOnmJeNo9mPwb/ROiz5+F9/+1q8WBHYzERRsLnVSIZ7gib850c6+grph
	 dqmyIAfQSdpA7MMoGFVOdbmy/VaQibmbjbVrS5/tosmfltK7d7Dpon5gHr/feFd8W+BYo
	 RROJAb+MRYDYa8LnM9c0hBARhJ1k/gbVXdPoViAE824sxywVqiDOqoo5C7p0RlV5Elg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B904F606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B904F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so75685a12.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=WikBI8grV/CV6UfaOQAzJ8Q07PAkJeZTHUDw7pWgLXBrHeJR+heu440HRhfSCPZNfM
         5aujRJ4QAaBO28KjhGyvEjEh9kuafEFRXuSr4ku0Z2nfR77aIXJpvQ+xaj0SeZaKF4r1
         9ouQbKWMalBV1htuGWAwJ3IL79zpfCycKVP+TEPIX5nAWrmHOVqiX0kQkxByImGJtM0j
         +NEWiaE9/+l4svH5lNI/a5J7snNYDSyOzrxnFGnAFHFz4hhGMnZL1QaHqX2oYeE/bBtz
         bIEbPI8KToo9ptlG89UiTDgaM2Al4iWWx1viWCBB+XkD8if15HOJl087DcAwWLuJvAC3
         6znA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=NsjdM3j8RyRu1kvS2Dkz6w+JMwOQXqH9OcmHCjQ8qP4=;
        b=nGtOr5Eh30a3gLh7oHgGF5JkrpYliAApLZvA0UH28hYD68+WPKLNOsqlrXWTWkK33Y
         wY69aLIiZTjdKTGB0wM874OO0MpFSWpuVxDtWr/V1LEq1x48FLTSqeN+a9SBX8osJnSN
         9MQXDdBVjqaZbH/4R92u7/zkof3m4KcS+aYnhZ2RVC48syyyRfNvrNtrFZP0s1QXunVg
         ftTCTeBF/ZDDpLFYBUlFZktNQB5BZSO/6sxeXQzVHqBfH7vHcSKS+tw6iL3ocOj7s51y
         7YYxKM2+DftKWAdG55aC/hwxMw9K8jAnFJIQ3qdhsqvxNBGYzmhEzjV6ZhbZ6t3ZMFcU
         9EnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=1prhpYahQ+ZxiE2e+Y19NvMf0T9idS6sCc8s3ZfM+nNEu76YEGKkej6KNszfJREgAe
         Ur/h9D2C2YhqkpF1VZllNhNeVKxmiHl5+yEXPVnFG3C1SBa3IlzGCS2AdOqwHY0EfRAq
         l+xMkUYLsHPrpBMgCP78PXjulb6t+iqMPLcN0ZyJx/cSLmcsABu45EixDN1pqUy0YfWZ
         R2e97/mxrAuDE08cs5dOAFcrcHziAQ5JjC/BcEV6EZb242zCgo8cvMHfheeYOw2QaMlG
         iiQypBBRL4JAdE+zxK0FCAhIdF+GerrCnq+3007hkCesfwwUV/DrccStW7iNBj6wSv4G
         bARg==
X-Forwarded-Encrypted: i=1; AL+hErHjNRVnAVIwFAGrw2ONbX2I6hUGK2+wwK7rTbOWFXTqiWP+nsKHYxr8ewZQxW5iHkZAJofhTI/CRhMuAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8107AtRTIiZ8/bacXkmC32LDEhVsUkHgWIRurrZcSItc0U8wTr
	3rF+jjwealDVsXzbF/mXXyKRJ783GVo6WnH7CM2vwT5hURWmEqba1W4bLjDDF7rj5u2qCe78R86
	21ZWI5YTkJwBUUBOk8fHTmrvNdgaSTGw=
X-Gm-Gg: AZFdTZctKlQ1dqF7WxKNoeJMayI1RWVqa9PJUb8Q3jxh09l/uMVk0g8FCiJj/kvs8XM
	CV+Zb0Duxjvi1uzANWZnleEOf5EEsuRBhVm21QtDQQyNc3vKd5g86kPljhvcN3hInD0AegivHNU
	9TV7N0Bjija0JaX9vIHIqw9nZoIRtg4OcCcVBiZ/8jID1olO1vehR4sNFiyiOn5N03tQ/wblpGq
	85o5llTiqDDBJTEpQzJmCYC1LqpegWIwEBVJv3FWWuwZQP2ikwHeOHhwbiRwSpFZ8/y2fawOQJd
	oV6DkYB7g7QZCDLYmwd3q6M10Xtk9BVyBXrGPcwsCAAmZt3NkKgQTS/vg4cdR4XQ+n3ipHhD9gs
	ag1hG3uYQyHS51lKdWhLWXadWgJ9IZzf4yFKoGeJoSu6Dhu7JPmuQaEtAQwlCISf8qNbtzA==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
